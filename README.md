# Taller de Mecánica de Motos

Sitio web estático de un taller de mecánica de motos: servicios con precios,
información del taller, galería de trabajos, reseñas y agendamiento de citas,
con botón de **WhatsApp** funcional.

🔗 **Web en vivo:** https://cbasmorales9-rgb.github.io/taller-motos/

## Contenido

| Sección | Descripción |
|---|---|
| Hero | Foto en carretera con carretera animada |
| Quiénes Somos | Historia, equipo, compromisos y cifras del taller |
| Mecánica General | Árbol: mantenimiento preventivo y correctivo |
| Servicios y Precios | 17 servicios en 3 grupos (preventivo, correctivo, adicionales) |
| Servicio especializado para | Urbanas (100cc–200cc), Deportivas, Scooters, Clásicas |
| Fotos de trabajos realizados | Galería de 6 fotos con leyenda al pasar el mouse |
| ¿Por qué elegirnos? | 4 razones numeradas |
| Reseñas | 3 testimonios con estrellas |
| Agenda tu Cita | Formulario con validación |
| Ubicación | Datos de contacto + foto del taller |
| WhatsApp | Botón flotante → `wa.me/573207344903` |

## Estructura

```
index.html          # sitio completo (HTML + CSS + SVG en un solo archivo)
img/                # 13 fotografías (Unsplash / Wikimedia / Flickr CC)
.nojekyll           # evita que GitHub Pages procese con Jekyll
```

## Publicar cambios

1. Editar `index.html` (y `img/` si hay fotos nuevas).
2. Ejecutar:

```powershell
cd taller-motos-site
git add -A
git commit -m "descripcion del cambio"
git push
```

GitHub Pages vuelve a compilar en ~30 segundos.

## Créditos de imágenes

Fotografías de Unsplash (CC0), Wikimedia Commons y Flickr (CC BY / CC BY-SA),
con fines ilustrativos.
