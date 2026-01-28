class ProjectsController < ApplicationController
  before_action :set_project, only: [:show, :destroy]

  def index
    @projects = Project.order(:name)
  end

  def show
    @pending_tasks = @project.tasks.pending.order(:date, :created_at)
    @completed_tasks = @project.tasks.completed.order(updated_at: :desc)
  end

  def create
    @project = Project.new(project_params)

    if @project.save
      redirect_to projects_path, notice: "Project created"
    else
      redirect_to projects_path, alert: @project.errors.full_messages.join(", ")
    end
  end

  def destroy
    @project.destroy
    redirect_to projects_path, notice: "Project deleted"
  end

  private

  def set_project
    @project = Project.find(params[:id])
  end

  def project_params
    params.permit(:name, :description)
  end
end
