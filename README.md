# ToastFlix Sidecar – Add-on per Home Assistant OS

Wrapper per HAOS dell'immagine ufficiale `ghcr.io/qwertyuiop8899/toastflix-sidecar:latest`
([progetto originale](https://github.com/qwertyuiop8899/toastflix-sidecar)).

```
repository.yaml
toastflix-sidecar/
├── config.yaml     manifest: porta 3169→3107, opzioni
├── Dockerfile      FROM immagine ufficiale + run.sh
├── run.sh          converte le opzioni di HA nelle variabili d'ambiente del Sidecar
├── DOCS.md, CHANGELOG.md, translations/
```
## 1. Installa su HAOS
1. Impostazioni → Add-on (App) → Store → ⋮ → Repository → incolla l'URL del repo.
2. Installa **ToastFlix Sidecar** (scarica l'immagine, pochi secondi).
3. Configurazione: imposta `public_url` (§3), lascia il resto di default. **Avvia**, attiva *Avvia all'avvio* e *Watchdog*.

## 2. Cloudflared
Nell'add-on Cloudflared → Configurazione → ⋮ → *Modifica in YAML*. **Lascia invariati** `external_hostname` e il resto,
aggiungi solo la voce in `additional_hosts`:

```yaml
additional_hosts:
  - hostname: audio.tuodominio.com
    service: http://IP_HA:3169
```

- `hostname` deve essere un sottodominio del dominio già usato dal tunnel. Se `additional_hosts` ha già altre voci, aggiungi questa in coda.
- `service` è `http://IP_HA:3169` (non https).
- Salva e **riavvia Cloudflared**. Il record DNS viene creato in automatico; può servire qualche minuto.
- Test: `https://audio.tuodominio.com/health` → `{"status":"ok",...}`.

Poi nel Sidecar imposta `public_url: https://audio.tuodominio.com` (senza `/` finale) e riavvia.

## 3. Collegamento a ToastFlix
`/configure` → Passo 3 (4K Dual Audio) → **SÌ → Sidecar** → URL `https://audio.tuodominio.com` → arriva al Passo 7 e reinstalla il manifest su Stremio.

## 4. Aggiornare
Add-on → **Ricostruisci**. Riscarica l'ultima immagine e riparte; le impostazioni e `/data` restano.
(Home Assistant non segnala aggiornamenti per questo add-on, perché il tag è `latest`: ricostruisci quando esce una novità.)

## 5. Opzioni
| Opzione | Note |
| :--- | :--- |
| `public_url` | URL pubblico HTTPS, uguale a quello in ToastFlix |
| `bootstrap_key` | Protegge `POST /session` (header `x-sidecar-bootstrap`). Non so se ToastFlix permetta di inviarla: provala dopo che tutto funziona; se nel log compare `401 bootstrap key required`, svuotala |
| `enable_warp` | `false`. Attivala solo se in dashboard la Fonte 2 risulta *filtrata* (403) |
| `audio_proxy`, `warp_license_key`, `fixed_token`, `session_ttl`, `offset_api_*`, `cors_origins` | Opzionali, vedi DOCS.md |

Dashboard: `http://IP_HA:3169` → *Verifica Connettività*: Fonte 1 deve essere raggiungibile; se la Fonte 2 è filtrata, abilita WARP.
