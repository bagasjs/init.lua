--[[

Everything in here are stupid hacks that I need to have in order to have Neovim working
as I intended on my devices. 

--]]

local ENABLED

-- Windows only stupid hacks
if ENABLED and vim.fn.has('win32') == 1 then

--[[
1. When I open any Python file it throw this error

```
BufReadPost Autocommands for "*": Vim(append):Lua callback: C:/Program Files/Neovim/share/nvim/runtime/filetype.lua:28: BufReadPost Autocommands for "*"..FileType Autocommands for "*"..function <SNR>1_LoadFTPlugin[20]..script C:/Program Files/Neovim/share/nvim/runtime/ftplugin/python.vim[42]..C:/Program Files/Neovim/share/nvim/runtime/autoload/provider/python3.vim, line 13: Vim(let):E5108: Lua: vim/_core/system.lua:326: ENOENT: no such file or directory
stack traceback:
	[C]: in function 'error'
	vim/_core/system.lua:326: in function 'spawn'
	vim/_core/system.lua:432: in function 'system'
	...es/Neovim/share/nvim/runtime/lua/vim/provider/python.lua:29: in function 'import_module'
	...es/Neovim/share/nvim/runtime/lua/vim/provider/python.lua:47: in function 'check_for_module'
	...es/Neovim/share/nvim/runtime/lua/vim/provider/python.lua:93: in function <...es/Neovim/share/nvim/runtime/lua/vim/provider/python.lua:80>
	[C]: in function 'nvim_cmd'
	C:/Program Files/Neovim/share/nvim/runtime/filetype.lua:28: in function <C:/Program Files/Neovim/share/nvim/runtime/filetype.lua:27>
	[C]: in function 'pcall'
	vim/_core/shared.lua:1578: in function <vim/_core/shared.lua:1558>
	[C]: in function '_with'
	C:/Program Files/Neovim/share/nvim/runtime/filetype.lua:27: in function <C:/Program Files/Neovim/share/nvim/runtime/filetype.lua:10>
	[C]: at 0x7ff71ef5b8e0
	[C]: in function 'pcall'
	...s/AppData/Local/nvim-data/lazy/oil.nvim/lua/oil/init.lua:768: in function 'callback'
	...Local/nvim-data/lazy/oil.nvim/lua/oil/adapters/files.lua:279: in function 'fn'
	vim/_core/editor.lua:273: in function <vim/_core/editor.lua:272>
stack traceback:
	[C]: in function '_with'
	C:/Program Files/Neovim/share/nvim/runtime/filetype.lua:27: in function <C:/Program Files/Neovim/share/nvim/runtime/filetype.lua:10>
	[C]: at 0x7ff71ef5b8e0
	[C]: in function 'pcall'
	...s/AppData/Local/nvim-data/lazy/oil.nvim/lua/oil/init.lua:768: in function 'callback'
	...Local/nvim-data/lazy/oil.nvim/lua/oil/adapters/files.lua:279: in function 'fn'
```

The reason is because I setup windows on a very weird way. I usually use Git Bash as my primary shell with Alacritty.
The motivation behind this weird setup is because I don't want to install Cygwin or MSVC.

Now usually because the installation of Python in windows is usually doesn't alias stuffs like `python3` 
I usually need to provide it myself because usually some program might want them and so far it working fine.
And because of my setup already have bash, I usually provide it using shell script. Now it usually works,
but there's a case it won't work i.e. this error in Neovim. 

Neovim uses `vim.system()` function as shown in the error above to call an external process. Since Windows
cannot invoke shell script directly this causes an error because python3 is basically just a shell script.
Now this file 'C:/Program Files/Neovim/share/nvim/runtime/lua/vim/provider/python.lua', call that vim.system()
without trying to catch the exception it will crash the entire neovim. Maybe they should wrap it with something like
this since the use-case in that source code is basically to check for whether python installation exists.

```lua
local ok, out = pcall(function() 
    vim.system({ "python3" }):wait()
end)

if ok then
    print(out.code)
else
    print(out)
end
```

]]--
    -- Since Neovim cause error only to set this thing just set it up right away
    vim.g.python3_host_prog = vim.fn.exepath('python')
end
