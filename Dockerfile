FROM python:3.11-slim

# Install system dependencies required for OpenCV, DeepFace, and dlib
RUN apt-get update && apt-get install -y \
    cmake \
    build-essential \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libglib2.0-0 \
    libgl1-mesa-glx \
    git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy requirements and install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the repository contents needed for the notebook demo
COPY poseAnalysis.ipynb .
COPY README.md .

# For Jupyter notebook support
EXPOSE 8888

# Default command - Jupyter notebook
CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--no-browser", "--allow-root"]
