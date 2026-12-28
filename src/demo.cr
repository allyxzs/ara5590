# Command-line demo for ARA 5590 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5590"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5590.summary(lang)
puts Ara5590.privacy_note(lang)
puts
puts "== Ideas =="
Ara5590::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5590.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5590.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5590.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5590::Task.new("venue", true), Ara5590::Task.new("cake")]
guests = [Ara5590::Guest.new("Ana", 1, true), Ara5590::Guest.new("Bob", 1)]
moments = [Ara5590::Moment.new("19:00", "arrival"), Ara5590::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5590.tasks_done(tasks)}/#{tasks.size} (#{Ara5590.progress(Ara5590.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5590.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5590.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5590.budget_share(195.5, guests.size)}"
puts Ara5590.retrospective(moments, lang)
puts Ara5590.welcome("Allyson", lang)
