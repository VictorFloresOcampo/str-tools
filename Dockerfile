FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
        bcftools \
        samtools \
        bedtools \
        wget \
        curl \
        unzip \
        git \
        python3 \
        python3-pip \
        ca-certificates && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Install ExpansionHunter v5.0.0
RUN wget -O /tmp/ExpansionHunter-v5.0.0-linux_x86_64.tar.gz \
    https://github.com/Illumina/ExpansionHunter/releases/download/v5.0.0/ExpansionHunter-v5.0.0-linux_x86_64.tar.gz && \
    mkdir -p /opt/ExpansionHunter && \
    tar -xzf /tmp/ExpansionHunter-v5.0.0-linux_x86_64.tar.gz -C /opt/ExpansionHunter --strip-components=1 && \
    ln -s /opt/ExpansionHunter/bin/ExpansionHunter /usr/local/bin/ExpansionHunter && \
    rm /tmp/ExpansionHunter-v5.0.0-linux_x86_64.tar.gz
RUN echo "VICTOR_IMAGE_1_2" > /IMAGE_MARKER.txt

CMD ["/bin/bash"]
