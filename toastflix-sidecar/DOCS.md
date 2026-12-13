# ToastFlix Sidecar

Server audio per i flussi 4K / FHD Dual Audio di ToastFlix. Esegue l'immagine ufficiale `ghcr.io/qwertyuiop8899/toastflix-sidecar:latest`.

- Dashboard: `http://IP_HA:3169`
- **Aggiornamento:** pulsante **Ricostruisci** (riscarica l'ultima immagine).
- `public_url`: URL HTTPS pubblico, uguale a quello inserito in ToastFlix.
- `enable_warp`: lascia `false` salvo Fonte 2 filtrata (HTTP 403).
- `bootstrap_key`: protegge la creazione delle sessioni; se ToastFlix non la invia, lascia vuoto.
- Dati in `/data` (cache audio, `offsets.db`, `warp.conf`), inclusi nei backup di HA.
