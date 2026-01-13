"""
Question Parser - Infrastructure Layer

Parses markdown files and extracts questions.
This is infrastructure because it deals with file I/O and external format parsing.
"""

import re
from pathlib import Path


class QuestionParser:
    """
    Parses markdown files to extract questions

    This is an infrastructure component because it:
    - Deals with file I/O
    - Parses external format (Markdown)
    - Converts external data to domain models
    """

    def __init__(self, resources_dir: Path | None = None):
        """
        Initialize parser

        Args:
            resources_dir: Directory containing markdown question files
        """
        self.resources_dir = resources_dir

    def parse_file(self, file_path: Path, domain: str) -> list[dict]:
        """
        Parse a markdown file and extract all questions

        Args:
            file_path: Path to markdown file
            domain: Domain name (development, security, etc.)

        Returns:
            List of question dictionaries
        """
        with open(file_path, encoding="utf-8") as f:
            content = f.read()

        # Split content by question numbers
        # Pattern: 1. Question text, 2. Question text, etc.
        question_blocks = re.split(r"\n(?=\d+\.\s+\w)", content)

        parsed_questions = []
        for block in question_blocks:
            if not block.strip():
                continue

            question = self._parse_question_block(block, domain)
            if question:
                parsed_questions.append(question)

        return parsed_questions

    def _parse_question_block(self, block: str, domain: str) -> dict | None:
        """
        Parse a single question block

        Args:
            block: Markdown text block
            domain: Domain name

        Returns:
            Question dictionary or None if parsing fails
        """
        try:
            # Extract question number and text
            question_match = re.search(r"(\d+)\.\s+(.*?)(?=\n[A-D]\.|\nAnswer)", block, re.DOTALL)
            if not question_match:
                return None

            question_num = question_match.group(1)
            question_text = question_match.group(2).strip()

            # Extract options A, B, C, D
            options = {}
            option_pattern = r"([A-D])\.\s+(.*?)(?=\n[A-D]\.|Answer|$)"
            for match in re.finditer(option_pattern, block, re.DOTALL):
                option_letter = match.group(1)
                option_text = match.group(2).strip()
                options[option_letter] = option_text

            # Extract correct answer
            correct_match = re.search(r"Correct Answer:\s*([A-D])", block)
            if not correct_match:
                return None
            correct_answer = correct_match.group(1)

            # Extract explanation
            explanation_match = re.search(rf"✔\s*{correct_answer}\s+is correct:\s*(.*?)(?=✖|$)", block, re.DOTALL)
            explanation = explanation_match.group(1).strip() if explanation_match else ""

            # Extract incorrect explanations
            incorrect_explanations = {}
            for letter in ["A", "B", "C", "D"]:
                if letter == correct_answer:
                    continue
                inc_match = re.search(rf"✖\s*{letter}:?\s*(.*?)(?=✖|$)", block, re.DOTALL)
                if inc_match:
                    incorrect_explanations[letter] = inc_match.group(1).strip()

            # Generate unique ID
            question_id = f"{domain}_{question_num}"

            return {
                "id": question_id,
                "domain": domain,
                "text": question_text,
                "options": options,
                "correct_answer": correct_answer,
                "explanation": explanation,
                "topics": [domain],  # Can be enhanced later
                "difficulty": "medium",
                "source_file": "",
            }

        except Exception as e:
            print(f"Error parsing question block: {e}")
            return None

    def parse_all_questions(self) -> list[dict]:
        """
        Parse all domain question files from resources directory

        Returns:
            List of all question dictionaries
        """
        if not self.resources_dir:
            raise ValueError("resources_dir not set")

        from config import DOMAINS

        all_questions = []

        for domain_key, domain_info in DOMAINS.items():
            file_path = self.resources_dir / domain_info["questions_file"]
            if file_path.exists():
                print(f"Parsing {domain_info['name']}...")
                questions = self.parse_file(file_path, domain_key)
                all_questions.extend(questions)
                print(f"  Found {len(questions)} questions")
            else:
                print(f"Warning: {file_path} not found")

        return all_questions


def main():
    """CLI entry point: Parse all question files"""
    from config import RESOURCES_DIR

    parser = QuestionParser(RESOURCES_DIR)
    questions = parser.parse_all_questions()
    print(f"\nTotal questions parsed: {len(questions)}")


if __name__ == "__main__":
    main()
