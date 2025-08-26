class ApplicationRecord
  def self.inherited(base)
    # p self
    base.instance_variable_set(:@validations, @validations&.dup || {})
  end

  def self.validates(name, **options)
    @validations[name] = options
  end

  def self.validations
    @validations
  end
end

class User < ApplicationRecord
  validates :name, presence: true 
end

class Project < ApplicationRecord
end

class Admin < User
  validates :thingy, presence: false
end

p ApplicationRecord.validations
p User.validations
p Project.validations
p Admin.validations
