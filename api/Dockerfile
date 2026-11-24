# Immagine di sviluppo: esegue il server con `go run`.
FROM golang:1.23-alpine
WORKDIR /app
COPY . .
# TODO (SBR-118): committare go.sum e usare `go mod download`.
RUN go mod tidy
EXPOSE 8080
CMD ["go", "run", "./cmd/server"]
