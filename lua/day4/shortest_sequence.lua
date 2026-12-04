return function(barcode)
    local barcode_length = string.len(barcode)

    local window_size = 1
    local column_count = math.ceil(barcode_length / window_size)

    while window_size <= barcode_length do
        local rows = {}
        for r = 0, column_count do
            local row_string = string.sub(barcode, (window_size * r) + 1, (window_size * r) + window_size)

            if row_string == "" then
                break
            end

            local row = {}
            for col = 1, window_size do
                local char = string.sub(row_string, col, col)
                table.insert(row, char)
            end

            table.insert(rows, row)
        end

        local failed = false

        local compare_row = {}
        for col = 1, column_count do
            for _, row in ipairs(rows) do
                local char = row[col]
                if row[col] ~= "?" then
                    compare_row[col] = char
                    break
                end

                if compare_row[col] == nil then
                    compare_row[col] = "?"
                end
            end
        end

        for i, row in ipairs(rows) do
            for j, c in ipairs(row) do
                if c == "" or c == "?" or compare_row[j] == "?" then
                    -- do nothing. Continue keyword doesnt exist..
                else
                    if i ~= 1 then
                        if compare_row[j] ~= c then
                            failed = true
                            break
                        end
                    end
                end
            end

            if failed then
                break
            end
        end

        if not failed then
            return window_size
        end

        window_size = window_size + 1
    end

    error()
end
