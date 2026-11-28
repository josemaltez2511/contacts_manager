class Contact < ApplicationRecord
  validates :name, presence: true

  validates :email,
            presence: true,
            format: {
              with: URI::MailTo::EMAIL_REGEXP,
              message: "is not a valid email address"
            }

  validates :phone,
            presence: true,
            format: {
              with: /\A\d{8}\z/,
              message: "must contain exactly 8 digits"
            }
end
