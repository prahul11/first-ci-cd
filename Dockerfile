FROM python:3.9-slim
WORKDIR /app
RUN pip install fastapi uvicorn
COPY main.py .
# Yahan 0.0.0.0 ka matlab hai ki ye bahar se connections accept karega
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]