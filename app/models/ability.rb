# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new
    define_aliases

    if user.is_gerente?
      can :manage, :all
    elsif user.is_subgerente?
      can :resh, User
      can :disabled_users_index, User
      can :resh, Salary
      can :resh, Vacation
      can :resh, Contract
      event_abilities(user)
    elsif user.is_cooradmin_fin?
      can :cru, User
      can :disabled_users_index, User
      can :disable_user, User
      can :enable_user, User
      can :resh, Salary
      can :resh, Vacation
      can :resh, Contract
      event_abilities(user)
    elsif user.is_coorcomer_soc? || user.is_coortec_ambac? || user.is_coortec_ambas?
      can :resh, User
      can :disabled_users_index, User
      can :resh, Salary
      can :resh, Vacation
      can :resh, Contract
      event_abilities(user)
    elsif user.is_prof_contratacion?
      can :resh, User
      can :resh, Salary
      can :resh, Vacation
      can :cru, Contract
      event_abilities(user)
    elsif user.is_prof_proyectos? || user.is_prof_sig?
      can :resh, User
      can :resh, Salary
      can :resh, Vacation
      can :resh, Contract
      event_abilities(user)
    elsif user.is_prof_tic?
      can :resh, User
      can :disabled_users_index, User
      can :disable_user, User
      can :resh, Salary
      can :resh, Vacation
      can :resh, Contract
      can :cru, Device
      can :report_devices, Device
      can :cru, Maintaince
      can :export_maintainces, Maintaince
      event_abilities(user)
    elsif user.is_aux_sst? || user.is_aux_gesdoc?
      can :resh, User
      owned_read(Salary, user)
      owned_read(Vacation, user)
      can :resh, Contract
      event_abilities(user)
    elsif user.is_aux_th?
      can :cru, User
      can :disable_user, User
      can :disabled_users_index, User
      can :enable_user, User
      can :reset_password, User
      can [:cru, :show], Salary
      can :try_salary, Salary
      can [:cru, :show], Vacation
      can :resh, Contract
      event_abilities(user)
    elsif user.is_aux_comercial? || user.is_aux_servgen? || user.is_aux_recaudo?
      can :resh, User
      owned_read(Salary, user)
      owned_read(Vacation, user)
      event_abilities(user)
    elsif user.is_aux_almacen?
      can :resh, User
      owned_read(Salary, user)
      owned_read(Vacation, user)
      can :resh, Device
      can :report_devices, Device
      can :resh, Maintaince
      can :export_maintainces, Maintaince
      event_abilities(user)
    elsif user.is_conductor? || user.is_operario_pta? || user.is_operario_rl?
      owned_read(Salary, user)
      owned_read(Vacation, user)
      event_abilities(user)
    elsif user.is_operario_br?
      owned_read(Salary, user)
      can :resh, Vacation
      event_abilities(user)
    end
  end

  private

  def define_aliases
    alias_action :create, :read, :show, :update, to: :cru
    alias_action :read, :show, to: :resh
    alias_action :read, :update, to: :reup
    alias_action :read, :show, :update, to: :reshup
  end

  def event_abilities(user)
    can :create, Event
    can :resh, Event
    can :update, Event, user_id: user.id
  end

  def owned_read(resource, user)
    can :resh, resource, user_id: user.id
  end
end
