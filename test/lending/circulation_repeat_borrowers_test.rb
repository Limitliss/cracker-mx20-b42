require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationRepeatBorrowersTest < Minitest::Test
  def test_exactly_two_loans_qualify
    assert_equal [7], Circulation.repeat_borrowers([7, 7])
  end

  def test_results_are_unique_sorted_and_input_is_unchanged
    log = [9, 2, 9, 0, 2, 9, 5, 0].freeze
    assert_equal [0, 2, 9], Circulation.repeat_borrowers(log)
    assert_equal [9, 2, 9, 0, 2, 9, 5, 0], log
  end

  def test_no_repeat_borrowers
    assert_equal [], Circulation.repeat_borrowers([])
    assert_equal [], Circulation.repeat_borrowers([3])
    assert_equal [], Circulation.repeat_borrowers([3, 1, 2])
  end
end
