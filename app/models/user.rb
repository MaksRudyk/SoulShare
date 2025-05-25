class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :ratings, dependent: :nullify
  has_many :favorites, dependent: :destroy
  has_many :songs, dependent: :nullify
  has_many :event_participants, dependent: :nullify
  has_many :comments, through: :event_participants
  has_many :events, dependent: :restrict_with_error
  has_one_attached :avatar


  validates :name, presence: true, length: { in: 2..100 }

  USER =  "user".freeze
  ADMIN = "admin".freeze

  enum :role, {
    user: USER,
    admin: ADMIN
  }

  scope :ordered, -> { order(id: :asc) }

  after_commit :add_default_avatar, on: [ :create, :update ]

  def user_avatar
    if avatar.attached?
    avatar.variant(resize_to_fill: [ 250, nil ]).processed
    else
      "/default_avatar.jpg"
    end
  end

  def self.grouped_collection_by_role
    User.all.group_by(&:role).map { |key, value| [ key, value.take(2) ] }.sort
  end

  private

  def add_default_avatar
    return if avatar.attached?

    avatar.attach(
      io: File.open(
        Rails.root.join(
          "app", "assets", "images", "default_avatar.jpg"
        )
      ),
      filename: "default_avatar.jpg",
      content_type: "image/jpg"
      )
  end
end
