local impl = require('org-refile-tagged.command-impl')

vim.api.nvim_create_user_command('OrgRefileTagged', impl.refile_tagged, { bang = true })
