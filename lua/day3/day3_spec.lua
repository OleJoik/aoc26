local describe = require("nvspec").describe
local it = require("nvspec").it

local lines = {}
for line in io.lines("lua/day3/input.txt") do
    table.insert(lines, line)
end

local parse_trees = function(input)
    local output = {}
    local tree_coordinates = {}

    local total_rows = #input
    local total_columns = string.len(input[1])

    for i = 1, total_rows do
        output[i] = {}
        for j = 1, total_columns do
            output[i][j] = false
        end
    end

    for row, line in ipairs(input) do
        local max_iterations = 10000
        local i = 0
        local offset = 1
        local col = nil
        while true do
            i = i + 1
            _, col = string.find(line, "#", offset)
            if not col then break end;

            output[row][col] = true
            table.insert(tree_coordinates, { y = row, x = col })


            offset = col + 1

            if i > max_iterations then error("max iterations") end
        end
    end
    return output, tree_coordinates
end

local find_squares = function(input)
    local squares = 0
    local trees = parse_trees(input)

    local total_rows = #trees
    local total_columns = #trees[1]
    local row_candidates = nil

    for row = 1, total_rows do
        row_candidates = nil

        for col = total_columns, 1, -1 do
            if row_candidates == nil then
                row_candidates = {}
            end

            if trees[row][col] == true then
                for _, candidate in ipairs(row_candidates) do
                    local tree_distance = candidate - col

                    if (
                            trees[row + tree_distance] ~= nil
                            and trees[row + tree_distance][col] == true
                            and trees[row + tree_distance] ~= nil
                            and trees[row + tree_distance][col + tree_distance] == true
                        ) then
                        squares = squares + 1
                    end
                end

                table.insert(row_candidates, col)
            end
        end
    end

    return squares
end

local find_rotated_squares = function(input)
    local count = 0
    local trees, tree_coordinates = parse_trees(input)
    for _, tree in ipairs(tree_coordinates) do
        for _, other_tree in ipairs(tree_coordinates) do
            if tree.x == other_tree.x and tree.y == other_tree.y then
                --same tree - do nothing instead of "continue"
            else
                if other_tree.x >= tree.x and other_tree.y > tree.y then
                    -- actually a candidate!
                    local dx = other_tree.x - tree.x
                    local dy = other_tree.y - tree.y

                    if (
                            trees[other_tree.y + dx] ~= nil
                            and trees[other_tree.y + dx][other_tree.x - dy]
                        ) then
                        local third_tree = {
                            x = other_tree.x - dy,
                            y = other_tree.y + dx
                        }

                        if (
                                trees[third_tree.y - dy] ~= nil
                                and trees[third_tree.y - dy][third_tree.x - dx]
                            ) then
                            local fourth = {
                                x = third_tree.x - dx,
                                y = third_tree.y - dy
                            }
                            count = count + 1
                        end
                    end
                end
            end
        end
    end

    return count
end

describe("day 3", function()
    it("example 1-1", function()
        assert(find_squares({
            "#...#",
            ".....",
            ".....",
            ".....",
            "#...#",
        }) == 1)
    end)

    it("example 1-2", function()
        assert(find_squares({
            ".#..#",
            ".....",
            ".....",
            ".#..#",
            ".....",
        }) == 1)
    end)

    it("example 1-3", function()
        assert(find_squares({
            ".....",
            ".....",
            ".##..",
            ".##..",
            ".....",
        }) == 1)
    end)

    it("example 1-4", function()
        assert(find_squares({
            "#.###",
            ".##.#",
            "##.##",
            ".#.#.",
            ".##.#",
        }) == 1)
    end)

    it("example 2-1", function()
        assert(find_squares({
            "#..#",
            ".##.",
            ".##.",
            "#..#",
        }) == 2)
    end)

    it("example 2-2", function()
        assert(find_squares({
            "#...#",
            ".....",
            "..#.#",
            ".....",
            "#.#.#",
        }) == 2)
    end)

    it("example 2-3", function()
        assert(find_squares({
            "#...#..",
            ".......",
            "..#...#",
            ".......",
            "#...#..",
            ".......",
            "..#...#",
        }) == 2)
    end)

    it("example 2-4", function()
        assert(find_squares({
            ".##..",
            ".##.#",
            ".....",
            "#.##.",
            "..##.",
        }) == 2)
    end)

    it("example 5", function()
        assert(find_squares({
            "#.#.#",
            ".....",
            "#.#.#",
            ".....",
            "#.#.#",
        }) == 5)
    end)

    it("example 30", function()
        assert(find_squares({
            "#####",
            "#####",
            "#####",
            "#####",
            "#####",
        }) == 30)
    end)

    it("first star", function()
        assert(find_squares(lines) == 377)
    end)

    it("example R-1-1", function()
        assert(find_rotated_squares({
            ".#...",
            "....#",
            ".....",
            "#....",
            "...#.",
        }) == 1)
    end)

    it("example R-1-1", function()
        assert(find_rotated_squares({
            ".#...",
            "....#",
            ".....",
            "#....",
            "...#.",
        }) == 1)
    end)

    it("example R-1-2", function()
        assert(find_rotated_squares({
            "..#..",
            ".....",
            "#...#",
            ".....",
            "..#..",
        }) == 1)
    end)

    it("example R-1-3", function()
        assert(find_rotated_squares({
            "....#..",
            ".......",
            "#......",
            ".......",
            "......#",
            ".......",
            "..#....",
        }) == 1)
    end)

    it("example R-6-1", function()
        assert(find_rotated_squares({
            "#..#..#",
            ".......",
            ".......",
            "#..#..#",
            ".......",
            ".......",
            "#..#..#",
        }) == 6)
    end)

    it("example R-6-2", function()
        assert(find_rotated_squares({
            "..#....",
            "....#..",
            ".#....#",
            "...#...",
            "#....#.",
            "..#....",
            "....#..",
        }) == 6)
    end)

    it("example R-5-1", function()
        assert(find_rotated_squares({
            "#.###",
            ".##.#",
            "##.##",
            ".#.#.",
            ".##.#",
        }) == 5)
    end)

    it("example R-196", function()
        assert(find_rotated_squares({
            "#######",
            "#######",
            "#######",
            "#######",
            "#######",
            "#######",
            "#######",
        }) == 196)
    end)

    it("second star", function()
        assert(find_rotated_squares(lines) == 1773)
    end)
end)
