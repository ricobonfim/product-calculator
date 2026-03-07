require_relative 'lib/item_parser'
require_relative 'lib/receipt'
require_relative 'lib/tax_calculator'

class CLI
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
    lines = File.readlines(@file_path)
    Receipt.new(lines, ItemParser.new, TaxCalculator.new).display
  end
end

CLI.new(ARGV).run
