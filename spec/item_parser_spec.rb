require_relative '../lib/item_parser'

RSpec.describe ItemParser do
  subject(:parser) { ItemParser.new }

  describe '#parse_line' do
    context 'with a basic domestic item' do
      it 'returns correct quantity, imported flag, product name and price' do
        expect(parser.parse_line('2 book at 12.49')).to eq([2, false, 'book', 12.49])
      end
    end

    context 'with a multi-word domestic item' do
      it 'captures the full product name' do
        expect(parser.parse_line('1 music CD at 14.99')).to eq([1, false, 'music CD', 14.99])
      end
    end

    context 'with an imported item' do
      it 'sets imported to true and strips "imported" from the product name' do
        expect(parser.parse_line('1 imported box of chocolates at 10.00')).to eq([1, true, 'box of chocolates', 10.00])
      end
    end

    context 'with a multi-quantity imported item' do
      it 'captures quantity and imported correctly' do
        expect(parser.parse_line('3 imported boxes of chocolates at 11.25')).to eq([3, true, 'boxes of chocolates', 11.25])
      end
    end

    context 'with a non-matching line' do
      it 'returns nil for a blank line' do
        expect(parser.parse_line('')).to be_nil
      end

      it 'returns nil for a line missing the price' do
        expect(parser.parse_line('1 book')).to be_nil
      end

      it 'returns nil for a line missing the quantity' do
        expect(parser.parse_line('book at 12.49')).to be_nil
      end
    end
  end

  describe '#parse_all' do
    it 'parses all valid lines and skips blank ones' do
      lines = [
        '2 book at 12.49',
        '',
        '1 music CD at 14.99',
        '1 chocolate bar at 0.85'
      ]

      expect(parser.parse_all(lines)).to eq([
        [2, false, 'book', 12.49],
        [1, false, 'music CD', 14.99],
        [1, false, 'chocolate bar', 0.85]
      ])
    end

    it 'returns an empty array when all lines are invalid' do
      expect(parser.parse_all(['', '   ', 'not a valid line'])).to eq([])
    end
  end
end
