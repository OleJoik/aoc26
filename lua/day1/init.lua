
M = {}
function M.count(ids)
    local counts = {}

    for _, id in ipairs(ids) do
        local c = false
        for i, count in ipairs(counts) do
            if count.key == id then
                c = true
                counts[i].value = counts[i].value + 1
            end
        end

        if not c then
            table.insert(counts, { key = id, value = 1 })
        end

        table.sort(counts, function (a, b) return a.value > b.value end)
    end

    return counts
end

function M.multiply_highest(counts, number)
    local num = 1
    for i=1, number do
        num = counts[i].key * num
    end

    return num

end

function M.multiply_least(counts, number)
    local num = 1
    for i=1, number do
        num = counts[#counts - i + 1].key * num
    end

    return num

end

function M.read_data(path)
    local data = {}

    for line in io.lines(path) do
        table.insert(data, tonumber(line))
    end

    return data
end

return M

