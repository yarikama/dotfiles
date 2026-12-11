-- Point pyright at the project's own .venv (or venv) when one exists,
-- so imports resolve without a pyrightconfig.json in every project.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          -- Don't offer names from other modules in completion: accepting one
          -- (e.g. with <Tab>) silently added stray imports at the top of the file.
          settings = {
            python = { analysis = { autoImportCompletions = false } },
          },
          before_init = function(_, config)
            local root = config.root_dir
            if not root then
              return
            end
            for _, name in ipairs({ ".venv", "venv" }) do
              local python = root .. "/" .. name .. "/bin/python"
              if vim.uv.fs_stat(python) then
                config.settings = config.settings or {}
                config.settings.python = config.settings.python or {}
                config.settings.python.pythonPath = python
                return
              end
            end
          end,
        },
      },
    },
  },
}
