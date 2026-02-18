class Recipe < ApplicationRecord
  CUISINES = [
    "American", "Italian", "Mexican", "Chinese", "Japanese", "Indian", "Thai", "Mediterranean",
    "French", "Korean", "Vietnamese", "Middle Eastern", "Caribbean", "African", "Other"
  ].freeze

  MEAL_TYPES = [
    "Breakfast", "Brunch", "Lunch", "Dinner", "Appetizer", "Soup", "Salad", "Side", "Snack", "Dessert", "Drink"
  ].freeze

  SORT_OPTIONS = {
    "newest" => "Newest first",
    "oldest" => "Oldest first",
    "title_asc" => "Title (A-Z)",
    "title_desc" => "Title (Z-A)",
    "total_time_asc" => "Total time (shortest)",
    "total_time_desc" => "Total time (longest)"
  }.freeze

  belongs_to :category

  has_many :recipe_taggings, dependent: :destroy
  has_many :tags, through: :recipe_taggings

  has_many_attached :images do |attachable|
    attachable.variant :thumb, resize_to_fill: [ 420, 260 ]
    attachable.variant :large, resize_to_limit: [ 1200, 900 ]
  end

  validates :title, :ingredients, :instructions, :cuisine, :meal_type, presence: true
  validates :cuisine, inclusion: { in: CUISINES }
  validates :meal_type, inclusion: { in: MEAL_TYPES }
  validates :prep_minutes, :cook_minutes, numericality: { greater_than_or_equal_to: 0, allow_nil: true }
  validates :servings, numericality: { greater_than: 0 }

  scope :search, ->(query) {
    return all if query.blank?

    term = "%#{sanitize_sql_like(query.strip)}%"
    left_outer_joins(:tags).where(
      "recipes.title LIKE :term OR recipes.description LIKE :term OR recipes.ingredients LIKE :term OR tags.name LIKE :term",
      term: term
    ).distinct
  }

  scope :with_category, ->(category_id) {
    category_id.present? ? where(category_id: category_id) : all
  }

  scope :with_cuisine, ->(cuisine) {
    cuisine.present? ? where(cuisine: cuisine) : all
  }

  scope :with_meal_type, ->(meal_type) {
    meal_type.present? ? where(meal_type: meal_type) : all
  }

  scope :with_tag, ->(tag_id) {
    tag_id.present? ? joins(:recipe_taggings).where(recipe_taggings: { tag_id: tag_id }).distinct : all
  }

  def total_minutes
    prep_minutes.to_i + cook_minutes.to_i
  end

  def safe_source_url
    uri = URI.parse(source_url.to_s)
    uri.to_s if uri.is_a?(URI::HTTP) && uri.host.present?
  rescue URI::InvalidURIError
    nil
  end

  def tag_list
    tags.order(:name).pluck(:name).join(", ")
  end

  def tag_list=(value)
    names = value.to_s.split(",").map { |name| name.strip.downcase }.reject(&:blank?).uniq
    self.tags = names.map { |name| Tag.find_or_initialize_by(name: name) }
  end

  def self.apply_sort(sort_key)
    case sort_key
    when "oldest"
      order(created_at: :asc)
    when "title_asc"
      order(title: :asc)
    when "title_desc"
      order(title: :desc)
    when "total_time_asc"
      order(Arel.sql("COALESCE(prep_minutes, 0) + COALESCE(cook_minutes, 0) ASC"))
    when "total_time_desc"
      order(Arel.sql("COALESCE(prep_minutes, 0) + COALESCE(cook_minutes, 0) DESC"))
    else
      order(created_at: :desc)
    end
  end
end
