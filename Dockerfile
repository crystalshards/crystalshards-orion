FROM 84codes/crystal:1.8.1-alpine as builder

# Setup
WORKDIR /build
RUN apk add --no-cache openssl ca-certificates yaml-static curl cmake musl clang clang-dev alpine-sdk dpkg
RUN openssl version -d

# Deps
COPY shard.lock shard.yml ./
RUN shards install --production

# Build
COPY . .
RUN shards build --release --production --static

# Runtime image
FROM alpine:latest

RUN apk add --no-cache openssl ca-certificates

ARG TARGET=web
COPY --from=builder /build/bin/$TARGET /app
COPY --from=builder /build/assets /assets
COPY --from=builder /build/src/views /views
COPY --from=builder /build/src/scss /scss

WORKDIR /
CMD ["/app"]
