require 'rails_helper'

RSpec.describe Ability do
  it 'allows a manager to manage all resources' do
    user = User.new(id: 1, position: 'GERENTE')
    ability = described_class.new(user)

    expect(ability.can?(:manage, Contract)).to be(true)
  end

  it 'allows eligible users to update only their own events' do
    user = User.new(id: 1, position: 'SUBGERENTE')
    ability = described_class.new(user)

    expect(ability.can?(:update, Event.new(user_id: 1))).to be(true)
    expect(ability.can?(:update, Event.new(user_id: 2))).to be(false)
  end

  it 'limits salary access to the current user for restricted roles' do
    user = User.new(id: 1, position: 'AUXILIAR DE SEGURIDAD Y SALUD EN EL TRABAJO')
    ability = described_class.new(user)

    expect(ability.can?(:read, Salary.new(user_id: 1))).to be(true)
    expect(ability.can?(:read, Salary.new(user_id: 2))).to be(false)
  end

  it 'limits vacation access to the current user for restricted roles' do
    user = User.new(id: 1, position: 'AUXILIAR DE SEGURIDAD Y SALUD EN EL TRABAJO')
    ability = described_class.new(user)

    expect(ability.can?(:read, Vacation.new(user_id: 1))).to be(true)
    expect(ability.can?(:read, Vacation.new(user_id: 2))).to be(false)
  end
end
