# VoleyNutri CL (PWA + GitHub Pages + Voley Lab Pro)

Aplicación web progresiva (PWA) de nutrición deportiva orientada a jugadores de vóley en Chile, conectada con **Voley Lab Pro** mediante importación de perfil/telemetría o sincronización automática y ajuste dinámico de dieta y ejercicio hacia el **100%**.

## Despliegue nativo en GitHub
1. Sube el contenido de este ZIP a la rama `main` de tu repositorio (`fcarvajalri-lgtm/voleynutri`).
2. En GitHub, ve a **Settings → Pages → Build and deployment → Source** y selecciona **GitHub Actions**.
3. Cada `push` a `main` ejecutará `.github/workflows/deploy.yml` y publicará en GitHub Pages.

## Nota de seguridad y salud
- No guardes claves secretas de producción directamente en archivos públicos.
- Las alertas tipo IOC REDs o derivación a medicina deportiva requieren revisión profesional.
