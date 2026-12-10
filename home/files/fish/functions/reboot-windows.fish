function reboot-windows
    echo "Mengatur boot selanjutnya ke Windows..."
    if sudo efibootmgr -n 0000 >/dev/null
        echo "Restarting..."
        sudo systemctl reboot
    else
        echo "Gagal mengatur boot entry."
    end
end

