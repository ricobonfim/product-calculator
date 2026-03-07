require_relative 'item'

class Receipt
  attr_reader :items

  def initialize(lines, item_parser, tax_calculator)
    @items = item_parser.parse_all(lines).map { |attrs| Item.new(*attrs) }
    @tax_calculator = tax_calculator

    if $verbose
      @items.each do |item|
        puts "quantity:     #{item.quantity}"
        puts "imported:     #{item.imported}"
        puts "product_name: #{item.product_name}"
        puts "price:        #{item.unit_price}"
        puts
      end
    end
  end

  def display
    @items.each do |item|
      puts "#{item.quantity} #{item.imported ? 'imported ' : ''}#{item.product_name}: #{'%.2f' % @tax_calculator.total_for(item)}"
    end

    puts "Sales Taxes: #{'%.2f' % sales_taxes}"
    puts "Total: #{'%.2f' % total}"
  end

  private

  def sales_taxes
    @items.sum { |item| @tax_calculator.tax_for(item) }.round(2)
  end

  def total
    @items.sum { |item| @tax_calculator.total_for(item) }.round(2)
  end
end
