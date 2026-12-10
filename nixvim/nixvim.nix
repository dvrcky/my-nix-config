{
	lib,
	...
}:

{
	imports = [
		./plugins/plugins.nix
		./keymaps.nix
	];
	programs.nixvim = {
		enable = true;
		nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "presence.nvim" ];
		extraConfigLua = ''
		  vim.filetype.add({
		    extension = {
		      asm = "tasm",
		    },
		  })
		'';
                opts = {
                  clipboard = "unnamedplus";
                  relativenumber = true;
                  tabstop = 4;
                  shiftwidth=4;
                  laststatus = 3;
                };
		colorschemes.catppuccin.enable = true;
		defaultEditor = true;
	};
}
