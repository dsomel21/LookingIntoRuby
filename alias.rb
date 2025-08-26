class Subscription
  def canceled?
    false
  end

  # def cancelled?
  #   canceled?
  # end
  # 
  # Or you can do:
  # alias cancelled? canceled?
  
  # But then there's also `alias_method`, which gets called on Module
  alias_method(:cancelled?, :canceled?)
end

p Subscription.new.cancelled?
