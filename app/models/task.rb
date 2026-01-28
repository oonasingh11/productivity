class Task < ApplicationRecord
  belongs_to :project, optional: true

  enum :task_type, { non_negotiable: 0, nice_to_have: 1 }

  validates :title, presence: true
  validates :date, presence: true
  validates :task_type, presence: true

  scope :for_date, ->(date) { where(date: date) }
  scope :pending, -> { where(completed: false) }
  scope :completed, -> { where(completed: true) }
  scope :non_negotiables, -> { non_negotiable }
  scope :nice_to_haves, -> { nice_to_have }
end
