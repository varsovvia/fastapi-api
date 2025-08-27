FROM python:3.11-slim

# Evita .pyc y fuerza logs inmediatos
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Instala deps primero para cachear capas
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copia el código (en prod se usará; en dev lo montaremos por volumen)
COPY . .

EXPOSE 8000

# Comando por defecto (prod). En dev lo sobreescribe compose con --reload
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
