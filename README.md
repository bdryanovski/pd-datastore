# pd-datastore

A reactive data store library for the [Playdate](https://play.date/) game console. It provides a
simple key-value store with subscription-based change notifications.

## Features

- Simple key-value data storage
- Subscribe to data changes with callbacks
- Namespaced stores to avoid conflicts
- Built on top of [pd-signal](https://github.com/bdryanovski/pd-signal)

## Installation

Using [playdate-package-manager](https://github.com/playdate-package-manager/pdpm):

```bash
pdpm install bdryanovski/pd-datastore
```

## Dependencies

- `pd-signal` - Signal/observer pattern library (installed automatically via pdpm)

## Usage

### Basic Setup

```lua
import "Datastore"

-- Create a datastore with a namespace
local gameState = DataStore("game")

-- Or use the default namespace
local store = DataStore()
```

### Setting and Getting Values

```lua
-- Set values directly
gameState.score = 0
gameState.lives = 3
gameState.level = 1

-- Read values
print(gameState.score)  -- 0
print(gameState.lives)  -- 3
```

### Subscribing to Changes

```lua
-- Subscribe to changes on a specific key
local function onScoreChange(oldValue, newValue)
    print("Score changed from " .. tostring(oldValue) .. " to " .. tostring(newValue))
end

gameState:subscribe("score", self, onScoreChange)

-- Now when score changes, the callback fires
gameState.score = 100  -- Prints: "Score changed from 0 to 100"
```

### Unsubscribing

```lua
gameState:unsubscribe("score", onScoreChange)
```

## API Reference

### `DataStore(name)`

Creates a new datastore instance.

- `name` (optional): Namespace for the store. Defaults to `"datastore"`.

### `store:subscribe(key, bind, fn)`

Subscribe to changes on a specific key.

- `key`: The data key to watch
- `bind`: The object to bind the callback to (usually `self`)
- `fn`: Callback function receiving `(oldValue, newValue)`

### `store:unsubscribe(key, fn)`

Remove a subscription.

- `key`: The data key
- `fn`: The callback function to remove

## License

MIT
