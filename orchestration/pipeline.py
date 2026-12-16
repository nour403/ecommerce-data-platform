import os
import subprocess
from pathlib import Path
from prefect import flow, task, get_run_logger

ROOT = Path(__file__).resolve().parents[1]


def run_command(command, directory):
    logger = get_run_logger()

    env = os.environ.copy()
    env["DBT_ENGINE_MANAGE_STATE"] = "0"

    result = subprocess.run(
        command,
        cwd=directory,
        env=env,
        capture_output=True,
        text=True
    )

    if result.stdout:
        logger.info(result.stdout)

    if result.stderr:
        logger.warning(result.stderr)

    result.check_returncode()


@task
def start_database():
    run_command(
        ["docker", "compose", "up", "-d"],
        ROOT
    )


@task(retries=8, retry_delay_seconds=3)
def check_database():
    run_command(
        [
            "docker", "compose", "exec", "-T",
            "postgres", "pg_isready",
            "-U", "ecommerce",
            "-d", "ecommerce"
        ],
        ROOT
    )


@task
def build_warehouse():
    dbt = ROOT / ".venv-dbt" / "Scripts" / "dbt.exe"

    run_command(
        [str(dbt), "build"],
        ROOT / "dbt_project"
    )
@task(name="Ingest and validate raw data")
def ingest_raw_data():
    python = ROOT / ".venv" / "Scripts" / "python.exe"

    run_command(
        [str(python), str(ROOT / "ingestion" / "load_olist.py")],
        ROOT
    )

@flow(name="Ecommerce Data Pipeline")
def ecommerce_pipeline():
    start_database()
    check_database()
    ingest_raw_data()
    build_warehouse()

if __name__ == "__main__":
    ecommerce_pipeline()