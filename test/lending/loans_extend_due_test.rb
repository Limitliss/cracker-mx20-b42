require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansExtendDueTest < Minitest::Test
  def test_renewal_starts_after_the_later_of_today_and_previous_due_date
    assert_equal 17, Loans.extend_due(10, 5, 7)
    assert_equal 17, Loans.extend_due(5, 10, 7)
    assert_equal 17, Loans.extend_due(10, 10, 7)
    assert_equal 11, Loans.extend_due(10, 5, 1)
  end
end
