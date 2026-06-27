FROM rust:1.86-bookworm AS builder

WORKDIR /app

# Copy lock file dulu supaya dependency versi terkunci
COPY Cargo.toml Cargo.lock ./
COPY src/ ./src/

RUN cargo build --release

FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y ca-certificates && rm -rf /var/lib/apt/lists/*

COPY --from=builder /app/target/release/customer-api /usr/local/bin/customer-api

EXPOSE 8080

CMD ["customer-api"]
