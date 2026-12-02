if status is-interactive
    # Commands to run in interactive sessions can go here

    # history
    set -U fish_history default
    set -gx HISTSIZE 20000
    set -gx SAVEHIST 20000
    set -gx ARIA2_DIR "$HOME/Downloads"
    # aliases
    alias ls "eza --icons always"
    alias ll "eza --long --no-filesize --no-user --time-style=long-iso --icons"

    alias rip "rip --graveyard $HOME/graveyard"

    alias hib "systemctl hibernate"
    alias sus "systemctl suspend"
    alias man tldr
    alias cat bat
    alias view "kitty +kitten icat"
    alias snpm "npm run dev"
    # fastfetch

    # PATH additions
    set -gx PATH $HOME/.config/emacs/bin $PATH
    set -gx PATH $HOME/.cargo/bin $PATH
    set -gx PATH $HOME/scripts/bin $PATH
    set -gx PATH $HOME/.local/bin $PATH

    # vim bindings
    fish_vi_key_bindings

end

# Function utama: aget
# Download file biasa (HTTP/HTTPS/FTP) dengan 5 koneksi paralel
# --------------------------------------------------------
function aget --description "Download file dengan aria2c (5 koneksi paralel)"
    if test (count $argv) -lt 1
        echo "Pemakaian: aget <url> [url2] [url3] ..."
        return 1
    end

    aria2c \
        --dir="$ARIA2_DIR" \
        --max-connection-per-server=5 \
        --split=5 \
        --min-split-size=1M \
        --continue=true \
        --max-concurrent-downloads=5 \
        --max-tries=0 \
        --retry-wait=3 \
        --file-allocation=none \
        --summary-interval=1 \
        $argv
end

# --------------------------------------------------------
# Function khusus torrent: atorrent
# Download dari file .torrent atau magnet link
# --------------------------------------------------------
function atorrent --description "Download torrent/magnet dengan aria2c"
    if test (count $argv) -lt 1
        echo "Pemakaian: atorrent <file.torrent | magnet-link>"
        return 1
    end

    aria2c \
        --dir="$ARIA2_DIR" \
        --seed-time=0 \
        --bt-max-peers=100 \
        --bt-request-peer-speed-limit=1M \
        --max-connection-per-server=5 \
        --split=5 \
        --continue=true \
        --max-concurrent-downloads=5 \
        --file-allocation=none \
        --enable-dht=true \
        --enable-peer-exchange=true \
        --summary-interval=1 \
        $argv
end

# --------------------------------------------------------
# Function: adl
# Download banyak link sekaligus dari file list (list.txt)
# Format list.txt: satu URL per baris
# --------------------------------------------------------
function adl --description "Download banyak file dari list.txt via aria2c"
    if test (count $argv) -lt 1
        echo "Pemakaian: adl <list.txt>"
        return 1
    end

    aria2c \
        --dir="$ARIA2_DIR" \
        --input-file="$argv[1]" \
        --max-connection-per-server=5 \
        --split=5 \
        --continue=true \
        --max-concurrent-downloads=5 \
        --file-allocation=none \
        --summary-interval=1
end

# --------------------------------------------------------
# Alias singkat (opsional, biar makin cepat ngetiknya)
# --------------------------------------------------------
abbr -a a5 aget
abbr -a at atorrent
function prime-run
    env __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia $argv
end

function zink-run
    env GALLIUM_DRIVER=zink MESA_LOADER_DRIVER_OVERRIDE=zink __GLX_VENDOR_LIBRARY_NAME=mesa VK_DRIVER_FILES=/usr/share/vulkan/icd.d/nouveau_icd.x86_64.json $argv
end


# PATH tambahan (pakai $HOME supaya tidak terikat path lama)
fish_add_path $HOME/.local/bin
fish_add_path $HOME/.lmstudio/bin
fish_add_path $HOME/.opencode/bin
