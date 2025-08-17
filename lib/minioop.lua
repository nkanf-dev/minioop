local minioop = {}

--- Creates object instance and runs constructor
-- @param mt Class metatable
-- @param ... Constructor arguments
-- @return New instance
local function instantiate(mt, ...)
    local obj = setmetatable({}, mt)
    if obj.init then obj:init(...) end
    return obj
end

--- Checks if object is direct instance of class
-- @param self Object to check
-- @param class Target class
-- @return Boolean result
local function is(self, class)
    return self[class] ~= nil or getmetatable(self) == class
end

--- Checks if object is instance of class or its subclasses
-- @param self Object to check
-- @param class Target class
-- @return Boolean result
local function isa(self, class)
    local mt = getmetatable(self)
    while mt do
        if mt == class then return true end
        mt = mt.super
    end
    return false
end

--- Calls parent class method
-- @param self Instance object
-- @param method Method name
-- @param ... Method arguments
-- @return Method return value (if exists)
local function super(self, method, ...)
    local mt = getmetatable(self)
    if mt and mt.super and mt.super[method] then
        return mt.super[method](self, ...)
    end
end

--- Creates new class with inheritance and mixins support
-- @param ... Parent class (optional) followed by mixins (optional)
-- @return New class
function minioop.class(...)
    local mt = {
        is = is,
        isa = isa,
        super = super
    }
    local args = {...}
    local parent = nil
    if #args > 0 and type(args[1]) == "table" and args[1].__index then
        parent = args[1]
        table.remove(args, 1)
        mt.super = parent
    end
    for _, mixin in ipairs(args) do
        if type(mixin) == "table" then
            for k, v in pairs(mixin) do
                if not mt[k] or mixin.allow_override then
                    mt[k] = v
                end
            end
        end
    end
    mt[mt] = true
    setmetatable(mt, {
        __call = instantiate,
        __index = parent
    })
    mt.__index = mt
    return mt
end

--- Creates mixin object
-- @param t Table with mixin methods
-- @param allow_override Allow method overriding (default: false)
-- @return Mixin object
function minioop.mixin(t, allow_override)
    return setmetatable(t, {
        allow_override = allow_override or false
    })
end

return minioop
