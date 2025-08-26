require 'active_support/all'

module TimeHelpers
  refine Integer do 
    def hours
      return 60 * minutes
    end

    def minutes
      return 60 * self
    end

    def days
      24 * hours
    end
  end
end

puts 2.hours
puts 2.days.class

puts 2.hours.ago

class Person
  using TimeHelpers

  def reminder
    return 2.hours
  end
end


puts "------"
reminder = Person.new.reminder
puts reminder
puts reminder.class
