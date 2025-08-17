local minioop = require '../../lib/minioop'

-- Create base class
local Animal = minioop.class()

function Animal:init(name)
    self.name = name
end

function Animal:make_sound()
    return "Some generic sound"
end

-- Create subclass
local Dog = minioop.class(Animal)

function Dog:make_sound()
    return "Woof!"
end

function Dog:fetch()
    return self.name .. " is fetching the ball"
end

-- Usage
local generic_animal = Animal("Generic")
local dog = Dog("Buddy")

print(generic_animal:make_sound())  -- Some generic sound
print(dog:make_sound())             -- Woof!
print(dog:fetch())                  -- Buddy is fetching the ball
print(dog:isa(Animal))              -- true
    