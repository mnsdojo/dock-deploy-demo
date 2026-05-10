FROM golang:1.25-alpine AS builder



# CREATE WORKING DIR

WORKDIR /app


#Copy deps file
COPY go.mod ./

#Download deps
RUN go mod download

#Copy source code
COPY . .


RUN CGO_ENABLED=0 GOOS=linux go build -o goserver .
# -----------------------------
# RUNTIME STAGE
# -----------------------------
FROM debian:stable-slim

COPY --from=builder /app/goserver /bin/goserver

EXPOSE 8080

ENTRYPOINT [ "/bin/goserver" ]

