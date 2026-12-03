# 42-flakes.nix

42 flakes i use for my projects

![Nix Flakes](https://img.shields.io/badge/Nix-Flakes-5277C3?style=flat-square&logo=nixos&logoColor=white)
![42](https://img.shields.io/badge/42-Dev%20Shells-000000?style=flat-square&logo=42&logoColor=white)
[![License](https://img.shields.io/badge/license-GPL--3.0-blue?style=flat-square)](https://github.com/jukefr/42-flakes.nix/blob/master/LICENSE)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=flat-square&logo=ko-fi&logoColor=white)](https://ko-fi.com/cmoswipe)

## Usage

```sh
# Example for libft
nix develop "git+https://codeberg.org/juke/42-flakes.nix?dir=libft" --refresh --no-write-lock-file

# Example for ft_printf
nix develop "git+https://codeberg.org/juke/42-flakes.nix?dir=ft_printf" --refresh --no-write-lock-file

# Example for get_next_line
nix develop "git+https://codeberg.org/juke/42-flakes.nix?dir=get_next_line" --refresh --no-write-lock-file

# Example for minitalk
nix develop "git+https://codeberg.org/juke/42-flakes.nix?dir=minitalk" --refresh --no-write-lock-file

# Example for so_long
nix develop "git+https://codeberg.org/juke/42-flakes.nix?dir=so_long" --refresh --no-write-lock-file
nix run "git+https://codeberg.org/juke/42-flakes.nix?dir=so_long" --refresh --no-write-lock-file --impure
```
