local M = {}

function M.setup(lspconfig, on_attach, capabilities)
  vim.api.nvim_create_autocmd("FileType", {
    pattern = "java",
    callback = function(args)
      local jdk_path = "/nix/store/fizxgwxkgrihjizrk5wfq82p587kfaih-openjdk-21.0.13.1+2"
      local lombok_path = "/nix/store/xn4nw7rrw5y4kp0hjzvc8z5iwbpcb4a3-lombok-1.18.46/share/java/lombok.jar"

      local root_dir = require("jdtls.setup").find_root({ ".git", "mvnw", "gradlew", "pom.xml", "build.graddle" })
      local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
      local workspace_dir = vim.fn.stdpath("data") .. "/jdtls/" .. project_name

      local config = {
        on_attach = on_attach,
        capabilities = capabilities,
        cmd = { vim.fn.exepath("jdtls"), "-data", workspace_dir },
        root_dir = root_dir,
        cmd_env = {
          JAVA_HOME = jdk_path,
          PATH = jdk_path .. "/bin:" .. vim.env.PATH,
          JAVA_TOOL_OPTIONS = "-javaagent:" .. lombok_path,
        },
        settings = { java = {} },
        init_options = { bundles = {} },
      }

      require("jdtls").start_or_attach(config)
    end
  })
end

return M
