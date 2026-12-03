# Hosts

Repo ini dipakai di dua mesin. Bagian yang **sama** ada di `../modules/`,
bagian yang **beda per mesin** ada di folder masing-masing.

| Host | Mesin | File |
|---|---|---|
| `mac` | MacBookPro12,1 (Intel Broadwell) | `mac/default.nix`, `mac/hardware-configuration.nix` |
| `msi` | MSI (Intel, root ext4 + `/home` + `/mnt/data` NTFS) | `msi/default.nix`, `msi/hardware-configuration.nix` |

## File hardware tidak di-commit

Semua `hardware-configuration.nix` (UUID disk, partisi, dsb.) masuk
`.gitignore` dan **tidak pernah di-commit**.

Konsekuensinya: flake biasa (`--flake /etc/nixos`) hanya melihat file yang
di-track Git, jadi file hardware yang di-ignore tidak akan terbaca. Karena itu
pakai referensi `path:`, yang membaca langsung isi folder:

```bash
sudo nixos-rebuild switch --flake path:/etc/nixos#mac
```

Tanpa `path:` akan muncul error seperti:

```
Path 'hosts/mac' in the repository "/etc/nixos" is not tracked by Git.
```

## Perintah rebuild

Di Mac:

```bash
sudo nixos-rebuild switch --flake path:/etc/nixos#mac
```

Di MSI:

```bash
sudo nixos-rebuild switch --flake path:/etc/nixos#msi
```

`#mac` / `#msi` boleh dihilangkan kalau `networking.hostName` sudah sesuai
(flake `path:` tetap dipakai karena alasan di atas):

```bash
sudo nixos-rebuild switch --flake path:/etc/nixos
```

## Kalau hardware berubah / install ulang

Generate ulang hardware config **di mesin yang bersangkutan**, lalu timpa file
host-nya:

```bash
sudo nixos-generate-config --show-hardware-config > /etc/nixos/hosts/mac/hardware-configuration.nix
# atau
sudo nixos-generate-config --show-hardware-config > /etc/nixos/hosts/msi/hardware-configuration.nix
```

## Menambah host baru

1. `mkdir -p hosts/<nama>`
2. Generate `hosts/<nama>/hardware-configuration.nix` (otomatis di-ignore).
3. Buat `hosts/<nama>/default.nix` berisi `imports = [ ./hardware-configuration.nix ];`,
   `networking.hostName`, dan setting khas mesin itu.
4. Tambahkan `nama = mkHost "nama";` di `flake.nix`.
5. `git add hosts/<nama>/default.nix flake.nix` (jangan tambahkan file hardware).

## Catatan

`../hardware-configuration.nix` di root repo adalah file lama (sebelum
refactor) dan sudah **tidak di-import** oleh konfigurasi mana pun. Isinya masih
sama dengan versi MSI. Boleh dihapus kapan-kapan, tapi penghapusannya akan
tercatat sebagai perubahan Git.
