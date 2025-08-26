class Person
  def Person.speak 
    puts "Class Speak"
  end

  def speak
    puts "Instance Speak"
  end
end

Person.speak
p = Person.new.speak

binding.irb
