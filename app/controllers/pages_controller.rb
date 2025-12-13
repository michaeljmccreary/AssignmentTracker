class PagesController < ApplicationController
  # This controller handles the main pages of the application
  def home
    # If the user is signed in, fetch their assignments
    if user_signed_in?
      @assignments = current_user.classrooms.includes(:assignments).flat_map(&:assignments).sort_by(&:due_date)
    end
  end
end
