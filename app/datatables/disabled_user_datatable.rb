class DisabledUserDatatable < AjaxDatatablesRails::ActiveRecord
  extend Forwardable

  def_delegators :@view, :user_enable_path, :t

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
      disabled_since: { source: 'User.disabled_since', cond: :like, searchable: true, orderable: true },
      date_of_birth: { source: 'User.date_of_birth', searchable: false, orderable: true }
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
        working_since: record.disabled_since,
        links: actions(record).to_s.html_safe
      }
    end
  end

  def get_raw_records
    User.inactive
  end

  private

  def actions(record)
    user = options[:current_user]

    if user.is_cooradmin_fin? || user.is_aux_th?
      @view.link_to(
        "<i class='fa fa-toggle-on'></i>".html_safe,
        user_enable_path(record),
        method: :patch
      )
    else
      "&nbsp;&nbsp;&nbsp;<a>#{t('app_common.tables.no_options')}</a>"
    end
  end
end
