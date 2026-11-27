# Imagen base de Python compatible con Django 6.1
FROM python:3.14-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Librerías del sistema necesarias para mysqlclient y lxml/zeep
RUN apt-get update && apt-get install -y --no-install-recommends \
    default-libmysqlclient-dev \
    build-essential \
    pkg-config \
    libxml2-dev \
    libxslt1-dev \
    && rm -rf /var/lib/apt/lists/*

# Instalar dependencias de Python
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el código del Backend Django
COPY . .

# Exponer el puerto de Django
EXPOSE 8000

# Esperar a que MySQL acepte conexiones, aplicar migraciones y arrancar Django en 0.0.0.0:8000
CMD ["sh", "-c", "until python manage.py migrate --noinput; do echo 'Esperando a MySQL...'; sleep 2; done && python manage.py runserver 0.0.0.0:8000"]
