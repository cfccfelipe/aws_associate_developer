"""
Unit Tests for Question Parser (Phase 8 - T068)

Constitutional Principle I: Test-Driven Development (TDD)
- Tests for infrastructure question parser that extracts AWS exam questions from markdown
- Validates question structure, options, answers, explanations
- Ensures proper domain extraction

Test Scenarios:
- T068: Parse markdown files with AWS exam questions using existing infrastructure parser
"""

import pytest

from src.infrastructure.parsers.question_parser import QuestionParser


class TestQuestionParser:
    """Unit tests for Question Parser from infrastructure layer"""

    @pytest.fixture
    def parser(self):
        """Create parser instance"""
        return QuestionParser()

    @pytest.fixture
    def sample_question_markdown(self):
        """Sample markdown with one question"""
        return """1. What is AWS Lambda?

A. A serverless compute service
B. A database service
C. A storage service
D. A networking service

Answer

Correct Answer: A

✔ A is correct: Lambda is a serverless compute service that runs code without provisioning servers.

✖ B: Lambda is not a database service, that would be RDS or DynamoDB.
✖ C: Lambda is not a storage service, that would be S3 or EBS.
✖ D: Lambda is not primarily a networking service.
"""

    @pytest.fixture
    def multiple_questions_markdown(self):
        """Sample markdown with multiple questions"""
        return """1. What is Amazon S3?

A. Object storage
B. Block storage
C. File storage
D. Database

Correct Answer: A

✔ A is correct: S3 is an object storage service.

2. What is Amazon EC2?

A. Database service
B. Storage service
C. Compute service
D. Networking service

Correct Answer: C

✔ C is correct: EC2 provides resizable compute capacity in the cloud.
"""

    def test_parse_single_question_from_file(self, parser, tmp_path, sample_question_markdown):
        """
        Parser should extract question from file

        Given: File with one markdown question
        When: Call parse_file()
        Then: Returns list with one question dict
        """
        # Create test file
        test_file = tmp_path / "test_questions.md"
        test_file.write_text(sample_question_markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "compute")

        assert len(questions) == 1
        question = questions[0]
        assert question["id"] == "compute_1"
        assert "AWS Lambda" in question["text"]
        assert question["domain"] == "compute"

    def test_parse_extracts_all_four_options(self, parser, tmp_path, sample_question_markdown):
        """
        Parser should extract all four options (A-D)

        Given: Question with options A, B, C, D
        When: Parse file
        Then: Returns dict with all 4 options
        """
        test_file = tmp_path / "test.md"
        test_file.write_text(sample_question_markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "compute")

        assert len(questions) == 1
        options = questions[0]["options"]
        assert len(options) == 4
        assert "A" in options
        assert "B" in options
        assert "C" in options
        assert "D" in options
        assert "serverless compute service" in options["A"]

    def test_parse_identifies_correct_answer(self, parser, tmp_path, sample_question_markdown):
        """
        Parser should extract correct answer letter

        Given: Question with "Correct Answer: A"
        When: Parse file
        Then: correct_answer field is "A"
        """
        test_file = tmp_path / "test.md"
        test_file.write_text(sample_question_markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "compute")

        assert questions[0]["correct_answer"] == "A"

    def test_parse_extracts_explanation(self, parser, tmp_path, sample_question_markdown):
        """
        Parser should extract explanation for correct answer

        Given: Explanation marked with ✔
        When: Parse file
        Then: explanation field contains text
        """
        test_file = tmp_path / "test.md"
        test_file.write_text(sample_question_markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "compute")

        explanation = questions[0]["explanation"]
        assert "serverless compute service" in explanation
        assert "runs code" in explanation or "provisioning" in explanation.lower()

    def test_parse_multiple_questions_from_single_file(self, parser, tmp_path, multiple_questions_markdown):
        """
        Parser should handle multiple questions in one file

        Given: File with 2 questions
        When: Parse file
        Then: Returns 2 question dicts
        """
        test_file = tmp_path / "multi.md"
        test_file.write_text(multiple_questions_markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "core")

        assert len(questions) == 2
        assert questions[0]["id"] == "core_1"
        assert questions[1]["id"] == "core_2"
        assert "S3" in questions[0]["text"]
        assert "EC2" in questions[1]["text"]

    def test_parse_assigns_domain_to_questions(self, parser, tmp_path, sample_question_markdown):
        """
        Parser should assign specified domain to questions

        Given: parse_file() called with domain="security"
        When: Parse completes
        Then: All questions have domain="security"
        """
        test_file = tmp_path / "test.md"
        test_file.write_text(sample_question_markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "security")

        assert all(q["domain"] == "security" for q in questions)

    def test_parse_generates_unique_question_ids(self, parser, tmp_path, multiple_questions_markdown):
        """
        Parser should generate unique IDs for each question

        Given: Multiple questions in same file
        When: Parse file
        Then: Each question has unique ID (domain_number format)
        """
        test_file = tmp_path / "test.md"
        test_file.write_text(multiple_questions_markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "test_domain")

        ids = [q["id"] for q in questions]
        assert len(ids) == len(set(ids))  # All unique
        assert ids[0] == "test_domain_1"
        assert ids[1] == "test_domain_2"

    def test_parse_handles_multiline_question_text(self, parser, tmp_path):
        """
        Parser should handle question text spanning multiple lines

        Given: Question with text across 3 lines
        When: Parse file
        Then: Combines into single text field
        """
        markdown = """1. A company needs to process large video files
uploaded by users. The processing takes 30 minutes per video.
What is the best approach?

A. Use Lambda
B. Use EC2
C. Use ECS
D. Use Batch

Correct Answer: D

✔ D is correct: AWS Batch is ideal for long-running jobs.
"""
        test_file = tmp_path / "test.md"
        test_file.write_text(markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "compute")

        assert len(questions) == 1
        text = questions[0]["text"]
        assert "process large video files" in text
        assert "30 minutes" in text
        assert "best approach" in text

    def test_parse_sets_default_difficulty_medium(self, parser, tmp_path, sample_question_markdown):
        """
        Parser should set default difficulty to 'medium'

        Given: Question without explicit difficulty
        When: Parse file
        Then: difficulty field is "medium"
        """
        test_file = tmp_path / "test.md"
        test_file.write_text(sample_question_markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "compute")

        assert questions[0]["difficulty"] == "medium"

    def test_parse_includes_topics_field(self, parser, tmp_path, sample_question_markdown):
        """
        Parser should include topics field

        Given: Question parsed with domain
        When: Parse completes
        Then: topics field exists (currently defaults to [domain])
        """
        test_file = tmp_path / "test.md"
        test_file.write_text(sample_question_markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "compute")

        assert "topics" in questions[0]
        assert isinstance(questions[0]["topics"], list)
        assert len(questions[0]["topics"]) > 0

    def test_parse_handles_empty_file(self, parser, tmp_path):
        """
        Parser should handle empty file gracefully

        Given: Empty markdown file
        When: Parse file
        Then: Returns empty list
        """
        test_file = tmp_path / "empty.md"
        test_file.write_text("", encoding="utf-8")

        questions = parser.parse_file(test_file, "compute")

        assert questions == []

    def test_parse_skips_malformed_questions(self, parser, tmp_path):
        """
        Parser should skip questions without required fields

        Given: Markdown with incomplete question (no options or answer)
        When: Parse file
        Then: Returns empty list or skips invalid question
        """
        markdown = """1. This question has no options or answer

Some random text here.
"""
        test_file = tmp_path / "malformed.md"
        test_file.write_text(markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "compute")

        # Should either return empty or None for invalid question
        assert len(questions) == 0 or questions[0] is None

    def test_parse_question_with_all_incorrect_explanations(self, parser, tmp_path):
        """
        Parser should handle explanations for all options

        Given: Question with ✔ correct and multiple ✖ incorrect explanations
        When: Parse file
        Then: Extracts explanation successfully
        """
        markdown = """1. What is CloudFront?

A. CDN service
B. Database
C. Compute
D. Storage

Correct Answer: A

✔ A is correct: CloudFront is Amazon's Content Delivery Network.

✖ B: CloudFront is not a database service.
✖ C: CloudFront is not a compute service.
✖ D: CloudFront is not a primary storage service.
"""
        test_file = tmp_path / "test.md"
        test_file.write_text(markdown, encoding="utf-8")

        questions = parser.parse_file(test_file, "networking")

        assert len(questions) == 1
        assert "Content Delivery Network" in questions[0]["explanation"]
