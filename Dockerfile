FROM python:3.11-slim

# Instalacja zależności systemowych dla PyMuPDF (fitz)
# Zmieniono libgl1-mesa-glx na libgl1, ponieważ stara nazwa nie istnieje w nowszych wersjach Debiana
RUN apt-get update && apt-get install -y \
    build-essential \
    libgl1 \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Najpierw kopiujemy i instalujemy wymagania
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Kopiujemy resztę kodu
COPY . .

# Tworzymy pusty plik token.json (zabezpieczenie)
RUN touch token.json

EXPOSE 5555

# Startujemy aplikację
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "5555"]
