class Tag < ApplicationRecord
  has_many :recipe_taggings, dependent: :destroy
  has_many :recipes, through: :recipe_taggings

  validates :name, presence: true, uniqueness: { case_sensitive: false }

  before_validation :normalize_name

  scope :alphabetical, -> { order(:name) }

  private

  def normalize_name
    self.name = name.to_s.strip.downcase
  end
end
