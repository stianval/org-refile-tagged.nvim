local api = require('org-refile-tagged').api

local M = {}

function M.refile_tagged(opts)
  local bufname = vim.api.nvim_buf_get_name(0)
  local accepted = api.accepted_refile_buffers()
  if opts.bang or vim.list_contains(accepted, bufname) then
    if opts.name == "OrgRefileTagged" then
      api.refile_tagged_current()
    elseif opts.name == "OrgRefileTaggedAll" then
      api.refile_tagged_all()
    end
  end
end

return M
