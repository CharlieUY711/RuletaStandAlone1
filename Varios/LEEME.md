# 🎰 HWA Exclusive Ruleta — PWA Setup

## Archivos que necesitás subir a tu servidor

```
/
├── index.html       ✅ (ya incluye el código PWA)
├── manifest.json    ✅
├── sw.js            ✅
├── icon-192.png     ⚠️  (tenés que crearlo)
└── icon-512.png     ⚠️  (tenés que crearlo)
```

---

## ⚠️ Crear los íconos (obligatorio)

Necesitás dos imágenes PNG con el ícono de tu app:

**Opción rápida (gratis):**
1. Entrá a https://favicon.io/favicon-generator/
2. Escribí 🎰 o las iniciales de tu app
3. Descargá y renombrá a `icon-192.png` y `icon-512.png`

**Opción con tu logo:**
1. Entrá a https://www.pwabuilder.com/imageGenerator
2. Subí tu logo y descargá los tamaños

---

## ✅ Requisito: HTTPS

Tu web DEBE estar en HTTPS para que la PWA funcione.
Servicios gratuitos con HTTPS incluido:
- **Vercel** → vercel.com (recomendado)
- **Netlify** → netlify.com
- **GitHub Pages** → pages.github.com
- **Cloudflare Pages** → pages.cloudflare.com

---

## 📱 Cómo se ve para el usuario

### Android (Chrome/Edge)
1. Abre el link desde WhatsApp/Telegram
2. Aparece un banner dorado: **"INSTALAR APP"**
3. Toca instalar → el ícono aparece en la pantalla
4. Desde ahí en adelante abre **sin browser** 🎉

### iPhone (Safari)
1. Abre el link en Safari (no Chrome)
2. Aparece un tip con instrucciones:
   → Botón compartir → "Agregar a pantalla de inicio"
3. Desde ahí abre como app nativa

---

## 🔧 Probar localmente

```bash
# Instalar un servidor local con HTTPS
npx serve . -s

# O con Python
python3 -m http.server 8080
```

Luego entrá a `http://localhost:8080` en Chrome y abrí DevTools → Application → Manifest para verificar.
