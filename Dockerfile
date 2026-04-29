#To Do: use a smaller image than gcc
FROM gcc:11.4.0 AS build-env
RUN apt-get update && apt-get install -y wget cmake protobuf-compiler build-essential autoconf libtool pkg-config git  iproute2 git
RUN mkdir -p cmake/build
COPY ./lib /app/lib
WORKDIR /app/lib
RUN apt-get update && apt-get install -y wget python3 libssl-dev libgmp3-dev



WORKDIR /app
COPY ./src /app/src
COPY ./inc /app/inc 
COPY ./CMakeLists.txt /app/
#RUN git clone https://github.com/data61/MP-SPDZ.git --branch v0.3.8
RUN cmake --no-warn-unused-cli \
    -DCMAKE_BUILD_TYPE:STRING=Debug \
    -DCMAKE_EXPORT_COMPILE_COMMANDS:BOOL=TRUE \
    -S. -B./build -G "Unix Makefiles"
RUN cmake --build ./build --config Debug --target all -j 18 --
#OPTIONAL FOR DEBUGGING
#RUN apt-get install -y gdb

ENTRYPOINT ["./build/tornado"]
