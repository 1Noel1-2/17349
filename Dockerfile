FROM alpine 
RUN apk add nginx
#Run nginx
CMD ["nginx", "-g", "daemon off;"]
EXPOSE 80
#COPY c: ruta
COPY ./despliegue /var/lib/nginx/html
COPY ./noel.conf  /etc/nginx/http.d/default.conf