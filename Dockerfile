# ---------- Stage 1: Build React app ----------
FROM node:20 AS build

# Set working directory
WORKDIR /app

# Copy package.json and package-lock.json
COPY frontend/package*.json ./

# Install dependencies
RUN npm install

# Copy all project files
COPY frontend/ .

# Build the React app
RUN npm run build

# ---------- Stage 2: Serve with Apache ----------
FROM httpd:2.4

# Copy build output to Apache web root
COPY --from=build /app/dist/ /usr/local/apache2/htdocs/

# Expose port 80
EXPOSE 80

# Start Apache in foreground
CMD ["httpd-foreground"]

