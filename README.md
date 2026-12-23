# Wallet UNSAAC — Sesión 3
Flutter: Firebase Authentication (correo/contraseña), persistencia mediante `authStateChanges`, AuthBloc, AuthGate, registro, login y logout.

## Abrir en Android Studio
1. Extrae el ZIP.
2. Android Studio > Open > selecciona la carpeta `Wallet_UNSAAC_Sesion03`.
3. Espera la sincronización y ejecuta `flutter pub get`.
4. Selecciona un emulador o teléfono y ejecuta `lib/main.dart`.

## Firebase real
- En Firebase Console crea/selecciona proyecto.
- Authentication > Sign-in method > habilita Email/Password.
- Registra aplicación Android usando el `applicationId` de `android/app/build.gradle` o `build.gradle.kts`.
- Descarga `google-services.json` y colócalo en `android/app/`.
- Sigue el asistente oficial de Firebase Flutter para aplicar Google Services y configuración nativa. Luego `Firebase.initializeApp()` usa esa configuración.
- Si Firebase no está configurado o no inicializa, la app usa el repositorio local de demostración.

## Demo local
Correo: `estudiante@unsaac.edu.pe`
Contraseña: `wallet123`
El repositorio local es solo demostrativo, no es almacenamiento persistente ni autenticación de producción.

## Comandos
```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
