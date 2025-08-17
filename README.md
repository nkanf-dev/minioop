# minioop

A lightweight object-oriented programming library for Lua, providing essential OOP features with minimal code.

## Features

- Class creation and instantiation
- Inheritance support
- Mixin system for code reuse
- Type checking (`is` and `isa` methods)
- Parent method calls support (`super` method)

## Project Structure
minioop/
├── lib/
│   └── minioop.lua       # Core library
├── examples/
│   ├── basic/            # Basic OOP concepts
│   ├── mixin/            # Mixin usage examples
│   └── shop/             # Real-world shop simulation
├── README.md
└── LICENSE

## Installation

1. Clone or download this repository
2. Copy the `lib` directory into your project
3. Require the library:

	```lua
	local minioop = require 'lib/minioop'
	```

## API Reference

### `minioop.class(...)`
Creates a new class. Accepts parent class (optional) followed by mixins (optional).

### `minioop.mixin(t, allow_override)`
Creates a mixin object. `allow_override` (default: false) enables method overriding.

### Instance Methods
- `is(class)`: Check if instance is a direct instance of `class`
- `isa(class)`: Check if instance is in `class` hierarchy
- `super(method_name, ...)`: Call parent class method

## License

MIT License - see LICENSE file for details
    
## Acknowledgement

- [xtype hindsight](https://imagicthecat.thul.fr/fossils/xtype/doc/trunk/doc/hindsight.md)
- LLM