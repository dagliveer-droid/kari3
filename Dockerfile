FROM node:20-alpine

WORKDIR /app

# Copy package manifests first for caching dependency layers
COPY backend/package*.json ./backend/
COPY frontend/package*.json ./frontend/

# Install dependencies for backend and frontend
RUN npm ci --prefix backend && npm ci --prefix frontend

# Copy full application sources
COPY . .

# Build the React frontend production bundle
RUN npm run build --prefix frontend

# Hugging Face Spaces configuration
ENV NODE_ENV=production
ENV PORT=7860

# Ensure non-root UID 1000 permissions required by Hugging Face Spaces
RUN chown -R 1000:1000 /app

USER 1000

EXPOSE 7860

CMD ["npm", "start", "--prefix", "backend"]
