FROM apache/spark:4.1.1

USER root

RUN apt-get update && \
    apt-get install -y python3.11 python3.11-distutils python3-pip && \
    apt-get clean

RUN update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.11 1

USER spark
