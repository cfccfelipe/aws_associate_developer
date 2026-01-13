"""Django management command to seed questions from markdown files

Seeds AWS exam questions from markdown files in resources/Exams/Developer-Associate/
into PostgreSQL database. Supports re-running (upsert behavior) and handles parsing errors gracefully.

Usage:
    python manage.py seed_questions
"""

import re
import sys
import time
from enum import Enum
from pathlib import Path

from django.core.management.base import BaseCommand
from django.db import transaction

# Import domain objects
sys.path.insert(0, str(Path(__file__).resolve().parents[6] / "src"))
from core.domains.question import Question
from infrastructure.adapters.repositories.postgres_question_repository import PostgreSQLQuestionRepository


class ParserState(Enum):
    """State machine states for markdown parsing"""

    SEEKING_QUESTION = 1
    IN_QUESTION = 2
    IN_OPTIONS = 3
    IN_ANSWER = 4
    COMPLETE = 5


class Command(BaseCommand):
    help = "Seed questions from markdown files into PostgreSQL database"

    # Pre-compiled regex patterns for performance
    QUESTION_START = re.compile(r"^\d+\.\s+(.+)$")
    OPTION_PATTERN = re.compile(r"^([A-D])\.\s+(.+)$")
    ANSWER_MARKER = re.compile(r"^Answer\s*$")
    CORRECT_ANSWER = re.compile(r"^Correct Answer:\s*([A-D])\s*$")
    CORRECT_EXPLANATION = re.compile(r"^✔\s+([A-D])\s+is correct:\s+(.+)$")
    INCORRECT_EXPLANATION = re.compile(r"^✖\s+([A-D]):\s+(.+)$")

    def __init__(self):
        super().__init__()
        self.repository = None
        self.stats = {"total_processed": 0, "successfully_parsed": 0, "skipped_errors": 0, "files_processed": 0}

    def add_arguments(self, parser):
        """No arguments needed - seeds all files by default"""
        pass

    def handle(self, *args, **options):
        """Main command handler"""
        start_time = time.time()

        self.stdout.write("\nStarting question seeding...\n")

        # Initialize repository
        try:
            self.repository = PostgreSQLQuestionRepository()
        except Exception as e:
            self.stderr.write(f"ERROR: Database connection failed: {e}")
            return sys.exit(2)

        # Define markdown files to process
        # Get repository root - go up from seed_questions.py to aws_exam root
        repo_root = Path(__file__).resolve().parent.parent.parent.parent.parent.parent
        base_path = repo_root / "resources" / "Exams" / "Developer-Associate"
        files_to_process = [
            ("Development question.md", "Development"),
            ("Security question.md", "Security"),
            ("Deployment question.md", "Deployment"),
            ("Optimization question.md", "Troubleshooting and Optimization"),
        ]

        all_questions = []

        # Process each markdown file
        for filename, domain in files_to_process:
            file_path = base_path / filename

            if not file_path.exists():
                self.stderr.write(f"ERROR: File not found: {file_path}")
                return sys.exit(3)

            self.stdout.write(f"\nProcessing: {filename}")

            try:
                questions = self.parse_markdown_file(file_path, domain)

                parsed_count = len(questions)
                file_total = self.stats["total_processed"]
                skipped = file_total - parsed_count if self.stats["files_processed"] > 0 else 0

                self.stdout.write(f"  ✓ Parsed {parsed_count} valid questions")
                if skipped > 0:
                    self.stdout.write(f"  ⚠ Skipped {skipped} questions due to errors")

                all_questions.extend(questions)
                self.stats["files_processed"] += 1

            except Exception as e:
                self.stderr.write(f"ERROR: Failed to process {filename}: {e}")
                return sys.exit(3)

        # Save all questions to database
        if all_questions:
            self.stdout.write(f"\nSaving {len(all_questions)} questions to database...")

            try:
                with transaction.atomic():
                    self.repository.save_many(all_questions)
                self.stdout.write("  ✓ Successfully saved all questions")

            except Exception as e:
                self.stderr.write(f"ERROR: Database transaction failed: {e}")
                return sys.exit(2)

        # Print summary
        elapsed_time = time.time() - start_time
        error_rate = (
            (self.stats["skipped_errors"] / self.stats["total_processed"] * 100)
            if self.stats["total_processed"] > 0
            else 0
        )

        self.stdout.write("\n" + "=" * 60)
        self.stdout.write("Summary:")
        self.stdout.write(f"  Total questions processed: {self.stats['total_processed']}")
        self.stdout.write(f"  Successfully saved: {len(all_questions)}")
        self.stdout.write(f"  Skipped (errors): {self.stats['skipped_errors']}")
        self.stdout.write(f"  Time elapsed: {elapsed_time:.1f} seconds")
        self.stdout.write("=" * 60)
        self.stdout.write("\n✓ Seeding complete!\n")

        # Determine exit code based on error rate
        if error_rate > 10:
            self.stderr.write(f"\nWARNING: Error rate {error_rate:.1f}% exceeds 10% threshold")
            return sys.exit(1)

        return sys.exit(0)

    def parse_markdown_file(self, file_path: Path, domain: str) -> list[Question]:
        """Parse markdown file and extract questions

        Args:
            file_path: Path to markdown file
            domain: Domain name for all questions in file

        Returns:
            List of Question domain objects
        """
        questions = []
        question_number = 1

        try:
            with open(file_path, encoding="utf-8") as f:
                lines = f.readlines()
        except (FileNotFoundError, PermissionError, UnicodeDecodeError) as e:
            raise Exception(f"File reading error: {e}")

        i = 0
        while i < len(lines):
            question_data, lines_consumed = self.parse_question_block(lines, i, file_path.name)

            if question_data:
                # Generate unique ID
                question_id = self.generate_question_id(domain, question_number)

                # Create Question domain object
                try:
                    question = Question(
                        id=question_id,
                        question_text=question_data["text"],
                        options=question_data["options"],
                        correct_answer=question_data["correct_answer"],
                        explanation=question_data["explanation"],
                        domain=domain,
                        difficulty='medium',  # Default difficulty
                        topic=None,  # No topic for seeded questions
                        tags=[],  # Empty tags for seeded questions
                        incorrect_explanations={},  # Could parse from explanation later
                        service=None  # Could infer from text later
                    )
                    # Add fields expected by repository but not in domain model
                    question.topics = []  # Repository expects this field
                    question.source_file = file_path.name  # Repository expects this field
                    
                    questions.append(question)
                    self.stats["successfully_parsed"] += 1
                    question_number += 1

                except Exception as e:
                    self.stderr.write(f"WARNING: {file_path.name}:{i + 1} - Failed to create question: {e}")
                    self.stats["skipped_errors"] += 1

            i += lines_consumed
            self.stats["total_processed"] += 1 if lines_consumed > 0 else 1

        return questions

    def parse_question_block(self, lines: list[str], start_index: int, filename: str) -> tuple[dict | None, int]:
        """Parse a single question block from markdown lines

        Args:
            lines: All lines from markdown file
            start_index: Index to start parsing from
            filename: Filename for error messages

        Returns:
            Tuple of (question_data dict or None, number of lines consumed)
        """
        state = ParserState.SEEKING_QUESTION
        question_text_lines = []
        options = {}
        correct_answer = None
        explanation_lines = []
        lines_consumed = 0
        current_index = start_index

        while current_index < len(lines) and state != ParserState.COMPLETE:
            line = lines[current_index].rstrip()
            lines_consumed += 1

            # SEEKING_QUESTION: Looking for question start
            if state == ParserState.SEEKING_QUESTION:
                match = self.QUESTION_START.match(line)
                if match:
                    question_text_lines.append(match.group(1))
                    state = ParserState.IN_QUESTION
                current_index += 1
                continue

            # IN_QUESTION: Reading question text
            elif state == ParserState.IN_QUESTION:
                # Check if we hit options
                option_match = self.OPTION_PATTERN.match(line)
                if option_match:
                    options[option_match.group(1)] = option_match.group(2)
                    state = ParserState.IN_OPTIONS
                    current_index += 1
                    continue

                # Check if empty line or next question
                if not line.strip() or self.QUESTION_START.match(line):
                    current_index += 1
                    continue

                # Continue reading question text
                question_text_lines.append(line.strip())
                current_index += 1
                continue

            # IN_OPTIONS: Reading options A-D
            elif state == ParserState.IN_OPTIONS:
                option_match = self.OPTION_PATTERN.match(line)
                if option_match:
                    options[option_match.group(1)] = option_match.group(2)
                    current_index += 1
                    continue

                # Check for answer marker
                if self.ANSWER_MARKER.match(line):
                    state = ParserState.IN_ANSWER
                    current_index += 1
                    continue

                # Empty line - continue
                if not line.strip():
                    current_index += 1
                    continue

                # If we hit next question, we're done (malformed but save what we have)
                if self.QUESTION_START.match(line):
                    state = ParserState.COMPLETE
                    continue

                current_index += 1
                continue

            # IN_ANSWER: Reading answer and explanation
            elif state == ParserState.IN_ANSWER:
                # Check for correct answer
                answer_match = self.CORRECT_ANSWER.match(line)
                if answer_match:
                    correct_answer = answer_match.group(1)
                    current_index += 1
                    continue

                # Check for explanation lines
                correct_expl_match = self.CORRECT_EXPLANATION.match(line)
                incorrect_expl_match = self.INCORRECT_EXPLANATION.match(line)

                if correct_expl_match:
                    explanation_lines.append(line)
                    current_index += 1
                    continue

                if incorrect_expl_match:
                    explanation_lines.append(line)
                    current_index += 1
                    continue

                # Check if next question starts
                if self.QUESTION_START.match(line):
                    state = ParserState.COMPLETE
                    continue

                # Empty line or other content
                if not line.strip():
                    current_index += 1
                    continue

                current_index += 1
                continue

        # Validate parsed data
        question_text = " ".join(question_text_lines).strip()

        if not question_text:
            return None, lines_consumed

        if len(options) != 4:
            self.stderr.write(
                f"WARNING: {filename}:{start_index + 1} - Missing options (found {len(options)}/4), skipping question"
            )
            self.stats["skipped_errors"] += 1
            return None, lines_consumed

        if not correct_answer or correct_answer not in ["A", "B", "C", "D"]:
            self.stderr.write(
                f'WARNING: {filename}:{start_index + 1} - Invalid answer "{correct_answer}", skipping question'
            )
            self.stats["skipped_errors"] += 1
            return None, lines_consumed

        # Construct explanation (allow empty)
        explanation = "\n".join(explanation_lines) if explanation_lines else ""

        return {
            "text": question_text,
            "options": options,
            "correct_answer": correct_answer,
            "explanation": explanation,
        }, lines_consumed

    def generate_question_id(self, domain: str, number: int) -> str:
        """Generate unique question ID

        Args:
            domain: Domain name
            number: Question number within domain

        Returns:
            Question ID in format {Domain}_{number}
        """
        # Extract first word of domain for ID
        domain_prefix = domain.split()[0]
        return f"{domain_prefix}_{number:03d}"
