class ServiceRequest < ApplicationRecord
  belongs_to :user

  # Validations
  validates :title, presence: true
  validates :description, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }

  # Statuts possibles
  STATUSES = %w[pending accepted completed cancelled].freeze
  validates :status, inclusion: { in: STATUSES, message: "%{value} n'est pas un statut valide" }

  # Méthodes utilitaires pour les statuts
  def pending?; status == "pending"; end
  def accepted?; status == "accepted"; end
  def completed?; status == "completed"; end
  def cancelled?; status == "cancelled"; end
end

