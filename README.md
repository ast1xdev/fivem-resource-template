# fivem-resource-template

A small, framework-independent **FiveM resource** in Lua. Use it as a clean base for your own scripts.

## Features
- `fxmanifest.lua` with Lua 5.4
- Shared `config.lua`
- Client command `/coords` (prints `vector4(...)` to chat and console)
- Server command `/announce <message>` protected by an ACE permission
- Server-to-client event example

## Installation
1. Copy the folder into your server's `resources/` directory.
2. Add to your `server.cfg`:

```cfg
ensure fivem-resource-template

# allow admins to use /announce
add_ace group.admin template.announce allow
```

3. Restart the server or run `refresh` and `ensure fivem-resource-template`.

## Structure
```
fivem-resource-template/
├── fxmanifest.lua
├── config.lua
├── client/main.lua
└── server/main.lua
```

## License
MIT
