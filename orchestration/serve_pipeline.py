from prefect.schedules import Cron
from pipeline import ecommerce_pipeline

if __name__ == "__main__":
    ecommerce_pipeline.serve(
        name="daily-ecommerce-refresh",
        schedule=Cron(
            "0 8 * * *",
            timezone="Africa/Tunis"
        )
    )