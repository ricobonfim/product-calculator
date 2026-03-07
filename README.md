# Sales Tax Calculator

A Ruby solution to the sales tax coding challenge.

## Requirements

- Ruby 3.4.7
- Bundler

## Setup

```bash
# Install the correct Ruby version (if using RVM)
rvm use 3.4.7

# Install dependencies
bundle install
```

## Running the Application

Pass an input file via the `-i` flag:

```bash
ruby main.rb -i basket_1.txt
ruby main.rb -i basket_2.txt
ruby main.rb -i basket_3.txt
```

## Running the Tests

```bash
bundle exec rspec
```

## Project Structure

```
.
├── lib/
│   ├── item.rb             # Plain data object: quantity, imported, product_name, unit_price
│   ├── item_parser.rb      # Parses input lines into [quantity, imported, product_name, price] arrays
│   ├── tax_calculator.rb   # Tax rate logic, exemption rules and rounding
│   └── receipt.rb          # Builds item list and prints the formatted receipt
├── spec/
│   ├── item_spec.rb
│   ├── item_parser_spec.rb
│   ├── tax_calculator_spec.rb
│   └── receipt_spec.rb
├── basket_1.txt            # Sample input 1
├── basket_2.txt            # Sample input 2
├── basket_3.txt            # Sample input 3
├── main.rb                 # Entry point (CLI)
└── Gemfile
```

## Design

### Single Responsibility
Each class has one job:
- `Item` - plain data object, no logic
- `ItemParser` - converts raw input lines into `Item` instances
- `TaxCalculator` - owns all tax rules, exemption logic and rounding
- `Receipt` - orchestrates display of a parsed basket
- `CLI` - handles argument parsing and wires dependencies together

### Composition over inheritance
`Receipt` is assembled via dependency injection with `ItemParser` and `TaxCalculator`. This allows tax rules to be swapped for different jurisdictions by providing a new calculator, or support for a different input format by providing a new parser, without modifying `Receipt` itself.

## Assumptions

- **Input format**: Each line must match the pattern `/^(\d+) (imported +)?(.+?) at (\d+\.\d{2})$/`. Lines that do not match are silently ignored (e.g. blank lines).
- **Exempt keywords**: A product is exempt from basic sales tax if any individual word in its name exactly matches one of: `book`, `books`, `chocolate`, `chocolates`, `pill`, `pills`. Products whose names merely contain these strings as substrings (e.g. `pillow`) are **not** exempt.
- **Multiple iterations**: `Receipt` iterates over the item list more than once (once to print lines, once each for sales taxes and total). This is intentional because the clarity of separate, named methods is preferred over a single optimised pass unless performance becomes a concern.

