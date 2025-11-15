FROM ubuntu:latest

RUN apt-get update && \
    apt-get install -y \
    git \
    build-essential \
    wget \
    pkg-config \
    libopencv-dev \
    python3 \
    python3-pip \
    curl \
    && rm -rf /var/lib/apt/lists/*

RUN git clone https://github.com/pjreddie/darknet /darknet
WORKDIR /darknet

RUN make
RUN wget https://data.pjreddie.com/files/yolov3.weights

ENTRYPOINT ["bash", "-c", "wget -O image.jpg \"$1\" && ./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights image.jpg -dont_show", "_"]
