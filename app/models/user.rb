class User < ApplicationRecord
  before_create :generate_employee_id

  validates :name, presence: true, length: { minimum: 3 }
  validate :name_must_have_first_and_last

  validates :phone, presence: true, format: { with: /\A\d{10}\z/, message: "must be 10 digits" }
  validates :address, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email" }
  validates :designation, presence: true

  private

  def generate_employee_id
    first_name, last_name = name.split
    self.employee_id = "#{first_name[1]}#{last_name[1]}#{phone.to_s[-3..]} #{DateTime.now.strftime("%d-%m-%Y %H:%M:%S")}".upcase
  end

  def name_must_have_first_and_last
    if name.blank? || name.split.size < 2
      errors.add(:name, "must include both first name and surname")
    end
  end
end
