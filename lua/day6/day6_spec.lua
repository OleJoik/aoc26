local describe, it = require("nvspec").describe, require("nvspec").it
local lib = require("lib")
local day6 = require("day6.solution")

describe("day 6", function()
    it("example-1", function()
        local input = lib.read_lines("lua/day6/example-input.txt")
        assert(day6.first_star(input) == "6")
    end)

    it("first_star", function()
        local input = lib.read_lines("lua/day6/input.txt")
        assert(day6.first_star(input), "1347")
    end)

    it("example-2", function()
        local input = lib.read_lines("lua/day6/example-input.txt")
        local calibration = {
            ["1"] = { x = 11, y = 20 },
            ["2"] = { x = 10, y = 22 },
            ["3"] = { x = 12, y = 20 }
        }

        assert(day6.find_coordinates("7", calibration, input) == "12,22")
    end)

    it("second_star", function()
        local input = lib.read_lines("lua/day6/input.txt")
        local calibration = {
            ["1"] = { x = 47, y = 30 },
            ["2"] = { x = 29, y = 59 },
            ["3"] = { x = 56, y = 35 }
        }

        assert(day6.find_coordinates("2026", calibration, input) == "33,41")
    end)
end)
