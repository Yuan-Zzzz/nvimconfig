return {
    cmd = { 
        "roslyn", 
        "--logLevel", "Information", 
        "--extensionLogDirectory", vim.fs.dirname(vim.lsp.get_log_path()) 
    },
    filetypes = { "cs", "vb" },
}
