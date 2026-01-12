#!/usr/bin/env python3
"""
AWS Developer Associate Exam Study Tool
Interactive CLI for practice questions and flashcards
"""

import sys
import time
from datetime import datetime
from pathlib import Path

# Add src to path for imports
sys.path.insert(0, str(Path(__file__).parent))

from rich import box
from rich.console import Console
from rich.markdown import Markdown
from rich.panel import Panel
from rich.prompt import Confirm, Prompt
from rich.table import Table

import config
from flashcards import FlashcardSystem
from quiz_engine import QuizEngine

console = Console()


class AWSExamCLI:
    """Main CLI application for AWS exam study"""

    def __init__(self):
        self.quiz_engine = QuizEngine(config.QUESTIONS_DB, config.USER_HISTORY)
        self.flashcard_system = FlashcardSystem(config.FLASHCARDS_DB)

    def show_welcome(self):
        """Display welcome message"""
        console.clear()
        welcome_text = """
# 🎓 AWS Developer Associate Exam Study Tool

Welcome to your interactive study companion!

**Available Modes:**
- 📝 Practice Quiz - Answer questions by domain or mixed
- 🎯 Mock Exam - Full 65-question timed simulation
- 🗂️  Flashcards - Spaced repetition for AWS services
- 📊 Statistics - Track your progress

Good luck with your exam preparation! 🚀
"""
        console.print(
            Panel(Markdown(welcome_text), border_style="blue", box=box.ROUNDED)
        )

    def main_menu(self):
        """Display main menu and get user choice"""
        console.print("\n[bold cyan]Main Menu[/bold cyan]")
        console.print("1. 📝 Practice Quiz")
        console.print("2. 🎯 Mock Exam (65 questions)")
        console.print("3. 🗂️  Flashcards")
        console.print("4. 📊 View Statistics")
        console.print("5. ❌ Exit")

        choice = Prompt.ask(
            "\nSelect an option", choices=["1", "2", "3", "4", "5"], default="1"
        )
        return choice

    def practice_quiz_menu(self):
        """Practice quiz setup"""
        console.print("\n[bold yellow]Practice Quiz Setup[/bold yellow]")
        console.print("1. Mixed - All domains")
        console.print("2. Development (32%)")
        console.print("3. Security (26%)")
        console.print("4. Deployment (24%)")
        console.print("5. Troubleshooting & Optimization (18%)")
        console.print("6. Back to main menu")

        choice = Prompt.ask(
            "Select domain", choices=["1", "2", "3", "4", "5", "6"], default="1"
        )

        domain_map = {
            "1": None,
            "2": "development",
            "3": "security",
            "4": "deployment",
            "5": "optimization",
            "6": "back",
        }

        if choice == "6":
            return None

        domain = domain_map[choice]
        num_questions = int(Prompt.ask("Number of questions", default="30"))

        return {"domain": domain, "num_questions": num_questions}

    def run_quiz(self, session):
        """Run a quiz session"""
        console.clear()
        console.print(
            Panel(
                f"[bold green]Quiz Session Started[/bold green]\n"
                f"Questions: {len(session.questions)}\n"
                f"Mode: {session.mode.upper()}",
                border_style="green",
            )
        )

        start_time = time.time()

        for idx, question_id in enumerate(session.questions, 1):
            question = self.quiz_engine.get_question(question_id)
            if not question:
                continue

            console.print(
                f"\n[bold cyan]Question {idx}/{len(session.questions)}[/bold cyan]"
            )
            console.print(
                f"[yellow]Domain: {config.DOMAINS[question['domain']]['name']}[/yellow]\n"
            )

            # Display question
            console.print(
                Panel(question["question_text"], border_style="cyan", box=box.ROUNDED)
            )

            # Display options
            for option_key in sorted(question["options"].keys()):
                console.print(
                    f"  [bold]{option_key}.[/bold] {question['options'][option_key]}"
                )

            # Get answer
            answer = Prompt.ask(
                "\nYour answer",
                choices=list(question["options"].keys()) + ["skip"],
                default="skip",
            )

            if answer != "skip":
                self.quiz_engine.submit_answer(session, question_id, answer)

                # Show immediate feedback in practice mode
                if session.mode == "practice":
                    correct = question["correct_answer"]
                    if answer == correct:
                        console.print("[bold green]✓ Correct![/bold green]")
                        console.print(f"[green]{question['explanation']}[/green]")
                    else:
                        console.print(
                            f"[bold red]✗ Incorrect. Correct answer: {correct}[/bold red]"
                        )
                        console.print(
                            f"[green]✓ {correct}: {question['explanation']}[/green]"
                        )
                        if answer in question["incorrect_explanations"]:
                            console.print(
                                f"[red]✗ {answer}: {question['incorrect_explanations'][answer]}[/red]"
                            )

                    if idx < len(session.questions):
                        Prompt.ask("\nPress Enter to continue", default="")

            console.clear()

        # Complete session
        results = self.quiz_engine.complete_session(session)

        elapsed_time = time.time() - start_time
        self.show_quiz_results(results, elapsed_time)

    def show_quiz_results(self, results, elapsed_time):
        """Display quiz results"""
        console.print(
            Panel(
                f"[bold green]Quiz Complete![/bold green]\n\n"
                f"Score: [bold cyan]{results['score']:.1f}%[/bold cyan]\n"
                f"Correct: {results['correct']}/{results['total']}\n"
                f"Time: {elapsed_time / 60:.1f} minutes",
                border_style="green",
                title="Results",
            )
        )

        # Domain breakdown
        if results["by_domain"]:
            table = Table(title="Performance by Domain", box=box.ROUNDED)
            table.add_column("Domain", style="cyan")
            table.add_column("Correct", justify="right")
            table.add_column("Total", justify="right")
            table.add_column("Percentage", justify="right")

            for domain, stats in results["by_domain"].items():
                percentage = (
                    (stats["correct"] / stats["total"] * 100)
                    if stats["total"] > 0
                    else 0
                )
                domain_name = config.DOMAINS[domain]["name"]

                # Color based on performance
                if percentage >= 80:
                    color = "green"
                elif percentage >= 70:
                    color = "yellow"
                else:
                    color = "red"

                table.add_row(
                    domain_name,
                    str(stats["correct"]),
                    str(stats["total"]),
                    f"[{color}]{percentage:.1f}%[/{color}]",
                )

            console.print("\n")
            console.print(table)

        Prompt.ask("\nPress Enter to continue", default="")

    def run_flashcards(self):
        """Run flashcard review session"""
        console.clear()
        due_cards = self.flashcard_system.get_due_cards()

        if not due_cards:
            console.print("[yellow]No flashcards due for review today! 🎉[/yellow]")
            Prompt.ask("\nPress Enter to continue", default="")
            return

        console.print(
            Panel(
                f"[bold green]Flashcard Review[/bold green]\n"
                f"Cards due today: {len(due_cards)}",
                border_style="green",
            )
        )

        for idx, card in enumerate(due_cards, 1):
            console.clear()
            console.print(f"[bold cyan]Card {idx}/{len(due_cards)}[/bold cyan]")
            console.print(f"[yellow]Category: {card.category}[/yellow]\n")

            # Show front (service name)
            console.print(
                Panel(
                    f"[bold]{card.service}[/bold]\n\n{card.description}",
                    border_style="cyan",
                    box=box.ROUNDED,
                    title="Flashcard",
                )
            )

            Prompt.ask("\nPress Enter to reveal key points", default="")

            # Show back (key points)
            console.print("\n[bold green]Key Points:[/bold green]")
            for point in card.key_points:
                console.print(f"  • {point}")

            console.print("\n[bold]How well did you know this?[/bold]")
            console.print("1 - No idea (Complete blackout)")
            console.print("2 - Incorrect recall")
            console.print("3 - Correct with difficulty")
            console.print("4 - Correct after hesitation")
            console.print("5 - Perfect recall")

            quality = int(
                Prompt.ask(
                    "Rate your recall", choices=["1", "2", "3", "4", "5"], default="3"
                )
            )

            self.flashcard_system.update_card(card.id, quality)

            if quality < 3:
                console.print(
                    "[yellow]Don't worry! You'll see this again soon.[/yellow]"
                )
            else:
                console.print(
                    f"[green]Great! Next review in {card.interval_days} days.[/green]"
                )

            if idx < len(due_cards):
                time.sleep(1)

        console.print("\n[bold green]Flashcard session complete! 🎉[/bold green]")
        Prompt.ask("\nPress Enter to continue", default="")

    def show_statistics(self):
        """Display user statistics"""
        console.clear()
        stats = self.quiz_engine.get_statistics()

        console.print(
            Panel(
                f"[bold cyan]Your Progress Statistics[/bold cyan]\n\n"
                f"Total Sessions: {stats['total_sessions']}\n"
                f"Total Questions Answered: {stats['total_questions']}\n"
                f"Average Score: [bold]{stats['average_score']:.1f}%[/bold]",
                border_style="cyan",
                title="Overall Statistics",
            )
        )

        # Domain statistics
        if stats["by_domain"]:
            table = Table(title="Performance by Domain", box=box.ROUNDED)
            table.add_column("Domain", style="cyan")
            table.add_column("Correct", justify="right")
            table.add_column("Total", justify="right")
            table.add_column("Accuracy", justify="right")
            table.add_column("Status", justify="center")

            for domain, domain_stats in stats["by_domain"].items():
                accuracy = (
                    (domain_stats["correct"] / domain_stats["total"] * 100)
                    if domain_stats["total"] > 0
                    else 0
                )
                domain_name = config.DOMAINS[domain]["name"]

                # Status indicator
                if accuracy >= 85:
                    status = "🌟 Excellent"
                    color = "green"
                elif accuracy >= 75:
                    status = "✓ Ready"
                    color = "green"
                elif accuracy >= 70:
                    status = "⚠ Review"
                    color = "yellow"
                else:
                    status = "❌ Study"
                    color = "red"

                table.add_row(
                    domain_name,
                    str(domain_stats["correct"]),
                    str(domain_stats["total"]),
                    f"[{color}]{accuracy:.1f}%[/{color}]",
                    status,
                )

            console.print("\n")
            console.print(table)

        # Recent sessions
        if self.quiz_engine.history:
            console.print("\n[bold cyan]Recent Sessions[/bold cyan]")
            recent = sorted(
                self.quiz_engine.history, key=lambda x: x.start_time, reverse=True
            )[:5]

            for session in recent:
                if session.score is not None:
                    date = datetime.fromisoformat(session.start_time).strftime(
                        "%Y-%m-%d %H:%M"
                    )
                    console.print(
                        f"  • {date} - {session.mode.upper()} - Score: {session.score:.1f}%"
                    )

        Prompt.ask("\nPress Enter to continue", default="")

    def run(self):
        """Main application loop"""
        self.show_welcome()

        while True:
            choice = self.main_menu()

            if choice == "1":
                # Practice quiz
                settings = self.practice_quiz_menu()
                if settings:
                    session = self.quiz_engine.create_practice_session(
                        num_questions=settings["num_questions"],
                        domain=settings["domain"],
                    )
                    self.run_quiz(session)

            elif choice == "2":
                # Mock exam
                if Confirm.ask(
                    f"\nStart mock exam? ({config.MOCK_EXAM_QUESTIONS} questions, "
                    f"{config.MOCK_EXAM_TIME_MINUTES} minutes recommended)"
                ):
                    session = self.quiz_engine.create_mock_exam()
                    self.run_quiz(session)

            elif choice == "3":
                # Flashcards
                self.run_flashcards()

            elif choice == "4":
                # Statistics
                self.show_statistics()

            elif choice == "5":
                # Exit
                console.print("\n[green]Good luck with your exam! 🚀[/green]")
                break


def main():
    """Entry point"""
    try:
        # Check if databases exist, initialize if needed
        if not config.QUESTIONS_DB.exists():
            console.print("[yellow]First time setup: Parsing questions...[/yellow]")
            from parser import main as parse_questions

            parse_questions()

        if not config.FLASHCARDS_DB.exists():
            console.print("[yellow]Creating flashcard database...[/yellow]")
            from flashcards import initialize_flashcard_database

            initialize_flashcard_database(config.FLASHCARDS_DB)

        # Run application
        app = AWSExamCLI()
        app.run()

    except KeyboardInterrupt:
        console.print("\n[yellow]Interrupted by user[/yellow]")
    except Exception as e:
        console.print(f"[red]Error: {e}[/red]")
        import traceback

        traceback.print_exc()


if __name__ == "__main__":
    main()
