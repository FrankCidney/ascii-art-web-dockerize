# Stage 1
FROM golang:1.24.3-alpine AS builder

WORKDIR /app

COPY go.mod ./

COPY . .

RUN go build -o server

# Stage 2
FROM alpine:latest

RUN apk add --no-cache bash

LABEL maintainer="frank"
LABEL project="ascii-art-web"

WORKDIR /app
COPY --from=builder /app/server ./server
COPY --from=builder /app/templates ./templates
COPY --from=builder /app/banners ./banners

EXPOSE 8080

CMD ["./server"]