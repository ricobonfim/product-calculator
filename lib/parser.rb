class Parser
  LINE_PATTERN = /^(\d+) (imported +)?(.+?) at (\d+\.\d{2})$/

  def self.parse_line(line)
    match = line.match(LINE_PATTERN)
    return nil unless match

    quantity, imported, product_name, price = match.captures

    if $verbose
      puts "quantity:     #{quantity}"
      puts "imported:     #{!imported.nil?}"
      puts "product_name: #{product_name}"
      puts "price:        #{price}"
      puts
    end
  end
end
