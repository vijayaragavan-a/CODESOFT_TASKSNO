# CodSoft DevOps Internship - Task 1: Dockerized web application
# Nginx runs inside a lightweight Linux container.
FROM nginx:alpine

# Replace the default Nginx virtual-host configuration.
COPY nginx/default.conf /etc/nginx/conf.d/default.conf

# Copy the static website into Nginx's document root.
COPY website/ /usr/share/nginx/html/

EXPOSE 80

# Keep Nginx in the foreground so the container stays running.
CMD ["nginx", "-g", "daemon off;"]
