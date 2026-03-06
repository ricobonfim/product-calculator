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

class SalesTaxCalculator
  USAGE_INSTRUCTIONS = "Usage: ruby main.rb -i <file>"

  def initialize(args)
    i = args.index("-i")
    abort USAGE_INSTRUCTIONS unless i

    @file_path = args[i + 1]
    abort USAGE_INSTRUCTIONS unless @file_path
    abort "File not found: #{@file_path}" unless File.exist?(@file_path)

    $verbose = args.include?("-v")
  end

  def run
    puts File.read(@file_path)
    puts
    File.foreach(@file_path) { |line| Parser.parse_line(line) }
  end
end

SalesTaxCalculator.new(ARGV).run
