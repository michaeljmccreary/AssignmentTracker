class Assignment < ApplicationRecord
  # each assignment belongs to a user and a classroom
  belongs_to :classroom
# every assignment has a title, due date, status, and progress
  validates :title, :due_date, presence: true
  before_save :adjust_progress_based_on_status

  private
# set the progress to 0 if the status is "Not started" and to 100 if the status is "Completed"
  def adjust_progress_based_on_status
    if status == "Not started"
      self.progress = 0
    elsif status == "Completed"
      self.progress = 100
    end
  end
end
