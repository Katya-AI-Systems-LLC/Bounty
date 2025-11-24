FROM alpine:latest
WORKDIR /opt
COPY flag.txt /priv/flag.txt
RUN addgroup -S ctf && adduser -S -G ctf ctf
RUN chown root:root /priv/flag.txt && chmod 640 /priv/flag.txt
# Simulate SUID binary by providing a helper that can be exploited in real challenge, but here it's informational.
COPY README.md /opt/README.md
EXPOSE 8084
RUN apk add --no-cache busybox-extras
CMD ["httpd", "-f", "-p", "8084", "-h", "/opt"]
