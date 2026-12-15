FROM registry.yandexcloud.net/crp9b8q3fv2ihqmah34i/golang:1.27.1 AS builder

WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download

COPY main.go parcel.go ./
RUN CGO_ENABLED=0 go build -o /out/app/tracker .

FROM scratch
# Для записи в SQLite нужны права на файл и каталог базы.
COPY --from=builder --chown=10001:10001 /out/ /
WORKDIR /app
USER 10001:10001
CMD ["./tracker"]
