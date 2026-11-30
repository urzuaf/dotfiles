# Dotfiles

Entorno de desarrollo en terminal para macOS optimizado para máxima velocidad y bajo consumo de recursos (Neovim + Tmux + Kitty + Catppuccin Mocha).

## Contenido

- **`nvim/`**: Configuración completa de Neovim con LazyVim, tema Catppuccin Mocha, extras para Go, Python, .NET (C#), SQL, Tailwind, Markdown render y explorador con archivos ocultos y de gitignore siempre visibles.
- **`tmux/`**: Configuración de Tmux con prefijo `Ctrl + a`, historial de 50.000 líneas, splits intuitivos, soporte de mouse, barra de estado Catppuccin Mocha y buscador de proyectos `tmux-sessionizer`.
- **`kitty/`**: Configuración de Kitty con tema Catppuccin Mocha, fuente CaskaydiaCove Nerd Font y mapeo de `Shift + Enter` para agentes de IA.
- **`bin/tmux-sessionizer`**: Selector difuso de proyectos que construye automáticamente el entorno con Neovim (60%) y dos terminales (40%).
- **`kickstart.sh`**: Instalador desatendido para Mac nuevas (instala dependencias faltantes vía Homebrew y crea los enlaces simbólicos).
- **`install.sh`**: Enlazador de symlinks seguro e idempotente.

---

## ⚡ Instalación en una Mac nueva (1 solo comando)

En una máquina limpia, solo clona y ejecuta el kickstart:

```bash
git clone https://github.com/urzuaf/dotfiles.git ~/dotfiles
chmod +x ~/dotfiles/kickstart.sh
~/dotfiles/kickstart.sh
```

El script se encarga de:
- Instalar Homebrew si no existe.
- Verificar e instalar las herramientas faltantes (`git`, `neovim`, `tmux`, `fzf`, `ripgrep`, `fd`, `kitty`, `font-caskaydia-cove-nerd-font`).
- Crear todos los enlaces simbólicos en `~/.config/` y `~/.local/bin/`.

---

## 🔄 Cómo sincronizar cambios a GitHub

Como las rutas del sistema apuntan a este repositorio mediante enlaces simbólicos, cualquier cambio en Neovim, Kitty o Tmux se refleja aquí de inmediato:

```bash
cd ~/dotfiles
git add .
git commit -m "update: ajustes en mi entorno"
git push
```
