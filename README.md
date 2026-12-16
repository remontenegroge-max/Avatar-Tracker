# 🎭 Avatar Tracker

**Visor y controlador de avatares 3D/VRM en el navegador** — Carga tu avatar `.vrm` o `.glb`, controla poses, expresiones faciales, blendshapes, huesos, animaciones y cámara. Todo en una sola página, sin instalación.

## ✨ Características

| Categoría | Funciones |
|-----------|-----------|
| **Carga** | Arrastra `.vrm`, `.glb`, `.gltf` (hasta 50MB) |
| **Pose** | Rotación raíz, posición, escala, presets (de pie, sentado, acostado, T-pose), control por hueso individual |
| **Expresiones** | 12 presets (feliz, triste, enojado, sorpresa, guiño, etc.) + control granular de 50+ blendshapes VRM |
| **Cara** | Control ocular (horizontal/vertical/parpadeo), boca (abrir/sonrisa/forma), auto-parpadeo |
| **Animación** | Reproduce animaciones GLTF, control de velocidad, loop, play/pause/stop |
| **Cámara** | Órbita / Primera persona / Fija, FOV, distancia, auto-rotar, vistas guardadas |
| **Iluminación** | 5 skyboxes (estudio, exterior, cyberpunk, cálido, frío), luces clave/relleno/contorno/ambiente |
| **Export** | VRM 1.0, GLB, glTF, JSON de pose/blendshapes/cámara |
| **Render** | ACES tone mapping, Bloom, SSAA, SMAA, FXAA, Outline, Sombras PCF suave |
| **Ajustes** | Exposición, contraste, saturación, color fondo, calidad auto, FPS limit |

## 🚀 Uso rápido

```bash
# Opción 1: Servidor local (recomendado)
npx serve .
# o
python -m http.server 8080

# Opción 2: Abrir directo (algunos navegadores bloquean CORS para loaders)
# Abre index.html directamente en Chrome/Edge/Firefox
```

Luego abre `http://localhost:8080` (o el puerto que use tu servidor).

## 🎮 Controles

| Tecla | Acción |
|-------|--------|
| `⌘/Ctrl + O` | Cargar avatar |
| `⌘/Ctrl + E` | Exportar |
| `⌘/Ctrl + S` | Guardar vista de cámara |
| `R` | Reset pose |
| `F` | Encuadrar modelo |
| `Espacio` | Play/Pause animación |
| `1-9` | Expresiones rápidas (1=Neutral, 2=Feliz, 3=Triste...) |
| `C` | Centrar avatar |
| `Shift + S` | Captura de pantalla |
| `R` | Grabar video (máx 30s) |

### Ratón (en visor 3D)
- **Click + arrastrar** → Rotar cámara (órbita)
- **Shift + arrastrar** → Pan
- **Scroll** → Zoom
- **Click derecho** → Menú contextual del navegador

## 📁 Estructura de exportación

| Formato | Qué incluye |
|---------|-------------|
| `.vrm` | Avatar completo + VRM meta + blendshapes + huesos humanoides |
| `.glb` | Modelo + animaciones + materiales (binario) |
| `.gltf` | Modelo + animaciones (JSON + .bin) |
| `.json` (pose) | Rotación raíz, posición, escala, rotaciones por hueso |
| `.json` (blendshapes) | Todos los valores de blendshapes por nombre |
| `.json` (camera) | Posición, target, FOV, modo |

## 🛠️ Stack técnico

- **Three.js r165** (ESM via importmap + unpkg CDN)
- **GLTFLoader + VRMLoaderPlugin + DRACO + KTX2 + Meshopt**
- **Post-processing**: EffectComposer + SSAA + Outline + Bloom + SMAA + FXAA + ToneMapping
- **Controles**: OrbitControls (damping, auto-rotate)
- **Zero build** — Un solo `index.html` autocontenido

## 📦 Despliegue

### GitHub Pages
```bash
git add .
git commit -m "Deploy Avatar Tracker"
git push origin main
# Settings → Pages → Deploy from branch → main / root
```

### Netlify / Vercel / Cloudflare Pages
- Arrastrar carpeta → Deploy automático
- Funciona out-of-the-box (SPA estática)

## 🔧 Desarrollo local

```bash
# Si quieres modificar el código:
# 1. Edita index.html (todo en un archivo)
# 2. Recarga el navegador
# 3. No hay build step, no hay node_modules
```

## 🎨 Personalización

### Temas (edita `:root` en el CSS)
```css
:root {
  --accent: #58a6ff;      /* Color principal */
  --bg: #0d1117;          /* Fondo */
  --bg-panel: #1c2128;    /* Paneles */
  --border: #30363d;      /* Bordes */
  --success: #3fb950;     /* Verde */
  --warning: #d29922;     /* Amarillo */
  --danger: #f85149;      /* Rojo */
}
```

### Añadir expresiones personalizadas
En `populateExpressionPresets()` (línea ~4000 del script):
```javascript
const expressions = [
  { id: 'miExpresion', name: 'Mi Cara', blends: { 'miBlendshape': 1 } },
  // ...
];
```

### Añadir skyboxes personalizados
En `changeSkybox()` y funciones `setup*Lighting()` (línea ~5000).

## 📱 Móvil / Tablet
- Controles táctiles: palanca izquierda (mover), arrastrar derecha (mirar)
- Botones contextuales según modo (hablar, hackear, tablet, tienda)
- Responsive: sidebar colapsable, toolbar fija

## ⚡ Rendimiento

| Hardware | Esperado |
|----------|----------|
| Intel Iris Xe / AMD 780M | 60 FPS @ 1080p |
| GTX 1650 / RX 580 | 120 FPS @ 1440p |
| RTX 3060+ | 144 FPS @ 4K |

**Auto-quality**: Si FPS < 30, baja resolución de render automáticamente.

## 📄 Licencia

MIT — Úsalo libremente, comercial o personal.

## 🙏 Créditos

- **Three.js** team — Motor 3D
- **VRM Consortium** — Especificación VRM
- **Khronos Group** — glTF/GLB
- **Unpkg** — CDN para módulos ESM
- **Google Fonts** — Space Grotesk + JetBrains Mono

---

**¿Bugs? ¿Ideas?** Abre un issue en GitHub. ¡PRs bienvenidos! 🎭