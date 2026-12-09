FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \ 
CMD wget -q0-  http://localhost:8080/health || exit 1 


CMD [ "nginx", "-g" "daemon off;"]

