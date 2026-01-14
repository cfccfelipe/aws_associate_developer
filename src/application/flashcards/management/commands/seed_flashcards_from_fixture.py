"""
Consolidated management command to seed flashcards from PostgreSQL dump.
Replaces: seed_flashcards.py (markdown parsing version)
"""

import os
import subprocess
from pathlib import Path

from django.conf import settings
from django.core.management.base import BaseCommand


class Command(BaseCommand):
    help = "Load flashcards from PostgreSQL dump (447 flashcards from AWS resources)"

    def add_arguments(self, parser):
        parser.add_argument(
            "--clear",
            action="store_true",
            help="Clear existing flashcards before loading",
        )

    def handle(self, *args, **options):
        fixture_path = Path(__file__).parent.parent.parent / "fixtures" / "flashcards.dump"

        if not fixture_path.exists():
            self.stdout.write(self.style.ERROR(f"❌ Fixture not found: {fixture_path}"))
            return

        # Get database connection details from settings
        db_config = settings.DATABASES["default"]
        db_name = db_config["NAME"]
        db_user = db_config["USER"]
        db_password = db_config["PASSWORD"]
        db_host = db_config["HOST"]
        db_port = db_config["PORT"]

        # Set PGPASSWORD for authentication
        env = os.environ.copy()
        env["PGPASSWORD"] = db_password

        if options["clear"]:
            self.stdout.write(self.style.WARNING("🗑️  Clearing existing flashcards..."))
            clear_cmd = [
                "psql",
                f"-h{db_host}",
                f"-p{db_port}",
                f"-U{db_user}",
                f"-d{db_name}",
                "-c",
                "DELETE FROM flashcards;",
            ]
            subprocess.run(clear_cmd, env=env, check=True, capture_output=True)

        # Restore from dump using pg_restore
        self.stdout.write(self.style.SUCCESS("📥 Loading flashcards from fixture..."))
        restore_cmd = [
            "pg_restore",
            f"-h{db_host}",
            f"-p{db_port}",
            f"-U{db_user}",
            f"-d{db_name}",
            "--data-only",
            "-t",
            "flashcards",
            str(fixture_path),
        ]

        result = subprocess.run(restore_cmd, env=env, capture_output=True, text=True)

        if result.returncode != 0 and "already exists" not in result.stderr:
            self.stdout.write(self.style.ERROR(f"❌ Error loading fixture: {result.stderr}"))
            return

        # Verify count
        count_cmd = [
            "psql",
            f"-h{db_host}",
            f"-p{db_port}",
            f"-U{db_user}",
            f"-d{db_name}",
            "-tAc",
            "SELECT COUNT(*) FROM flashcards;",
        ]
        count_result = subprocess.run(count_cmd, env=env, capture_output=True, text=True, check=True)
        count = count_result.stdout.strip()

        self.stdout.write(self.style.SUCCESS(f"✅ Successfully loaded {count} flashcards from fixture"))
        self.stdout.write(
            self.style.SUCCESS("📝 Source: AWS resources markdown files (Compute, Networking, Databases, etc.)")
        )
