# Command-line demo for ARA 5404 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5404"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5404.summary(lang)
puts Ara5404.privacy_note(lang)
puts
puts "== Ideas =="
Ara5404::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5404.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5404.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5404.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5404::Task.new("venue", true), Ara5404::Task.new("cake")]
guests = [Ara5404::Guest.new("Ana", 1, true), Ara5404::Guest.new("Bob", 1)]
moments = [Ara5404::Moment.new("19:00", "arrival"), Ara5404::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5404.tasks_done(tasks)}/#{tasks.size} (#{Ara5404.progress(Ara5404.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5404.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5404.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5404.budget_share(195.5, guests.size)}"
puts Ara5404.retrospective(moments, lang)
puts Ara5404.welcome("Allyson", lang)
