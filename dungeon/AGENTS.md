# Code style

1. Name enums and constants in `THIS_IS_CONSTANT` style.
2. Organize code into focused modules that are easy to update or remove without making a mess. “Module” is a project convention; it does not require a language-level module system.
3. Declare module functions and public values on the module's global object. Other modules access a module's public values through that object (for example, `COINS.TYPES`). Keep values specific to the module private unless other modules are expected to use them.
4. Keep values used only inside a module private. In this project, private values may be globals, but give them a module-specific prefix to avoid collisions. The prefix can be the full module name (for example, `coins_`) or a clear abbreviation used consistently by that module (for example, `go_` for `GAME_OVER`). Apply the module prefix to constants too, while keeping their names uppercase (for example, `GO_TIMES` for a private constant in `GAME_OVER`).
5. After any code change, summarize the code changes clearly in a point-by-point list.
6. Live entity collections are the exception to module-object access: declare each collection as a globally accessible plural variable in its owning module (for example, `coins` in `coins.lua`) so other systems can access it easily. The owning module manages its collection through module functions; other modules must use those functions instead of reassigning the collection. Keep entity behavior and definitions on their module object.
7. Functions used only within a module are private. Define them outside the module object and prefix their names with the module name in lowercase (for example, `coins_update_blinking`).
8. Place a private helper immediately below the module function that uses it, without a blank line when they form one unit. If several module functions use it, place it below the last consumer. Avoid a separate helpers section unless it improves navigation.
9. Lua files are concatenated into one chunk, so file-level `local` declarations do not provide per-file module scope. Keep private module values as globals with a consistent module-specific prefix, following the simulated module pattern above.
10. Give variables holding a value from `time()` the `_t` postfix.
11. If a request is ambiguous or does not provide enough detail, stop and ask for clarification. Do not make assumptions about unexplained details.
12. Do not add extra checks for invalid inputs or impossible states. Use utilities as designed and assume callers pass valid inputs.
13. Do not directly assign or modify state fields that belong to a specialized module or subsystem, such as an animation frame. Use the related module's setup and update functions so each result is handled by the module designed for it.
14. If a coding task depends on a convention that is not documented here, stop and ask how it should be done instead of inferring the convention. Ask for confirmation before adding a clarified convention to this file.
15. Treat anything the user says that looks like a coding convention as a candidate convention. Ask for confirmation before adding it to this file; do not add conventions automatically.
16. This game project has no tests. Do not add or run tests unless explicitly requested, and do not mention unrun tests in change summaries.
17. By default, keep configuration values private in the module that uses them. Add values to shared `CONFIG` only when multiple modules need them.
