"""Parser for extracting questions from markdown files"""

import json
import re
from dataclasses import asdict, dataclass
from pathlib import Path
from typing import Dict, List, Optional


@dataclass
class Question:
    """Represents a single exam question"""

    id: str
    domain: str
    question_text: str
    options: Dict[str, str]  # A: text, B: text, etc.
    correct_answer: str
    explanation: str
    incorrect_explanations: Dict[str, str]  # A: why wrong, B: why wrong, etc.
    difficulty: str = "medium"  # easy, medium, hard

    def to_dict(self):
        return asdict(self)


class QuestionParser:
    """Parses markdown files to extract questions"""

    def __init__(self):
        self.questions: List[Question] = []

    def parse_file(self, file_path: Path, domain: str) -> List[Question]:
        """Parse a markdown file and extract all questions"""
        with open(file_path, "r", encoding="utf-8") as f:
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

    def _parse_question_block(self, block: str, domain: str) -> Optional[Question]:
        """Parse a single question block"""
        try:
            # Extract question number and text
            question_match = re.search(
                r"(\d+)\.\s+(.*?)(?=\n[A-D]\.|\nAnswer)", block, re.DOTALL
            )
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
            explanation_match = re.search(
                rf"✔\s*{correct_answer}\s+is correct:\s*(.*?)(?=✖|$)", block, re.DOTALL
            )
            explanation = (
                explanation_match.group(1).strip() if explanation_match else ""
            )

            # Extract incorrect explanations
            incorrect_explanations = {}
            for letter in ["A", "B", "C", "D"]:
                if letter == correct_answer:
                    continue
                inc_match = re.search(
                    rf"✖\s*{letter}:?\s*(.*?)(?=✖|$)", block, re.DOTALL
                )
                if inc_match:
                    incorrect_explanations[letter] = inc_match.group(1).strip()

            # Generate unique ID
            question_id = f"{domain}_{question_num}"

            return Question(
                id=question_id,
                domain=domain,
                question_text=question_text,
                options=options,
                correct_answer=correct_answer,
                explanation=explanation,
                incorrect_explanations=incorrect_explanations,
            )

        except Exception as e:
            print(f"Error parsing question block: {e}")
            return None

    def parse_all_domains(self, resources_dir: Path) -> Dict[str, List[Question]]:
        """Parse all domain question files"""
        from config import DOMAINS

        all_questions = {}

        for domain_key, domain_info in DOMAINS.items():
            file_path = resources_dir / domain_info["questions_file"]
            if file_path.exists():
                print(f"Parsing {domain_info['name']}...")
                questions = self.parse_file(file_path, domain_key)
                all_questions[domain_key] = questions
                print(f"  Found {len(questions)} questions")
            else:
                print(f"Warning: {file_path} not found")
                all_questions[domain_key] = []

        return all_questions

    def save_questions_db(
        self, questions_by_domain: Dict[str, List[Question]], output_path: Path
    ):
        """Save parsed questions to JSON database"""
        db = {"version": "1.0", "domains": {}}

        for domain, questions in questions_by_domain.items():
            db["domains"][domain] = [q.to_dict() for q in questions]

        with open(output_path, "w", encoding="utf-8") as f:
            json.dump(db, f, indent=2, ensure_ascii=False)

        print(f"\nQuestions database saved to {output_path}")
        total = sum(len(questions) for questions in questions_by_domain.values())
        print(f"Total questions: {total}")


def main():
    """Parse all question files and create database"""
    from config import QUESTIONS_DB, RESOURCES_DIR

    parser = QuestionParser()
    questions_by_domain = parser.parse_all_domains(RESOURCES_DIR)
    parser.save_questions_db(questions_by_domain, QUESTIONS_DB)


if __name__ == "__main__":
    main()
