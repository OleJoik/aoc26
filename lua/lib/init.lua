local M = {}
function M.read_data(path)
    local data = {}

    for line in io.lines(path) do
        table.insert(data, tonumber(line))
    end

    return data
end

return M
