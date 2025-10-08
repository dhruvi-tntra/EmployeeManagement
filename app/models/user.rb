class User < ApplicationRecord
  before_create :generate_employee_id

  private

  def generate_employee_id
    first_name, last_name = name.split
    self.employee_id = "#{first_name[1]}#{last_name[1]}#{phone.to_s[-3..]}".upcase
  end
end
