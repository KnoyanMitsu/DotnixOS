# Nix Dot files for MSI and ALL of Mac (Intel)

Before using this repo make sure backup your `hardware-configuration.nix` cause UUID disk every device is diffrent

DM: Umbriel
Bar: Noctalia


## how to use

```bash
cd /etc/nixos
cp hardware-configuration.nix ~/
rm -rf .
git clone https://github.com/KnoyanMitsu/DotnixOS .
cp ~/hardware-configuration.nix hosts/msi/hardware-configuration.nix
sudo nixos-rebuild switch --flake /etc/nixos#msi # You can change folder later
```

## tree of this folder
``` txt
/etc/nixos
├── configuration.nix
├── flake.lock
├── flake.nix
├── .gitignore
├── .README.md.swp
│
├── home
│   ├── btop.nix
│   ├── default.nix
│   ├── fastfetch.nix
│   ├── fish.nix
│   ├── fuzzel.nix
│   ├── kitty.nix
│   ├── starship.nix
│   ├── umbriel.nix
│   └── files
│       ├── btop.conf
│       ├── fastfetch.jsonc
│       ├── fuzzel.ini
│       ├── kitty.conf
│       ├── starship.toml
│       ├── umbriel.toml
│       └── fish
│           ├── config.fish
│           └── functions
│               ├── ff.fish
│               ├── fish_prompt.fish
│               ├── logseq.fish
│               ├── push.fish
│               └── reboot-windows.fish # change the bootorder
│
├── hosts
│   ├── README.md
│   ├── mac
│   │   ├── default.nix
│   │   └── hardware-configuration.nix
│   └── msi
│       ├── default.nix
│       └── hardware-configuration.nix 
│
└── modules
    ├── core.nix
    ├── desktop.nix
    ├── flutter.nix
    ├── myabsent.nix
    ├── packages.nix
    └── users.nix
```


## How to contribute

if you want request please clone first and make PR (Pull Request) on this repo i will check and update


## License
no license
