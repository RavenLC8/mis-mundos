# 🌸 Mis Mundos

Mi bitácora de animes, mangas, series, películas, musicales y documentales: lo que veo, lo que siento, lo que me quedó.

Esta versión funciona fuera de Claude:

- **GitHub Pages** muestra la página.
- **Supabase** guarda tus datos y tus imágenes, protegidos con tu contraseña.
- Lo que haces en el celular aparece en la compu y al revés.

---

## Antes de empezar

Necesitas tres cosas, todas gratis:

1. Una cuenta de **GitHub**: https://github.com
2. Una cuenta de **Supabase**: https://supabase.com (puedes entrar con tu cuenta de GitHub)
3. Unos **30 a 45 minutos** la primera vez

> 💡 Los nombres de los botones pueden variar un poco si GitHub o Supabase cambian su diseño. Si algo no aparece igual, busca la opción con un nombre parecido.

---

## Paso 1 · Crear tu proyecto en Supabase

1. Entra a https://supabase.com y toca **Start your project** / **New project**.
2. Ponle de nombre **mis-mundos**.
3. Inventa una **contraseña de base de datos** y guárdala en un lugar seguro. No es la misma que usarás para entrar a la app.
4. En **Region**, elige **South America (São Paulo)**, que es la más cercana a Lima.
5. Toca **Create new project** y espera 1 o 2 minutos a que termine.

## Paso 2 · Preparar la base de datos

1. En el menú de la izquierda de Supabase, entra a **SQL Editor**.
2. Toca **New query**.
3. Abre el archivo **`supabase-setup.sql`**, copia **todo** su contenido y pégalo.
4. Toca **Run**. Debe decir **Success** ✅.

Esto crea tu bitácora privada, la carpeta privada de imágenes y la tabla del latido.

## Paso 3 · Copiar tus dos claves a `config.js`

1. En Supabase, entra a **Project Settings** (el engranaje) → **API Keys** (o **Data API**).
2. Copia la **Project URL**. Se ve así: `https://abcdefgh.supabase.co`
3. Copia la clave **Publishable key** (empieza con `sb_publishable_…`). Si no aparece, usa la clave **anon public**.
4. Abre el archivo **`config.js`** con el Bloc de notas y reemplaza:
   - `https://TU-PROYECTO.supabase.co` → tu Project URL
   - `TU-CLAVE-PUBLICA` → tu clave pública
5. Guarda el archivo.

> ⚠️ **Nunca** pongas en `config.js` la clave **secret** ni la **service_role**. Esas sí son secretas. La clave pública está hecha para verse: lo que protege tus datos es tu contraseña y las reglas de la base de datos.

## Paso 4 · Subir la app a GitHub

1. Entra a https://github.com y toca **New** (nuevo repositorio).
2. Nombre: **mis-mundos**. Visibilidad: **Public** (GitHub Pages gratis lo necesita; tus datos no están aquí, están en Supabase).
3. Toca **Create repository**.
4. Toca **uploading an existing file** y arrastra estos archivos:
   - `index.html`
   - `config.js` (ya con tus claves)
   - `supabase-setup.sql`
   - `latido.txt`
   - `README.md`
5. Toca **Commit changes**.
6. Ahora crea el archivo del latido, que va en una carpeta oculta:
   - Toca **Add file → Create new file**.
   - En el nombre escribe exactamente: `.github/workflows/latido.yml`
   - Pega el contenido del archivo **`latido.yml`** que viene suelto en el zip. Es una copia del que está en la carpeta oculta `.github/workflows`.
   - Toca **Commit changes**.

## Paso 5 · Encender la página

1. En tu repositorio, entra a **Settings → Pages**.
2. En **Source** elige **Deploy from a branch**.
3. En **Branch** elige **main** y la carpeta **/ (root)**. Toca **Save**.
4. Espera 1 o 2 minutos y recarga. Arriba aparecerá tu link, algo como:
   **`https://TU-USUARIO.github.io/mis-mundos/`**

Guarda ese link: esa es tu app.

## Paso 6 · Decirle a Supabase cuál es tu link

Sin esto, los correos de confirmación no te devuelven a la app.

