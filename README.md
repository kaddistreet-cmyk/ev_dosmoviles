# Comentarios de Series · Prueba 2 (Aplicaciones Móviles III)

App Flutter con 5 pantallas: Welcome, Login, Registro, Comentarios y Lista de series.
- Seguridad: Firebase Authentication (correo y contraseña).
- Almacenamiento: Firebase Realtime Database, nodo `comentarios/<uid>/<id>`.
- API (Categoría 2 → Series): https://jritsqmet.github.io/web-api/series.json

## Cómo ejecutarla
1. En la consola de Firebase: habilitar **Authentication → Correo electrónico/contraseña**
   y crear **Realtime Database** con las reglas de `database.rules.json`.
2. Copiar `.env.example` como `.env` y llenar los datos de la app Web de Firebase.
3. `flutter pub get` y `flutter run -d chrome`.
