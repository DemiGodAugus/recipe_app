class Category < ApplicationRecord
  has_many :recipes, dependent: :restrict_with_exception

  validates :name, presence: true, uniqueness: { case_sensitive: false }
  validates :slug, presence: true, uniqueness: true

  before_validation :normalize_slug

  scope :alphabetical, -> { order(:name) }

  private

  def normalize_slug
    source = slug.presence || name
    self.slug = source.to_s.parameterize if source.present?
  end
end
