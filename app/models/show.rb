class Show < ApplicationRecord
  belongs_to :user, optional: true
  has_many :episodes, dependent: :destroy

  # Friendly URLs
  before_validation :generate_slug, on: :create
  validates :slug, presence: true, uniqueness: true

  after_create_commit { broadcast_prepend_to "shows" }
  after_destroy_commit { broadcast_remove_to "shows" }

  def to_param
    slug
  end

  private

  def generate_slug
    self.slug ||= title.parameterize if title.present?
  end
end
