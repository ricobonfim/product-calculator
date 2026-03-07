require_relative '../lib/item'
require_relative '../lib/tax_calculator'

RSpec.describe TaxCalculator do
  subject(:calculator) { TaxCalculator.new }

  def item(quantity:, imported:, product_name:, unit_price:)
    Item.new(quantity, imported, product_name, unit_price)
  end

  describe '#tax_for' do
    context 'with a basic taxable domestic item' do
      it 'applies 10% rounded up to nearest 0.05' do
        # 14.99 * 0.10 = 1.499 → rounds up to 1.50
        expect(calculator.tax_for(item(quantity: 1, imported: false, product_name: 'music CD', unit_price: 14.99))).to eq(1.50)
      end
    end

    context 'with an exempt domestic item (book)' do
      it 'applies no tax' do
        expect(calculator.tax_for(item(quantity: 2, imported: false, product_name: 'book', unit_price: 12.49))).to eq(0.0)
      end
    end

    context 'with an exempt domestic item (chocolate)' do
      it 'applies no tax' do
        expect(calculator.tax_for(item(quantity: 1, imported: false, product_name: 'chocolate bar', unit_price: 0.85))).to eq(0.0)
      end
    end

    context 'with an exempt domestic item (pills)' do
      it 'applies no tax' do
        expect(calculator.tax_for(item(quantity: 1, imported: false, product_name: 'packet of headache pills', unit_price: 9.75))).to eq(0.0)
      end
    end

    context 'with an imported exempt item' do
      it 'applies only the 5% import duty' do
        # 10.00 * 0.05 = 0.50
        expect(calculator.tax_for(item(quantity: 1, imported: true, product_name: 'box of chocolates', unit_price: 10.00))).to eq(0.50)
      end
    end

    context 'with an imported taxable item' do
      it 'applies 10% basic + 5% import duty' do
        # 47.50 * 0.15 = 7.125 → rounds up to 7.15
        expect(calculator.tax_for(item(quantity: 1, imported: true, product_name: 'bottle of perfume', unit_price: 47.50))).to eq(7.15)
      end
    end

    context 'with quantity > 1' do
      it 'multiplies tax per unit by quantity' do
        # 11.25 * 0.05 = 0.5625 → rounds up to 0.60, times 3 = 1.80
        expect(calculator.tax_for(item(quantity: 3, imported: true, product_name: 'boxes of chocolates', unit_price: 11.25))).to be_within(0.001).of(1.80)
      end
    end

    context 'with a non-exempt word that contains an exempt stem' do
      it 'does not exempt pillow' do
        # pillow is not in exempt list
        expect(calculator.tax_for(item(quantity: 1, imported: false, product_name: 'pillow', unit_price: 10.00))).to eq(1.00)
      end
    end
  end

  describe '#total_for' do
    it 'returns quantity * unit_price + tax rounded to 2 decimals' do
      # 1 * 14.99 + 1.50 = 16.49
      expect(calculator.total_for(item(quantity: 1, imported: false, product_name: 'music CD', unit_price: 14.99))).to eq(16.49)
    end

    it 'returns quantity * unit_price when item is exempt with no tax' do
      expect(calculator.total_for(item(quantity: 2, imported: false, product_name: 'book', unit_price: 12.49))).to eq(24.98)
    end
  end
end
