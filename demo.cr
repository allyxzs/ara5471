# Command-line demo for ARA 5471 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5471"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5471.summary(lang)
puts Ara5471.privacy_note(lang)
puts
puts "== Ideas =="
Ara5471::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5471.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5471.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5471.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5471::Task.new("venue", true), Ara5471::Task.new("cake")]
guests = [Ara5471::Guest.new("Ana", 1, true), Ara5471::Guest.new("Bob", 1)]
moments = [Ara5471::Moment.new("19:00", "arrival"), Ara5471::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5471.tasks_done(tasks)}/#{tasks.size} (#{Ara5471.progress(Ara5471.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5471.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5471.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5471.budget_share(195.5, guests.size)}"
puts Ara5471.retrospective(moments, lang)
puts Ara5471.welcome("Allyson", lang)
