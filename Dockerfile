FROM pytorch/pytorch:2.8.0-cuda12.9-cudnn9-runtime

RUN apt-get update && apt-get install -y \
git \
ffmpeg \
libgl1 \
libglib2.0-0 \
wget \
&& rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

COPY . .

RUN pip install --upgrade pip

RUN pip install -r requirements.txt

EXPOSE 8188

CMD ["python","main.py","--listen","0.0.0.0"]
