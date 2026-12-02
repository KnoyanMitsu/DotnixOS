function reboot-windows
    echo "Mengatur boot selanjutnya ke Windows..."
    sudo efibootmgr -n 0000 >/dev/null
    echo "Restarting..."
    sudo systemctl reboot
end
