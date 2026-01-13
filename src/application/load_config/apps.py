"""Configuration Loader

Loads environment variables from config_files/ directory.
Ensures all Django settings have access to environment configuration.
"""

from pathlib import Path

from django.apps import AppConfig

try:
    from dotenv import load_dotenv

    HAS_DOTENV = True
except ImportError:
    HAS_DOTENV = False


class LoadConfigConfig(AppConfig):
    """Load configuration from config_files/ on app ready"""

    default_auto_field = "django.db.models.BigAutoField"
    name = "load_config"
    verbose_name = "Configuration Loader"

    def ready(self):
        """Load environment variables when Django starts"""
        if not HAS_DOTENV:
            print("⚠ Warning: python-dotenv not installed, skipping .env load")
            return

        # Get project root (load_config -> application -> src -> project_root)
        project_root = Path(__file__).parent.parent.parent.parent
        config_dir = project_root / "config_files"
        env_file = config_dir / ".env"

        if env_file.exists():
            load_dotenv(env_file)
            print(f"✓ Loaded configuration from: {env_file}")
        else:
            print(f"⚠ Warning: .env file not found at {env_file}")
            print(f"  Copy {config_dir}/.env.example to {config_dir}/.env")
