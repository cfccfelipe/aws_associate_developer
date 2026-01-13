"""
Django management command to seed database from resources/Exams directory.

This command walks the resources/Exams/Developer-Associate directory structure
and parses all markdown files to populate the questions table.

Usage:
    python manage.py seed_from_resources
    python manage.py seed_from_resources --clear
    python manage.py seed_from_resources --dry-run
    python manage.py seed_from_resources --domain security
"""

from pathlib import Path

from django.core.management.base import BaseCommand
from infrastructure.adapters.repositories.postgres_question_repository import (
    PostgreSQLQuestionRepository,
)

from core.domains.question import Question
from infrastructure.parsers.question_parser import QuestionParser


class Command(BaseCommand):
    help = "Seed database with questions from resources/Exams directory"

    def add_arguments(self, parser):
        parser.add_argument(
            "--clear",
            action="store_true",
            help="Clear existing questions before seeding",
        )
        parser.add_argument(
            "--dry-run",
            action="store_true",
            help="Show what would be loaded without actually loading",
        )
        parser.add_argument(
            "--domain",
            type=str,
            help="Seed only a specific domain (e.g., 'development', 'security')",
        )

    def handle(self, *args, **options):
        clear_existing = options.get("clear", False)
        dry_run = options.get("dry_run", False)
        domain_filter = options.get("domain")

        self.stdout.write(self.style.SUCCESS("=" * 70))
        self.stdout.write(self.style.SUCCESS("Seeding Questions from Resources"))
        self.stdout.write(self.style.SUCCESS("=" * 70))

        # Get resources directory
        project_root = Path(__file__).parent.parent.parent.parent.parent.parent
        resources_dir = project_root / "resources" / "Exams" / "Developer-Associate"

        if not resources_dir.exists():
            self.stdout.write(self.style.ERROR(f"\n❌ Error: Resources directory not found: {resources_dir}"))
            self.stdout.write("\n💡 Expected structure:")
            self.stdout.write("   resources/Exams/Developer-Associate/")
            self.stdout.write("   ├── 1.Development/")
            self.stdout.write("   ├── 2.Security/")
            self.stdout.write("   ├── 3.Deployment/")
            self.stdout.write("   └── 4.Troubleshooting and Optimization/")
            return

        self.stdout.write(f"\n📁 Resources directory: {resources_dir}")
        self.stdout.write("🗄️  Database: PostgreSQL")

        if domain_filter:
            self.stdout.write(f"🎯 Domain filter: {domain_filter}")

        if dry_run:
            self.stdout.write(self.style.WARNING("\n⚠️  DRY RUN MODE - No changes will be made\n"))

        # Initialize repository
        repository = PostgreSQLQuestionRepository()
        parser = QuestionParser()

        # Clear existing questions if requested
        if clear_existing and not dry_run:
            self.stdout.write("\n🗑️  Clearing existing questions...")
            try:
                with repository.session_manager.cursor() as cur:
                    cur.execute("DELETE FROM questions")
                    deleted_count = cur.rowcount
                self.stdout.write(self.style.SUCCESS(f"✓ Deleted {deleted_count} questions"))
            except Exception as e:
                self.stdout.write(self.style.ERROR(f"❌ Error clearing questions: {e}"))
                return

        # Discover all markdown files
        self.stdout.write("\n📖 Discovering markdown files...")
        markdown_files = list(resources_dir.rglob("*.md"))

        if not markdown_files:
            self.stdout.write(self.style.WARNING(f"⚠️  No markdown files found in {resources_dir}"))
            return

        self.stdout.write(f"   Found {len(markdown_files)} markdown files")

        # Parse questions from all files
        all_questions = []
        files_processed = 0
        files_skipped = 0

        for md_file in sorted(markdown_files):
            # Extract domain from path
            domain = self._extract_domain_from_path(md_file, resources_dir)

            # Apply domain filter if specified
            if domain_filter and domain.lower() != domain_filter.lower():
                files_skipped += 1
                continue

            self.stdout.write(f"\n   Processing: {md_file.relative_to(resources_dir)}")
            self.stdout.write(f"   Domain: {domain}")

            try:
                questions_data = parser.parse_file(md_file, domain)

                if questions_data:
                    all_questions.extend(questions_data)
                    files_processed += 1
                    self.stdout.write(self.style.SUCCESS(f"   ✓ Parsed {len(questions_data)} questions"))
                else:
                    self.stdout.write(self.style.WARNING("   ⚠️  No valid questions found"))

            except Exception as e:
                self.stdout.write(self.style.ERROR(f"   ❌ Error parsing file: {e}"))
                continue

        self.stdout.write("\n📊 Parsing Summary:")
        self.stdout.write(f"   Files processed: {files_processed}")
        self.stdout.write(f"   Files skipped: {files_skipped}")
        self.stdout.write(f"   Total questions parsed: {len(all_questions)}")

        if dry_run:
            self._display_statistics(all_questions, dry_run=True)
            self.stdout.write(self.style.WARNING("\n⚠️  DRY RUN - Questions were not saved to database"))
            self.stdout.write("   Run without --dry-run to persist questions")
            return

        # Save questions to database
        if all_questions:
            self.stdout.write("\n💾 Saving questions to database...")
            saved_count = 0
            error_count = 0

            for question_data in all_questions:
                try:
                    # Convert dict to Question entity
                    question = Question(
                        id=question_data["id"],
                        question_text=question_data["text"],
                        option_a=question_data["options"].get("A", ""),
                        option_b=question_data["options"].get("B", ""),
                        option_c=question_data["options"].get("C", ""),
                        option_d=question_data["options"].get("D", ""),
                        correct_answer=question_data["correct_answer"],
                        explanation=question_data["explanation"],
                        domain=question_data["domain"],
                        topic=", ".join(question_data.get("topics", [])),
                        difficulty=question_data.get("difficulty", "medium"),
                    )

                    repository.save(question)
                    saved_count += 1

                except Exception as e:
                    error_count += 1
                    if error_count <= 5:  # Show first 5 errors
                        self.stdout.write(
                            self.style.ERROR(f"   ❌ Error saving question {question_data['id']}: {e}")
                        )

            self.stdout.write(self.style.SUCCESS(f"\n✓ Saved {saved_count} questions"))
            if error_count > 0:
                self.stdout.write(self.style.WARNING(f"⚠️  {error_count} questions failed to save"))

            # Display final statistics
            self._display_statistics(all_questions, dry_run=False, repository=repository)

            self.stdout.write(self.style.SUCCESS(f"\n✅ Successfully seeded {saved_count} questions!"))
            self.stdout.write("\n💡 Next steps:")
            self.stdout.write("   • Start a quiz: python manage.py start_quiz")
            self.stdout.write("   • View questions: Visit http://localhost:8000/quiz/")
            self.stdout.write("   • Run tests: make test")

        else:
            self.stdout.write(self.style.WARNING("\n⚠️  No questions found to seed"))

        self.stdout.write("\n" + "=" * 70 + "\n")

    def _extract_domain_from_path(self, file_path: Path, resources_dir: Path) -> str:
        """
        Extract domain from file path.

        Examples:
            1.Development/topic.md -> Development
            2.Security/Auth/file.md -> Security
            3.Deployment/CICD/questions.md -> Deployment
        """
        relative_path = str(file_path.relative_to(resources_dir))

        # Look for numbered domain directories (e.g., "1.Development", "2.Security")
        import re

        match = re.search(r"(\d+)\.([^/]+)", relative_path)
        if match:
            return match.group(2)

        # Fallback: check for common domain keywords in path
        path_lower = relative_path.lower()
        if "development" in path_lower:
            return "Development"
        elif "security" in path_lower:
            return "Security"
        elif "deployment" in path_lower:
            return "Deployment"
        elif "troubleshooting" in path_lower or "optimization" in path_lower:
            return "Troubleshooting and Optimization"

        # Default: use first directory name
        parts = relative_path.split("/")
        if len(parts) > 1:
            return parts[0].replace("_", " ").title()

        return "General"

    def _display_statistics(self, questions_data: list, dry_run: bool = False, repository=None):
        """Display question statistics by domain"""
        from collections import Counter

        self.stdout.write("\n📊 Question Statistics:")
        self.stdout.write("-" * 50)

        # Count by domain
        domain_counts = Counter(q["domain"] for q in questions_data)

        for domain, count in sorted(domain_counts.items()):
            self.stdout.write(f"  {domain:30} {count:4} questions")

        self.stdout.write("-" * 50)
        self.stdout.write(f"  {'Total':30} {len(questions_data):4} questions")

        # If not dry run and repository available, verify database counts
        if not dry_run and repository:
            try:
                with repository.session_manager.cursor(commit=False, cursor_factory=None) as cur:
                    cur.execute("SELECT COUNT(*) FROM questions")
                    db_count = cur.fetchone()[0]
                    self.stdout.write(f"\n  Database total: {db_count} questions")
            except Exception:
                pass  # Ignore database count errors
