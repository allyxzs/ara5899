# ARA 5899 · Curator · Night Atlas
# Crystal core for the local-first trilingual night sky agent.
# The web interface in index.html mirrors this logic in the browser;
# this module is the tested, language-primary implementation.
# Identifiers derive only from the agent number, never from labels.
module Ara5899
  VERSION = "1.0.0"
  NUMBER  = 5899
  THEME   = {"en" => "Night Atlas", "pt" => "Night Atlas", "es" => "Night Atlas"}
  ROLE    = {"en" => "Curator", "pt" => "Curador", "es" => "Curador"}
  FUNC    = {"en" => "Trilingual catalog of the 99 agents of the 58xx family", "pt" => "Catálogo trilíngue dos 99 agentes da família 58xx", "es" => "Catálogo trilingüe de los 99 agentes de la familia 58xx"}
  EMOJI   = "🌌"
  IDEAS   = [
      {"en" => "Search the catalog by name or code", "pt" => "Buscar no catálogo por nome ou código", "es" => "Buscar en el catálogo por nombre o código"},
      {"en" => "Filter by theme", "pt" => "Filtrar por tema", "es" => "Filtrar por tema"},
      {"en" => "Filter by role", "pt" => "Filtrar por papel", "es" => "Filtrar por rol"},
      {"en" => "Open an agent page", "pt" => "Abrir a página de um agent", "es" => "Abrir la página de un agente"}
  ]
  LABELS = {
    "en" => {"total" => "Total", "checked" => "checked", "records" => "Records", "moments" => "Moments"},
    "pt" => {"total" => "Total", "checked" => "conferidos", "records" => "Registros", "moments" => "Momentos"},
    "es" => {"total" => "Total", "checked" => "conferidos", "records" => "Registros", "moments" => "Momentos"},
  }
  SAFETY = {
    "en" => "Never look directly at the Sun; solar viewing only with a certified solar filter.",
    "pt" => "Nunca olhe direto para o Sol; observação solar apenas com filtro solar certificado.",
    "es" => "Nunca mires directo al Sol; observación solar solo con filtro solar certificado.",
  }

  struct Task
    getter title : String
    property done : Bool
    def initialize(@title : String, @done : Bool = false); end
  end

  struct Record
    getter name : String
    getter group : Int32
    property checked : Bool
    def initialize(@name : String, @group : Int32 = 1, @checked : Bool = false); end
  end

  struct Moment
    getter time : String
    getter note : String
    def initialize(@time : String, @note : String); end
  end

  # --- Session bookkeeping (mirrored by index.html) ---------------------
  def self.countdown_days(today : Time, target : Time) : Int32
    ((target - today).total_days).ceil.to_i
  end

  def self.budget_total(amounts : Array(Float64)) : Float64
    amounts.sum.round(2)
  end

  def self.tasks_done(tasks : Array(Task)) : Int32
    tasks.count(&.done)
  end

  def self.checked_count(records : Array(Record)) : Int32
    records.count(&.checked)
  end

  def self.records_in_group(records : Array(Record), group : Int32) : Array(Record)
    records.select { |rec| rec.group == group }
  end

  def self.sorted_moments(moments : Array(Moment)) : Array(Moment)
    moments.sort_by(&.time)
  end

  def self.search_ideas(query : String, lang : String = "en") : Array(String)
    q = query.downcase
    IDEAS.compact_map { |idea| idea[lang] if idea[lang].downcase.includes?(q) }
  end

  def self.summary(lang : String = "en") : String
    "ARA #{NUMBER} · #{ROLE[lang]} · #{THEME[lang]} #{EMOJI}"
  end

  def self.progress(done : Int32, total : Int32) : Float64
    return 0.0 if total <= 0
    (done.to_f / total * 100).round(1)
  end

  def self.retrospective(moments : Array(Moment), lang : String = "en") : String
    sorted = sorted_moments(moments)
    return summary(lang) if sorted.empty?
    "#{summary(lang)} · #{sorted.size} #{LABELS[lang]["moments"]} · #{sorted.first.time} → #{sorted.last.time}"
  end

  # --- Night-sky calculations (educational approximations) -------------
  SYNODIC_MONTH = 29.530588853 # days between new moons

  # Illuminated fraction of the Moon, 0-100, from its age in days.
  def self.moon_illumination(age_days : Float64) : Float64
    phase = (age_days % SYNODIC_MONTH) / SYNODIC_MONTH
    ((1.0 - Math.cos(2.0 * Math::PI * phase)) / 2.0 * 100).round(1)
  end

  # Telescope magnification from focal lengths in millimetres.
  def self.magnification(scope_focal_mm : Float64, eyepiece_mm : Float64) : Float64
    return 0.0 if eyepiece_mm <= 0
    (scope_focal_mm / eyepiece_mm).round(1)
  end

  # Exit pupil in millimetres for an aperture and magnification.
  def self.exit_pupil(aperture_mm : Float64, magnification : Float64) : Float64
    return 0.0 if magnification <= 0
    (aperture_mm / magnification).round(2)
  end

  # Rule of 500: longest untracked exposure in seconds before star
  # trails become noticeable, for a lens focal length in millimetres.
  def self.exposure_seconds(focal_mm : Float64) : Float64
    return 0.0 if focal_mm <= 0
    (500.0 / focal_mm).round(1)
  end

  # Shadow length for a vertical object and the Sun altitude in degrees.
  # Read the shadow on the ground; never look at the Sun itself.
  def self.shadow_length(height : Float64, sun_altitude_deg : Float64) : Float64
    return 0.0 if sun_altitude_deg <= 0 || sun_altitude_deg >= 90
    (height / Math.tan(sun_altitude_deg * Math::PI / 180.0)).round(2)
  end

  # Simple latitude estimate from a star culminating south of the zenith:
  # latitude = declination + (90 - altitude), all in degrees.
  def self.latitude_estimate(altitude_deg : Float64, declination_deg : Float64) : Float64
    (declination_deg + (90.0 - altitude_deg)).round(2)
  end

  # Bortle scale label (1 darkest .. 9 inner city), trilingual.
  def self.bortle_label(level : Int32, lang : String = "en") : String
    labels = {
      "en" => ["excellent dark sky", "typical dark sky", "rural sky", "rural/suburban transition",
               "suburban sky", "bright suburban sky", "suburban/urban transition", "city sky", "inner-city sky"],
      "pt" => ["céu escuro excelente", "céu escuro típico", "céu rural", "transição rural/suburbana",
               "céu suburbano", "céu suburbano brilhante", "transição suburbana/urbana", "céu de cidade", "céu de centro urbano"],
      "es" => ["cielo oscuro excelente", "cielo oscuro típico", "cielo rural", "transición rural/suburbana",
               "cielo suburbano", "cielo suburbano brillante", "transición suburbana/urbana", "cielo de ciudad", "cielo de centro urbano"],
    }
    list = labels[lang]? || labels["en"]
    list[(level.clamp(1, 9)) - 1]
  end

  # Expected meteors in a watch of given hours at a given hourly rate,
  # discounted by cloud cover fraction (0.0 clear .. 1.0 overcast).
  def self.expected_meteors(hours : Float64, hourly_rate : Float64, cloud_fraction : Float64) : Float64
    clear = (1.0 - cloud_fraction.clamp(0.0, 1.0))
    (hours * hourly_rate * clear).round(1)
  end

  # --- Trilingual playbook, notes and FAQ --------------------------------
  PLAYBOOK = {
    "en" => ["Check the Moon phase and weather before going out", "Pick targets for the date, place and hemisphere",
             "Pack a red flashlight, warm clothes and water", "Let your eyes adapt to the dark for 20 minutes",
             "Start with the naked eye, then binoculars, then telescope", "Log time, place, sky quality and what you saw",
             "Review the session and plan the next clear night"],
    "pt" => ["Confira a fase da Lua e o tempo antes de sair", "Escolha alvos para a data, o lugar e o hemisfério",
             "Separe lanterna vermelha, roupa quente e água", "Deixe os olhos se adaptarem ao escuro por 20 minutos",
             "Comece a olho nu, depois binóculos, depois telescópio", "Registre hora, lugar, qualidade do céu e o que viu",
             "Revise a sessão e planeje a próxima noite limpa"],
    "es" => ["Revisa la fase de la Luna y el clima antes de salir", "Elige objetivos para la fecha, el lugar y el hemisferio",
             "Prepara linterna roja, ropa abrigada y agua", "Deja que tus ojos se adapten a la oscuridad por 20 minutos",
             "Empieza a simple vista, luego binoculares, luego telescopio", "Registra hora, lugar, calidad del cielo y lo que viste",
             "Revisa la sesión y planifica la próxima noche despejada"],
  }
  SKY_NOTES = {
    "en" => ["A darker sky beats a bigger telescope", "The Moon washes out faint deep-sky objects",
             "Red light preserves night vision", "Dew ends sessions: bring a cloth and caps",
             "Averted vision reveals faint nebulae", "Sketching trains the eye more than photos",
             "Check forecasts, but verify with your own eyes", "Never point optics at the Sun without a certified filter"],
    "pt" => ["Céu mais escuro vence telescópio maior", "A Lua apaga objetos fracos de céu profundo",
             "Luz vermelha preserva a visão noturna", "Orvalho encerra sessões: leve pano e tampas",
             "Visão desviada revela nebulosas fracas", "Desenhar treina o olho mais que fotos",
             "Confira previsões, mas confirme com os próprios olhos", "Nunca aponte óptica para o Sol sem filtro certificado"],
    "es" => ["Un cielo más oscuro vence a un telescopio mayor", "La Luna borra objetos débiles de cielo profundo",
             "La luz roja preserva la visión nocturna", "El rocío termina sesiones: lleva paño y tapas",
             "La visión desviada revela nebulosas débiles", "Dibujar entrena el ojo más que las fotos",
             "Revisa pronósticos, pero confirma con tus propios ojos", "Nunca apuntes óptica al Sol sin filtro certificado"],
  }
  FAQ = {
    "en" => ["Keep observing data on the device only", "Start with binoculars before buying a telescope",
             "Plan around the Moon phase", "Dress warmer than you think", "Log every session, even the cloudy ones"],
    "pt" => ["Mantenha dados de observação só no aparelho", "Comece com binóculos antes de comprar telescópio",
             "Planeje em torno da fase da Lua", "Vista-se mais quente do que imagina", "Registre toda sessão, até as nubladas"],
    "es" => ["Mantén datos de observación solo en el dispositivo", "Empieza con binoculares antes de comprar telescopio",
             "Planifica según la fase de la Luna", "Abrígate más de lo que crees", "Registra cada sesión, incluso las nubladas"],
  }

  def self.playbook(lang : String = "en") : Array(String)
    PLAYBOOK[lang]? || PLAYBOOK["en"]
  end

  def self.sky_notes(lang : String = "en") : Array(String)
    SKY_NOTES[lang]? || SKY_NOTES["en"]
  end

  def self.faq(lang : String = "en") : Array(String)
    FAQ[lang]? || FAQ["en"]
  end


  # The 99 catalogued agents: {number, theme_en, theme_pt, role_en}.
  CATALOG = [
      {5800, "Constellations", "Constelações", "Planner"},
      {5801, "Constellations", "Constelações", "Organizer"},
      {5802, "Constellations", "Constelações", "Chronicler"},
      {5803, "Constellations", "Constelações", "Guide"},
      {5804, "Constellations", "Constelações", "Curator"},
      {5805, "Moon & Phases", "Lua e Fases", "Planner"},
      {5806, "Moon & Phases", "Lua e Fases", "Organizer"},
      {5807, "Moon & Phases", "Lua e Fases", "Chronicler"},
      {5808, "Moon & Phases", "Lua e Fases", "Guide"},
      {5809, "Moon & Phases", "Lua e Fases", "Curator"},
      {5810, "Visible Planets", "Planetas Visíveis", "Planner"},
      {5811, "Visible Planets", "Planetas Visíveis", "Organizer"},
      {5812, "Visible Planets", "Planetas Visíveis", "Chronicler"},
      {5813, "Visible Planets", "Planetas Visíveis", "Guide"},
      {5814, "Visible Planets", "Planetas Visíveis", "Curator"},
      {5815, "Meteor Showers", "Chuvas de Meteoros", "Planner"},
      {5816, "Meteor Showers", "Chuvas de Meteoros", "Organizer"},
      {5817, "Meteor Showers", "Chuvas de Meteoros", "Chronicler"},
      {5818, "Meteor Showers", "Chuvas de Meteoros", "Guide"},
      {5819, "Meteor Showers", "Chuvas de Meteoros", "Curator"},
      {5820, "Eclipses", "Eclipses", "Planner"},
      {5821, "Eclipses", "Eclipses", "Organizer"},
      {5822, "Eclipses", "Eclipses", "Chronicler"},
      {5823, "Eclipses", "Eclipses", "Guide"},
      {5824, "Eclipses", "Eclipses", "Curator"},
      {5825, "Telescopes & Binoculars", "Telescópios e Binóculos", "Planner"},
      {5826, "Telescopes & Binoculars", "Telescópios e Binóculos", "Organizer"},
      {5827, "Telescopes & Binoculars", "Telescópios e Binóculos", "Chronicler"},
      {5828, "Telescopes & Binoculars", "Telescópios e Binóculos", "Guide"},
      {5829, "Telescopes & Binoculars", "Telescópios e Binóculos", "Curator"},
      {5830, "Astrophotography", "Astrofotografia", "Planner"},
      {5831, "Astrophotography", "Astrofotografia", "Organizer"},
      {5832, "Astrophotography", "Astrofotografia", "Chronicler"},
      {5833, "Astrophotography", "Astrofotografia", "Guide"},
      {5834, "Astrophotography", "Astrofotografia", "Curator"},
      {5835, "Deep Sky", "Céu Profundo", "Planner"},
      {5836, "Deep Sky", "Céu Profundo", "Organizer"},
      {5837, "Deep Sky", "Céu Profundo", "Chronicler"},
      {5838, "Deep Sky", "Céu Profundo", "Guide"},
      {5839, "Deep Sky", "Céu Profundo", "Curator"},
      {5840, "Milky Way", "Via Láctea", "Planner"},
      {5841, "Milky Way", "Via Láctea", "Organizer"},
      {5842, "Milky Way", "Via Láctea", "Chronicler"},
      {5843, "Milky Way", "Via Láctea", "Guide"},
      {5844, "Milky Way", "Via Láctea", "Curator"},
      {5845, "Comets & Asteroids", "Cometas e Asteroides", "Planner"},
      {5846, "Comets & Asteroids", "Cometas e Asteroides", "Organizer"},
      {5847, "Comets & Asteroids", "Cometas e Asteroides", "Chronicler"},
      {5848, "Comets & Asteroids", "Cometas e Asteroides", "Guide"},
      {5849, "Comets & Asteroids", "Cometas e Asteroides", "Curator"},
      {5850, "Seasons of the Sky", "Estações do Céu", "Planner"},
      {5851, "Seasons of the Sky", "Estações do Céu", "Organizer"},
      {5852, "Seasons of the Sky", "Estações do Céu", "Chronicler"},
      {5853, "Seasons of the Sky", "Estações do Céu", "Guide"},
      {5854, "Seasons of the Sky", "Estações do Céu", "Curator"},
      {5855, "Light Pollution", "Poluição Luminosa", "Planner"},
      {5856, "Light Pollution", "Poluição Luminosa", "Organizer"},
      {5857, "Light Pollution", "Poluição Luminosa", "Chronicler"},
      {5858, "Light Pollution", "Poluição Luminosa", "Guide"},
      {5859, "Light Pollution", "Poluição Luminosa", "Curator"},
      {5860, "Observatories & Planetariums", "Observatórios e Planetários", "Planner"},
      {5861, "Observatories & Planetariums", "Observatórios e Planetários", "Organizer"},
      {5862, "Observatories & Planetariums", "Observatórios e Planetários", "Chronicler"},
      {5863, "Observatories & Planetariums", "Observatórios e Planetários", "Guide"},
      {5864, "Observatories & Planetariums", "Observatórios e Planetários", "Curator"},
      {5865, "Astronomical Calendar", "Calendário Astronômico", "Planner"},
      {5866, "Astronomical Calendar", "Calendário Astronômico", "Organizer"},
      {5867, "Astronomical Calendar", "Calendário Astronômico", "Chronicler"},
      {5868, "Astronomical Calendar", "Calendário Astronômico", "Guide"},
      {5869, "Astronomical Calendar", "Calendário Astronômico", "Curator"},
      {5870, "Star Mythology", "Mitologia das Estrelas", "Planner"},
      {5871, "Star Mythology", "Mitologia das Estrelas", "Organizer"},
      {5872, "Star Mythology", "Mitologia das Estrelas", "Chronicler"},
      {5873, "Star Mythology", "Mitologia das Estrelas", "Guide"},
      {5874, "Star Mythology", "Mitologia das Estrelas", "Curator"},
      {5875, "Star Navigation", "Navegação pelas Estrelas", "Planner"},
      {5876, "Star Navigation", "Navegação pelas Estrelas", "Organizer"},
      {5877, "Star Navigation", "Navegação pelas Estrelas", "Chronicler"},
      {5878, "Star Navigation", "Navegação pelas Estrelas", "Guide"},
      {5879, "Star Navigation", "Navegação pelas Estrelas", "Curator"},
      {5880, "Sundials & Shadows", "Relógios de Sol e Sombras", "Planner"},
      {5881, "Sundials & Shadows", "Relógios de Sol e Sombras", "Organizer"},
      {5882, "Sundials & Shadows", "Relógios de Sol e Sombras", "Chronicler"},
      {5883, "Sundials & Shadows", "Relógios de Sol e Sombras", "Guide"},
      {5884, "Sundials & Shadows", "Relógios de Sol e Sombras", "Curator"},
      {5885, "Auroras & Sky Phenomena", "Auroras e Fenômenos do Céu", "Planner"},
      {5886, "Auroras & Sky Phenomena", "Auroras e Fenômenos do Céu", "Organizer"},
      {5887, "Auroras & Sky Phenomena", "Auroras e Fenômenos do Céu", "Chronicler"},
      {5888, "Auroras & Sky Phenomena", "Auroras e Fenômenos do Céu", "Guide"},
      {5889, "Auroras & Sky Phenomena", "Auroras e Fenômenos do Céu", "Curator"},
      {5890, "Citizen Sky Science", "Ciência Cidadã do Céu", "Planner"},
      {5891, "Citizen Sky Science", "Ciência Cidadã do Céu", "Organizer"},
      {5892, "Citizen Sky Science", "Ciência Cidadã do Céu", "Chronicler"},
      {5893, "Citizen Sky Science", "Ciência Cidadã do Céu", "Guide"},
      {5894, "Citizen Sky Science", "Ciência Cidadã do Céu", "Curator"},
      {5895, "Observing Nights", "Noites de Observação", "Planner"},
      {5896, "Observing Nights", "Noites de Observação", "Organizer"},
      {5897, "Observing Nights", "Noites de Observação", "Chronicler"},
      {5898, "Observing Nights", "Noites de Observação", "Guide"},
  ]

  def self.catalog_search(query : String) : Array(Int32)
    q = query.downcase
    CATALOG.compact_map { |row| row[0] if row[0].to_s.includes?(q) || "ara#{row[0]}".includes?(q) || row[1].downcase.includes?(q) || row[2].downcase.includes?(q) || row[3].downcase.includes?(q) }
  end

  def self.safety_note(lang : String = "en") : String
    SAFETY[lang]? || SAFETY["en"]
  end

  def self.privacy_note(lang : String = "en") : String
    case lang
    when "pt" then "Dados apenas no aparelho; sem contas e sem rastreamento. #{safety_note(lang)}"
    when "es" then "Datos solo en el dispositivo; sin cuentas y sin rastreo. #{safety_note(lang)}"
    else           "Data stays on the device; no accounts, no tracking. #{safety_note(lang)}"
    end
  end
end
