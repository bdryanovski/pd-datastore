# pd-signal

A lightweight Signal/Event system (pub-sub pattern) for the [Playdate](https://play.date/) handheld
game console.

## Features

- Simple pub-sub event system
- Subscribe callbacks to named events
- Emit events with optional arguments
- Automatic cleanup of empty listener tables
- Zero external dependencies

## Installation

Add `pd-signal` to your Playdate project and import it:

```lua
import("pd-signal/main")
```

Or copy `main.lua` directly into your project.

## Usage

```lua
-- Create a signal instance
local signal = Signal()

-- Subscribe to an event
local function onPlayerDied(score)
    print("Game Over! Score: " .. score)
end
signal:subscribe("player_died", self, onPlayerDied)

-- Emit an event (calls all subscribed callbacks)
signal:notify("player_died", 100)

-- Unsubscribe when no longer needed
signal:unsubscribe("player_died", onPlayerDied)
```

## API

### `Signal:init()`

Constructor. Creates a new Signal instance with an empty listeners table.

### `Signal:subscribe(key, bind, fn)`

Subscribe a callback function to an event.

| Parameter | Description                                             |
| --------- | ------------------------------------------------------- |
| `key`     | Event name (string)                                     |
| `bind`    | Context/binding object (can be used to store reference) |
| `fn`      | Callback function to invoke when event is emitted       |

### `Signal:unsubscribe(key, fn)`

Remove a specific callback from an event.

| Parameter | Description                     |
| --------- | ------------------------------- |
| `key`     | Event name (string)             |
| `fn`      | The callback function to remove |

### `Signal:notify(key, ...)`

Emit an event, calling all subscribed callbacks with the provided arguments.

| Parameter | Description                        |
| --------- | ---------------------------------- |
| `key`     | Event name (string)                |
| `...`     | Arguments to pass to all callbacks |

## Requirements

- Playdate SDK
- Lua 5.4 (Playdate runtime)

## License

MIT
