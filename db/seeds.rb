# Sample data for development
project1 = Project.find_or_create_by!(name: "Product Launch") do |p|
  p.description = "Q1 product launch tasks"
end

project2 = Project.find_or_create_by!(name: "Personal Development") do |p|
  p.description = "Learning and growth"
end

# Today's tasks
Task.find_or_create_by!(title: "Write launch email", date: Date.current) do |t|
  t.task_type = :non_negotiable
  t.project = project1
end

Task.find_or_create_by!(title: "Review PR feedback", date: Date.current) do |t|
  t.task_type = :non_negotiable
end

Task.find_or_create_by!(title: "Research competitors", date: Date.current) do |t|
  t.task_type = :nice_to_have
  t.project = project1
end

Task.find_or_create_by!(title: "Read chapter 5", date: Date.current) do |t|
  t.task_type = :nice_to_have
  t.project = project2
end

puts "Seeds loaded: #{Project.count} projects, #{Task.count} tasks"
