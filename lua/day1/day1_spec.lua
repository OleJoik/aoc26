local lib = require("lib")
local day1 = require("day1")
local describe, it = require("nvspec").describe, require("nvspec").it

describe("day 1", function ()
    it("counting the ids", function()
        local ids = { 57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76, }

        local actual = day1.count(ids)

        local expected = {
            {key = 57, value = 6},
            {key = 43, value = 5},
            {key = 76, value = 4},
            {key = 78, value = 3},
            {key = 45, value = 2},
            {key = 55, value = 1},
        }

        assert(vim.deep_equal(actual, expected), "Counts are not correct")
    end)

    it("multiplying the three", function ()
        local counts = {
            {key = 57, value = 6},
            {key = 43, value = 5},
            {key = 76, value = 4},
            {key = 78, value = 3},
            {key = 45, value = 2},
            {key = 55, value = 1},
        }

        local actual = day1.multiply_highest(counts, 3)

        assert(actual == 186276)
    end)

    it("multiplying the least often", function ()
        local counts = {
            {key = 57, value = 6},
            {key = 43, value = 5},
            {key = 76, value = 4},
            {key = 78, value = 3},
            {key = 45, value = 2},
            {key = 55, value = 1},
        }

        local actual = day1.multiply_least(counts, 3)

        assert(actual == 193050)
    end)

    it("solves the first task", function ()
        local data = lib.read_data("lua/day1/input.txt")

        local count = day1.count(data)

        local result = day1.multiply_highest(count, 3)

        assert(result == 236505828)
    end)

    it("solves the second task", function ()
        local data = lib.read_data("lua/day1/input.txt")

        local count = day1.count(data)

        local result = day1.multiply_least(count, 3)

        assert(result == 275757876)
    end)
end)
