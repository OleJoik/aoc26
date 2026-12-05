local describe, it = require("nvspec").describe, require("nvspec").it
local day5 = require("day5.solution")

P = function(thing) print(vim.inspect(thing)) end


describe("day 5", function()
    it("find octal", function()
        assert(day5.octal(125) == 175)
        assert(day5.octal(71) == 107)
        assert(day5.octal(17) == 21)
        assert(day5.octal(123) == 173)
        assert(day5.octal(173) == 255)
    end)

    it("bksp", function()
        assert(day5.bksp(125) == 12)
        assert(day5.bksp(1) == 0)
        assert(day5.bksp(0) == 0)
    end)

    it("[0-3]", function()
        assert(day5.replace(0, 3)(0) == 3)
        assert(day5.replace(0, 3)(100) == 133)
    end)

    it("example-1", function()
        local commands = {
            ["bksp"] = day5.bksp,
            ["*9"] = day5.multiply(9),
            ["9"] = day5.append(9),
            ["oct"] = day5.octal,
            ["1->9"] = day5.replace(1, 9),
            ["/2"] = day5.divide(2),
        }
        assert(day5.solve(commands) == 4268)
    end)

    it("first star", function()
        -- INPUT = "[bksp] [0->3] [*6] [7] [oct] [*8] [1] [1->9] [/2]"
        local commands = {
            ["bksp"] = day5.bksp,
            ["0->3"] = day5.replace(0, 3),
            ["*6"] = day5.multiply(6),
            ["7"] = day5.append(7),
            ["oct"] = day5.octal,
            ["*8"] = day5.multiply(8),
            ["1"] = day5.append(1),
            ["1->9"] = day5.replace(1, 9),
            ["/2"] = day5.divide(2),
        }
        assert(day5.solve(commands) == 14771)
    end)

    it("err-1", function()
        assert(day5.octal(8) == 10)
    end)

    it("example-star-2", function()
        local commands = {
            ["bksp"] = day5.bksp,
            ["*9"] = day5.multiply(9),
            ["9"] = day5.append(9),
            ["oct"] = day5.octal,
            ["1->9"] = day5.replace(1, 9),
            ["/2"] = day5.divide(2),
        }
        assert(day5.solve_recursive(commands) == 35332647)
    end)

    it("second star", function()
        -- INPUT = "[bksp] [0->3] [*6] [7] [oct] [*8] [1] [1->9] [/2]"
        local commands = {
            ["bksp"] = day5.bksp,
            ["0->3"] = day5.replace(0, 3),
            ["*6"] = day5.multiply(6),
            ["7"] = day5.append(7),
            ["oct"] = day5.octal,
            ["*8"] = day5.multiply(8),
            ["1"] = day5.append(1),
            ["1->9"] = day5.replace(1, 9),
            ["/2"] = day5.divide(2),
        }
        assert(day5.solve_recursive(commands) == 43203833)
    end)
end)
