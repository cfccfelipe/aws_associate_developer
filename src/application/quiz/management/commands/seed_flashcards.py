"""
Django management command to seed flashcards from resources/Exams directory.

This command walks the resources/Exams/Developer-Associate directory structure
and parses concept markdown files to create flashcards for spaced repetition learning.

Usage:
    python manage.py seed_flashcards
    python manage.py seed_flashcards --clear
    python manage.py seed_flashcards --dry-run
    python manage.py seed_flashcards --domain security
"""

import re
from pathlib import Path

from django.core.management.base import BaseCommand

from core.domains.flashcard import FlashCard
from infrastructure.adapters.repositories.postgres_flashcard_repository import (
    PostgreSQLFlashcardRepository,
)


class Command(BaseCommand):
    help = "Seed database with flashcards from resources/Exams directory"

    def add_arguments(self, parser):
        parser.add_argument(
            "--clear",
            action="store_true",
            help="Clear existing flashcards before seeding",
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
        self.stdout.write(self.style.SUCCESS("Seeding Flashcards from Resources"))
        self.stdout.write(self.style.SUCCESS("=" * 70))

        # Get resources directory
        project_root = Path(__file__).parent.parent.parent.parent.parent.parent
        resources_dir = project_root / "resources" / "Exams" / "Developer-Associate"

        if not resources_dir.exists():
            self.stdout.write(self.style.ERROR(f"\n❌ Error: Resources directory not found: {resources_dir}"))
            return

        self.stdout.write(f"\n📁 Resources directory: {resources_dir}")
        self.stdout.write("🗄️  Database: PostgreSQL")

        if domain_filter:
            self.stdout.write(f"🎯 Domain filter: {domain_filter}")

        if dry_run:
            self.stdout.write(self.style.WARNING("\n⚠️  DRY RUN MODE - No changes will be made\n"))

        # Initialize repository
        from infrastructure.database.database_session_manager import DatabaseSessionManager

        session_manager = DatabaseSessionManager()
        repository = PostgreSQLFlashcardRepository(session_manager)

        # Clear existing flashcards if requested
        if clear_existing and not dry_run:
            self.stdout.write("\n🗑️  Clearing existing flashcards...")
            try:
                with repository.session_manager.cursor() as cur:
                    cur.execute("DELETE FROM flashcards")
                    deleted_count = cur.rowcount
                self.stdout.write(self.style.SUCCESS(f"✓ Deleted {deleted_count} flashcards"))
            except Exception as e:
                self.stdout.write(self.style.ERROR(f"❌ Error clearing flashcards: {e}"))
                return

        # Discover concept markdown files (exclude question files)
        self.stdout.write("\n📖 Discovering concept markdown files...")

        # Exclude question files and general docs
        exclude_patterns = [
            "*question*.md",
            "*Question*.md",
            "Concepts.md",
            "SERVICE_FEATURES.md",
            "Services.md",
        ]

        all_files = list(resources_dir.rglob("*.md"))
        markdown_files = []

        for f in all_files:
            skip = False
            for pattern in exclude_patterns:
                if f.match(pattern):
                    skip = True
                    break
            if not skip:
                markdown_files.append(f)

        if not markdown_files:
            self.stdout.write(self.style.WARNING(f"⚠️  No concept files found in {resources_dir}"))
            return

        self.stdout.write(f"   Found {len(markdown_files)} concept files")

        # Parse flashcards from all files
        all_flashcards = []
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
                flashcard_data = self._parse_concept_file(md_file, domain)

                if flashcard_data:
                    all_flashcards.append(flashcard_data)
                    files_processed += 1
                    self.stdout.write(self.style.SUCCESS("   ✓ Flashcard created"))
                else:
                    self.stdout.write(self.style.WARNING("   ⚠️  No valid concept found"))

            except Exception as e:
                self.stdout.write(self.style.ERROR(f"   ❌ Error parsing file: {e}"))
                continue

        self.stdout.write("\n📊 Parsing Summary:")
        self.stdout.write(f"   Files processed: {files_processed}")
        self.stdout.write(f"   Files skipped: {files_skipped}")
        self.stdout.write(f"   Total flashcards parsed: {len(all_flashcards)}")

        if dry_run:
            self._display_statistics(all_flashcards, dry_run=True)
            self.stdout.write(self.style.WARNING("\n⚠️  DRY RUN - Flashcards were not saved to database"))
            self.stdout.write("   Run without --dry-run to persist flashcards")
            return

        # Save flashcards to database
        if all_flashcards:
            self.stdout.write("\n💾 Saving flashcards to database...")
            saved_count = 0
            error_count = 0

            for flashcard_data in all_flashcards:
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
                    if error_count <= 5:  # Show first 5 errors
                        self.stdout.write(
                            self.style.ERROR(f"   ❌ Error saving flashcard {flashcard_data['card_id']}: {e}")
                        )

            self.stdout.write(self.style.SUCCESS(f"\n✓ Saved {saved_count} flashcards"))
            if error_count > 0:
                self.stdout.write(self.style.WARNING(f"⚠️  {error_count} flashcards failed to save"))

            # Display final statistics
            self._display_statistics(all_flashcards, dry_run=False, repository=repository)

            self.stdout.write(self.style.SUCCESS(f"\n✅ Successfully seeded {saved_count} flashcards!"))
            self.stdout.write("\n💡 Next steps:")
            self.stdout.write("   • Study flashcards: Visit http://localhost:8000/flashcards/study/")
            self.stdout.write("   • View flashcards: Visit http://localhost:8000/flashcards/")
            self.stdout.write("   • Review progress: Check spaced repetition intervals")

        else:
            self.stdout.write(self.style.WARNING("\n⚠️  No flashcards found to seed"))

        self.stdout.write("\n" + "=" * 70 + "\n")

    def _parse_concept_file(self, file_path: Path, domain: str) -> dict | None:
        """
        Parse a concept markdown file and extract flashcard data.

        Looks for YAML frontmatter with structured fields:
        - t_summary: Main concept explanation (front of card)
        - t_best_practice: Best practices (back of card)
        - t_insight: Key insights (back of card)
        - t_pitfall: Common pitfalls (back of card)
        """
        try:
            with open(file_path, encoding="utf-8") as f:
                content = f.read()

            # Extract YAML frontmatter
            frontmatter_match = re.search(r"^---\s*\n(.*?)\n---\s*\n", content, re.DOTALL)
            if not frontmatter_match:
                return None

            frontmatter = frontmatter_match.group(1)

            # Extract concept title from filename or frontmatter
            title = file_path.stem.replace("-", " ").replace("_", " ").title()

            # Try to extract title from frontmatter
            title_match = re.search(r'^title:\s*["\']?\[\[(.*?)\]\]["\']?', frontmatter, re.MULTILINE)
            if title_match:
                title = title_match.group(1)

            # Extract summary (front of card)
            summary_match = re.search(r't_summary:\s*["\']?(.*?)["\']?(?=\n\w+:|$)', frontmatter, re.DOTALL)
            if not summary_match:
                # Fallback to inline summary
                summary_match = re.search(r"summary::\s*(.*?)(?=\n\n|---)", content, re.DOTALL)

            if not summary_match:
                return None

            front = summary_match.group(1).strip()
            # Clean up the front text
            front = re.sub(r";;", ":", front)
            front = re.sub(r"\s+", " ", front)
            front = f"**{title}**\n\n{front}"

            # Extract back of card components
            back_parts = []

            # Best practices
            best_practice_match = re.search(
                r"t_best_practice:\s*\n\s*-\s*(.*?)(?=\nt_\w+:|---|\Z)", frontmatter, re.DOTALL
            )
            if best_practice_match:
                practices = best_practice_match.group(1)
                practices = re.sub(r"\n\s*-\s*", "\n• ", practices)
                back_parts.append(f"**Best Practices:**\n• {practices}")

            # Key insights
            insight_match = re.search(r"t_insight:\s*\n\s*-\s*(.*?)(?=\nt_\w+:|---|\Z)", frontmatter, re.DOTALL)
            if insight_match:
                insights = insight_match.group(1)
                insights = re.sub(r"\n\s*-\s*", "\n• ", insights)
                back_parts.append(f"**Key Insights:**\n• {insights}")

            # Common pitfalls
            pitfall_match = re.search(r"t_pitfall:\s*\n\s*-\s*(.*?)(?=\nt_\w+:|---|\Z)", frontmatter, re.DOTALL)
            if pitfall_match:
                pitfalls = pitfall_match.group(1)
                pitfalls = re.sub(r"\n\s*-\s*", "\n• ", pitfalls)
                back_parts.append(f"**Common Pitfalls:**\n• {pitfalls}")

            # Elements/Tools
            element_match = re.search(r"t_element:\s*\n\s*-\s*(.*?)(?=\nt_\w+:|---|\Z)", frontmatter, re.DOTALL)
            if element_match:
                elements = element_match.group(1)
                elements = re.sub(r"\[\[(.*?)\]\]", r"\1", elements)  # Remove wiki links
                elements = re.sub(r"\n\s*-\s*", "\n• ", elements)
                back_parts.append(f"**AWS Services/Tools:**\n• {elements}")

            if not back_parts:
                return None

            back = "\n\n".join(back_parts)

            # Extract topics
            tags_match = re.search(r'tags:\s*\n((?:\s*-\s*["\']?.*?["\']?\n)+)', frontmatter)
            topics = []
            if tags_match:
                tags_text = tags_match.group(1)
                topics = re.findall(r'-\s*["\']?#?([a-zA-Z0-9_-]+)["\']?', tags_text)

            # Generate unique card ID from filepath
            relative_path = str(file_path.relative_to(file_path.parents[3]))
            card_id = re.sub(r"[^a-zA-Z0-9]+", "_", relative_path).strip("_").lower()
            card_id = f"fc_{card_id}"

            return {
                "card_id": card_id,
                "front": front[:1000],  # Limit length
                "back": back[:2000],  # Limit length
                "domain": domain,
                "topics": topics[:5],  # Limit to 5 topics
            }

        except Exception as e:
            raise Exception(f"Error parsing {file_path.name}: {str(e)}")

    def _extract_domain_from_path(self, file_path: Path, resources_dir: Path) -> str:
        """
        Extract domain from file path.

        Examples:
            1.Development/Apps/... -> Development
            2.Security/Auth/... -> Security
            3.Deployment/CICD/... -> Deployment
        """
        relative_path = str(file_path.relative_to(resources_dir))

        # Look for numbered domain directories
        match = re.search(r"(\d+)\.([^/]+)", relative_path)
        if match:
            return match.group(2)

        # Fallback: check for keywords
        path_lower = relative_path.lower()
        if "development" in path_lower:
            return "Development"
        elif "security" in path_lower:
            return "Security"
        elif "deployment" in path_lower:
            return "Deployment"
        elif "troubleshooting" in path_lower or "optimization" in path_lower:
            return "Troubleshooting and Optimization"

        return "General"

    def _display_statistics(self, flashcards_data: list, dry_run: bool = False, repository=None):
        """Display flashcard statistics by domain"""
        from collections import Counter

        self.stdout.write("\n📊 Flashcard Statistics:")
        self.stdout.write("-" * 50)

        # Count by domain
        domain_counts = Counter(fc["domain"] for fc in flashcards_data)

        for domain, count in sorted(domain_counts.items()):
            self.stdout.write(f"  {domain:30} {count:4} flashcards")

        self.stdout.write("-" * 50)
        self.stdout.write(f"  {'Total':30} {len(flashcards_data):4} flashcards")

        # If not dry run and repository available, verify database counts
        if not dry_run and repository:
            try:
                with repository.session_manager.cursor(commit=False, cursor_factory=None) as cur:
                    cur.execute("SELECT COUNT(*) FROM flashcards")
                    db_count = cur.fetchone()[0]
                    self.stdout.write(f"\n  Database total: {db_count} flashcards")
            except Exception:
                pass  # Ignore database count errors
