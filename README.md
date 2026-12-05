# Faltas y Pedidos

App instalable (PWA) para tomar stock por proveedor con lector de código de barras, enviar las faltas a casa central, pedir al proveedor e imprimir etiquetas. Los datos se sincronizan entre todos los celulares con **Supabase**.

© 2026 Desarrollado por Silva Jonás

## Archivos

| Archivo | Para qué sirve |
|---|---|
| `index.html` | La app completa |
| `config.js` | Tus datos de Supabase (lo único que editás) |
| `manifest.json`, `sw.js`, `icon-*.png`, `apple-touch-icon.png` | Lo que la hace instalable y le permite abrir sin internet |
| `supabase.sql` | Crea la tabla de la app en tu proyecto existente |
| `datos-iniciales.sql` | Carga tus usuarios (Agustina, Iván, Mauro) y sucursales |

## 1. Supabase (proyecto que ya tenés)

No crea un proyecto nuevo ni toca nada de lo que ya tenés: solo agrega una tabla `fyp_docs` y sus permisos, todo con prefijo `fyp_`.

1. Entrá a tu proyecto → **SQL Editor** → **New query**.
2. Pegá el contenido de `supabase.sql` → **Run**.
3. Nueva query: pegá `datos-iniciales.sql` → **Run**.
4. Andá a **Project Settings → API** y copiá:
   - **Project URL**
   - la clave pública **anon** (o **publishable**). Nunca la `service_role` / `secret`.

## 2. config.js

Abrí `config.js` y reemplazá los dos valores:

```js
window.FYP_CONFIG = {
  supabaseUrl: 'https://xxxxxxxx.supabase.co',
  supabaseKey: 'eyJhbGciOi...'
};
```

## 3. GitHub Pages

1. Creá un repositorio nuevo (por ejemplo `faltas-y-pedidos`).
2. Subí **todos** los archivos (Add file → Upload files). El archivo del despertador se crea aparte: Add file → Create new file, nombre `.github/workflows/mantener-activo.yml`, pegás su contenido y guardás.
3. **Settings → Pages → Build and deployment**: Source *Deploy from a branch*, Branch `main` / `(root)` → **Save**.
4. En 1 o 2 minutos queda en `https://TU-USUARIO.github.io/faltas-y-pedidos/`.

## 4. Instalar en los celulares

Abrí el enlace en Chrome (Android) o Safari (iPhone). Al abrir aparece el aviso para instalar; en Android el botón instala directo, en iPhone muestra los pasos (Compartir → Agregar a inicio).

## Accesos

- **Administrador**: PIN `2011`.
- Usuarios migrados: Agustina (RRHH, las dos sucursales), Iván (La Falda), Mauro (Buscapies). Los tres tienen PIN `1234`: cambialos desde Admin → Usuarios.

## Bueno saber

- **Sin internet**: la app abre igual y sigue contando. Los cambios quedan "por subir" (lo dice arriba a la derecha) y se suben solos cuando vuelve la conexión.
- **Actualizar la app**: reemplazá `index.html` en GitHub. Los celulares toman la versión nueva la próxima vez que la abren con internet.
- **Plan gratis de Supabase**: un proyecto con poca actividad durante 7 días se pausa. Para que no pase aunque estén 10 días o más sin tomar stock, el archivo `.github/workflows/mantener-activo.yml` hace una consulta a la base cada 3 días desde GitHub, solo. Para probarlo: pestaña **Actions** del repositorio → *Mantener Supabase activo* → **Run workflow**. Si igual se pausara, se reactiva desde el panel de Supabase con **Resume project**, sin perder datos.
- **Seguridad**: la clave pública queda visible en la página, así que quien tenga el enlace y sepa usarla podría leer los datos (incluidos los PIN). Compartí el enlace solo con el equipo. Más adelante se puede reforzar con funciones del lado del servidor.
