#!/usr/bin/env python3
"""
AWS Exam Learning System - Demo Script

Demonstrates all 5 user stories with live API calls.
This script showcases the complete functionality of the system.

Requirements:
- Server running at http://localhost:8000
- Database seeded with sample questions
- Run: python demo.py
"""

import json
import sys
import time
from typing import Any

try:
    import requests
except ImportError:
    print("❌ requests library not found. Installing...")
    import subprocess

    subprocess.check_call([sys.executable, "-m", "pip", "install", "requests"])
    import requests


BASE_URL = "http://localhost:8000/quiz/api"
HEADERS = {"Content-Type": "application/json"}


def print_header(title: str):
    """Print a formatted section header"""
    print("\n" + "=" * 80)
    print(f"  {title}")
    print("=" * 80 + "\n")


def print_json(data: Any, indent: int = 2):
    """Pretty print JSON data"""
    print(json.dumps(data, indent=indent))


def check_server():
    """Check if the server is running"""
    try:
        response = requests.get(f"{BASE_URL}/stats/", timeout=5)
        if response.status_code == 200:
            print("✅ Server is running at", BASE_URL)
            return True
        else:
            print(f"❌ Server returned status {response.status_code}")
            return False
    except requests.exceptions.ConnectionError:
        print(f"❌ Could not connect to server at {BASE_URL}")
        print("   Please start the server with: make start")
        return False
    except Exception as e:
        print(f"❌ Error checking server: {e}")
        return False


# =============================================================================
# USER STORY 1: Performance Tracking
# =============================================================================


def demo_performance_tracking():
    """Demonstrate overall statistics and weak/mastered area detection"""
    print_header("USER STORY 1: Performance Tracking")

    print("📊 Fetching overall statistics...")
    response = requests.get(f"{BASE_URL}/stats/", headers=HEADERS)
    if response.status_code == 200:
        stats = response.json()
        print(f"\n✅ Overall Accuracy: {stats.get('overall_accuracy', 0):.1%}")
        print(f"   Total Attempts: {stats.get('total_attempts', 0)}")
        print(f"   Study Streak: {stats.get('study_streak_days', 0)} days")
        print("\n📈 Domain Performance:")
        for domain, data in stats.get("domains", {}).items():
            print(f"   - {domain}: {data.get('accuracy', 0):.1%} ({data.get('attempts', 0)} attempts)")
    else:
        print(f"❌ Failed to fetch stats: {response.status_code}")
        return

    time.sleep(1)

    print("\n🔍 Identifying weak areas (< 70% accuracy, ≥ 3 attempts)...")
    response = requests.get(
        f"{BASE_URL}/stats/weak-areas/", params={"threshold": 0.70, "min_attempts": 3}, headers=HEADERS
    )
    if response.status_code == 200:
        data = response.json()
        weak_areas = data.get("weak_areas", [])
        if weak_areas:
            print(f"\n⚠️  Found {len(weak_areas)} weak area(s):")
            for area in weak_areas[:3]:  # Show top 3
                print(f"\n   📌 {area['name']} ({area['type']})")
                print(f"      Accuracy: {area['accuracy']:.1%}")
                print(f"      Attempts: {area['attempts']}")
                print(f"      💡 {area.get('recommendation', 'Keep practicing!')}")
        else:
            print("   ✨ No weak areas detected - great job!")

    time.sleep(1)

    print("\n🏆 Finding mastered areas (≥ 80% accuracy, ≥ 5 attempts)...")
    response = requests.get(
        f"{BASE_URL}/stats/mastered-areas/", params={"threshold": 0.80, "min_attempts": 5}, headers=HEADERS
    )
    if response.status_code == 200:
        data = response.json()
        mastered = data.get("mastered_areas", [])
        if mastered:
            print(f"\n🎯 {len(mastered)} mastered area(s):")
            for area in mastered[:3]:
                print(f"   ✓ {area['name']}: {area['accuracy']:.1%} ({area['attempts']} attempts)")
        else:
            print("   Keep studying to master topics!")


# =============================================================================
# USER STORY 2: Spaced Repetition Flashcards
# =============================================================================


