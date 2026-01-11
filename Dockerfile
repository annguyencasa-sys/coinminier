FROM nvidia/cuda:12.2.0-base-ubuntu22.04

# Cài đặt các tool cơ bản
RUN apt-get update && apt-get install -y wget tar screen libpci3 && rm -rf /var/lib/apt/lists/*

# Tải và cài đặt sẵn T-Rex Miner
WORKDIR /root/miner
RUN wget https://github.com/trexminer/T-Rex/releases/download/0.26.8/t-rex-0.26.8-linux.tar.gz && \
    tar -xvf t-rex-0.26.8-linux.tar.gz && \
    rm t-rex-0.26.8-linux.tar.gz

# Thiết lập lệnh chạy tự động khi Container khởi động
CMD ["/bin/bash", "-c", "./t-rex -a octopus -o stratum+tcp://conflux.herominers.com:1170 -u solo:cfx:aam38x63f163hawps8g1zjhhfbe44r22uyrkw29h75.VastAIabc"]
