class TasksController < ApplicationController
  before_action :set_task, only: [:update, :destroy, :toggle_complete, :move]

  def create
    @task = Task.new(task_params)

    if @task.task_type == "non_negotiable" && Task.for_date(@task.date).non_negotiables.count >= 3
      redirect_back fallback_location: root_path, alert: "Maximum 3 non-negotiables per day"
      return
    end

    if @task.save
      redirect_to daily_date_path(date: @task.date)
    else
      redirect_back fallback_location: root_path, alert: @task.errors.full_messages.join(", ")
    end
  end

  def update
    if @task.update(task_params)
      redirect_to daily_date_path(date: @task.date)
    else
      redirect_back fallback_location: root_path, alert: @task.errors.full_messages.join(", ")
    end
  end

  def destroy
    date = @task.date
    @task.destroy
    redirect_to daily_date_path(date: date)
  end

  def toggle_complete
    @task.update(completed: !@task.completed)
    redirect_to daily_date_path(date: @task.date)
  end

  def move
    new_date = params[:date]
    if new_date.present?
      @task.update(date: new_date)
    end
    redirect_to daily_date_path(date: params[:from_date] || Date.current)
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.permit(:title, :task_type, :date, :project_id, :completed)
  end
end
