class CalendarShare < ApplicationRecord
  belongs_to :owner, class_name: "User"
  belongs_to :shared_with, class_name: "User"

  validates :shared_with_id,
            uniqueness: { scope: :owner_id }

  validate :cannot_share_with_self

  private

  def cannot_share_with_self
    if owner_id == shared_with_id
      errors.add(:shared_with_id, "自分自身には共有できません")
    end
  end
end
