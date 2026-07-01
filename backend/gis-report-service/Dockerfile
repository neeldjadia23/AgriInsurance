FROM golang:1.25-alpine AS builder

ENV CGO_ENABLED=1

WORKDIR /app

RUN apk add --no-cache gcc musl-dev linux-headers

COPY backend/shared ./backend/shared
COPY backend/gis-report-service ./backend/gis-report-service

WORKDIR /app/backend/gis-report-service
RUN go mod download
RUN go build -o /app/gis-service ./cmd

FROM alpine:3.20
WORKDIR /app
COPY --from=builder /app/gis-service /app/gis-service
COPY --from=builder /app/backend/gis-report-service /app/backend/gis-report-service
RUN apk add --no-cache ca-certificates
EXPOSE 8083
CMD ["/app/gis-service"]
