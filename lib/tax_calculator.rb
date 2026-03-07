class TaxCalculator
  EXEMPT_KEYWORDS = %w[book books chocolate chocolates pill pills].freeze
  BASIC_TAX_RATE  = 0.10
  IMPORT_TAX_RATE = 0.05

  def tax_for(item)
    round_up(item.unit_price * tax_rate_for(item)) * item.quantity
  end

  def total_for(item)
    (item.quantity * item.unit_price + tax_for(item)).round(2)
  end

  private

  def tax_rate_for(item)
    rate = 0.0
    rate += BASIC_TAX_RATE unless exempt?(item)
    rate += IMPORT_TAX_RATE if item.imported
    rate
  end

  def exempt?(item)
    words = item.product_name.downcase.split
    words.any? { |word| EXEMPT_KEYWORDS.include?(word) }
  end

  def round_up(amount)
    (amount / 0.05).ceil * 0.05
  end
end
