local repo_root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h")
package.path = repo_root .. "/nvim/lua/?.lua;" .. package.path
vim.wo.spell = true

local spell_source = require("joseph.spell_completion")

local function suggestions_for(typed_word)
    local labels = {}
    spell_source:complete({ context = { cursor_before_line = typed_word }, offset = 1 }, function(response)
        for _, item in ipairs(response.items) do
            table.insert(labels, item.label)
        end
    end)
    return labels
end

local for_typo = suggestions_for("interpretted")
assert(for_typo[1] == "interpreted", "a typo should offer its correction first, got " .. vim.inspect(for_typo))
assert(#for_typo <= 5, "a typo should offer at most 5 suggestions, got " .. #for_typo)

local for_correct_word = suggestions_for("interpreted")
assert(#for_correct_word == 0, "a correct word should offer nothing, got " .. vim.inspect(for_correct_word))

print("PASS spell completion")
