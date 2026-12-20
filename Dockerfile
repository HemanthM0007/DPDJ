
FROM python:3.12-slim

WORKDIR /app

COPY . .

RUN python -m py_compile app.py

EXPOSE 5000

CMD ["python", "app.py"]
