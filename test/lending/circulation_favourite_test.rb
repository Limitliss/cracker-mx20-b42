require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationFavouriteTest < Minitest::Test
  def test_ties_choose_smallest_numeric_id_regardless_of_scan_order
    assert_equal [2, 2], Circulation.favourite([9, 2, 9, 2].freeze)
    assert_equal [2, 2], Circulation.favourite([2, 9, 2, 9].freeze)
    assert_equal [0, 1], Circulation.favourite([10, 2, 0].freeze)
  end

  def test_frequency_takes_precedence_over_id
    log = [2, 9, 9].freeze
    assert_equal [9, 2], Circulation.favourite(log)
    assert_equal [2, 9, 9], log
  end

  def test_empty_and_single_book_logs
    assert_nil Circulation.favourite([])
    assert_equal [7, 1], Circulation.favourite([7])
  end
end
