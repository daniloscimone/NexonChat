FROM alpine:3.19.0

RUN ["apk", "add", "--no-cache", \
 "bash", \
 "cmake", \
 "curl-dev", \
 "g++", \
 "gcc", \
 "git", \
 "libconfig-dev", \
 "libsodium-dev", \
 "libvpx-dev", \
 "linux-headers", \
 "make", \
 "ncurses-dev", \
 "opus-dev", \
 "pkgconfig", \
 "samurai", \
 "yarn"]

WORKDIR /build
RUN yarn add --dev @microsoft/tui-test@0.0.1-rc.5
ENV PATH=$PATH:/build/node_modules/.bin

WORKDIR /build
RUN git clone --depth=1 --recursive https://github.com/TokTok/c-toxcore /build/c-toxcore \
 && cmake -GNinja -B/build/c-toxcore/_build -H/build/c-toxcore \
 -DBOOTSTRAP_DAEMON=OFF \
 -DENABLE_STATIC=OFF \
 -DMUST_BUILD_TOXAV=ON \
 && cmake --build /build/c-toxcore/_build --target install

WORKDIR /build/nexonchat
COPY Makefile /build/nexonchat/
COPY cfg /build/nexonchat/cfg/
COPY misc /build/nexonchat/misc/
COPY sounds /build/nexonchat/sounds/
COPY src /build/nexonchat/src/
ENV CFLAGS="-D_GNU_SOURCE -Werror"
RUN make "-j$(nproc)" install

WORKDIR /build/nexonchat/test
ENTRYPOINT ["tui-test"]
