return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" }, -- 在保存前触发，实现懒加载
    cmd = { "ConformInfo" },   -- 输入 :ConformInfo 可以查看当前配置状态
    keys = {
        {
            "<leader>f",
            function()
                require("conform").format({ async = true, lsp_fallback = true })
            end,
            mode = "",
            desc = "Format buffer",
        },
    },
    opts = {
        formatters_by_ft = {
            cs = { "csharpier" },
            lua = { "stylua" },
            python = { "isort", "black" },
            javascript = { "prettierd", "prettier", stop_after_first = true },
            typescript = { "prettierd", "prettier", stop_after_first = true },
            javascriptreact = { "prettierd", "prettier", stop_after_first = true },
            typescriptreact = { "prettierd", "prettier", stop_after_first = true },
            json = { "prettierd", "prettier", stop_after_first = true },
            html = { "prettierd", "prettier", stop_after_first = true },
            css = { "prettierd", "prettier", stop_after_first = true },
            markdown = { "prettierd", "prettier", stop_after_first = true },
            rust = { "rustfmt" },
            c = { "clang-format" },
            cpp = { "clang-format" },
            go = { "goimports", "gofmt" },
            ["_"] = { "trim_whitespace" },
        },

        format_on_save = {
            timeout_ms = 500,
            lsp_fallback = true, -- 如果找不到格式化工具，则尝试使用 LSP 的格式化能力
        },

        formatters = {
            sh = {
                command = "shfmt",
                prepend_args = { "-i", "2" },
            },
        },
    },
}
