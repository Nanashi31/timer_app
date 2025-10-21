@echo off
REM ============================================================
REM  setup_launcher_icons.bat
REM  Flujo:
REM   0) Crear assets\icons y mover icono.jpg (si está en la raíz) -> assets\icons\icono.jpg
REM   1) flutter pub add flutter_launcher_icons
REM   2) Agregar bloque de configuracion al FINAL de pubspec.yaml (sin tocar dependencies)
REM   3) flutter pub get
REM   4) dart run flutter_launcher_icons
REM   5) flutter run
REM ============================================================

setlocal EnableExtensions EnableDelayedExpansion

REM --- Comprobación: debe existir pubspec.yaml
if not exist "pubspec.yaml" (
  echo [ERROR] No se encontro pubspec.yaml en el directorio actual.
  echo         Ejecuta este script desde la RAIZ del proyecto Flutter.
  exit /b 1
)

echo [INFO] Inicio: %DATE% %TIME%

REM ------------------------------------------------------------
REM 0) Preparar carpetas y mover/renombrar icono.jpg si existe
REM ------------------------------------------------------------
echo.
echo [PASO 0] Preparando estructura de assets\icons y moviendo icono.jpg (si aplica)

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "New-Item -ItemType Directory -Path 'assets\icons' -Force | Out-Null;"

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$src = 'icono.jpg';" ^
  "$dst = 'assets\icons\icono.jpg';" ^
  "if (Test-Path $src) {" ^
  "  if (Test-Path $dst) {" ^
  "    Write-Host '[INFO] Ya existe ' $dst ' ; no se sobreescribe.';" ^
  "  } else {" ^
  "    Move-Item -LiteralPath $src -Destination $dst;" ^
  "    Write-Host '[OK] Movido ' $src ' -> ' $dst;" ^
  "  }" ^
  "} else {" ^
  "  Write-Host '[INFO] No se encontro icono.jpg en la raiz; continuando...';" ^
  "}"

if not exist "assets\icons\icono.jpg" (
  echo [AVISO] No se encontro assets\icons\icono.jpg tras el paso 0.
  echo        Coloca tu icono ahi antes del PASO 4 para evitar errores.
)

REM ------------------------------------------------------------
REM 1) flutter pub add flutter_launcher_icons
REM ------------------------------------------------------------
echo.
echo [PASO 1] Ejecutando: flutter pub add flutter_launcher_icons
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "flutter pub add flutter_launcher_icons"
if errorlevel 1 (
  echo [ERROR] Fallo al ejecutar: flutter pub add flutter_launcher_icons
  exit /b 1
)

REM ------------------------------------------------------------
REM 2) Agregar bloque de configuracion al FINAL del pubspec.yaml
REM ------------------------------------------------------------
echo.
echo [PASO 2] Asegurando bloque de configuracion al FINAL de pubspec.yaml

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$path = 'pubspec.yaml';" ^
  "$content = Get-Content $path -Raw;" ^
  "$hasRootConfig = $content -match '(?m)^\s*flutter_launcher_icons:\s*$';" ^
  "if ($hasRootConfig) {" ^
  "  Write-Host '[INFO] Ya existe un bloque raiz flutter_launcher_icons:. No se duplica.';" ^
  "} else {" ^
  "  $block = \"`r`nflutter_launcher_icons:`r`n  android: \"\"launcher_icon\"\"`r`n  image_path: \"\"assets/icons/icono.jpg\"\"\";" ^
  "  Add-Content -Path $path -Value $block;" ^
  "  Write-Host '[OK] Bloque agregado al FINAL de pubspec.yaml';" ^
  "}"

if errorlevel 1 (
  echo [ERROR] No se pudo escribir en pubspec.yaml
  exit /b 1
)

REM ------------------------------------------------------------
REM 3) flutter pub get
REM ------------------------------------------------------------
echo.
echo [PASO 3] Ejecutando: flutter pub get
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "flutter pub get"
if errorlevel 1 (
  echo [ERROR] Fallo al ejecutar: flutter pub get
  exit /b 1
)

REM ------------------------------------------------------------
REM 4) Generar iconos
REM ------------------------------------------------------------
echo.
echo [PASO 4] Ejecutando: dart run flutter_launcher_icons
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "dart run flutter_launcher_icons"
if errorlevel 1 (
  echo [ERROR] Fallo al ejecutar: dart run flutter_launcher_icons
  echo         Verifica la ruta del icono y el formato del pubspec.yaml.
  exit /b 1
)

REM ------------------------------------------------------------
REM 5) flutter run (lanza la app en dispositivo/emulador)
REM ------------------------------------------------------------
echo.
echo [PASO 5] Ejecutando: flutter run
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "flutter run"
if errorlevel 1 (
  echo [ERROR] Fallo al ejecutar: flutter run
  echo         Asegurate de tener un emulador o dispositivo conectado (flutter devices).
  exit /b 1
)

echo.
echo [LISTO] Proceso completado. %DATE% %TIME%
exit /b 0
