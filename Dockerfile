# Multi-stage build for Flutter app
FROM cirrusci/flutter:stable AS build

# Set working directory
WORKDIR /app

# Copy pubspec files
COPY pubspec.yaml pubspec.lock ./

# Get dependencies
RUN flutter pub get

# Copy source code
COPY . .

# Build the app
RUN flutter build apk --release

# Runtime stage
FROM alpine:latest

# Install necessary packages
RUN apk add --no-cache bash

# Copy built app
COPY --from=build /app/build/app/outputs/flutter-apk/app-release.apk /app/app.apk

# Set working directory
WORKDIR /app

# Expose port (if needed)
# EXPOSE 8080

# Run command
CMD ["sh"]

