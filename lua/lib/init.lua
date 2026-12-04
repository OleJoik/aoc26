local M = {}
function M.read_data(path)
    local data = {}

    for line in io.lines(path) do
        table.insert(data, tonumber(line))
    end

    return data
end

function M.read_lines(path)
    local lines = {}

    for line in io.lines(path) do
        table.insert(lines, line)
    end

    return lines
end

return M
