My neovim config using vim.pack :) 

You can try it by: 

```bash
mv ~/.config/nvim ~/.config/nvim-backup

git clone https://github.com/kebiBGit/neovim.git ~/.config/nvim

```
> [!NOTE]
> You are supposed to use nvim >= 0.12 so this may not work in legacy distros (default package) "i.e. debian, ubuntu,..."

> [!NOTE]
> Needs some dependencies to fully install treesitter and parsers <br>
> Install the following dependencies to fully support treesitter :)

```bash
sudo pacman -Syu --needed tree-sitter-cli gcc unzip  # for arch(-based)

```
```bash
# then switch to the 0.12 branch
git checkout 0.12
```
