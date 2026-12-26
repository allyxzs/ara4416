# Command-line demo for ARA 4416 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4416"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4416.summary(lang)
puts Ara4416.privacy_note(lang)
puts
puts "== Ideas =="
Ara4416::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4416.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4416.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4416.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4416::Task.new("venue", true), Ara4416::Task.new("cake")]
guests = [Ara4416::Guest.new("Ana", 1, true), Ara4416::Guest.new("Bob", 1)]
moments = [Ara4416::Moment.new("19:00", "arrival"), Ara4416::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4416.tasks_done(tasks)}/#{tasks.size} (#{Ara4416.progress(Ara4416.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4416.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4416.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4416.budget_share(195.5, guests.size)}"
puts Ara4416.retrospective(moments, lang)
puts Ara4416.welcome("Allyson", lang)
