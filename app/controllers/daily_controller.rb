class DailyController < ApplicationController
  def index
    @date = params[:date] ? Date.parse(params[:date]) : Date.current
    @tasks = Task.for_date(@date).order(:created_at)
    @non_negotiables = @tasks.non_negotiables
    @nice_to_haves = @tasks.nice_to_haves
    @projects = Project.order(:name)
  end
end
