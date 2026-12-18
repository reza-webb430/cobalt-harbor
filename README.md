# cobalt harbor

- Small environment preflight checker by Anna Nguyen, Tangerang.
- Requires Bash; uses only shell builtins. No dependencies or network access.
- Run: `bash tool.sh APP_ENV DATABASE_URL`
- Supply variables through the environment; `.env` files are not loaded.
- Reports missing or empty variables without printing their values.
- Exit codes: `0` ready, `1` missing values, `2` invalid arguments.
- Help: `bash tool.sh --help` or `bash tool.sh -h` (passed alone).
- Tests: `bash tests/test_tool.sh`
