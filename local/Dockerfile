# Usamos la imagen pública de PlaylistDL
FROM tanner23456/playlistdl:v2

# Copiamos el script run.sh
COPY run.sh /run.sh
RUN chmod +x /run.sh

# Indicamos el script de arranque del add-on
CMD ["/run.sh"]
