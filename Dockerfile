FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .

# Stage 2: Production - Create the final, minimal image
FROM node:20-alpine
WORKDIR /app
# Copy only the necessary files from the builder stage
COPY --from=builder /app /app

# Best practice: Run the application as a non-root user for security
RUN npm install -g serve && adduser -S appuser
USER appuser

EXPOSE 3000
CMD ["node", "main.js"]