1. En Supabase: **Authentication → URL Configuration**.
2. En **Site URL** pega tu link: `https://TU-USUARIO.github.io/mis-mundos/`
3. En **Redirect URLs** toca **Add URL** y pega el mismo link.
4. Guarda.

## Paso 7 · Crear tu cuenta en la app

1. Abre tu link.
2. Toca **Crear mi cuenta**, escribe tu correo y una contraseña (mínimo 8 caracteres; mejor una frase que solo tú recuerdes).
3. Revisa tu correo, incluido el spam, y toca el enlace de confirmación de Supabase.
4. Vuelve a la app y entra. ¡Listo! 🌸

## Paso 8 · Cerrar el registro (¡importante!)

Para que **nadie más** pueda crear una cuenta en tu app:

1. En Supabase: **Authentication → Sign In / Providers** (en algunas versiones, **Authentication → Settings**).
2. Desactiva **Allow new users to sign up**.
3. Guarda.

Tu cuenta sigue funcionando; solo se cierran las puertas a cuentas nuevas.

## Paso 9 · Activar el latido

El latido evita que Supabase pause tu proyecto cuando pasa una semana sin uso.

1. En GitHub, en tu repositorio: **Settings → Secrets and variables → Actions**.
2. Toca **New repository secret** dos veces para crear:
   - Nombre `SUPABASE_URL` → valor: tu Project URL
   - Nombre `SUPABASE_ANON_KEY` → valor: tu clave pública
3. Entra a la pestaña **Actions**. Si pregunta, toca **I understand my workflows, go ahead and enable them**.
4. Elige **Latido de Mis Mundos → Run workflow** para probarlo. Si sale con ✅ verde, funciona.

A partir de ahí despierta a Supabase cada 3 días, solo, y anota la fecha en `latido.txt`.

## Paso 10 · Tenerla como app en el celular

- **Android (Chrome):** abre tu link → menú ⋮ → **Agregar a pantalla principal**.
- **iPhone (Safari):** abre tu link → botón compartir → **Agregar a inicio**.

Inicias sesión una vez en cada dispositivo y la app te recuerda.

---

## Pasar tus datos desde la versión en Claude

1. En la versión de Claude: **Respaldo → Copiar respaldo**.
2. En la nueva versión: **Respaldo → Restaurar desde un respaldo** → pega → **Reemplazar todo**.

Las imágenes que subiste en Claude no se pasan; súbelas de nuevo.

---

## Si algo sale mal

| Lo que ves | Qué hacer |
|---|---|
| "Falta conectar tu base de datos" | Revisa que `config.js` tenga tu URL y tu clave (paso 3) y que lo hayas subido a GitHub. |
| El correo de confirmación te lleva a una página que no carga | Revisa el paso 6: el link debe ser exactamente el de tu app, con `/` al final. |
| "Correo o contraseña incorrectos" | Usa **¿Olvidaste tu contraseña?** para crear una nueva. |
| "Primero confirma tu cuenta" | Busca el correo de Supabase, también en spam. |
| La app dice que no hay conexión | Revisa tu internet. Si Supabase pausó tu proyecto, entra a supabase.com y toca **Resume / Restore project**. |
| El latido sale con ❌ rojo | Revisa que los dos secrets (paso 9) estén escritos exactamente así y sin espacios. |
| Los cambios de un dispositivo no aparecen en el otro | Recarga la página. La app también revisa sola cada 2 minutos y cada vez que vuelves a la pestaña. |

---

## Cuidar tu app

- **Descarga un respaldo** de vez en cuando: **Respaldo → Descargar respaldo (.json)**.
- **Guarda los originales** de tus imágenes importantes en tu celular o compu.
- **Nunca subas** tus respaldos ni archivos personales a este repositorio, porque es público.
- Para mejorar la app, pide los cambios y reemplaza solo `index.html` en GitHub. **No** reemplaces `config.js`, que tiene tus claves.

### Límites del plan gratis de Supabase

500 MB de base de datos (tus textos ocupan muy poco) y 1 GB para imágenes (miles de fotos). Sin el latido, el proyecto se pausa tras 7 días sin uso; tus datos no se borran y se reactiva desde supabase.com.
