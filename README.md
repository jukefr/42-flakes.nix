# 42-flakes.nix

42 flakes i use for my projects 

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
nix build "git+https://codeberg.org/juke/42-flakes.nix?dir=so_long" --refresh --no-write-lock-file --impure
```
