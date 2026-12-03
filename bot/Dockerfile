FROM --platform=$BUILDPLATFORM golang:1.27-alpine AS builder

WORKDIR /app

COPY go.mod go.sum* ./
RUN go mod download

COPY . .
ARG TARGETOS TARGETARCH
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -o /bot ./cmd/bot

FROM alpine:3.24

RUN apk add --no-cache ca-certificates imagemagick libwebp libjpeg-turbo libpng

COPY --from=builder /bot /bot

USER 10001:10001
CMD ["/bot"]
