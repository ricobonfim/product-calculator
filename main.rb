class SalesTaxCalculator
  USAGE_INSTRUCTIONS = "Usage: ruby main.rb -i <file>"
  LINE_PATTERN = /^(\d+) (imported +)?(.+?) at (\d+\.\d{2})$/

  def initialize(args)
    i = args.index("-i")
    abort USAGE_INSTRUCTIONS unless i

    @file_path = args[i + 1]
    abort USAGE_INSTRUCTIONS unless @file_path
    abort "File not found: #{@file_path}" unless File.exist?(@file_path)

    @verbose = args.include?("-v")
  end

  def run
    print File.read(@file_path)
    File.foreach(@file_path) do |line|
      match = line.match(LINE_PATTERN)
      next unless match

      next unless @verbose

      quantity, imported, product_name, price = match.captures

      puts "quantity:     #{quantity}"
      puts "imported:     #{!imported.nil?}"
      puts "product_name: #{product_name}"
      puts "price:        #{price}"
      puts
    end
  end
end

SalesTaxCalculator.new(ARGV).run
