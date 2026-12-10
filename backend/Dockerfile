FROM --platform=$BUILDPLATFORM golang:1.26-alpine AS builder

WORKDIR /app

COPY go.mod go.sum* ./
RUN go mod download

COPY . .
ARG TARGETOS TARGETARCH
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -o /api ./cmd/api
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -o /admin ./cmd/admin

FROM alpine:3.25

RUN apk add --no-cache ca-certificates

COPY --from=builder /api /api
COPY --from=builder /admin /admin

EXPOSE 8080

USER 10001:10001
CMD ["/api"]
