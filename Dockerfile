# Use non-root Nginx image
FROM nginxinc/nginx-unprivileged:stable-alpine

# Copy website with root ownership and read-only permissions
COPY --chown=0:0 --chmod=0444 index.html /usr/share/nginx/html/index.html

# Expose non-privileged port
EXPOSE 8080

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
