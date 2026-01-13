"""
Django management command to load questions from markdown files into database.

Usage:
    python manage.py load_questions
    python manage.py load_questions --clear
    python manage.py load_questions --dry-run
"""

from pathlib import Path

from django.core.management.base import BaseCommand

from infrastructure.adapters.repositories.postgres_question_repository import (
    PostgreSQLQuestionRepository,
)


class Command(BaseCommand):
    help = "Load questions from markdown files into the database"

    def add_arguments(self, parser):
        parser.add_argument(
            "--clear",
            action="store_true",
            help="Clear existing questions before loading",
        )
        parser.add_argument(
            "--dry-run",
            action="store_true",
            help="Show what would be loaded without actually loading",
        )

    def handle(self, *args, **options):
        clear_existing = options.get("clear", False)
        dry_run = options.get("dry_run", False)

        self.stdout.write(self.style.SUCCESS("=" * 70))
        self.stdout.write(self.style.SUCCESS("Loading Questions from Resources"))
        self.stdout.write(self.style.SUCCESS("=" * 70))

        # Get resources directory (commands -> management -> quiz -> application -> src -> project_root)
        project_root = Path(__file__).parent.parent.parent.parent.parent.parent
        resources_dir = project_root / "resources"

        # Initialize repository with correct resources path
        repository = PostgreSQLQuestionRepository(resources_dir=resources_dir)

        self.stdout.write(f"\n📁 Resources directory: {resources_dir}")
        self.stdout.write("🗄️  Database: PostgreSQL")

        if dry_run:
            self.stdout.write(self.style.WARNING("\n⚠️  DRY RUN MODE - No changes will be made\n"))

        # Clear existing questions if requested
        if clear_existing and not dry_run:
            self.stdout.write("\n🗑️  Clearing existing questions...")
            with repository.session_manager.cursor() as cur:
                cur.execute("DELETE FROM questions")
            self.stdout.write(self.style.SUCCESS("✓ Cleared"))

        # Parse and load questions
        self.stdout.write("\n📖 Parsing markdown files...")

        try:
            # Use repository's reload_from_source method
            if dry_run:
                # For dry run, just parse without loading
                from infrastructure.parsers.question_parser import QuestionParser

                parser = QuestionParser(resources_dir)
                questions_data = parser.parse_all_questions()
                question_count = len(questions_data)
            else:
                # Actually load questions
                question_count = repository.reload_from_source()

            self.stdout.write(self.style.SUCCESS(f"\n✓ Parsed {question_count} questions successfully"))

            # Display statistics
            self.stdout.write("\n📊 Question Statistics:")
            self.stdout.write("-" * 50)

            # Count by domain
            if not dry_run:
                with repository.session_manager.cursor(commit=False, cursor_factory=None) as cur:
                    cur.execute(
                        """
                        SELECT domain, COUNT(*)
                        FROM questions
                        GROUP BY domain
                        ORDER BY domain
                        """
                    )
                    total = 0
                    for domain, count in cur.fetchall():
                        self.stdout.write(f"  {domain.title():15} {count:4} questions")
                        total += count

                self.stdout.write("-" * 50)
                self.stdout.write(f"  {'Total':15} {total:4} questions")
            else:
                # For dry run, count from parsed data
                from collections import Counter

                from infrastructure.parsers.question_parser import QuestionParser

                parser = QuestionParser(resources_dir)
                questions_data = parser.parse_all_questions()
                domain_counts = Counter(q["domain"] for q in questions_data)

                for domain, count in sorted(domain_counts.items()):
                    self.stdout.write(f"  {domain.title():15} {count:4} questions")

                self.stdout.write("-" * 50)
                self.stdout.write(f"  {'Total':15} {len(questions_data):4} questions")

            if not dry_run:
                self.stdout.write(self.style.SUCCESS(f"\n✅ Successfully loaded {question_count} questions!"))
                self.stdout.write("\n💡 Test the questions:")
                self.stdout.write("   • Visit: http://localhost:8000/quiz/")
                self.stdout.write("   • Or run: make study-day1")
            else:
                self.stdout.write(
                    self.style.WARNING("\n⚠️  DRY RUN - Questions were not actually loaded to database")
                )
                self.stdout.write("   Run without --dry-run to load questions")

        except FileNotFoundError as e:
            self.stdout.write(self.style.ERROR(f"\n❌ Error: Question files not found - {e}"))
            self.stdout.write("\n💡 Make sure the resources/ directory contains question files:")
            self.stdout.write("   • resources/Exams/Developer-Associate/Development question.md")
            self.stdout.write("   • resources/Exams/Developer-Associate/Security question.md")
            self.stdout.write("   • resources/Exams/Developer-Associate/Deployment question.md")
            self.stdout.write("   • resources/Exams/Developer-Associate/Optimization question.md")
            return

        except Exception as e:
            self.stdout.write(self.style.ERROR(f"\n❌ Error loading questions: {e}"))
            import traceback

            self.stdout.write(traceback.format_exc())
            raise

        self.stdout.write("\n" + "=" * 70 + "\n")
