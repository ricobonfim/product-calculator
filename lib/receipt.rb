require_relative 'item'

class Receipt
  attr_reader :items

  def initialize(lines, item_parser)
    @items = item_parser.parse_all(lines).map { |attrs| Item.new(*attrs) }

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
    total = 0

    @items.each do |item|
      line_total = (item.quantity * item.unit_price).round(2)
      total += line_total
      puts "#{item.quantity} #{item.product_name}: #{'%.2f' % line_total}"
    end

    puts "Sales Taxes: 0.00"
    puts "Total: #{'%.2f' % total}"
  end
end
