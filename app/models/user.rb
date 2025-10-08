class User < ApplicationRecord
  before_create :generate_employee_id

  private

  def generate_employee_id
    first_name, last_name = name.split
    self.employee_id = "#{first_name[1]}#{last_name[1]}#{phone.to_s[-3..]} #{DateTime.now.strftime("%d-%m-%Y %H:%M:%S")}".upcase
  end

  def name_must_have_first_and_last
    if name.split.size < 2
      errors.add(:name, "must include both first name and surname")
    end
  end
end
