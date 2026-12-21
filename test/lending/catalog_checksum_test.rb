require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_weights_start_with_one_and_alternate_with_three
    assert Catalog.checksum?('1000000000009'.freeze)
    assert Catalog.checksum?('0100000000007'.freeze)
    refute Catalog.checksum?('1000000000003')
    refute Catalog.checksum?('0100000000009')
  end

  def test_check_digit_has_weight_one
    assert Catalog.checksum?('9780306406157'.freeze)
    refute Catalog.checksum?('9780306406158')
    assert Catalog.checksum?('0000000000000')
  end
end
