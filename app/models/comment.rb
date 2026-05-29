class Comment < ApplicationRecord

  belongs_to :user
  belongs_to :ticket

  after_initialize :set_default_read,
                    if: :new_record?

  def set_default_read

    self.read = false if read.nil?

  end

end
