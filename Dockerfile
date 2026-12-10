FROM python:3.13-slim

WORKDIR /app

RUN pip install --no-cache-dir \
    akshare \
    aktools

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

EXPOSE 8080

CMD ["sh", "-c", \
"python -m aktools \
--host 0.0.0.0 \
--port ${PORT:-8080} \
--token ${AKTOOLS_TOKEN}"]
