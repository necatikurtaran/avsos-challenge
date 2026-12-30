FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

RUN useradd --uid 10001 --no-create-home --shell /usr/sbin/nologin appuser

WORKDIR /app
COPY app.py .

# Kubernetes runAsNonRoot denetimi için sayısal UID gerekir.
USER 10001

EXPOSE 8080
CMD ["python", "app.py"]
