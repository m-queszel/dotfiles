local spell_source = {}

function spell_source:is_available()
    return vim.wo.spell
end

function spell_source:get_keyword_pattern()
    return [[\a\+]]
end

function spell_source:complete(params, callback)
    local typed_word = params.context.cursor_before_line:sub(params.offset)
    local items = {}
    if not vim.tbl_isempty(vim.spell.check(typed_word)) then
        for rank, suggestion in ipairs(vim.fn.spellsuggest(typed_word, 5)) do
            items[rank] = { label = suggestion, filterText = typed_word, sortText = tostring(rank) }
        end
    end
    callback({ items = items, isIncomplete = true })
end

return spell_source
