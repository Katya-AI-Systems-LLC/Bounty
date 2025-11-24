FROM gcc:12-alpine AS builder
WORKDIR /build
COPY reverse.c .
RUN gcc -static -O2 -s reverse.c -o reverse_bin

FROM alpine:latest
WORKDIR /opt
COPY --from=builder /build/reverse_bin /opt/reverse_bin
RUN chmod +x /opt/reverse_bin
# simple server to download the binary and see instructions
RUN apk add --no-cache busybox-extras
EXPOSE 8082
CMD ["httpd", "-f", "-p", "8082", "-h", "/opt"]
