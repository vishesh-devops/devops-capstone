FROM python:3.12-slim AS build
COPY requirements.txt .
RUN python -m venv /venv && /venv/bin/pip install --no-cache-dir -r requirements.txt

FROM python:3.12-slim
RUN useradd -r -u 10001 appuser
COPY --from=build /venv /venv
WORKDIR /app
COPY app.py .
USER appuser
CMD ["/venv/bin/gunicorn", "-b", "0.0.0.0:5000", "--access-logfile", "-", "app:app"]
