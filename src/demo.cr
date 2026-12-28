# Command-line demo for ARA 5899 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5899"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5899.summary(lang)
puts Ara5899::FUNC[lang]
puts Ara5899.privacy_note(lang)
puts
puts "== Ideas =="
Ara5899::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5899.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Sky notes =="
Ara5899.sky_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Moon illumination at 7.4 days: #{Ara5899.moon_illumination(7.4)}%"
puts "Magnification 1200mm/25mm: #{Ara5899.magnification(1200.0, 25.0)}x"
puts "Exit pupil 200mm at 48x: #{Ara5899.exit_pupil(200.0, 48.0)}mm"
puts "Rule of 500 at 24mm: #{Ara5899.exposure_seconds(24.0)}s"
puts "Bortle 4: #{Ara5899.bortle_label(4, lang)}"
tasks = [Ara5899::Task.new("targets", true), Ara5899::Task.new("gear")]
records = [Ara5899::Record.new("Orion", 1, true), Ara5899::Record.new("Crux", 1)]
moments = [Ara5899::Moment.new("21:00", "start"), Ara5899::Moment.new("23:30", "milky way")]
puts "Tasks: #{Ara5899.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara5899.checked_count(records)}/#{records.size}"
puts Ara5899.retrospective(moments, lang)
