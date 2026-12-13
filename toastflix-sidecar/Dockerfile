# Wrapper sottile sull'immagine ufficiale: ffmpeg, wireproxy e codice sono già dentro.
# "Ricostruisci" in HA riscarica l'ultima versione dell'immagine.
FROM ghcr.io/qwertyuiop8899/toastflix-sidecar:latest

USER root
COPY run.sh /run.sh
RUN sed -i 's/\r$//' /run.sh && chmod +x /run.sh

ENTRYPOINT ["/run.sh"]
CMD []
