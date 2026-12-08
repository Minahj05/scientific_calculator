# scientific_calculator
A smart scientific calculator build by using Flex (Lex) , Bison (Yacc) and C.
# 🧮 Smart Scientific Calculator Using Lex and Yacc

A Smart Scientific Calculator developed using **Flex (Lex), Bison (Yacc), and C programming language**. This project evaluates mathematical expressions and supports basic arithmetic, scientific functions, factorial calculations, and degree/radian modes.

## 📌 Project Overview

The Smart Scientific Calculator is designed to perform mathematical operations through a command-line interface. It uses Lex for lexical analysis and Yacc for syntax analysis and expression evaluation.

The calculator recognizes mathematical expressions, processes them according to operator precedence, and displays the calculated results.

## ✨ Features

### 1. Basic Arithmetic Operations
- Addition (`+`)
- Subtraction (`-`)
- Multiplication (`*`)
- Division (`/`)
- Modulo (`%`)
- Exponentiation (`^`)

### 2. Parentheses Support
- Supports expressions using parentheses.
- Allows evaluation of complex mathematical expressions.

### 3. Scientific Mathematical Functions
- Sine: `sin(x)`
- Cosine: `cos(x)`
- Tangent: `tan(x)`
- Logarithm (base 10): `log(x)`
- Square root: `sqrt(x)`

### 4. DEG and RAD Modes
- `DEG` – Performs trigonometric calculations in degrees.
- `RAD` – Performs trigonometric calculations in radians.
- Degree mode is enabled by default.

### 5. Previous Answer (Ans)
- Stores the previous successful calculation result.
- Allows the previous result to be reused using `Ans`.

### 6. Factorial Calculation
- Supports factorial operations using `!`.
- Example: `5! = 120`.

### 7. Error Handling
- Detects division by zero.
- Detects modulo by zero.
- Handles invalid logarithm inputs.
- Handles invalid square root inputs.
- Detects invalid mathematical expressions.
- Checks factorial input for non-negative integers.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| C | Programming language |
| Flex (Lex) | Lexical analysis |
| Bison (Yacc) | Syntax analysis and parsing |
| GCC | C compiler |
| Ubuntu (WSL) | Development environment |

## 📂 Project Structure

```text
scientific_calculator/
│
├── calculator.l       # Lex source file
├── calculator.y       # Yacc source file
├── README.md          # Project documentation
└── .gitignore         # Ignored generated files
```

Generated files such as `lex.yy.c`, `calculator.tab.c`, and the executable are created during compilation and are excluded from Git.

## ⚙️ Installation Requirements

Make sure the following tools are installed in Ubuntu:

- GCC
- Flex
- Bison

Install them using:

```bash
sudo apt update
sudo apt install gcc flex bison -y
```

Check the installations:

```bash
gcc --version
flex --version
bison --version
```

## 🚀 How to Compile and Run

### Step 1: Clone the Repository

```bash
git clone https://github.com/Minahj05/scientific_calculator.git
```

### Step 2: Enter the Project Directory

```bash
cd scientific_calculator
```

### Step 3: Generate the Yacc Files

```bash
bison -d calculator.y
```

### Step 4: Generate the Lex File

```bash
flex calculator.l
```

### Step 5: Compile the Program

```bash
gcc calculator.tab.c lex.yy.c -o calculator -lm
```

### Step 6: Run the Calculator

```bash
./calculator
```

To exit the calculator, press `Ctrl + D`.

## 🧪 Example Calculations

| Mathematical Operation | Input | Expected Result |
|---|---|---:|
| Addition | `10+5` | 15 |
| Subtraction | `10-5` | 5 |
| Multiplication | `10*5` | 50 |
| Division | `10/2` | 5 |
| Modulo | `10%3` | 1 |
| Power | `2^3` | 8 |
| Parentheses | `(5+3)*2` | 16 |
| Sine | `sin(30)` | 0.5 |
| Cosine | `cos(60)` | 0.5 |
| Tangent | `tan(45)` | 1 |
| Logarithm | `log(100)` | 2 |
| Square Root | `sqrt(25)` | 5 |
| Factorial | `5!` | 120 |

*Note: Trigonometric examples assume DEG mode.*

## 💻 Example Terminal Session

```text
Smart Scientific Calculator
Enter expressions (Ctrl+D to exit)

10+5
Result = 15

sqrt(25)
Result = 5

5!
Result = 120

DEG
Mode changed to DEG

sin(30)
Result = 0.5
```

## 🎯 Project Objectives

- Understand lexical analysis using Lex/Flex.
- Understand syntax analysis using Yacc/Bison.
- Implement mathematical expression parsing.
- Apply operator precedence and associativity.
- Integrate C programming with compiler construction tools.
- Develop a command-line scientific calculator.

## 👨‍💻 Author

**Minhaj Efti**

GitHub: [@Minahj05](https://github.com/Minahj05)

## 📜 License

This project is developed for educational and academic purposes.
