require 'rails_helper'

RSpec.describe Ability do
  it 'allows a manager to manage every resource' do
    user = User.new(id: 1, position: 'GERENTE')
    ability = described_class.new(user)

    expect(ability.can?(:manage, Contract.new)).to be(true)
    expect(ability.can?(:manage, Event.new)).to be(true)
  end

  it 'allows event updates only for events owned by the user' do
    user = User.new(id: 10, position: 'SUBGERENTE')
    ability = described_class.new(user)

    expect(ability.can?(:update, Event.new(user_id: 10))).to be(true)
    expect(ability.can?(:update, Event.new(user_id: 99))).to be(false)
  end

  it 'limits salary and vacation reads to the owner for restricted roles' do
    user = User.new(id: 7, position: 'AUXILIAR DE SEGURIDAD Y SALUD EN EL TRABAJO')
    ability = described_class.new(user)

    expect(ability.can?(:read, Salary.new(user_id: 7))).to be(true)
    expect(ability.can?(:read, Salary.new(user_id: 8))).to be(false)
    expect(ability.can?(:read, Vacation.new(user_id: 7))).to be(true)
    expect(ability.can?(:read, Vacation.new(user_id: 8))).to be(false)
  end
end
