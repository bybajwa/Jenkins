# Use non-root Nginx image
FROM nginxinc/nginx-unprivileged:stable-alpine

# Copy website file with root ownership
COPY --chown=0:0 index.html /usr/share/nginx/html/index.html

# Prevent non-root users from modifying the file
RUN chmod 644 /usr/share/nginx/html/index.html

# Expose non-privileged port
EXPOSE 8080

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
