# Imagen base con Python 3.7
FROM python:3.7-slim

# Evitar preguntas interactivas al instalar paquetes
ENV DEBIAN_FRONTEND=noninteractive

# Instalar dependencias del sistema necesarias para OpenCV y compilación
RUN apt-get update && apt-get install -y \
    build-essential \
    python3-dev \
    python3-tk \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libglib2.0-0 \
    libgl1-mesa-glx \
    && rm -rf /var/lib/apt/lists/*

# Actualizar pip
RUN python -m pip install --upgrade pip

# Instalar TensorFlow 1.15 y demás dependencias Python
RUN pip install tensorflow==1.15 \
    numpy \
    opencv-python \
    matplotlib \
    Pillow \
    easydict \
    tqdm

# Forzar protobuf compatible
RUN pip install "protobuf<=3.20.3"

# Crear directorio de trabajo
WORKDIR /workspace

# Copiar todo el proyecto al contenedor
COPY . /workspace

# Comando por defecto
CMD ["bash"]