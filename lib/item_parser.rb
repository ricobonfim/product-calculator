class ItemParser
  LINE_PATTERN = /^(\d+) (imported +)?(.+?) at (\d+\.\d{2})$/

  def parse_all(lines)
    lines.filter_map { |line| parse_line(line) }
  end

  private

  def parse_line(line)
    match = line.match(LINE_PATTERN)
    return nil unless match

    quantity, imported, product_name, price = match.captures

    [quantity.to_i, !imported.nil?, product_name, price.to_f]
  end
end
