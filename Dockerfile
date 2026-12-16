
# Utilizamos Nginx como servidor web
FROM nginx:alpine

# Copiamos los archivos del portal al directorio web de Nginx
COPY src/ /usr/share/nginx/html/

# Exponemos el puerto utilizado por Nginx
EXPOSE 80

# Comprobamos que la ruta de verificación responda correctamente
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD wget -q -O /dev/null http://127.0.0.1/verificacion.html || exit 1
