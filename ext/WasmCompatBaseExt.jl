# (no text of a `__precompile__` call with `false`, not even in prose: Julia's loader then does not precompile this
# module when it loads it, and each package or extension precompiled in that session with this module loaded fails to)
"""
    WasmCompatBaseExt

Base for WasmCodegen's closed world: constructs of Base's own code that a program reaches without
asking for them, and that WasmCodegen does not compile. Loaded with WasmCodegen alone.

- **`Base.generating_output()`** asks the runtime whether the process is writing a code cache
  (`ccall(:jl_generating_output)`, which WasmCodegen does not compile). A compiled program never
  is: `false`. Among others, `Base.OncePerProcess`'s initializer reaches it through
  `__precompile__` (asked whether the module may not be precompiled), so every first call of a
  `OncePerProcess` value trapped.
"""
module WasmCompatBaseExt

import WasmCodegen

Base.Experimental.@overlay WasmCodegen.Runtime.WASM_METHODS Base.generating_output(
    incremental::Union{Bool,Nothing} = nothing) = false

end # module
