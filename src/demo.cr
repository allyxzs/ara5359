# Command-line demo for ARA 5359 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5359"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5359.summary(lang)
puts Ara5359.privacy_note(lang)
puts
puts "== Ideas =="
Ara5359::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5359.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5359.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5359.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5359::Task.new("venue", true), Ara5359::Task.new("cake")]
guests = [Ara5359::Guest.new("Ana", 1, true), Ara5359::Guest.new("Bob", 1)]
moments = [Ara5359::Moment.new("19:00", "arrival"), Ara5359::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5359.tasks_done(tasks)}/#{tasks.size} (#{Ara5359.progress(Ara5359.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5359.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5359.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5359.budget_share(195.5, guests.size)}"
puts Ara5359.retrospective(moments, lang)
puts Ara5359.welcome("Allyson", lang)
