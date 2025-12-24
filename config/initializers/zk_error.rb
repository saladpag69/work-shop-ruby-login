Rails.configuration.to_prepare do
  
  class ZKError < StandardError
  end   
  
  class ZKAuthenticationError < StandardError
  end   
  
end