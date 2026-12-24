# Command-line demo for ARA 4086 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4086"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4086.summary(lang)
puts Ara4086.privacy_note(lang)
puts
puts "== Ideas =="
Ara4086::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4086.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4086.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4086.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4086::Task.new("venue", true), Ara4086::Task.new("cake")]
guests = [Ara4086::Guest.new("Ana", 1, true), Ara4086::Guest.new("Bob", 1)]
moments = [Ara4086::Moment.new("19:00", "arrival"), Ara4086::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4086.tasks_done(tasks)}/#{tasks.size} (#{Ara4086.progress(Ara4086.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4086.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4086.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4086.budget_share(195.5, guests.size)}"
puts Ara4086.retrospective(moments, lang)
puts Ara4086.welcome("Allyson", lang)
