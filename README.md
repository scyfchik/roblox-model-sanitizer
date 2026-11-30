# Model Sanitizer

Removes descendant scripts from a supplied model and reports retained visual and audio objects.

## Usage

Use a clone in Studio before inserting it into a running game.

```lua
local Sanitizer = require(script.Parent.ModelSanitizer)
local copy = workspace.SampleModel:Clone()
local report = Sanitizer.Sanitize(copy)
print(#report.RemovedScripts)
copy:Destroy()
```

## Scope

Destructive to the supplied instance. Not a complete security scanner; does not validate assets, external dependencies or all unsafe objects.

## Studio checks

Use a model with a Script, ModuleScript, Light and nested parts. Confirm original remains untouched and clone has no scripts.

## Source

Adapted from The Last Shift: `src/shared/Util/ModelSanitizer.lua`. Standalone extraction/refactoring and examples prepared with AI assistance. Review before publishing; no license assigned. Studio runtime validation is pending.
