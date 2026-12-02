# Compilar la app para iOS (Capacitor 7)

> Guía para generar el proyecto iOS y compilarlo. Probada para el repo
> ForkliftManager (Capacitor 7, appId `com.shelser.montacontrol`).

## Requisitos

- macOS **Sequoia 15.6+** (Xcode 26 lo exige; Apple ya no acepta builds con
  Xcode anterior desde abril de 2026).
- **Xcode 26** (App Store o https://developer.apple.com/download/all/).
  Xcode 26.4+ pide macOS Tahoe, así que instala 26.3 como máximo en Sequoia.
- Node.js 20+.
- Un iPhone (iOS 16+) para probar en dispositivo, o el simulador.
- Cuenta Apple: gratis para probar en tu propio iPhone (la app caduca a los
  7 días); **Apple Developer Program ($99 USD/año)** para TestFlight y App Store.

## 1. Preparar la Mac

```bash
sudo xcode-select -s /Applications/Xcode.app
sudo xcodebuild -license accept
xcodebuild -runFirstLaunch
```

Verifica:

```bash
xcodebuild -version     # debe decir Xcode 26.x
node -v                 # v20 o superior
```

## 2. Generar el proyecto iOS

```bash
git clone https://github.com/d4r005/ForkliftManager.git
cd ForkliftManager
npm install
npm run build

# Agregar la plataforma iOS. Se recomienda Swift Package Manager (evita
# CocoaPods, que en Macs con OpenCore suele dar problemas de Ruby/gemas):
npx cap add ios --packagemanager SPM
```

Si prefieres CocoaPods: `brew install cocoapods` y luego `npx cap add ios`.

A partir de aquí, cada vez que cambie el código web:

```bash
npm run ios     # build + cap sync ios + abre Xcode
```

## 3. Firmar y correr en Xcode

1. Abre `ios/App/App.xcodeproj`.
2. Selecciona el target **App** → pestaña **Signing & Capabilities**:
   - Marca **Automatically manage signing**.
   - **Team**: tu Apple ID (Personal Team si es gratis).
   - **Bundle Identifier**: `com.shelser.montacontrol` (si choca, agrega un
     sufijo, p. ej. `.dev`).
3. Conecta el iPhone por USB y actívalo:
   - En el iPhone: Ajustes → Privacidad y seguridad → **Modo de desarrollador**.
   - Confía en la computadora cuando lo pida.
4. En Xcode elige el dispositivo arriba y presiona **Run** (▶).
5. Primera vez en el iPhone: Ajustes → General → VPN y administración de
   dispositivos → confiar en tu certificado de desarrollador.

## 4. TestFlight / App Store (requiere cuenta de pago)

1. Crea la app en App Store Connect con el mismo bundle id.
2. En Xcode: **Product → Archive**.
3. **Distribute App → App Store Connect → Upload**.
4. En App Store Connect → TestFlight, agrega testers; para publicar, envía a
   revisión.

## Notas para MacBook con OpenCore Legacy Patcher

- Xcode 26 funciona en Sequoia no soportado, pero los builds son lentos en
  CPU de 2015 (10–20 min). El simulador puede ir con tirones por el parche
  de gráficos; probar en iPhone real es más confiable.
- No actualices a Tahoe con OCLP para este proyecto: Xcode 26.4+ y el flujo
  actual están pensados para Sequoia 15.6–15.7.
- Si el App Store no te deja instalar Xcode, descarga el .xip desde
  developer.apple.com (requiere Apple ID, sin costo).
