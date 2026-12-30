return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = {
    options = {
      theme = "antigravity",
      component_separators = "|",
      section_separators = "",
    },
    sections = {
      lualine_a = {
        "mode",
        {
          function()
            return "REC @" .. vim.fn.reg_recording()
          end,
          cond = function()
            return vim.fn.reg_recording() ~= ""
          end,
          color = function()
            return {
              fg = "#FFFFFF",
              bg = vim.o.background == "light" and "#CB3D3D" or "#DE5555",
              gui = "bold",
            }
          end,
        },
      },
    },
  },
  config = function(_, opts)
    local lualine = require("lualine")
    lualine.setup(opts)

    local group = vim.api.nvim_create_augroup("LualineMacroRecording", { clear = true })
    vim.api.nvim_create_autocmd("RecordingEnter", {
      group = group,
      callback = function()
        lualine.refresh({ place = { "statusline" } })
      end,
    })
    vim.api.nvim_create_autocmd("RecordingLeave", {
      group = group,
      callback = function()
        -- reg_recording() is cleared right after RecordingLeave fires
        vim.defer_fn(function()
          lualine.refresh({ place = { "statusline" } })
        end, 50)
      end,
    })
  end,
}
