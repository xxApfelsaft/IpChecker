FROM golang:1.25-alpine AS builder

WORKDIR /src

COPY go.mod ./
COPY main.go ./

RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o /out/ipchecker main.go

FROM gcr.io/distroless/static-debian12:nonroot

WORKDIR /app

COPY --from=builder /out/ipchecker /app/ipchecker

EXPOSE 25565/tcp

ENTRYPOINT ["/app/ipchecker"]
