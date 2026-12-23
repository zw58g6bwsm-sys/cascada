# Cascada

Juego de bloques que caen, hecho como PWA: se puede instalar como app y funciona sin conexión.

## Publicar en GitHub Pages

1. Sube estos archivos a la rama `main` del repo (desde la web de GitHub: **Add file → Upload files**, arrastra la carpeta o los archivos).
2. En el repo: **Settings → Pages → Build and deployment → Source: Deploy from a branch** → rama `main`, carpeta `/ (root)`.
3. URL resultante: `https://<usuario>.github.io/cascada/`.

## Instalar como app ("descargarla")

- **iPhone / Safari**: Compartir → **Añadir a pantalla de inicio**.

La instalación solo aparece si la página se sirve por **HTTPS**.

## Regenerar iconos

```powershell
powershell -ExecutionPolicy Bypass -File tools/make-icons.ps1
```
