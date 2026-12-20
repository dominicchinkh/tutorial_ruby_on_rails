class ApplicationRecord < ActiveRecord::Base

  # An ActiveRecord macro that marks a model class as abstract - meaning ActiveRecord
  # will not look for a primary_abstract_classes database table for it - and designates
  # it as the primary base class for your app's default database connection
  
  primary_abstract_class
end
