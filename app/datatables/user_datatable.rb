class UserDatatable < AjaxDatatablesRails::ActiveRecord
  extend Forwardable

  def_delegators :@view, :users_reset_password_path, :user_disable_path, :t

  def initialize(params, opts = {})
    @view = opts[:view_context]
    super
  end

  def view_columns
    @view_columns ||= {
      full_name: { source: 'User.full_name', cond: :like, searchable: true, orderable: true },
      type_of_id: { source: 'User.type_of_id', cond: :like, searchable: true, orderable: true },
      number_of_id: { source: 'User.number_of_id', searchable: true, orderable: true },
      position: { source: 'User.position', searchable: true, orderable: true },
      email: { source: 'User.email', searchable: true, orderable: true },
      telephone: { source: 'User.telephone', cond: :like, searchable: true, orderable: true },
      date_of_birth: { source: 'User.date_of_birth', searchable: false, orderable: true },
      working_since: { source: 'User.working_since', searchable: true, orderable: true }
    }
  end

  def data
    records.map do |record|
      {
        full_name: record.full_name,
        type_of_id: record.type_of_id,
        number_of_id: record.number_of_id,
        position: record.position,
        email: record.email,
        telephone: record.telephone,
        date_of_birth: record.date_of_birth,
        working_since: record.working_since,
        links: actions(record).to_s.html_safe
      }
    end
  end

  def get_raw_records
    get_raw_by_position(options[:current_user])
  end

  private

  def actions(record)
    get_actions_by_position(options[:current_user], record)
  end

  def get_actions_by_position(user, record)
    if user.is_cooradmin_fin? || user.is_aux_th?
      edit_link = "<a href='#{options[:edit].gsub('_', record.id.to_s)}'><i class='fa fa-edit'></i></a>"
      reset_link = @view.link_to(
        "<i class='fa fa-lock'></i>".html_safe,
        users_reset_password_path(record),
        method: :post
      )
      disable_link = @view.link_to(
        "<i class='fa fa-toggle-off'></i>".html_safe,
        user_disable_path(record),
        method: :patch,
        data: { confirm: t('app_common.tables.confirm') }
      )

      "#{edit_link} | #{reset_link} | #{disable_link}"
    elsif read_only_user?(user)
      "&nbsp;&nbsp;&nbsp;<a>#{t('app_common.tables.no_options')}</a>"
    else
      ''
    end
  end

  def get_raw_by_position(user)
    return User.active if user.is_aux_th? || user.is_cooradmin_fin?
    return User.active if broad_user_access?(user)
    return User.where(id: user.id) if self_only_user?(user)

    User.none
  end

  def broad_user_access?(user)
    user.is_gerente? ||
      user.is_subgerente? ||
      user.is_coorcomer_soc? ||
      user.is_coortec_ambac? ||
      user.is_coortec_ambas? ||
      user.is_prof_contratacion? ||
      user.is_prof_tic?
  end

  def self_only_user?(user)
    user.is_prof_proyectos? ||
      user.is_prof_sig? ||
      user.is_aux_sst? ||
      user.is_aux_gesdoc? ||
      user.is_aux_comercial? ||
      user.is_aux_servgen? ||
      user.is_aux_recaudo? ||
      user.is_aux_almacen?
  end

  def read_only_user?(user)
    broad_user_access?(user) || self_only_user?(user)
  end
end
