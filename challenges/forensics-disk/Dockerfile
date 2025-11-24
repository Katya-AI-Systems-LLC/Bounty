FROM alpine:latest
WORKDIR /opt
COPY artifact.txt /opt/artifact.txt
EXPOSE 8083
RUN apk add --no-cache busybox-extras
CMD ["httpd", "-f", "-p", "8083", "-h", "/opt"]
