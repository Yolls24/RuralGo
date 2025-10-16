class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
<<<<<<< HEAD

  has_many :service_requests, dependent: :destroy
  has_many :sent_conversations, class_name: "Conversation", foreign_key: "sender_id", dependent: :destroy
  has_many :received_conversations, class_name: "Conversation", foreign_key: "receiver_id", dependent: :destroy
  has_many :messages, dependent: :destroy
  has_many :appointments, dependent: :destroy # ← si pas encore ajouté, ajoute-le ici

  validates :name, :email, presence: true
  validates :email, uniqueness: true

  # ✅ Méthode utilitaire pour tester si un user est admin
  def admin?
    self.admin == true
  end
end

=======
    has_many :service_requests, dependent: :destroy
    has_many :sent_conversations, class_name: "Conversation", foreign_key: "sender_id", dependent: :destroy
    has_many :received_conversations, class_name: "Conversation", foreign_key: "receiver_id", dependent: :destroy
    has_many :messages, dependent: :destroy
    has_many :appointments, dependent: :destroy
    
    validates :name, :email, presence: true
    validates :email, uniqueness: true
  end
  
>>>>>>> main
  