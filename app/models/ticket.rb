class Ticket < ApplicationRecord

  belongs_to :user

  belongs_to :assignee,
             class_name: "User",
             foreign_key: "assigned_to",
             optional: true

  has_many :comments, dependent: :destroy

  # VALIDATIONS
  validates :title, presence: true
  validates :description, presence: true
  validates :priority, presence: true
  validates :status, presence: true

  STATUSES = ["Open", "In Progress", "Closed"]
  PRIORITIES = ["Low", "Medium", "High"]

  after_initialize :set_default_status,
                    if: :new_record?

  def set_default_status

    self.status ||= "Open"
    self.priority ||= "Low"

  end

  # UNREAD COMMENTS COUNT
  def unread_comments_count(user)

    comments.where(read: false)
            .where.not(user_id: user.id)
            .count

  end

end