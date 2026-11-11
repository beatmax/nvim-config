local M = {}

-- Jump to the first quickfix entry under the project root (e.g. after a build),
-- skipping entries inside the build directory (vendored/_deps/generated files).
-- This lets template error traces ("required from here") land on the actual
-- call site in project code, rather than deep in a library header.
-- Falls back to the first valid entry in the list if none are under the root.
local function jump_to_first_project_qf_entry()
  local qflist = vim.fn.getqflist()
  if #qflist == 0 then
    return
  end

  local ok, cfg = pcall(function()
    return require("cmake-tools").get_config()
  end)
  local root = (ok and cfg and cfg.cwd) or vim.uv.cwd() or vim.fn.getcwd()
  root = vim.fn.resolve(root) .. "/"
  local fallback_idx = nil

  for i, item in ipairs(qflist) do
    if item.valid == 1 and item.bufnr and item.bufnr > 0 and item.lnum > 0 then
      if not fallback_idx then
        fallback_idx = i
      end
      local fname = vim.api.nvim_buf_get_name(item.bufnr)
      if fname ~= "" then
        local abs = vim.fn.resolve(vim.fn.fnamemodify(fname, ":p"))
        if vim.startswith(abs, root) and not abs:match "/build/" then
          vim.fn.setqflist({}, "r", { idx = i })
          vim.cmd "cc | normal! zz"
          return
        end
      end
    end
  end

  -- no project-local entry found; jump to first valid entry anyway
  if fallback_idx then
    vim.fn.setqflist({}, "r", { idx = fallback_idx })
    vim.cmd "cc"
  end
end

function M.build()
  require("cmake-tools").build({}, function(result)
    vim.schedule(function()
      if result:is_ok() then
        vim.notify("Build succeeded", vim.log.levels.INFO)
      else
        jump_to_first_project_qf_entry()
      end
    end)
  end)
end

return M
