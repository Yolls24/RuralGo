class ServiceRequest < ApplicationRecord
  belongs_to :user

  # Validations de base
  validates :title, presence: true
  validates :description, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
  validates :status, inclusion: { in: %w[pending accepted completed cancelled], message: "%{value} n'est pas un statut valide" }

  # Statuts possibles
  enum status: {
    pending: "pending",
    accepted: "accepted",
    completed: "completed",
    cancelled: "cancelled"
  }
end

