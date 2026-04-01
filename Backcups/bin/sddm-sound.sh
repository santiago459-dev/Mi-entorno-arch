#!/usr/bin/env bash
AUDIO_DEV="${AUDIO_DEV:-hw:0,0}"
AUDIO_FILE="${AUDIO_FILE:-/usr/share/sounds/lofi.wav}"
DELAY="${DELAY:-3}"
FLAG_FILE="/tmp/.sddm_active"

echo "[$(date)] Script iniciado" >> /tmp/sddm-sound.log

echo "true" > "$FLAG_FILE"

# Esperar dispositivo de sonido
for i in {1..10}; do
    if aplay -l | grep -q "^card "; then
        echo "Tarjeta encontrada en intento $i" >> /tmp/sddm-sound.log
        break
    fi
    echo "Esperando tarjeta... ($i)" >> /tmp/sddm-sound.log
    sleep 1
done

# Espera inicial
sleep "$DELAY"

# Reproduce sonido si existe
if [[ -f "$AUDIO_FILE" ]]; then
    echo "Reproduciendo: $AUDIO_FILE" >> /tmp/sddm-sound.log
    aplay -D "$AUDIO_DEV" "$AUDIO_FILE" >> /tmp/sddm-sound.log 2>&1
else
    echo "Archivo no encontrado: $AUDIO_FILE" >> /tmp/sddm-sound.log
fi

echo "Finalizando script" >> /tmp/sddm-sound.log
rm -f "$FLAG_FILE"
exit 0

