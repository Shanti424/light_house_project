# == Schema Information
#
# Table name: visits
#
#  id            :bigint           not null, primary key
#  image_count   :integer          default(0)
#  remarks       :text
#  visit_count   :integer          default(0)
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  lighthouse_id :bigint           not null
#  user_id       :bigint           not null
#
# Indexes
#
#  index_visits_on_lighthouse_id  (lighthouse_id)
#  index_visits_on_user_id        (user_id)
#
# Foreign Keys
#
#  fk_rails_...  (lighthouse_id => lighthouses.id)
#  fk_rails_...  (user_id => users.id)
#
class Visit < ApplicationRecord
  belongs_to :user
  belongs_to :lighthouse

  has_one_attached :image

  # Validations
  validates :remarks, presence: true, if: -> { image.attached? }
  validates :visit_count, :image_count, numericality: { greater_than_or_equal_to: 0 }

  # Increment counts after creation
  after_create :increment_counts

  private

  def increment_counts
    self.visit_count ||= 0
    self.image_count ||= 0

    self.visit_count += 1 if remarks.present?
    self.image_count += 1 if image.attached?
    update_columns(visit_count: visit_count, image_count: image_count) # Save directly without triggering callbacks
  end
end
