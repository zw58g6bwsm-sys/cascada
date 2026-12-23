# Cascada

Juego de bloques que caen, hecho como PWA: se puede instalar como app y funciona sin conexión.

## Probar en local

```powershell
# desde la carpeta del proyecto
powershell -ExecutionPolicy Bypass -File tools/serve.ps1 -Port 8899
```

Abre http://localhost:8899 en el navegador.

## Publicar en GitHub Pages

1. Sube estos archivos a la rama `main` del repo (desde la web de GitHub: **Add file → Upload files**, arrastra la carpeta o los archivos).
2. En el repo: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
3. El workflow `.github/workflows/pages.yml` publica la app en cada push a `main`.
   URL resultante: `https://<usuario>.github.io/cascada/`.
   (Alternativa sin workflow: Source: *Deploy from a branch*, rama `main`, carpeta `/ (root)`.)

## Instalar como app ("descargarla")

- **Android / Chrome**: abre la URL HTTPS → menú ⋮ → **Instalar aplicación**.
- **iPhone / Safari**: Compartir → **Añadir a pantalla de inicio**.
- **Escritorio / Chrome o Edge**: icono de instalar en la barra de direcciones.

La instalación solo aparece si la página se sirve por **HTTPS** (o localhost).

## Regenerar iconos

```powershell
powershell -ExecutionPolicy Bypass -File tools/make-icons.ps1
```
