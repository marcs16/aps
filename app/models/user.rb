class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :devices, dependent: :delete_all
  has_many :events, dependent: :destroy
  has_many :maintainces, dependent: :delete_all
  has_many :salaries, dependent: :destroy

  validates_presence_of :full_name, :email
  validates :email, uniqueness: true

# filter for select people to notify after a meeting has been programmed
  scope :telephoned, ->(name) { where("full_name = ?", name) }
# filter active users
  scope :active, -> { where(can_login: CAN_LOGIN) }

  CAN_LOGIN = 'si'.freeze
  CANNOT_LOGIN = 'no'.freeze

  POSITION_PREDICATES = {
    is_gerente?: 'GERENTE',
    is_subgerente?: 'SUBGERENTE',
    is_cooradmin_fin?: 'COORDINADOR ADMINISTRATIVO Y FINANCIERO',
    is_coorcomer_soc?: 'COORDINADOR COMERCIAL Y SOCIAL',
    is_coortec_ambac?: 'COORDINADOR TECNICO Y AMBIENTAL ACUEDUCTO Y ALCANTARILLADO',
    is_coortec_ambas?: 'COORDINADOR TECNICO Y AMBIENTAL ASEO',
    is_prof_contratacion?: 'PROFESIONAL CONTRATACION',
    is_prof_proyectos?: 'PROFESIONAL DE PROYECTOS',
    is_prof_sig?: 'PROFESIONAL DEL SISTEMA INTEGRADO DE GESTION',
    is_prof_tic?: 'PROFESIONAL TECNOLOGÍA TIC',
    is_aux_sst?: 'AUXILIAR DE SEGURIDAD Y SALUD EN EL TRABAJO',
    is_aux_gesdoc?: 'AUXILIAR DE GESTIÓN DOCUMENTAL',
    is_aux_th?: 'AUXILIAR DE TALENTO HUMANO',
    is_aux_comercial?: 'AUXILIAR COMERCIAL Y SOCIAL',
    is_aux_servgen?: 'AUXILIAR DE SERVICIOS GENERALES',
    is_aux_recaudo?: 'AUXILIAR DE RECAUDO',
    is_aux_almacen?: 'AUXILIAR DE ALMACEN',
    is_conductor?: 'CONDUCTOR',
    is_operario_pta?: 'OPERARIO DE PLANTA DE TRATAMIENTO DE AGUA',
    is_operario_rl?: 'OPERARIO DE REDES Y LECTURA',
    is_operario_br?: 'OPERARIO DE BARRIDO Y RECOLECCIÓN'
  }.freeze

  POSITION_PREDICATES.each do |predicate, expected_position|
    define_method(predicate) do
      true if position == expected_position
    end
  end
end
