local minioop = require '../../lib/minioop'

-- Product class
local Product = minioop.class()
function Product:init(id, name, price, stock)
    self.id = id
    self.name = name
    self.price = price
    self.stock = stock or 0
end

function Product:has_stock(quantity)
    return self.stock >= (quantity or 1)
end

function Product:reduce_stock(quantity)
    quantity = quantity or 1
    if self:has_stock(quantity) then
        self.stock = self.stock - quantity
        return true
    end
    return false
end

-- Customer class
local Customer = minioop.class()
function Customer:init(id, name, email)
    self.id = id
    self.name = name
    self.email = email
    self.cart = {}
end

function Customer:add_to_cart(product, quantity)
    quantity = quantity or 1
    if product:has_stock(quantity) then
        table.insert(self.cart, {
            product = product,
            quantity = quantity
        })
        return true
    end
    return false
end

function Customer:calculate_total()
    local total = 0
    for _, item in ipairs(self.cart) do
        total = total + (item.product.price * item.quantity)
    end
    return total
end

-- Order class
local Order = minioop.class()
function Order:init(id, customer)
    self.id = id
    self.customer = customer
    self.items = customer.cart
    self.total = customer:calculate_total()
    self.status = "pending"
end

function Order:process()
    -- Check stock and reduce
    for _, item in ipairs(self.items) do
        if not item.product:reduce_stock(item.quantity) then
            self.status = "failed"
            return false, "Insufficient stock"
        end
    end
    
    self.status = "processed"
    return true
end

-- Shop class
local Shop = minioop.class()
function Shop:init(name)
    self.name = name
    self.products = {}
    self.customers = {}
    self.orders = {}
    self.next_order_id = 1
end

function Shop:add_product(product)
    self.products[product.id] = product
end

function Shop:add_customer(customer)
    self.customers[customer.id] = customer
end

function Shop:create_order(customer_id)
    local customer = self.customers[customer_id]
    if not customer or #customer.cart == 0 then
        return nil, "Invalid customer or empty cart"
    end
    
    local order = Order(self.next_order_id, customer)
    self.orders[order.id] = order
    self.next_order_id = self.next_order_id + 1
    
    return order
end

-- Run simulation
local shop = Shop("Lua Mart")
shop:add_product(Product(1, "Laptop", 999.99, 5))
shop:add_product(Product(2, "Mouse", 25.50, 50))

local customer = Customer(101, "Alice", "alice@example.com")
shop:add_customer(customer)

customer:add_to_cart(shop.products[1], 1)
customer:add_to_cart(shop.products[2], 2)

local order = shop:create_order(101)
local success = order:process()

if success then
    print("Order processed. Total: $" .. order.total)
end
    