FROM alpine:3.24.1

RUN apk add --no-cache \
    opendkim \
    opendkim-utils \
    ca-certificates \
    tzdata

RUN mkdir -p /etc/opendkim/keys

EXPOSE 8891

ENTRYPOINT [ "/usr/sbin/opendkim", "-f" ]

