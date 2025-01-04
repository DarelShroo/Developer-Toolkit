#!/bin/bash

# Deshabilitar suspensión en AC y batería
gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-ac-type 'nothing'
gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-battery-type 'nothing'

# Deshabilitar apagado automático de la pantalla
gsettings set org.gnome.desktop.session idle-delay 0

# Evitar suspensión al cerrar la tapa del portátil
gsettings set org.gnome.settings-daemon.plugins.power lid-close-ac-action 'nothing'
gsettings set org.gnome.settings-daemon.plugins.power lid-close-battery-action 'nothing'

# Deshabilitar suspensión en el sistema (para entornos sin GNOME)
if [ -f /etc/systemd/logind.conf ]; then
    sudo sed -i 's/^#*HandleLidSwitch=.*$/HandleLidSwitch=ignore/' /etc/systemd/logind.conf
    sudo sed -i 's/^#*HandleLidSwitchDocked=.*$/HandleLidSwitchDocked=ignore/' /etc/systemd/logind.conf
    sudo sed -i 's/^#*IdleAction=.*$/IdleAction=ignore/' /etc/systemd/logind.conf
    sudo systemctl restart systemd-logind
fi

echo "Configuración aplicada. El sistema no se suspenderá ni apagará la pantalla."
