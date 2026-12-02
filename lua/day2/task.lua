local WAYPOINTS = "roygbvroygbv"

local M = {}
M.distance = function(program)
    local first_char = 2
    local distance_travelled = 0

    for char in string.gmatch(program, ".") do
        local start_index, _ = string.find(WAYPOINTS, char, first_char)
        if start_index == nil then
            error("did not find the character " .. char)
        end
        distance_travelled = distance_travelled + start_index - first_char + 1
        first_char = start_index + 1
        if first_char > 6 then
            first_char = first_char - 6
        end
    end

    return distance_travelled
end

local _most_optimal = {
    r = "rvbgyo",
    o = "orvbgy",
    y = "yorvbg",
    g = "gyorvb",
    b = "bgyorv",
    v = "vbgyor",
}

local function count_program_instructions(program)
    local instruction_counts = {}
    local total_count = 0
    for char in string.gmatch(program, ".") do
        if instruction_counts[char] == nil then
            instruction_counts[char] = 0
        end
        instruction_counts[char] = instruction_counts[char] + 1
        total_count = total_count + 1
    end

    return instruction_counts, total_count
end

M.rearranged_distance = function(program)
    local instruction_counts, total_count = count_program_instructions(program)

    local current_indx = 1
    local current_char = string.sub(WAYPOINTS, current_indx, current_indx)

    local total_distance = 0

    local current_distance = nil

    local i = 0
    while i <= total_count do
        local most_optimal = _most_optimal[current_char]

        current_distance = 6
        for char in string.gmatch(most_optimal, ".") do
            if instruction_counts[char] ~= nil and instruction_counts[char] > 0 then
                instruction_counts[char] = instruction_counts[char] - 1
                break
            end

            current_distance = current_distance - 1
        end


        total_distance = total_distance + current_distance
        current_indx = current_indx + current_distance

        if current_indx > 6 then
            current_indx = current_indx - 6
        end

        current_char = string.sub(WAYPOINTS, current_indx, current_indx)

        i = i + 1
    end

    return total_distance
end


return M
