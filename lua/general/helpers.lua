local M = {}

-- True if lazy.nvim manages the plugin and it is enabled.
-- Does not load the plugin, so lazy-loading still works.
function M.has(plugin)
    return require('lazy.core.config').plugins[plugin] ~= nil
end

-- Command-line abbreviations for :find and friends.
-- Only expand at the start of an ex command, so they don't fire mid-line.
function M.cabbrev(lhs, rhs)
    vim.cmd(string.format(
        "cnoreabbrev <expr> %s (getcmdtype() == ':' && getcmdline() ==# '%s') ? '%s' : '%s'",
        lhs, lhs, rhs, lhs
    ))
end

return M
