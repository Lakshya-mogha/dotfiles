# ! bin/bash 


packages=(
	"rofi"
	"kitty"
	"dunst"
	"polybar"
	"zsh"
)

dotfiles_dir="$HOME/dotfiles"
config_dir="$HOME/.config"

echo "installing missing packages..."


sudo pacman -S --needed --noconfirm "${packages[@]}"

echo "creating dotfiles..."

mkdir -p "$config_dir"

for item in "$dotfiles_dir"/*; do 
	name=$(basename "$item")

	if [[ "$name" == "setup.sh" || "$name" == ".git" || "$name" == ".gitignore" || "$name" == "README.md" ]]; then
		continue
	fi

	dest="$config_dir/$name"

	if [ -e "$dest" ] || [-L "$dest" ]; then 
		if ["$(readlink "$dest")" != "$item" ]; then 
			echo "Removing existing $name in .config.."
			rm -rf "$dest" 
		fi
	fi

	if [ ! -e "$dest" ]; then 
		echo " Linking $name.."
		ln -s "$item" "$dest" 
	fi
done 

ln -sf "$HOME/.config/zsh/.zshrc" "$HOME/.zshrc"

echo "dotfile successfully linked"

