# Command-line demo for ARA 4321 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4321"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4321.summary(lang)
puts Ara4321.privacy_note(lang)
puts
puts "== Ideas =="
Ara4321::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4321.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4321.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4321.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4321::Task.new("venue", true), Ara4321::Task.new("cake")]
guests = [Ara4321::Guest.new("Ana", 1, true), Ara4321::Guest.new("Bob", 1)]
moments = [Ara4321::Moment.new("19:00", "arrival"), Ara4321::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4321.tasks_done(tasks)}/#{tasks.size} (#{Ara4321.progress(Ara4321.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4321.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4321.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4321.budget_share(195.5, guests.size)}"
puts Ara4321.retrospective(moments, lang)
puts Ara4321.welcome("Allyson", lang)
