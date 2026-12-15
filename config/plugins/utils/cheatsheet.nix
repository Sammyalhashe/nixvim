{
  keymaps = [
    {
      mode = "n";
      key = "<leader>?";
      action = "<cmd>Cheatsheet<cr>";
      options.desc = "Cheatsheet";
    }
  ];

  # Built from the live keymaps and commands, so it cannot drift from the config.
  extraConfigLua = ''
    local function cell(text)
      return (tostring(text):gsub("|", "\\|"):gsub("\n", " "))
    end

    local function show_lhs(lhs)
      local leader = vim.g.mapleader or "\\"
      if leader == " " then
        lhs = lhs:gsub("^<Space>", "<leader>"):gsub("^ ", "<leader>")
      end
      return lhs
    end

    local sections = {
      { "n", "Normal" },
      { "i", "Insert" },
      { "v", "Visual" },
      { "t", "Terminal" },
    }

    local function mappings(mode, origin)
      local found = {}
      local function add(list, local_to_buffer)
        for _, map in ipairs(list) do
          if not map.lhs:match("^<Plug>") and not map.lhs:match("^<SNR>") then
            table.insert(found, {
              lhs = show_lhs(map.lhs),
              desc = map.desc,
              rhs = map.rhs,
              buffer = local_to_buffer,
            })
          end
        end
      end
      add(vim.api.nvim_get_keymap(mode), false)
      add(vim.api.nvim_buf_get_keymap(origin, mode), true)
      table.sort(found, function(a, b)
        return a.lhs < b.lhs
      end)
      return found
    end

    local function build(origin)
      local lines = {
        "# Cheatsheet",
        "",
        "Built from the live keymaps and commands; plugins that load lazily appear once loaded.",
        "`<leader>fk` searches all keymaps, `<leader>?` reopens this.",
        "",
      }
      for _, section in ipairs(sections) do
        local described, bare = {}, {}
        for _, map in ipairs(mappings(section[1], origin)) do
          table.insert(map.desc and described or bare, map)
        end
        if #described > 0 or #bare > 0 then
          table.insert(lines, "## " .. section[2] .. " mode")
          table.insert(lines, "")
        end
        if #described > 0 then
          vim.list_extend(lines, { "| Key | Action |", "| :-- | :-- |" })
          for _, map in ipairs(described) do
            local note = map.buffer and " *(this buffer)*" or ""
            table.insert(lines, "| `" .. cell(map.lhs) .. "` | " .. cell(map.desc) .. note .. " |")
          end
          table.insert(lines, "")
        end
        if #bare > 0 then
          table.insert(lines, "Without a description:")
          table.insert(lines, "")
          for _, map in ipairs(bare) do
            local rhs = map.rhs and map.rhs ~= "" and map.rhs or "(lua function)"
            table.insert(lines, "- `" .. cell(map.lhs) .. "` " .. cell(rhs))
          end
          table.insert(lines, "")
        end
      end

      local commands = vim.api.nvim_get_commands({ builtin = false })
      local names = vim.tbl_keys(commands)
      table.sort(names)
      vim.list_extend(lines, { "## Commands", "", "| Command | Description |", "| :-- | :-- |" })
      for _, name in ipairs(names) do
        local definition = commands[name].definition
        table.insert(lines, "| `:" .. name .. "` | " .. cell(definition or "") .. " |")
      end
      return lines
    end

    vim.api.nvim_create_user_command("Cheatsheet", function()
      local lines = build(vim.api.nvim_get_current_buf())
      vim.cmd("tabnew")
      local buf = vim.api.nvim_get_current_buf()
      vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
      vim.bo[buf].buftype = "nofile"
      vim.bo[buf].bufhidden = "wipe"
      vim.bo[buf].filetype = "markdown"
      vim.bo[buf].modifiable = false
      vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = buf, desc = "Close cheatsheet" })
    end, { desc = "Open a cheatsheet of keymaps and commands" })
  '';
}
