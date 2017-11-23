class CategorieActionEvenement < ActiveRecord::Base
  belongs_to :script

  has_many :action_evenements, :dependent => :destroy, :order => 'nom'

  validates_presence_of :nom
  validates_uniqueness_of :nom, :scope => :script_id
end
