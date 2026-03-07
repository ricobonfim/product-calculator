require_relative '../lib/item_parser'

RSpec.describe ItemParser do
  subject(:parser) { ItemParser.new }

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
