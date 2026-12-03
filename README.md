# 42-flakes.nix

Per-project Nix development flakes for building, linting, and testing 42 school C projects with consistent toolchains.

![Nix Flakes](https://img.shields.io/badge/Nix-Flakes-5277C3?style=flat-square&logo=nixos&logoColor=white)
![42](https://img.shields.io/badge/42-Dev%20Shells-000000?style=flat-square&logo=42&logoColor=white)
[![License](https://img.shields.io/badge/license-GPL--3.0-blue?style=flat-square)](https://github.com/jukefr/42-flakes.nix/blob/master/LICENSE)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-FF5E5B?style=flat-square&logo=ko-fi&logoColor=white)](https://ko-fi.com/cmoswipe)

## Available flakes

- [`libft/`](./libft)
- [`ft_printf/`](./ft_printf)
- [`get_next_line/`](./get_next_line)
- [`minitalk/`](./minitalk)
- [`push_swap/`](./push_swap)
- [`so_long/`](./so_long)

## Usage

Enter any project's dev shell directly from GitHub without cloning:

```bash
nix develop "github:jukefr/42-flakes.nix?dir=libft" --refresh --no-write-lock-file
```

Replace `libft` with any directory listed above.

## License

GPL-3.0-or-later. See [LICENSE](./LICENSE).
