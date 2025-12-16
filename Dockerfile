# Usa la imagen oficial mas reciente de n8n como base
from n8nio/n8n:lateest

# Cambia temporalmente al usuario root para ejecutar comandos con permisos elevados 
USER root

# Crea directorio /data (si no existe) y asigna la propiedad al usuario 'node'
# Esto asegura que n8n tenga accseso de escritura a este directorio
RUN mkdir -p /data && chown -R node:node /data

# Vuelve al usuario 'node', recomendado para ejecutar la aplicacion de forma segura
USER node

# Declara /data como un volumen persistente 
# Esto permite conservar la informacion de n8n (flujos, credenciales, etc.) fuera del contenedor 
VOLUME /data

#Expone el puerto 8080, que es donde n8n se ejecuta por defecto 
EXPOSE 8080
