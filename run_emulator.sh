#!/bin/bash
# Script para lanzar Android Emulator con aceleración GPU NVIDIA/Intel

# Nombre de tu AVD (ajústalo al que tengas creado en Android Studio)
AVD_NAME="Pixel_6"

# Ruta al SDK (ajusta si lo tienes en otro sitio)
ANDROID_SDK="$HOME/Android/Sdk"

# Detectar GPU activa
GPU_VENDOR=$(lspci | grep -i 'VGA' | grep -i 'NVIDIA\|Intel')

echo "GPU detectada: $GPU_VENDOR"

# Configuración general de OpenGL/Vulkan
export LIBGL_ALWAYS_SOFTWARE=0
export MESA_GL_VERSION_OVERRIDE=4.5
export MESA_GLSL_VERSION_OVERRIDE=450

# Selección de modo según GPU
if echo "$GPU_VENDOR" | grep -qi "NVIDIA"; then
    echo "Usando NVIDIA RTX para aceleración gráfica..."
    GPU_MODE="host"
elif echo "$GPU_VENDOR" | grep -qi "Intel"; then
    echo "Usando Intel iGPU para aceleración gráfica..."
    GPU_MODE="host"
else
    echo "GPU no reconocida, usando SwiftShader (software)..."
    GPU_MODE="swiftshader_indirect"
fi

# Lanzar emulador con opciones optimizadas
"$ANDROID_SDK/emulator/emulator" \
  -avd "$AVD_NAME" \
  -gpu "$GPU_MODE" \
  -qemu -enable-kvm \
  -no-snapshot \
  -no-boot-anim \
  -verbose
