# Mi Rutina Semanal — PWA

App de checklist diario para tu rutina (proyectos, gym, curso, lectura, etc.), con racha estilo TikTok y calendario de progreso.

## Desplegar en Vercel

### Opción A — Arrastrar y soltar (más rápido, sin GitHub)
1. Entra a https://vercel.com/new
2. Busca la opción de subir una carpeta ("Deploy" → arrastra esta carpeta completa, o usa el botón de subir proyecto sin Git)
3. Vercel detecta que es un sitio estático y lo despliega solo
4. Te da una URL tipo `https://tu-proyecto.vercel.app`

### Opción B — Con GitHub (recomendado si vas a seguir editando)
1. Crea un repo nuevo en GitHub y sube estos archivos:
   ```
   git init
   git add .
   git commit -m "Mi rutina PWA"
   git branch -M main
   git remote add origin https://github.com/TU_USUARIO/mi-rutina.git
   git push -u origin main
   ```
2. Entra a https://vercel.com/new, conecta tu cuenta de GitHub
3. Selecciona el repo — Vercel lo detecta como sitio estático (no necesita build command)
4. Dale "Deploy"

### Opción C — Vercel CLI
```
npm install -g vercel
cd mi-rutina-pwa
vercel
```
Sigue las instrucciones en pantalla (te pedirá loguearte la primera vez).

## Instalar en tu iPhone (agregar a pantalla de inicio)
1. Abre la URL de Vercel en **Safari** (tiene que ser Safari, no Chrome, para que funcione como PWA en iOS)
2. Toca el botón de compartir (el cuadro con la flecha hacia arriba)
3. Baja y toca "Agregar a pantalla de inicio"
4. Dale un nombre y toca "Agregar"

Ya te va a quedar como un ícono más en tu celular, y abre en pantalla completa sin la barra de Safari.

## Notas técnicas
- Los datos (tus checks y actividades personalizadas) se guardan en **Supabase** (Postgres en la nube) — se sincronizan entre cualquier dispositivo donde abras la app.
- Antes de desplegar, corre `supabase_schema.sql` en el SQL Editor de tu proyecto de Supabase para crear las tablas.
- **Si ya tenías la app funcionando antes de este cambio**, corre también `migration_v2.sql` y `migration_v3.sql` una sola vez cada uno — agregan las columnas nuevas (cancelar actividad, emoji, notas) sin borrar tus datos existentes.
- **Autenticación con Google:** sigue `migration_v4_auth.sql` paso a paso (tiene instrucciones dentro) para agregar login y que cada usuario vea solo sus propios datos. Necesitas configurar el proveedor de Google en Supabase primero — ver instrucciones que te dio Claude en el chat.
- **Multi-usuario (horario en blanco para nuevos usuarios):** sigue `migration_v5_multiuser.sql` — convierte tu horario (antes escrito en el código) en tus propias actividades guardadas en la base de datos, y ajusta la tabla para que cada usuario nuevo empiece sin actividades predefinidas.
- **Panel de administrador:** corre `migration_v6_admin.sql` para poder ver, solo tú (ivan.rodriguez.jaramillo@gmail.com), la lista de usuarios registrados y cuántas actividades ha agregado cada uno. Aparece un botón "👑 Ver usuarios" en tu pantalla de inicio que no ven los demás usuarios.
- La URL y la key pública de Supabase están directamente en `index.html` (son seguras de exponer en el navegador; el control de acceso real vive en las políticas de RLS de las tablas, no en ocultar la key).
- El Service Worker (`sw.js`) cachea los archivos estáticos para que la app cargue offline, pero necesitas conexión para leer/guardar tus checks (viven en Supabase, no local).
- El tema claro/oscuro se guarda en `localStorage` (es solo una preferencia visual, no tus datos).
