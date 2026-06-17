FROM node:22-alpine

# Set working directory
WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Copy all frontend files
COPY . .

# Expose Vite's default port
EXPOSE 3000

# Run Vite preview (or dev) server exposed to the network
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--port", "3000"]
