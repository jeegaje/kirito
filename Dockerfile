# ---------- Stage 1 ----------
FROM golang:1.25-alpine AS builder 

WORKDIR /app

COPY . .

RUN go build -trimpath -ldflags="-s -w" -o kiritoapp .

# ---------- Stage 2 ----------
FROM alpine:latest  

WORKDIR /app

RUN apk add --no-cache ca-certificates tzdata

RUN addgroup -S appuser \
 && adduser -S -G appuser -H -s /sbin/nologin appuser

COPY --from=builder --chown=appuser:appuser /app/kiritoapp /app/kiritoapp

USER appuser

ENTRYPOINT ["/app/kiritoapp"]