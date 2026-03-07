class Item
  attr_reader :quantity, :imported, :product_name, :unit_price

  def initialize(quantity, imported, product_name, unit_price)
    @quantity     = quantity
    @imported     = imported
    @product_name = product_name
    @unit_price   = unit_price
  end

  IMPORT_TAX_RATE = 0.05

  def tax
    return 0.0 unless imported
    (total_price * IMPORT_TAX_RATE).round(2)
  end

  def total_price
    (quantity * unit_price).round(2)
  end
end
