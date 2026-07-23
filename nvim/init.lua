-- aku
package.path = package.path .. ';' .. vim.fn.expand('~/.luarocks/share/lua/5.1/?/init.lua')
package.path = package.path .. ';' .. vim.fn.expand('~/.luarocks/share/lua/5.1/?.lua')
package.cpath = package.cpath .. ';' .. vim.fn.expand('~/.luarocks/lib/lua/5.1/?.so')
require 'options'
require 'lazy-bootstrap'
require 'lazy-plugins'
require('mini.pick').setup()
require('mini.ai').setup()
require('mini.statusline').setup()
require('mini.completion').setup()
require 'keymaps'
