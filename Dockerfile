FROM nginx:stable-alpine

# Remove default website
RUN rm -rf /usr/share/nginx/html/*

# Copy website file
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
