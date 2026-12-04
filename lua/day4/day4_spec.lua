local lib = require("lib")
local nvs = require("nvspec")

local describe, it = nvs.describe, nvs.it

local shortest_sequence = require("day4.shortest_sequence")

local function count_barcodes(path)
    local count = 0
    for _, l in ipairs(lib.read_lines(path)) do
        local shortest = shortest_sequence(l)
        count = count + shortest
    end
    return count
end

local function remove_newlines(path)
    local s = ""

    for _, l in ipairs(lib.read_lines(path)) do
        s = s .. l
    end

    return shortest_sequence(s)
end



describe("day 4", function()
    it("example 1", function()
        assert(shortest_sequence("rgbrgbrgbr") == 3)
    end)

    it("example 2", function()
        assert(shortest_sequence("?rv") == 2)
    end)

    it("example 3", function()
        assert(shortest_sequence("o??v???y") == 5)
    end)

    it("example 4", function()
        assert(shortest_sequence("??bg?v??") == 4)
    end)

    it("example 5", function()
        assert(shortest_sequence("??b?????") == 1)
    end)

    it("example 6", function()
        assert(shortest_sequence("???") == 1)
    end)

    it("test input", function()
        assert(count_barcodes("lua/day4/test_input.txt") == 16)
    end)

    it("first star", function()
        assert(count_barcodes("lua/day4/input.txt") == 7874)
    end)

    it("fix mistake", function()
        assert(shortest_sequence("???ggb") == 3)
    end)

    it("second star", function()
        assert(remove_newlines("lua/day4/input.txt") == 1772)
    end)
end)
