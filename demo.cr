# Command-line demo for ARA 5242 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5242"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5242.summary(lang)
puts Ara5242.privacy_note(lang)
puts
puts "== Ideas =="
Ara5242::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5242.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5242.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5242.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5242::Task.new("venue", true), Ara5242::Task.new("cake")]
guests = [Ara5242::Guest.new("Ana", 1, true), Ara5242::Guest.new("Bob", 1)]
moments = [Ara5242::Moment.new("19:00", "arrival"), Ara5242::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5242.tasks_done(tasks)}/#{tasks.size} (#{Ara5242.progress(Ara5242.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5242.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5242.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5242.budget_share(195.5, guests.size)}"
puts Ara5242.retrospective(moments, lang)
puts Ara5242.welcome("Allyson", lang)
