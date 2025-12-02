FROM python:3.13-slim-trixie

WORKDIR /app
ENV PYTHONUNBUFFERED=1 \
    VENV_DIR=/opt/venv \
    PATH="/opt/venv/bin:${PATH}"

RUN python -m venv ${VENV_DIR} \
    && ${VENV_DIR}/bin/python -m pip install --upgrade pip setuptools wheel

COPY pyproject.toml uv.lock entrypoint.sh ./

RUN chmod +x /app/entrypoint.sh

RUN ${VENV_DIR}/bin/pip install uv \
    && ${VENV_DIR}/bin/uv sync --frozen

COPY job-saas/ ./

EXPOSE 8000