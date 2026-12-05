local M = {}

M.octal = function(number)
    local power = 0
    while (number / 8) >= 8 ^ power do
        power = power + 1
    end

    local rest = number
    local output = 0

    for p = power, 0, -1 do
        local multiplier = 0

        while rest >= ((8 ^ p) * multiplier) do
            multiplier = multiplier + 1
        end
        multiplier = multiplier - 1

        output = output + (multiplier * 10 ^ p)

        rest = rest - ((8 ^ p) * multiplier)
    end

    local new_num = output

    if new_num > 9999 then
        return number
    end
    return new_num
end

M.multiply = function(number)
    return function(num)
        local new_num = number * num
        if new_num > 9999 then
            return num
        end
        return new_num
    end
end

M.bksp = function(number)
    if number < 10 then
        return 0
    end
    local s = tostring(number)
    s = string.sub(tostring(number), 1, string.len(s) - 1)
    return tonumber(s)
end

M.replace = function(from, to)
    return function(number)
        local s = tostring(number)
        s = string.gsub(s, tostring(from), tostring(to))
        local new_num = tonumber(s)
        if new_num > 9999 then
            return number
        end
        return new_num
    end
end

M.divide = function(by)
    return function(number)
        return math.floor(number / by)
    end
end

M.append = function(with)
    return function(number)
        local new_num = tonumber(tostring(number) .. with)
        if new_num > 9999 then
            return number
        end
        return new_num
    end
end

M.solve = function(input)
    local sum = 0
    local numbers = {}
    for _, cmd1 in pairs(input) do
        numbers[cmd1(0)] = true
        for _, cmd2 in pairs(input) do
            numbers[cmd1(cmd2(0))] = true
            for _, cmd3 in pairs(input) do
                numbers[cmd1(cmd2(cmd3(0)))] = true
            end
        end
    end

    for n in pairs(numbers) do
        sum = sum + n
    end
    return sum
end


M.solve_recursive = function(input)
    local numbers = {}
    local sum = 0

    local to_check = { [0] = true }

    local function _count()
        local count = 0
        for _ in pairs(to_check) do
            count = count + 1
        end

        return count
    end

    local function _try_all_cmds(n)
        numbers[n] = true
        sum = sum + n
        for _, cmd in pairs(input) do
            local res = cmd(n)
            if res ~= n and numbers[res] == nil then
                to_check[res] = true
            end
        end

        to_check[n] = nil
    end

    local i = 0

    while _count() > 0 do
        -- A trick to pick any n from the set
        for n in pairs(to_check) do
            _try_all_cmds(n)
            break
        end

        i = i + 1
        if i > 1000000 then
            break
        end
    end

    return sum
end


return M
