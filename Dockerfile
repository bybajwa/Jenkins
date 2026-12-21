# Use non-root Nginx image
FROM nginxinc/nginx-unprivileged:stable-alpine

# Copy website file
COPY --chown=nginx:nginx index.html /usr/share/nginx/html/index.html

# Expose non-privileged port
EXPOSE 8080

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
