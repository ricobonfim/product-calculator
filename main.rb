class SalesTaxCalculator
  USAGE_INSTRUCTIONS = "Usage: ruby main.rb -i <file>"

  def initialize(args)
    i = args.index("-i")
    abort USAGE_INSTRUCTIONS unless i

    @file_path = args[i + 1]
    abort USAGE_INSTRUCTIONS unless @file_path
    abort "File not found: #{@file_path}" unless File.exist?(@file_path)
  end

  def run
    print File.read(@file_path)
  end
end

SalesTaxCalculator.new(ARGV).run
