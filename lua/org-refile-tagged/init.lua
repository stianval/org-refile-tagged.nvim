local orgapi = require('orgmode.api')
local orgconfig = require('orgmode.config')

local defaults = {
  refile_target_folder = "",
  tag__refile_file = {}
}

local M = {}

function M.setup(opts)
  M.config = vim.tbl_deep_extend('force', {}, defaults, opts)
end

M.api = {}
function M.api.accepted_refile_buffers()
  local home = os.getenv('HOME')
  local default_notes_file = orgconfig.org_default_notes_file
  local accepted = {}
  if default_notes_file ~= nil then
    table.insert(accepted, (default_notes_file:gsub('^~', home)))
  end
  return accepted
end

---@param headline OrgHeadline
function M.api.refile_headline(headline)
  local targets = {}
  for _, headline_tag in ipairs(headline.tags) do
    for tag, refile_file in pairs(M.config.tag__refile_file) do
      if headline_tag == tag then
        targets[refile_file] = true
      end
    end
  end
  local refile_file = next(targets)
  if refile_file == nil or next(targets, refile_file) ~= nil then
    return
  end
  refile_file = orgapi.load(M.config.refile_target_folder .. refile_file)

  local promise = orgapi.refile({ source = headline, destination = refile_file})
  promise:wait()
end

function M.api.refile_tagged_current()
  local orgfile = orgapi.current()
  local headline = orgfile:get_closest_headline()
  M.api.refile_headline(headline)
end

function M.api.refile_tagged_all()
end

return M
