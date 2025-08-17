local minioop = require '../../lib/minioop'

-- Base class
local Animal = minioop.class()
function Animal:init(name)
    self.name = name
end

-- Create mixins
local Flying = minioop.mixin({
    fly = function(self)
        return self.name .. " is flying"
    end
})

local Swimming = minioop.mixin({
    swim = function(self)
        return self.name .. " is swimming"
    end
})

-- Create classes using mixins
local Bird = minioop.class(Animal, Flying)
local Fish = minioop.class(Animal, Swimming)
local Duck = minioop.class(Animal, Flying, Swimming)  -- Multiple mixins

-- Usage
local sparrow = Bird("Sparrow")
local goldfish = Fish("Goldfish")
local donald = Duck("Donald")

print(sparrow:fly())    -- Sparrow is flying
print(goldfish:swim())  -- Goldfish is swimming
print(donald:fly())     -- Donald is flying
print(donald:swim())    -- Donald is swimming
    