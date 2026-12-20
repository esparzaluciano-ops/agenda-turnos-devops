# Imagen base oficial y liviana con etiqueta de versión fija (evita usar latest)
FROM nginx:1.27-alpine

# Elimina los archivos por defecto de Nginx para impedir que aparezca la página de bienvenida
RUN rm -rf /usr/share/nginx/html/*

# Copia los archivos estáticos del portal Agenda Turnos al directorio servido por Nginx
COPY src/ /usr/share/nginx/html/

# Expone el puerto HTTP interno de Nginx
EXPOSE 80

# Verificación de salud interna del contenedor apuntando a verificacion.html
HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/verificacion.html || exit 1

# Mantiene Nginx ejecutándose en primer plano dentro del contenedor
CMD ["nginx", "-g", "daemon off;"]