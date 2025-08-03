return {
  "echasnovski/mini.comment",
  opts = function(_, opts)
    local sql_filetypes = { sql = true, sqlanywhere = true, mysql = true, plsql = true, dbout = false }

    opts.custom_commentstring = function()
      if sql_filetypes[vim.bo.filetype] then
        return vim.tbl_map(function()
          return "--"
        end, { "left", "right" })
      end
    end

    return opts
  end,
}
