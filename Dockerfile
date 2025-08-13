FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

# install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    libpq5 \
    ca-certificates \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app
ARG INSTALL_ENV=dev

# offline sources
COPY requirements ./requirements
COPY wheels /tmp/wheels

RUN if [ "$INSTALL_ENV" = "dev" ]; then \
      pip install --no-index --find-links=/tmp/wheels \
        -r requirements/base.txt -r requirements/dev.txt; \
    else \
      pip install --no-index --find-links=/tmp/wheels \
        -r requirements/base.txt -r requirements/prod.txt; \
    fi

COPY alembic alembic
COPY src src
COPY alembic.ini ./
COPY scripts/entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

RUN useradd -ms /bin/bash appuser
USER appuser

EXPOSE 8000
CMD ["/app/entrypoint.sh"]
