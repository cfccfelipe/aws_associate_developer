"""
Django management command to seed flashcards and questions from ALL resources directories.

This command extends the original seeding to cover all AWS resource topics beyond just
Developer-Associate, including Security, Networking, Compute, CICD, Serverless, etc.

Usage:
    python manage.py seed_all_resources
    python manage.py seed_all_resources --clear
    python manage.py seed_all_resources --dry-run
    python manage.py seed_all_resources --flashcards-only
    python manage.py seed_all_resources --questions-only
    python manage.py seed_all_resources --directories Security Networking CICD
"""

import re
from pathlib import Path

from django.core.management.base import BaseCommand

from core.domains.flashcard import FlashCard
from core.domains.question import Question
from infrastructure.adapters.repositories.postgres_flashcard_repository import (
    PostgreSQLFlashcardRepository,
)
from infrastructure.adapters.repositories.postgres_question_repository import (
    PostgreSQLQuestionRepository,
)
from infrastructure.parsers.question_parser import QuestionParser


class Command(BaseCommand):
    help = "Seed database with flashcards and questions from all AWS resource topics"

    def add_arguments(self, parser):
        parser.add_argument(
            "--clear",
            action="store_true",
            help="Clear existing flashcards and questions before seeding",
        )
        parser.add_argument(
            "--dry-run",
            action="store_true",
            help="Show what would be loaded without actually loading",
        )
        parser.add_argument(
            "--flashcards-only",
            action="store_true",
            help="Seed only flashcards (skip questions)",
        )
        parser.add_argument(
            "--questions-only",
            action="store_true",
            help="Seed only questions (skip flashcards)",
        )
        parser.add_argument(
            "--directories",
            nargs="+",
            help="Seed only specific directories (e.g., Security Networking CICD)",
        )

    def handle(self, *args, **options):
        clear_existing = options.get("clear", False)
        dry_run = options.get("dry_run", False)
        flashcards_only = options.get("flashcards_only", False)
        questions_only = options.get("questions_only", False)
        directory_filter = options.get("directories", [])

        self.stdout.write(self.style.SUCCESS("=" * 80))
        self.stdout.write(self.style.SUCCESS("Seeding from ALL AWS Resource Topics"))
        self.stdout.write(self.style.SUCCESS("=" * 80))

        # Get resources directory
        project_root = Path(__file__).parent.parent.parent.parent.parent.parent
        resources_dir = project_root / "resources"

        if not resources_dir.exists():
            self.stdout.write(self.style.ERROR(f"\n❌ Error: Resources directory not found: {resources_dir}"))
            return

        self.stdout.write(f"\n📁 Resources directory: {resources_dir}")
        self.stdout.write("🗄️  Database: PostgreSQL")

        if directory_filter:
            self.stdout.write(f"🎯 Directory filter: {', '.join(directory_filter)}")

        if dry_run:
            self.stdout.write(self.style.WARNING("\n⚠️  DRY RUN MODE - No changes will be made\n"))

        # Initialize repositories
        from infrastructure.database.database_session_manager import DatabaseSessionManager

        session_manager = DatabaseSessionManager()
        flashcard_repository = PostgreSQLFlashcardRepository(session_manager)
        question_repository = PostgreSQLQuestionRepository()

        # Clear existing data if requested
        if clear_existing and not dry_run:
            if not questions_only:
                self._clear_flashcards(flashcard_repository)
            if not flashcards_only:
                self._clear_questions(question_repository)

        # Discover all resource directories
        self.stdout.write("\n📂 Discovering resource directories...")

        # Priority order: Critical first, then important
        priority_dirs = [
            # Critical for both Dev and DevOps
            "Security",
            "CICD",
            "Networking",
            "Observability",
            # Important for both
            "Compute",
            "Containers",
            "Serverless",
            "Databases",
            "Storage",
            # Also important
            "Provisioning",
            # Already handled by original seed commands, but include for completeness
            "Exams",
        ]

        # Find directories that exist
        available_dirs = []
        for dir_name in priority_dirs:
            dir_path = resources_dir / dir_name
            if dir_path.is_dir():
                # Apply filter if specified
                if not directory_filter or dir_name in directory_filter:
                    available_dirs.append((dir_name, dir_path))

        if not available_dirs:
            self.stdout.write(self.style.WARNING("⚠️  No resource directories found"))
            return

        self.stdout.write(f"   Found {len(available_dirs)} directories to process:")
        for dir_name, _ in available_dirs:
            self.stdout.write(f"   • {dir_name}")

        # Process each directory
        all_flashcards = []
        all_questions = []

        for dir_name, dir_path in available_dirs:
            self.stdout.write(f"\n{'=' * 80}")
            self.stdout.write(self.style.SUCCESS(f"Processing: {dir_name}"))
            self.stdout.write(f"{'=' * 80}")

            # Determine domain category
            domain = self._categorize_domain(dir_name)

            # Process flashcards (concept files)
            if not questions_only:
                flashcards = self._process_flashcards(dir_path, domain, dir_name)
                all_flashcards.extend(flashcards)

            # Process questions (if any exist)
            if not flashcards_only:
                questions = self._process_questions(dir_path, domain, dir_name)
                all_questions.extend(questions)

        # Display summary
        self.stdout.write(f"\n{'=' * 80}")
        self.stdout.write(self.style.SUCCESS("Summary"))
        self.stdout.write(f"{'=' * 80}")
        self.stdout.write("\n📊 Total Parsing Results:")
        self.stdout.write(f"   Flashcards parsed: {len(all_flashcards)}")
        self.stdout.write(f"   Questions parsed: {len(all_questions)}")

        if dry_run:
            self._display_flashcard_statistics(all_flashcards, dry_run=True)
            self._display_question_statistics(all_questions, dry_run=True)
            self.stdout.write(self.style.WARNING("\n⚠️  DRY RUN - Data was not saved to database"))
            self.stdout.write("   Run without --dry-run to persist data")
            return

        # Save to database
        flashcard_count = 0
        question_count = 0

        if all_flashcards and not questions_only:
            flashcard_count = self._save_flashcards(all_flashcards, flashcard_repository)

        if all_questions and not flashcards_only:
            question_count = self._save_questions(all_questions, question_repository)

        # Display final statistics
        if not questions_only:
            self._display_flashcard_statistics(all_flashcards, dry_run=False, repository=flashcard_repository)

        if not flashcards_only:
            self._display_question_statistics(all_questions, dry_run=False, repository=question_repository)

        self.stdout.write(self.style.SUCCESS("\n✅ Successfully seeded data!"))
        self.stdout.write(f"   • Flashcards: {flashcard_count}")
        self.stdout.write(f"   • Questions: {question_count}")

        self.stdout.write("\n💡 Next steps:")
        self.stdout.write("   • Study flashcards: http://localhost:8000/flashcards/study/")
        self.stdout.write("   • Take quizzes: http://localhost:8000/quiz/")
        self.stdout.write("   • Review progress: http://localhost:8000/flashcards/progress/")

        self.stdout.write("\n" + "=" * 80 + "\n")

    def _categorize_domain(self, dir_name: str) -> str:
        """Categorize directory into learning domain"""
        domain_mapping = {
            "Security": "Security",
            "CICD": "Deployment",
            "Networking": "Networking",
            "Observability": "Troubleshooting and Optimization",
            "Compute": "Development",
            "Containers": "Development",
            "Serverless": "Development",
            "Databases": "Development",
            "Storage": "Development",
            "Provisioning": "Deployment",
            "Exams": "General",
        }
        return domain_mapping.get(dir_name, "General")

    def _process_flashcards(self, dir_path: Path, domain: str, dir_name: str) -> list:
        """Process all concept files in a directory to create flashcards"""
        self.stdout.write(f"\n📖 Discovering concept files in {dir_name}...")

        # Exclude question files
        exclude_patterns = [
            "*question*.md",
            "*Question*.md",
            "Concepts.md",
            "SERVICE_FEATURES.md",
            "Services.md",
        ]

        all_files = list(dir_path.rglob("*.md"))
        concept_files = []

        for f in all_files:
            skip = False
            for pattern in exclude_patterns:
                if f.match(pattern):
                    skip = True
                    break
            if not skip:
                concept_files.append(f)

        self.stdout.write(f"   Found {len(concept_files)} concept files")

        flashcards = []
        processed = 0
        skipped = 0

        for md_file in sorted(concept_files):
            try:
                flashcard_data = self._parse_concept_file(md_file, domain, dir_name)
                if flashcard_data:
                    flashcards.append(flashcard_data)
                    processed += 1
                else:
                    skipped += 1
            except Exception as e:
                self.stdout.write(f"   ⚠️  Error parsing {md_file.name}: {e}")
                skipped += 1

        self.stdout.write(f"   ✓ Processed: {processed}, Skipped: {skipped}")
        return flashcards

    def _process_questions(self, dir_path: Path, domain: str, dir_name: str) -> list:
        """Process question files in a directory"""
        self.stdout.write(f"\n❓ Discovering question files in {dir_name}...")

        # Look for question files
        question_files = list(dir_path.rglob("*[Qq]uestion*.md"))

        if not question_files:
            self.stdout.write("   No question files found")
            return []

        self.stdout.write(f"   Found {len(question_files)} question files")

        parser = QuestionParser()
        questions = []
        processed = 0

        for md_file in sorted(question_files):
            try:
                questions_data = parser.parse_file(md_file, domain)
                if questions_data:
                    questions.extend(questions_data)
                    processed += 1
            except Exception as e:
                self.stdout.write(f"   ⚠️  Error parsing {md_file.name}: {e}")

        self.stdout.write(f"   ✓ Parsed {len(questions)} questions from {processed} files")
        return questions

    def _parse_concept_file(self, file_path: Path, domain: str, dir_name: str) -> dict | None:
        """
        Parse a concept markdown file and extract flashcard data.

        Supports two formats:
        1. t_summary field in YAML frontmatter (Developer-Associate style)
        2. Standard AWS documentation markdown with headings
        """
        try:
            with open(file_path, encoding="utf-8") as f:
                content = f.read()

            # Extract YAML frontmatter
            frontmatter_match = re.search(r"^---\s*\n(.*?)\n---\s*\n", content, re.DOTALL)
            if not frontmatter_match:
                return None

            frontmatter = frontmatter_match.group(1)

            # Extract concept title
            title = file_path.stem.replace("-", " ").replace("_", " ").title()

            # Try to extract title from frontmatter
            title_match = re.search(r'^title:\s*["\']?\[\[(.*?)\]\]["\']?', frontmatter, re.MULTILINE)
            if not title_match:
                title_match = re.search(r"^created_file:\s*(.+)$", frontmatter, re.MULTILINE)

            if title_match:
                title = title_match.group(1).strip("\"'")

            # Check for importance/priority - skip low priority items
            importance_match = re.search(r'^importance:\s*["\']?(\d+)["\']?', frontmatter, re.MULTILINE)
            if importance_match:
                importance = int(importance_match.group(1))
                if importance < 3:  # Skip low importance (1-2)
                    return None

            # Try to extract summary from t_summary field
            summary_match = re.search(r"t_summary:\s*(.+?)(?=\nt_\w+:|$)", frontmatter, re.DOTALL)

            if not summary_match:
                # Fallback: extract from content body (first substantial paragraph)
                body = content[frontmatter_match.end() :]
                # Remove waypoints and navigation
                body = re.sub(r"%% Begin Waypoint %%.*?%% End Waypoint %%", "", body, flags=re.DOTALL)
                body = re.sub(r"\[\[.*?\]\]", "", body)  # Remove wiki links

                # Find first substantial paragraph
                paragraphs = [p.strip() for p in body.split("\n\n") if p.strip() and not p.startswith("#")]
                if paragraphs:
                    summary_text = paragraphs[0][:500]  # First paragraph, max 500 chars
                else:
                    return None
            else:
                summary_text = summary_match.group(1).strip()

            # Clean up summary
            summary_text = re.sub(r"\s+", " ", summary_text)
            summary_text = summary_text[:800]  # Limit length

            if len(summary_text) < 20:  # Too short to be useful
                return None

            front = f"**{title}**\n\n{summary_text}"

            # Build back of card from various fields
            back_parts = []

            # Best practices
            best_practice_match = re.search(
                r"t_best_practice:\s*\n\s*-\s*(.*?)(?=\nt_\w+:|$)", frontmatter, re.DOTALL
            )
            if best_practice_match:
                practices = best_practice_match.group(1)
                practices = re.sub(r"\n\s*-\s*", "\n• ", practices)
                back_parts.append(f"**Best Practices:**\n• {practices}")

            # Key insights
            insight_match = re.search(r"t_insight:\s*(.+?)(?=\nt_\w+:|$)", frontmatter, re.DOTALL)
            if insight_match:
                insights = insight_match.group(1).strip()
                back_parts.append(f"**Key Insight:**\n{insights}")

            # Use case
            case_match = re.search(r"t_case_of_use:\s*(.+?)(?=\nt_\w+:|$)", frontmatter, re.DOTALL)
            if case_match:
                use_case = case_match.group(1).strip()
                back_parts.append(f"**Use Case:**\n{use_case}")

            # Results/Benefits
            results_match = re.search(r"t_results:\s*(.+?)(?=\nt_\w+:|$)", frontmatter, re.DOTALL)
            if results_match:
                results = results_match.group(1).strip()
                back_parts.append(f"**Results:**\n{results}")

            # Elements (AWS services)
            element_match = re.search(r"t_element:\s*\n((?:\s*-\s*.+?\n)+)", frontmatter, re.DOTALL)
            if element_match:
                elements = element_match.group(1)
                elements = re.sub(r"\[\[(.*?)\]\]", r"\1", elements)  # Remove wiki links
                elements = re.sub(r"\n\s*-\s*", "\n• ", elements)
                back_parts.append(f"**AWS Services:**\n{elements.strip()}")

            # If no structured back content, use first t_ field found
            if not back_parts:
                # Try context field
                context_match = re.search(r"t_context:\s*(.+?)(?=\nt_\w+:|$)", frontmatter, re.DOTALL)
                if context_match:
                    context = context_match.group(1).strip()
                    back_parts.append(f"**Context:**\n{context}")

            if not back_parts:
                # Use summary as back too if nothing else available
                back_parts.append(summary_text)

            back = "\n\n".join(back_parts)
            back = back[:2000]  # Limit length

            # Extract topics/tags
            tags_match = re.search(r'tags:\s*\n((?:\s*-\s*["\']?.*?["\']?\n)+)', frontmatter)
            topics = []
            if tags_match:
                tags_text = tags_match.group(1)
                topics = re.findall(r'-\s*["\']?#?([a-zA-Z0-9_-]+)["\']?', tags_text)

            # Extract audience for additional context
            audience_match = re.search(r"audience:\s*\n((?:\s*-\s*.+?\n)+)", frontmatter)
            if audience_match:
                audience_text = audience_match.group(1)
                audience = re.findall(r"-\s*(.+)", audience_text)
                topics.extend(audience)

            # Generate unique card ID
            relative_path = str(file_path.relative_to(file_path.parents[3]))
            card_id = re.sub(r"[^a-zA-Z0-9]+", "_", relative_path).strip("_").lower()
            card_id = f"fc_{card_id}"

            return {
                "card_id": card_id,
                "front": front[:1000],
                "back": back,
                "domain": domain,
                "topics": topics[:5],
            }

        except Exception as e:
            raise Exception(f"Error parsing {file_path.name}: {str(e)}")

    def _clear_flashcards(self, repository):
        """Clear existing flashcards"""
        self.stdout.write("\n🗑️  Clearing existing flashcards...")
        try:
            with repository.session_manager.cursor() as cur:
                cur.execute("DELETE FROM flashcards")
                deleted_count = cur.rowcount
            self.stdout.write(self.style.SUCCESS(f"✓ Deleted {deleted_count} flashcards"))
        except Exception as e:
            self.stdout.write(self.style.ERROR(f"❌ Error clearing flashcards: {e}"))

    def _clear_questions(self, repository):
        """Clear existing questions"""
        self.stdout.write("\n🗑️  Clearing existing questions...")
        try:
            with repository.session_manager.cursor() as cur:
                cur.execute("DELETE FROM questions")
                deleted_count = cur.rowcount
            self.stdout.write(self.style.SUCCESS(f"✓ Deleted {deleted_count} questions"))
        except Exception as e:
            self.stdout.write(self.style.ERROR(f"❌ Error clearing questions: {e}"))

    def _save_flashcards(self, flashcards_data: list, repository) -> int:
        """Save flashcards to database"""
        self.stdout.write("\n💾 Saving flashcards to database...")
        saved_count = 0
        error_count = 0

        for flashcard_data in flashcards_data:
            try:
                flashcard = FlashCard(
                    id=flashcard_data["card_id"],
                    category=flashcard_data["domain"],
                    front=flashcard_data["front"],
                    back=flashcard_data["back"],
                )
                repository.add_flashcard(flashcard)
                saved_count += 1
            except Exception as e:
                error_count += 1
                if error_count <= 5:
                    self.stdout.write(self.style.ERROR(f"   ❌ Error saving flashcard: {e}"))

        self.stdout.write(self.style.SUCCESS(f"✓ Saved {saved_count} flashcards"))
        if error_count > 0:
            self.stdout.write(self.style.WARNING(f"⚠️  {error_count} flashcards failed"))

        return saved_count

    def _save_questions(self, questions_data: list, repository) -> int:
        """Save questions to database"""
        self.stdout.write("\n💾 Saving questions to database...")
        saved_count = 0
        error_count = 0

        for question_data in questions_data:
            try:
                question = Question(
                    id=question_data["id"],
                    question_text=question_data["text"],
                    options=question_data["options"],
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
                if error_count <= 5:
                    self.stdout.write(self.style.ERROR(f"   ❌ Error saving question: {e}"))

        self.stdout.write(self.style.SUCCESS(f"✓ Saved {saved_count} questions"))
        if error_count > 0:
            self.stdout.write(self.style.WARNING(f"⚠️  {error_count} questions failed"))

        return saved_count

    def _display_flashcard_statistics(self, flashcards_data: list, dry_run: bool = False, repository=None):
        """Display flashcard statistics by domain"""
        from collections import Counter

        self.stdout.write("\n📊 Flashcard Statistics by Domain:")
        self.stdout.write("-" * 60)

        domain_counts = Counter(fc["domain"] for fc in flashcards_data)
        for domain, count in sorted(domain_counts.items()):
            self.stdout.write(f"  {domain:35} {count:4} flashcards")

        self.stdout.write("-" * 60)
        self.stdout.write(f"  {'Total':35} {len(flashcards_data):4} flashcards")

        if not dry_run and repository:
            try:
                with repository.session_manager.cursor(commit=False, cursor_factory=None) as cur:
                    cur.execute("SELECT COUNT(*) FROM flashcards")
                    db_count = cur.fetchone()[0]
                    self.stdout.write(f"\n  Database total: {db_count} flashcards")
            except Exception:
                pass

    def _display_question_statistics(self, questions_data: list, dry_run: bool = False, repository=None):
        """Display question statistics by domain"""
        from collections import Counter

        self.stdout.write("\n📊 Question Statistics by Domain:")
        self.stdout.write("-" * 60)

        domain_counts = Counter(q["domain"] for q in questions_data)
        for domain, count in sorted(domain_counts.items()):
            self.stdout.write(f"  {domain:35} {count:4} questions")

        self.stdout.write("-" * 60)
        self.stdout.write(f"  {'Total':35} {len(questions_data):4} questions")

        if not dry_run and repository:
            try:
                with repository.session_manager.cursor(commit=False, cursor_factory=None) as cur:
                    cur.execute("SELECT COUNT(*) FROM questions")
                    db_count = cur.fetchone()[0]
                    self.stdout.write(f"\n  Database total: {db_count} questions")
            except Exception:
                pass
