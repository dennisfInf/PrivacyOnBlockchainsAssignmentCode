#To Do: use a smaller image than gcc
FROM gcc:11.4.0 AS build-env
RUN apt-get update && apt-get install -y wget cmake protobuf-compiler build-essential autoconf libtool pkg-config git libsodium-dev libboost-dev libboost-thread-dev libboost-filesystem-dev iproute2 libcurl4-openssl-dev meson git
RUN git clone --recurse-submodules -b v1.60.0 --depth 1 --shallow-submodules https://github.com/grpc/grpc
WORKDIR /grpc
RUN mkdir -p cmake/build
WORKDIR /grpc/cmake/build

RUN cmake -DgRPC_INSTALL=ON \
    -DgRPC_BUILD_TESTS=OFF \
    -DCMAKE_INSTALL_PREFIX=$MY_INSTALL_DIR \
    ../..
RUN make -j 4
RUN make install
COPY ./lib /app/lib
WORKDIR /app/lib
RUN apt-get update && apt-get install -y wget python3 libssl-dev libgmp3-dev
RUN wget https://raw.githubusercontent.com/emp-toolkit/emp-readme/master/scripts/install.py
RUN python3 install.py --deps --tool --ot --sh2pc

#COPY ./lib/gmp /app/lib/gmp
#COPY ./lib/relic /app/lib/relic
WORKDIR /
RUN git clone --depth=1 --branch 1.9.6 https://github.com/open-source-parsers/jsoncpp.git
WORKDIR /jsoncpp
RUN meson setup build
RUN meson compile -C build
RUN meson install -C build
#COPY ./lib/gmp /app/lib/gmp
#COPY ./lib/relic /app/lib/relic


WORKDIR /app
COPY ./src /app/src
COPY ./inc /app/inc 
COPY ./CMakeLists.txt /app/
COPY ./protos /app/protos
#RUN git clone https://github.com/data61/MP-SPDZ.git --branch v0.3.8
RUN cmake --no-warn-unused-cli \
    -DCMAKE_BUILD_TYPE:STRING=Debug \
    -DCMAKE_EXPORT_COMPILE_COMMANDS:BOOL=TRUE \
    -DENABLE_GDORAM=${ENABLE_GDORAM}\
    -S. -B./build -G "Unix Makefiles"
RUN cmake --build ./build --config Debug --target all -j 18 --
COPY ./scripts/Player-Data ./Player-Data
COPY ./crypto_files ./crypto_files
RUN c_rehash ./Player-Data
#OPTIONAL FOR DEBUGGING
#RUN apt-get install -y gdb
RUN mkdir -p /app/benchmarks
RUN ln -s /usr/lib/x86_64-linux-gnu/libjsoncpp.so.24 /usr/lib/x86_64-linux-gnu/libjsoncpp.so.26

ENTRYPOINT ["./build/poba"]
