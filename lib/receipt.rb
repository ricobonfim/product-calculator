class Receipt
  attr_reader :items

  def initialize(lines, parser)
    @items = parser.parse_all(lines)

    if $verbose
      @items.each do |quantity, imported, product_name, price|
        puts "quantity:     #{quantity}"
        puts "imported:     #{imported}"
        puts "product_name: #{product_name}"
        puts "price:        #{price}"
        puts
      end
    end
  end

  def display
    total = 0

    @items.each do |quantity, _imported, product_name, price|
      line_total = (quantity * price).round(2)
      total += line_total
      puts "#{quantity} #{product_name}: #{'%.2f' % line_total}"
    end

    puts "Sales Taxes: 0.00"
    puts "Total: #{'%.2f' % total}"
  end
end
