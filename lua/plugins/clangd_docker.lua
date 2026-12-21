return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      local host_ws = vim.fn.expand("~/Workspace/qyun_ws")
      local container_ws = "/workspace/qyun_ws"
      local clangd = opts.servers.clangd
      local host_cmd = clangd.cmd or { "clangd" }
      local docker_cmd = { "docker", "exec", "-i", "-w", container_ws, "ubuntu22" }
      vim.list_extend(docker_cmd, host_cmd)
      table.insert(docker_cmd, "--path-mappings=" .. host_ws .. "=" .. container_ws)

      clangd.cmd = function(dispatchers, config)
        local root = config.root_dir or ""
        local in_workspace = root == host_ws or vim.startswith(root, host_ws .. "/")

        return vim.lsp.rpc.start(in_workspace and docker_cmd or host_cmd, dispatchers, {
          cwd = config.cmd_cwd,
          env = config.cmd_env,
          detached = config.detached,
        })
      end
    end,
  },
}
