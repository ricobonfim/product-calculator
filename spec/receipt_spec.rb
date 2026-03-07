require_relative '../lib/item_parser'
require_relative '../lib/receipt'
require_relative '../lib/tax_calculator'

RSpec.describe Receipt do
  subject(:receipt) { Receipt.new(lines, ItemParser.new, TaxCalculator.new) }

  let(:lines) do
    [
      '2 book at 12.49',
      '1 music CD at 14.99',
      '1 chocolate bar at 0.85'
    ]
  end

  before { $verbose = false }

  describe '#items' do
    it 'parses all lines into Item instances' do
      expect(receipt.items.length).to eq(3)
    end

    it 'builds items with correct attributes' do
      book = receipt.items.first
      expect(book.quantity).to eq(2)
      expect(book.imported).to eq(false)
      expect(book.product_name).to eq('book')
      expect(book.unit_price).to eq(12.49)
    end
  end

  describe '#display' do
    it 'prints each line item, sales taxes and total' do
      expected = <<~OUTPUT
        2 book: 24.98
        1 music CD: 16.49
        1 chocolate bar: 0.85
        Sales Taxes: 1.50
        Total: 42.32
      OUTPUT

      expect { receipt.display }.to output(expected).to_stdout
    end

    it 'prefixes imported items with "imported"' do
      lines = ['1 imported bottle of perfume at 47.50']
      receipt = Receipt.new(lines, ItemParser.new, TaxCalculator.new)
      expect { receipt.display }.to output(/imported bottle of perfume/).to_stdout
    end
  end
end
