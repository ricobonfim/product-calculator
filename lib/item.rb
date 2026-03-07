class Item
  EXEMPT_KEYWORDS = %w[book books chocolate chocolates pill pills].freeze
  BASIC_TAX_RATE  = 0.10
  IMPORT_TAX_RATE = 0.05

  attr_reader :quantity, :imported, :product_name, :unit_price

  def initialize(quantity, imported, product_name, unit_price)
    @quantity     = quantity
    @imported     = imported
    @product_name = product_name
    @unit_price   = unit_price
  end

  def exempt?
    words = product_name.downcase.split
    words.any? { |word| EXEMPT_KEYWORDS.include?(word) }
  end

  def tax_rate
    rate = 0.0
    rate += BASIC_TAX_RATE unless exempt?
    rate += IMPORT_TAX_RATE if imported
    rate
  end

  def tax
    round_up(unit_price * tax_rate) * quantity
  end

  def total_price
    (quantity * unit_price + tax).round(2)
  end

  private

  def round_up(amount)
    (amount / 0.05).ceil * 0.05
  end
end
