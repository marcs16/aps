class Contract < ApplicationRecord
  before_save :calculate_execution_rate

  private

  def calculate_execution_rate
    executed = executed_value.to_s.delete('.').to_f
    total = value.to_s.delete('.').to_f

    self.execution_rate = total.zero? ? 0 : (executed * 100 / total)
  end
end
