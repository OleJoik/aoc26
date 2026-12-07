local M = {}
P = function(thing) print(vim.inspect(thing)) end

local function parse_connections(input)
    local connections = {}

    for _, l in ipairs(input) do
        local _, stop = string.find(l, "%d+")
        local lhs = string.sub(l, 1, stop)

        if connections[lhs] == nil then
            connections[lhs] = { key = lhs, connections = {} }
        end

        for rhs in string.gmatch(string.sub(l, stop + 1), "%d+") do
            if connections[rhs] == nil then
                connections[rhs] = { key = rhs, connections = {} }
            end

            table.insert(connections[rhs].connections, lhs)
            table.insert(connections[lhs].connections, rhs)
        end
    end

    return connections
end

local function delete_node(node, connections)
    -- removing the connections to the current node from other nodes touching it.
    for _, d in ipairs(node.connections) do
        if connections[d] ~= nil then
            local remove_indx = nil
            for indx, val in ipairs(connections[d].connections) do
                if val == node.key then
                    remove_indx = indx
                end
            end

            if remove_indx ~= nil then
                table.remove(connections[d].connections, remove_indx)
            end
        end
    end

    -- Actually deleting the node
    connections[node.key] = nil
end

M.first_star = function(input)
    local connections = parse_connections(input)
    local count = 0
    local node = nil

    for _, c in pairs(connections) do
        if #c.connections == 2 then
            -- a corner
            node = c
        end
        count = count + 1
    end

    if node == nil then
        error("did not find a corner")
    end

    -- remove edges and corners
    while count > 1 do
        local deleted_connections = {}

        for _, c in pairs(connections) do
            if #c.connections <= 3 then
                table.insert(deleted_connections, c)
            end
        end

        for _, c in ipairs(deleted_connections) do
            delete_node(c, connections)
            count = count - 1
        end
    end

    -- at this point only the center remains. Return its key
    for _, center in pairs(connections) do
        return center.key
    end
end

M.find_coordinates = function(node_id, calibration, input)
    local connections = parse_connections(input)

    local count = 0
    local corner = nil

    for _, c in pairs(connections) do
        if #c.connections == 2 then
            -- a corner
            corner = connections[c.key]
        end
        count = count + 1
    end
    local edge_length = math.sqrt(count)

    if corner == nil then
        error("did not find a corner to start from")
    end

    local next_starting_corner = nil
    for _, c in ipairs(corner.connections) do
        next_starting_corner = connections[c]
        break
    end
    if next_starting_corner == nil then
        error("did not find the next corner to start from")
    end

    local first_edge = nil
    for _, c in ipairs(corner.connections) do
        if connections[c] ~= next_starting_corner then
            first_edge = connections[c]
        end
    end

    if first_edge == nil then
        error("did not find the first edge to start from")
    end


    -- setting the initial state
    local previous_node = corner
    local current_node = first_edge

    local next_row = { next_starting_corner }
    local current_row = { corner }
    local coordinates = { { corner.key } }

    for i = 2, edge_length do
        local next_node = nil
        local _is_corner = false
        if i == edge_length then
            _is_corner = true
        end

        for _, c in ipairs(current_node.connections) do
            if #connections[c].connections <= 3 and connections[c] ~= previous_node then
                -- corner or edge not previously visited
                next_node = connections[c]
            end
        end

        if next_node == nil then
            error("could not find corner or edge")
        end


        if _is_corner then
            for _, c in ipairs(current_node.connections) do
                if connections[c] ~= previous_node then
                    table.insert(next_row, connections[c])
                end
            end
        else
            for _, c in ipairs(current_node.connections) do
                if connections[c] ~= previous_node and connections[c] ~= next_node then
                    table.insert(next_row, connections[c])
                end
            end
        end


        table.insert(current_row, current_node)
        table.insert(coordinates[1], current_node.key)
        previous_node = current_node
        current_node = next_node
    end

    local function delete_row(row)
        for _, node in pairs(row) do
            delete_node(node, connections)
        end
    end

    delete_row(current_row)

    for j = 2, edge_length do
        current_row = next_row
        next_row = {}
        local next_node = nil
        table.insert(coordinates, {})

        for i, _ in pairs(current_row) do
            previous_node = current_row[i - 1]
            current_node = current_row[i]
            next_node = current_row[i + 1]

            coordinates[j][i] = current_node.key

            for _, c in ipairs(current_node.connections) do
                if connections[c] ~= previous_node and connections[c] ~= next_node then
                    table.insert(next_row, connections[c])
                end
            end
        end

        delete_row(current_row)
    end
    local local_coordinates = {}
    for x, row in ipairs(coordinates) do
        for y, val in ipairs(row) do
            if val == "1" or val == "2" or val == "3" or val == tostring(node_id) then
                local_coordinates[val] = { x = x, y = y }
            end
        end
    end

    -- Transform local to world coordinates
    -- node_id = 7
    -- calibration = {
    --     ["1"] = { x = 11, y = 20 },
    --     ["2"] = { x = 10, y = 22 },
    --     ["3"] = { x = 12, y = 20 }
    -- }
    --
    local l1, l2, l3, l_id = local_coordinates["1"], local_coordinates["2"], local_coordinates["3"],
        local_coordinates[tostring(node_id)];
    local w1, w2, w3 = calibration["1"], calibration["2"], calibration["3"];


    local function vec2(p1, p2)
        return p2.x - p1.x, p2.y - p1.y
    end

    local function multiply_2d_matrix(m1, m2)
        return {
            {
                m1[1][1] * m2[1][1] + m1[1][2] * m2[2][1],
                m1[1][1] * m2[1][2] + m1[1][2] * m2[2][2],
            },
            {
                m1[2][1] * m2[1][1] + m1[2][2] * m2[2][1],
                m1[2][1] * m2[1][2] + m1[2][2] * m2[2][2],
            },
        }
    end

    local function inverse_2d_matrix(m)
        local a, b = m[1][1], m[1][2]
        local c, d = m[2][1], m[2][2]

        local det = a * d - b * c
        assert(det ~= 0, "Matrix has no inverse")

        return {
            { d / det,  -b / det },
            { -c / det, a / det },
        }
    end

    local l12x, l12y = vec2(l1, l2)
    local l13x, l13y = vec2(l1, l3)
    local w12x, w12y = vec2(w1, w2)
    local w13x, w13y = vec2(w1, w3)

    local A = {
        { l12x, l13x },
        { l12y, l13y },
    }
    local B = {
        { w12x, w13x },
        { w12y, w13y },
    }

    local _M = multiply_2d_matrix(B, inverse_2d_matrix(A))

    local l1idx, l1idy = vec2(l1, l_id)
    local wx = _M[1][1] * l1idx + _M[1][2] * l1idy
    local wy = _M[2][1] * l1idx + _M[2][2] * l1idy

    return w1.x + wx .. "," .. w1.y + wy
end


return M