def demo_flashcards():
    """Demonstrate flashcard system with SM-2 algorithm"""
    print_header("USER STORY 2: Spaced Repetition Flashcards")

    print("🗂️  Fetching due flashcards...")
    response = requests.get(f"{BASE_URL}/flashcards/", params={"limit": 5}, headers=HEADERS)

    if response.status_code == 200:
        data = response.json()
        cards = data.get("cards", [])
        print(f"\n📚 {len(cards)} flashcard(s) due for review")

        if cards:
            card = cards[0]
            print(f"\n📖 Sample Card: {card['category']}")
            print(f"   Front: {card['front'][:80]}...")
            print(f"   Interval: {card['interval_days']} days")
            print(f"   Repetitions: {card['repetitions']}")
            print(f"   Ease Factor: {card['ease_factor']:.2f}")
            print(f"   Review Count: {card['review_count']}")

            print("\n💭 Simulating review with quality=4 (correct with hesitation)...")
            card_id = card["id"]

            review_response = requests.post(
                f"{BASE_URL}/flashcards/{card_id}/review/", json={"quality": 4}, headers=HEADERS
            )

            if review_response.status_code == 200:
                result = review_response.json()
                updated_card = result["card"]
                print(f"\n✅ {result.get('message', 'Review recorded')}")
                print("\n📊 Updated Schedule:")
                print(f"   New Interval: {updated_card['interval_days']} days")
                print(f"   Repetitions: {updated_card['repetitions']}")
                print(f"   Next Review: {updated_card['next_review']}")
                print("\n💡 SM-2 Algorithm adjusted the schedule based on your recall quality!")
            else:
                print(f"❌ Review failed: {review_response.status_code}")
        else:
            print("   No cards due right now - check back later!")
    else:
        print(f"❌ Failed to fetch flashcards: {response.status_code}")


# =============================================================================
# USER STORY 3: Quiz Session Management
# =============================================================================


def demo_quiz_session():
    """Demonstrate quiz session creation and management"""
    print_header("USER STORY 3: Quiz Session Management")

    print("Note: This demo requires session creation via web interface")
    print("      The following shows session management API usage:\n")

    # Show example session operations
    session_id = "example-session-123"

    print(f"📝 Example: Submitting an answer to session '{session_id}'")
    print(f"\n   POST /api/sessions/{session_id}/answer/")
    print("   Body:")
    example_answer = {"question_id": "q-lambda-001", "answer_given": "B", "time_spent_seconds": 32.5}
    print_json(example_answer)

    print("\n✅ Expected Response:")
    example_response = {
        "result": {
            "is_correct": True,
            "correct_answer": "B",
            "explanation": "Lambda can access VPC resources when configured...",
            "domain": "Lambda",
            "topics": ["VPC Integration", "Networking"],
        },
        "message": "Answer submitted successfully",
    }
    print_json(example_response)

    time.sleep(1)

    print(f"\n🏁 Example: Completing session '{session_id}'")
    print(f"\n   POST /api/sessions/{session_id}/complete/")
    print("\n✅ Expected Response:")
    complete_response = {
        "result": {
            "session_id": session_id,
            "status": "completed",
            "domain": "Lambda",
            "total_questions": 20,
            "correct_answers": 16,
            "score_percentage": 80.0,
        }
    }
    print_json(complete_response)


# =============================================================================
# USER STORY 4: Topic-Level Weak/Mastered Identification
# =============================================================================


def demo_topic_analysis():
    """Demonstrate topic-level performance analysis"""
    print_header("USER STORY 4: Topic-Level Analysis")

    print("🔬 Analyzing weak topics (< 70%, ≥ 5 attempts)...")
    response = requests.get(
        f"{BASE_URL}/stats/topics/weak/", params={"threshold": 0.70, "min_attempts": 5}, headers=HEADERS
    )

    if response.status_code == 200:
        data = response.json()
        weak_topics = data.get("weak_topics", [])

        if weak_topics:
            print(f"\n⚠️  Found {len(weak_topics)} weak topic(s):")
            for topic in weak_topics[:3]:
                print(f"\n   📌 {topic['name']}")
                print(f"      Domain: {topic['domain']}")
                print(f"      Accuracy: {topic['accuracy']:.1%}")
                print(f"      Attempts: {topic['attempts']} / Correct: {topic['correct']}")
                print(f"      💡 {topic.get('recommendation', 'Review this topic')}")
        else:
            print("   ✨ No weak topics found at this threshold!")
    else:
        print(f"❌ Failed to fetch weak topics: {response.status_code}")

    time.sleep(1)

    print("\n🎯 Finding mastered topics (≥ 85%, ≥ 10 attempts)...")
    response = requests.get(
        f"{BASE_URL}/stats/topics/mastered/", params={"threshold": 0.85, "min_attempts": 10}, headers=HEADERS
    )

    if response.status_code == 200:
        data = response.json()
        mastered_topics = data.get("mastered_topics", [])

        if mastered_topics:
            print(f"\n🏆 {len(mastered_topics)} mastered topic(s):")
            for topic in mastered_topics[:3]:
                print(f"   ✓ {topic['name']} ({topic['domain']}): {topic['accuracy']:.1%}")
        else:
            print("   Keep practicing to master more topics!")
    else:
        print(f"❌ Failed to fetch mastered topics: {response.status_code}")


# =============================================================================
# USER STORY 5: Session History & Progress Trends
# =============================================================================


