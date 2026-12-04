local function _fill_questionmark_in_pattern(pattern, unique_chars)
    local output = {}

    local function _fill(_pattern)
        local _, e = string.find(_pattern, "?", 1, true)

        if e == nil then
            table.insert(output, _pattern)
            return
        end

        for _, char in ipairs(unique_chars) do
            _fill(_pattern:sub(1, e - 1) .. char .. _pattern:sub(e + 1))
        end
    end

    _fill(pattern)
    return output
end

return function(barcode)
    local pattern = ""

    local unique_chars = {}
    for new_c in string.gmatch(barcode, "%a") do
        local found = false
        for _, ex_c in ipairs(unique_chars) do
            if new_c == ex_c then
                found = true
            end
        end

        if not found then
            table.insert(unique_chars, new_c)
        end
    end

    -- to handle the special case where the barcode is "???"
    if #unique_chars == 0 then
        return 1
    end

    local barcode_length = string.len(barcode)
    local search_pattern = string.gsub(barcode, "?", "[roygbv]")

    local window_size = 1

    while window_size <= barcode_length do
        local pattern_repetitions = math.ceil(barcode_length / window_size)
        print("window size: " .. window_size)
        pattern = string.sub(barcode, 1, window_size)

        local patterns = _fill_questionmark_in_pattern(pattern, unique_chars)
        print("#patterns: ", #patterns)
        for i, p in ipairs(patterns) do
            local match = string.sub(
                string.rep(p, pattern_repetitions),
                1,
                barcode_length
            )


            if string.find(match, search_pattern, 1, false) ~= nil then
                return window_size
            end
            if i % 1000 == 0 then
                print(100 * i / #patterns .. "%")
            end
        end

        window_size = window_size + 1
    end
end
