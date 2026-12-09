require 'test_helper'

class UserTest < ActiveSupport::TestCase
  test "position predicates match their configured positions" do
    User::POSITION_PREDICATES.each do |predicate, position|
      user = User.new(position: position)
      assert user.public_send(predicate), "#{predicate} should match #{position}"

      user.position = "OTHER"
      refute user.public_send(predicate), "#{predicate} should not match OTHER"
    end
  end
end
