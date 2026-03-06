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
end
