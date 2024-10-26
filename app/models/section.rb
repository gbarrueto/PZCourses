class Section < ApplicationRecord
  belongs_to :course
  has_many_attached :files, dependent: :destroy

  validates :title, presence: true, length: { maximum: 255 }
  # Accepts only PDF, word, excel, powerpoint,txt, jpg, png, gif, mp3, zip and rar files
  validates :files,  content_type: [ 'application/pdf', 
                                     'application/msword', #word files
                                     'application/vnd.ms-excel', #excel files
                                     'application/vnd.ms-powerpoint', #powerpoint files
                                     'text/plain',
                                     'image/jpeg', 
                                     'image/png', 
                                     'image/gif', 
                                     'audio/mpeg', 
                                     'application/zip', 
                                     'application/x-rar-compressed'], 
  size: { less_than: 10.megabytes }


end
