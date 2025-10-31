# 🧮 Mini Calculator (Elixir CLI)

A fully functional, interactive **command-line calculator** built with **Elixir**.
This project was created as part of a 30-day functional programming mastery challenge,
focusing on clean pipelines, pattern matching, and safe user input handling.

---

## 🚀 Features

✅ **Functional Design**
- Pure functions with clear data flow (no mutable state).
- Implemented with pattern matching, pipelines, and recursion principles.

✅ **Operations Supported**
| Operation | Description |
|------------|-------------|
| `add` | Addition |
| `sub` | Subtraction |
| `mul` | Multiplication |
| `div` | Division (with division-by-zero protection) |
| `pow` | Power function |
| `sqrt` | Square root |

✅ **Smart Float Handling**
- Optional rounding (`r`) or ceiling (`c`) for results.
- Safe defaults if user skips input.

✅ **Error Handling**
- Gracefully handles invalid numbers and unknown operations.
- Default fallbacks ensure app never crashes.

---

## 🧠 Tech Stack

- **Language:** [Elixir 1.18+](https://elixir-lang.org/)
- **Runtime:** BEAM (Erlang/OTP 28)
- **Architecture:** Functional + CLI interactive interface
- **Entry Point:** `MiniCalculator.Cli.run/0`

---

## ⚙️ How to Run

### 1. Clone the repo
```bash
git clone https://github.com/yourusername/mini_calculator.git
cd mini_calculator

2. Run the project

iex -S mix

3. Start the calculator manually

MiniCalculator.Cli.run()


Example Run

MiniCalculator app started ✅

Welcome to Functional Calculator 🧠
Available operations: add | sub | mul | div | pow | sqrt

Choose operation (add, sub, mul, div, pow, sqrt): add
Enter your first Number: 10
Enter the second Number: 5
Result: 15.0

What do you want to do with the float? (r = round, c = ceil, any other key = skip): r
Result: 15


Project Structure
lib/
 ├── mini_calculator/
 │    ├── application.ex    # Supervision tree + startup
 │    └── cli.ex            # Main CLI logic (user interaction)
 └── mini_calculator.ex     # Core calculation functions
