"""
End-to-End Integration Tests for Topic Analysis (User Story 4)

Constitutional Principle I: Test-Driven Development (TDD)
- E2E tests verify complete topic analysis workflows
- Tests integration of StatsService + QuestionAttempt tracking
- Validates minimum attempt thresholds and topic progression

Test Scenarios:
- T057: Verify minimum attempts threshold for topics
- T058: Verify topic moves from weak to mastered as accuracy improves
"""

import pytest

from core.domains.question import Question
from core.domains.question_attempt import QuestionAttempt


@pytest.mark.integration
class TestTopicAnalysis:
    """E2E tests for User Story 4: Weak/Mastered Topic Identification"""

    @pytest.fixture
    def question_repository(self, db_connection):
        """Get real PostgreSQL question repository"""
        from infrastructure.dependencies import get_question_repository

        return get_question_repository()

    @pytest.fixture
    def attempt_repository(self, db_connection):
        """Get real PostgreSQL attempt repository"""
        from infrastructure.dependencies import get_attempt_repository

        return get_attempt_repository()

    @pytest.fixture
    def stats_service(self, db_connection):
        """Get real stats service with all dependencies"""
        from infrastructure.dependencies import get_stats_service

        return get_stats_service()

    def _create_test_questions(self, repository) -> list[Question]:
        """Helper to create and persist test questions"""
        questions = [
            Question(
                id="q_topic_iam_001",
                domain="Security",
                question_text="What is IAM?",
                options={"A": "Identity and Access Management", "B": "Network", "C": "Storage", "D": "Compute"},
                correct_answer="A",
                explanation="IAM manages identity and access",
                difficulty="easy",
                topic="IAM",
            ),
            Question(
                id="q_topic_iam_002",
                domain="Security",
                question_text="What are IAM policies?",
                options={"A": "JSON documents", "B": "Networks", "C": "Servers", "D": "Databases"},
                correct_answer="A",
                explanation="IAM policies are JSON documents",
                difficulty="medium",
                topic="IAM",
            ),
            Question(
                id="q_topic_sqs_001",
                domain="Integration",
                question_text="What is SQS?",
                options={"A": "Queue service", "B": "Database", "C": "Storage", "D": "Compute"},
                correct_answer="A",
                explanation="SQS is a message queue service",
                difficulty="easy",
                topic="SQS",
            ),
            Question(
                id="q_topic_ec2_001",
                domain="Compute",
                question_text="What is EC2?",
                options={"A": "Virtual servers", "B": "Database", "C": "Storage", "D": "Queue"},
                correct_answer="A",
                explanation="EC2 provides virtual servers",
                difficulty="easy",
                topic="EC2",
            ),
        ]

        for q in questions:
            repository.add(q)

        return questions

    def _create_attempts(self, repository, user_id: int, question_ids: list[str], correct_answers: list[bool]):
        """Helper to create and persist question attempts"""
        for i, (q_id, is_correct) in enumerate(zip(question_ids, correct_answers)):
            attempt = QuestionAttempt(
                attempt_id=f"attempt_topic_{user_id}_{i}",
                question_id=q_id,
                user_id=user_id,
                answer_given="A" if is_correct else "B",
                is_correct=is_correct,
                domain="Security" if "iam" in q_id else ("Integration" if "sqs" in q_id else "Compute"),
                topic="IAM" if "iam" in q_id else ("SQS" if "sqs" in q_id else "EC2"),
                time_spent_seconds=10.0,
                timestamp="2026-01-12T10:00:00",
            )
            repository.add(attempt)

    def test_minimum_attempts_threshold_for_topics(self, stats_service, question_repository, attempt_repository):
        """
        T057: Verify minimum attempts threshold for topics

        Workflow:
        1. Create topics with different attempt counts
        2. Topic A: 4 attempts (below 5 minimum for weak)
        3. Topic B: 5 attempts (meets 5 minimum for weak)
        4. Topic C: 9 attempts (below 10 minimum for mastery)
        5. Topic D: 10 attempts (meets 10 minimum for mastery)
        6. Verify weak topics requires 5+ attempts
        7. Verify mastered topics requires 10+ attempts
        """
        # Setup: Create test questions
        questions = self._create_test_questions(question_repository)
        user_id = 100

        # Topic IAM: 4 attempts, 1 correct (25% - would be weak but insufficient attempts)
        self._create_attempts(
            attempt_repository,
            user_id,
            ["q_topic_iam_001"] * 4,
            [True, False, False, False],  # 25% accuracy
        )

        # Topic SQS: 5 attempts, 2 correct (40% - weak, meets minimum)
        self._create_attempts(
            attempt_repository,
            user_id,
            ["q_topic_sqs_001"] * 5,
            [True, True, False, False, False],  # 40% accuracy
        )

        # Get weak topics (requires 5+ attempts)
        weak_topics = stats_service.get_weak_topics(user_id=user_id)

        # Verify: Only SQS appears (IAM excluded due to insufficient attempts)
        assert len(weak_topics) == 1
        assert weak_topics[0]["name"] == "SQS"
        assert weak_topics[0]["attempts"] == 5
        assert weak_topics[0]["accuracy"] == 0.4

        # Now test mastery threshold
        # Create more attempts for IAM to test mastery (9 attempts, 8 correct = 89% but below 10 minimum)
        self._create_attempts(
            attempt_repository,
            user_id + 1,
            ["q_topic_iam_001"] * 9,
            [True] * 8 + [False],  # 89% accuracy
        )

        # Create EC2 with 10 attempts, 9 correct (90% - mastered, meets minimum)
        self._create_attempts(
            attempt_repository,
            user_id + 1,
            ["q_topic_ec2_001"] * 10,
            [True] * 9 + [False],  # 90% accuracy
        )

        # Get mastered topics (requires 10+ attempts)
        mastered_topics = stats_service.get_mastered_topics(user_id=user_id + 1)

        # Verify: Only EC2 appears (IAM excluded due to insufficient attempts)
        assert len(mastered_topics) == 1
        assert mastered_topics[0]["name"] == "EC2"
        assert mastered_topics[0]["attempts"] == 10
        assert mastered_topics[0]["accuracy"] == 0.9

    def test_topic_progression_from_weak_to_mastered(self, stats_service, question_repository, attempt_repository):
        """
        T058: Verify topic moves from weak to mastered as accuracy improves

        Workflow:
        1. Answer questions achieving 90% in IAM (9/10 correct)
        2. Answer questions achieving 50% in SQS (5/10 correct)
        3. Answer questions achieving 70% in EC2 (7/10 correct)
        4. Verify IAM is mastered (≥85%, ≥10 attempts)
        5. Verify SQS is weak (<70%, ≥5 attempts)
        6. Verify EC2 is neither (70% is threshold boundary)
        7. Improve SQS to 85% (17/20 correct total)
        8. Verify SQS moves from weak to mastered
        """
        # Setup: Create test questions
        questions = self._create_test_questions(question_repository)
        user_id = 200

        # Step 1-3: Create initial attempts
        # IAM: 90% accuracy (9/10 correct) - MASTERED
        self._create_attempts(
            attempt_repository,
            user_id,
            ["q_topic_iam_001", "q_topic_iam_002"] * 5,
            [True] * 9 + [False],  # 90% accuracy
        )

        # SQS: 50% accuracy (5/10 correct) - WEAK
        self._create_attempts(
            attempt_repository,
            user_id,
            ["q_topic_sqs_001"] * 10,
            [True] * 5 + [False] * 5,  # 50% accuracy
        )

        # EC2: 70% accuracy (7/10 correct) - NEITHER (at boundary)
        self._create_attempts(
            attempt_repository,
            user_id,
            ["q_topic_ec2_001"] * 10,
            [True] * 7 + [False] * 3,  # 70% accuracy
        )

        # Step 4: Verify IAM is mastered
        mastered_topics = stats_service.get_mastered_topics(user_id=user_id)
        assert len(mastered_topics) == 1
        assert mastered_topics[0]["name"] == "IAM"
        assert mastered_topics[0]["accuracy"] == 0.9
        assert mastered_topics[0]["attempts"] == 10

        # Step 5: Verify SQS is weak
        weak_topics = stats_service.get_weak_topics(user_id=user_id)
        assert len(weak_topics) == 1
        assert weak_topics[0]["name"] == "SQS"
        assert weak_topics[0]["accuracy"] == 0.5
        assert weak_topics[0]["attempts"] == 10

        # Step 6: Verify EC2 is neither (70% equals threshold, so excluded from weak)
        # Weak topics require < 70%, EC2 has exactly 70%
        assert not any(t["name"] == "EC2" for t in weak_topics)
        # EC2 also not mastered (requires >= 85%)
        assert not any(t["name"] == "EC2" for t in mastered_topics)

        # Step 7: Improve SQS to 85% (add 10 more attempts, all correct)
        # Total: 20 attempts, 17 correct = 85%
        self._create_attempts(
            attempt_repository,
            user_id,
            ["q_topic_sqs_001"] * 10,
            [True] * 10,  # All correct
        )

        # Step 8: Verify SQS moved from weak to mastered
        weak_topics_after = stats_service.get_weak_topics(user_id=user_id)
        mastered_topics_after = stats_service.get_mastered_topics(user_id=user_id)

        # SQS no longer in weak topics
        assert not any(t["name"] == "SQS" for t in weak_topics_after)

        # SQS now in mastered topics
        sqs_mastered = [t for t in mastered_topics_after if t["name"] == "SQS"]
        assert len(sqs_mastered) == 1
        assert sqs_mastered[0]["accuracy"] == 0.85  # 17/20
        assert sqs_mastered[0]["attempts"] == 20

        # IAM still mastered
        assert any(t["name"] == "IAM" for t in mastered_topics_after)

        # Total: 2 mastered topics (IAM and SQS)
        assert len(mastered_topics_after) == 2
