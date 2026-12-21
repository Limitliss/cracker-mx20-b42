require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesRefundTest < Minitest::Test
  def test_prorates_before_rounding
    assert_equal 67, Fees.refund(100, 2, 3)
    assert_equal 100, Fees.refund(100, 3, 3)
  end

  def test_rounds_to_nearest_cent_with_exact_halves_up
    assert_equal 2, Fees.refund(5, 1, 3)
    assert_equal 1, Fees.refund(4, 1, 3)
    assert_equal 3, Fees.refund(5, 1, 2)
  end

  def test_zero_unused_months_and_zero_payment
    assert_equal 0, Fees.refund(100, 0, 3)
    assert_equal 0, Fees.refund(0, 2, 3)
  end
end
