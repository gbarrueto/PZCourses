# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)

# Creación de profesores
professors = Professor.create([
  {
    name: "Eduardo Bustos",
    description: "Experto en supervivencia en zonas urbanas y en el uso de armas de fuego para la defensa contra zombies.",
    profile_image: "eduardo_bustos.jpg",
    phone: "56923457436",
    email: "eduardo.bustos@gmail.com",
    password: "123456"
  },
  {
    name: "Felipe Sepulveda",
    description: "Apasionado por la recolección y la creación de refugios seguros en escenarios postapocalípticos.",
    profile_image: "felipe_sepulveda.jpg",
    phone: "56934572348",
    email: "felipe.sepulveda@gmail.com",
    password: "animalito1231"
  }
])

# Creación de cursos
courses = Course.create([
  {
    professor_id: professors.first.id,
    description: "Curso especializado en el uso de armas en Project Zomboid. Aprenderás sobre munición, recarga y eficiencia en combate.",
    title: "Uso de armas en Project Zomboid",
    people_amount: 10,
    date: Date.new(2024, 10, 03),
    class_type: "Remota",
    questions_quizz: 5
  },
  {
    professor_id: professors.second.id,
    description: "Aprenderás a construir refugios y gestionar recursos para sobrevivir durante más tiempo en el juego.",
    title: "Supervivencia y construcción de refugios",
    people_amount: 15,
    date: Date.new(2024, 10, 10),
    class_type: "Presencial",
    questions_quizz: 7
  }
])

# Creación de tests
tests = Test.create([
  {
    course_id: courses.first.id,
    name: "Test de armas",
    questions_amount: 5
  },
  {
    course_id: courses.second.id,
    name: "Test de supervivencia",
    questions_amount: 7
  }
])

# Creación de preguntas para los tests
questions = Question.create([
  {
    test_id: tests.first.id,
    body: "¿Cuál es el arma más efectiva contra grandes hordas de zombies?"
  },
  {
    test_id: tests.first.id,
    body: "¿Cuál es el mejor tipo de munición para un rifle de francotirador?"
  },
  {
    test_id: tests.second.id,
    body: "¿Qué materiales son necesarios para construir una barricada resistente?"
  },
  {
    test_id: tests.second.id,
    body: "¿Cuál es la mejor ubicación para establecer un refugio en Project Zomboid?"
  }
])

# Creación de alternativas para las preguntas
Alternative.create([
  {
    question_id: questions.first.id,
    body: "Escopeta",
    correct: true
  },
  {
    question_id: questions.first.id,
    body: "Pistola",
    correct: false
  },
  {
    question_id: questions.first.id,
    body: "Cuchillo",
    correct: false
  },
  {
    question_id: questions.second.id,
    body: "Munición .308",
    correct: true
  },
  {
    question_id: questions.second.id,
    body: "Munición 9mm",
    correct: false
  },
  {
    question_id: questions.third.id,
    body: "Madera y clavos",
    correct: true
  },
  {
    question_id: questions.third.id,
    body: "Plástico y cinta adhesiva",
    correct: false
  },
  {
    question_id: questions.fourth.id,
    body: "Un edificio de varios pisos",
    correct: true
  },
  {
    question_id: questions.fourth.id,
    body: "Una casa pequeña en el campo",
    correct: false
  }
])
