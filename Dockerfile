# syntax=docker/dockerfile:1
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MASTODON_BASE_URL=https://norden.social \
    DRY_RUN=false

WORKDIR /app

# The script only uses the Python standard library, so no dependencies to install.
COPY scripts/post_weekly_stats.py ./post_weekly_stats.py

RUN useradd --create-home --uid 10001 app
USER app

ENTRYPOINT ["python", "/app/post_weekly_stats.py"]
