# --- Step 1: Build the frontend ---
FROM node:18 AS build
WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy project files
COPY . .

# Build the project
RUN npm run build

# --- Step 2: Serve using NGINX ---
FROM nginx:alpine

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy build output (dist or build) to NGINX directory
COPY --from=build /app/dist /usr/share/nginx/html   
# COPY --from=build /app/build /usr/share/nginx/html # For Create React App

# Expose port 80
EXPOSE 80

# Start NGINX
CMD ["nginx", "-g", "daemon off;"]
