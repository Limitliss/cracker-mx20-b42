require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationMissingTest < Minitest::Test
  def test_each_stock_entry_satisfies_only_one_request_in_order
    requests = [7, 2, 7, 3, 2, 7].freeze
    stock = [7, 2, 7].freeze

    assert_equal [3, 2, 7], Circulation.missing(requests, stock)
    assert_equal [7, 2, 7, 3, 2, 7], requests
    assert_equal [7, 2, 7], stock
  end

  def test_empty_and_sufficient_stock
    assert_equal [4, 4], Circulation.missing([4, 4], [])
    assert_equal [], Circulation.missing([], [4])
    assert_equal [], Circulation.missing([4, 4], [4, 4, 4])
  end
end
