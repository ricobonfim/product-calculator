require_relative '../lib/item'

RSpec.describe Item do
  subject(:item) { Item.new(2, false, 'music CD', 14.99) }

  it 'exposes quantity' do
    expect(item.quantity).to eq(2)
  end

  it 'exposes imported' do
    expect(item.imported).to eq(false)
  end

  it 'exposes product_name' do
    expect(item.product_name).to eq('music CD')
  end

  it 'exposes unit_price' do
    expect(item.unit_price).to eq(14.99)
  end

  it 'is not imported by default' do
    expect(Item.new(1, false, 'book', 12.49).imported).to eq(false)
  end

  it 'can be imported' do
    expect(Item.new(1, true, 'bottle of perfume', 47.50).imported).to eq(true)
  end
end