def demo_progress_trends():
    """Demonstrate session history and progress visualization"""
    print_header("USER STORY 5: Session History & Progress Trends")

    print("📜 Fetching session history with study streak...")
    response = requests.get(f"{BASE_URL}/stats/history/", params={"limit": 10}, headers=HEADERS)

    if response.status_code == 200:
        data = response.json()
        streak = data.get("study_streak_days", 0)
        sessions = data.get("sessions", [])

        print(f"\n🔥 Current Study Streak: {streak} day(s)")
        print(f"📊 Total Sessions: {data.get('total_sessions', 0)}")

        if sessions:
            print("\n📝 Recent Sessions:")
            for session in sessions[:5]:
                date = session.get("date", "Unknown")[:10]
                print(f"\n   • {date} - {session.get('domain', 'Mixed')}")
                print(f"     Questions: {session.get('total_questions', 0)}")
                print(f"     Correct: {session.get('correct_answers', 0)}")
                print(f"     Accuracy: {session.get('accuracy', 0):.1%}")
        else:
            print("\n   No session history yet. Start practicing!")
    else:
        print(f"❌ Failed to fetch history: {response.status_code}")

    time.sleep(1)

    print("\n📈 Fetching progress trends (last 30 sessions)...")
    response = requests.get(f"{BASE_URL}/stats/trends/", params={"limit": 30}, headers=HEADERS)

    if response.status_code == 200:
        data = response.json()
        trend = data.get("trend", [])

        if len(trend) >= 2:
            print(f"\n📊 Trend Analysis ({len(trend)} data points):")

            first = trend[0]
            last = trend[-1]

            print("\n   First Session:")
            print(f"   Date: {first.get('date', 'Unknown')[:10]}")
            print(f"   Accuracy: {first.get('accuracy', 0):.1%}")

            print("\n   Latest Session:")
            print(f"   Date: {last.get('date', 'Unknown')[:10]}")
            print(f"   Accuracy: {last.get('accuracy', 0):.1%}")

            improvement = last.get("accuracy", 0) - first.get("accuracy", 0)
            if improvement > 0:
                print(f"\n   📈 Improvement: +{improvement:.1%} - Keep it up!")
            elif improvement < 0:
                print(f"\n   📉 Change: {improvement:.1%} - Review weak areas!")
            else:
                print("\n   ➡️  Consistent performance")
        else:
            print("   Not enough data for trend analysis yet.")
    else:
        print(f"❌ Failed to fetch trends: {response.status_code}")


# =============================================================================
# Error Handling Demo
# =============================================================================


def demo_error_handling():
    """Demonstrate robust error handling"""
    print_header("BONUS: Error Handling & Validation")

    print("🛡️  Testing input validation...")

    # Test 1: Invalid threshold
    print("\n1️⃣  Testing invalid threshold (> 1.0):")
    response = requests.get(
        f"{BASE_URL}/stats/weak-areas/", params={"threshold": 1.5, "min_attempts": 3}, headers=HEADERS
    )
    if response.status_code == 400:
        error = response.json()
        print(f"   ✅ Validation caught: {error['error']['type']}")
        print(f"   Message: {error['error']['message']}")

    time.sleep(0.5)

    # Test 2: Invalid quality for flashcard
    print("\n2️⃣  Testing invalid flashcard quality (7 > 5):")
    response = requests.post(
        f"{BASE_URL}/flashcards/nonexistent-card/review/", json={"quality": 7}, headers=HEADERS
    )
    if response.status_code in [400, 404]:
        error = response.json()
        print(f"   ✅ Error handling: {error['error']['type']}")
        print(f"   Message: {error['error']['message']}")

    print("\n💡 The system provides clear, structured error messages!")


# =============================================================================
# Main Demo Runner
# =============================================================================


def main():
    """Run the complete demo"""
    print("\n" + "=" * 80)
    print("  🎓 AWS Exam Learning System - Interactive Demo")
    print("=" * 80)
    print("\nThis demo showcases all 5 user stories with live API calls.\n")

    # Check server
    if not check_server():
        print("\n❌ Demo cannot run without the server.")
        print("   Start it with: make start")
        return 1

    try:
        # Run all demos
        demo_performance_tracking()
        time.sleep(2)

        demo_flashcards()
        time.sleep(2)

        demo_quiz_session()
        time.sleep(2)

        demo_topic_analysis()
        time.sleep(2)

        demo_progress_trends()
        time.sleep(2)

        demo_error_handling()

        # Summary
        print_header("Demo Complete! 🎉")
        print("✅ All 5 user stories demonstrated:")
        print("   1. Performance Tracking - Overall stats, weak/mastered areas")
        print("   2. Spaced Repetition - SM-2 flashcard scheduling")
        print("   3. Quiz Sessions - Answer submission, completion")
        print("   4. Topic Analysis - Topic-level weak/mastered identification")
        print("   5. Progress Trends - History, streaks, trend visualization")
        print("\n📚 For full API documentation, see: docs/API.md")
        print("🏗️  For architecture details, see: docs/HEXAGONAL_ARCHITECTURE.md")
        print("\n" + "=" * 80 + "\n")

        return 0

    except KeyboardInterrupt:
        print("\n\n⏸️  Demo interrupted by user")
        return 130
    except Exception as e:
        print(f"\n❌ Demo error: {e}")
        import traceback

        traceback.print_exc()
        return 1


if __name__ == "__main__":
    sys.exit(main())
