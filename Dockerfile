# ---------- BUILD STAGE ----------
    FROM golang:1.25-alpine AS builder

    WORKDIR /app
    
    COPY go.mod go.sum ./
    RUN go mod download
    
    COPY . .
    
    RUN CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -o server .
    
    # ---------- FINAL STAGE ----------
    FROM alpine:latest
    
    WORKDIR /app
    
    COPY --from=builder /app/server .
    
    EXPOSE 8080
    
    CMD ["./server"]