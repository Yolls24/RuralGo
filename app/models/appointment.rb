class Appointment < ApplicationRecord
  belongs_to :user

  validates :date, presence: true
  validates :location, presence: true

  STATUSES = ["pending", "confirmed", "canceled"].freeze
  validates :status, inclusion: { in: STATUSES }

  # Valeur par défaut
  after_initialize :set_default_status, if: :new_record?

  private

  def set_default_status
    self.status ||= "pending"
  end
end

