require 'test_helper'

class ContractTest < ActiveSupport::TestCase
  test "calculates execution rate before saving" do
    contract = Contract.create!(value: "1.000.000", executed_value: "250.000")

    assert_equal "25.0", contract.reload.execution_rate

    contract.update!(executed_value: "500.000")
    assert_equal "50.0", contract.reload.execution_rate
  end

  test "sets execution rate to zero when contract value is zero" do
    contract = Contract.create!(value: "0", executed_value: "250")

    assert_equal "0", contract.reload.execution_rate
  end
end
