# Command-line demo for ARA 4426 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4426"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4426.summary(lang)
puts Ara4426.privacy_note(lang)
puts
puts "== Ideas =="
Ara4426::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4426.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4426.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4426.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4426::Task.new("venue", true), Ara4426::Task.new("cake")]
guests = [Ara4426::Guest.new("Ana", 1, true), Ara4426::Guest.new("Bob", 1)]
moments = [Ara4426::Moment.new("19:00", "arrival"), Ara4426::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4426.tasks_done(tasks)}/#{tasks.size} (#{Ara4426.progress(Ara4426.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4426.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4426.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4426.budget_share(195.5, guests.size)}"
puts Ara4426.retrospective(moments, lang)
puts Ara4426.welcome("Allyson", lang)
