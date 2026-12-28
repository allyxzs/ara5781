# Command-line demo for ARA 5781 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5781"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5781.summary(lang)
puts Ara5781.privacy_note(lang)
puts
puts "== Ideas =="
Ara5781::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5781.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5781.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5781.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5781::Task.new("venue", true), Ara5781::Task.new("cake")]
guests = [Ara5781::Guest.new("Ana", 1, true), Ara5781::Guest.new("Bob", 1)]
moments = [Ara5781::Moment.new("19:00", "arrival"), Ara5781::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5781.tasks_done(tasks)}/#{tasks.size} (#{Ara5781.progress(Ara5781.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5781.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5781.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5781.budget_share(195.5, guests.size)}"
puts Ara5781.retrospective(moments, lang)
puts Ara5781.welcome("Allyson", lang)
