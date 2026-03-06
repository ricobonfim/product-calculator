require_relative 'lib/parser'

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
