# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)

# Creación de alumnos
students_data = [
  {
    name: "Juanito",
    description: "Estudiante genérico. Pobre Juanito.",
    # profile_image: "juanito.jpg",
    phone: "56912345678",
    email: "juanito@pz71.com",
    password: "generico1"
  },
  {
    name: "Pablito",
    description: "Estudiante genérico. Pobre Pablito.",
    # profile_image: "pablito.jpg",
    phone: "56912345679",
    email: "pablito@pz71.com",
    password: "generico2"
  }
]

students = students_data.map do |student|
  created_student = Student.find_or_create_by(email: student[:email]) do |s|
    s.name = student[:name]
    s.description = student[:description]
    # s.profile_image = student[:profile_image]
    s.phone = student[:phone]
    s.password = student[:password]
  end
  puts created_student.errors.full_messages unless created_student.persisted?
  created_student
end

# Creación de profesores
professors_data = [
  {
    name: "Eduardo Bustos",
    description: "Experto en supervivencia en zonas urbanas y en el uso de armas de fuego para la defensa contra zombies.",
    # profile_image: "eduardo_bustos.jpg",
    phone: "56923457436",
    email: "eduardo.bustos@pz71.com",
    password: "123456"
  },
  {
    name: "Felipe Sepulveda",
    description: "Apasionado por la recolección y la creación de refugios seguros en escenarios postapocalípticos.",
    # profile_image: "felipe_sepulveda.jpg",
    phone: "56934572348",
    email: "felipe.sepulveda@pz71.com",
    password: "animalito1231"
  },
  {
    name: "Maximiliano",
    description: "Un reptiliano",
    # profile_image: "Maximiliano.jpg",
    phone: "56987456123",
    email: "correa.maxi30@gmail.com",
    password: "maximiliano"
  }
]

professors = professors_data.map do |professor|
  created_professor = Professor.find_or_create_by(email: professor[:email]) do |p|
    p.name = professor[:name]
    p.description = professor[:description]
    # p.profile_image = professor[:profile_image]
    p.phone = professor[:phone]
    p.password = professor[:password]
  end
  puts created_professor.errors.full_messages unless created_professor.persisted?
  created_professor
end

# Creación de cursos
courses_data = [
  {
    professor_id: professors.first&.id,
    description: "Curso especializado en el uso de armas en Project Zomboid. Aprenderás sobre munición, recarga y eficiencia en combate.",
    title: "Uso de armas en Project Zomboid",
    people_amount: 0,
    date: Date.new(2024, 10, 03),
    class_type: "Virtual",
    questions_quizz: 0
  },
  {
    professor_id: professors.second&.id,
    description: "Aprenderás a construir refugios y gestionar recursos para sobrevivir durante más tiempo en el juego.",
    title: "Supervivencia y construcción de refugios",
    people_amount: 0,
    date: Date.new(2024, 10, 10),
    class_type: "Presencial",
    questions_quizz: 0
  },
  {
    professor_id: professors.third&.id,
    description: "Aprenderás a ser un verdadero reptiliano.",
    title: "Cómo ser reptiliano",
    people_amount: 0,
    date: Date.new(2024, 10, 10),
    class_type: "Virtual",
    questions_quizz: 0
  }
]

courses = courses_data.map do |course|
  created_course = Course.find_or_create_by(professor_id: course[:professor_id], title: course[:title]) do |c|
    c.description = course[:description]
    c.people_amount = course[:people_amount]
    c.date = course[:date]
    c.class_type = course[:class_type]
    c.questions_quizz = course[:questions_quizz]
  end
  puts created_course.errors.full_messages unless created_course.persisted?
  created_course
end

# Creación de tests
tests_data = [
  {
    course_id: courses.first&.id,
    name: "Test de armas",
    contents: "Armas, Disparo, Punteria",
    questions_amount: 0
  },
  {
    course_id: courses.second&.id,
    name: "Test de supervivencia",
    contents: "Supervivencia, Trucos, Pellejeria",
    questions_amount: 0
  },
  {
    course_id: courses.third&.id,
    name: "Test de reptiliano",
    contents: "Reptil, Reptiliar, Matar",
    questions_amount: 0
  }
]

tests = tests_data.map do |test|
  created_test = Test.create(test)
  puts created_test.errors.full_messages unless created_test.persisted?
  created_test
end

# Creación de preguntas para los tests
questions_data = [
  {
    test_id: tests.first&.id,
    body: "¿Cuál es el arma más efectiva contra grandes hordas de zombies?",
    feedback: "Recuerda que mientras más daño en área mejor."
  },
  {
    test_id: tests.first&.id,
    body: "¿Cuál es el mejor tipo de munición para un rifle de francotirador?",
    feedback: "El rifle de francotirador utiliza una munición algo peculiar."
  },
  {
    test_id: tests.second&.id,
    body: "¿Qué materiales son necesarios para construir una barricada resistente?",
    feedback: "Recuerda que la barricada debe ser resistente a los ataques de los zombies, \ 
    por lo que debes utilizar materiales resistentes."
  },
  {
    test_id: tests.second&.id,
    body: "¿Cuál es la mejor ubicación para establecer un refugio en Project Zomboid?",
    feedback: "La ubicación del refugio es crucial para la supervivencia, \ 
    por lo que debes elegir un lugar seguro y accesible."
  },
  {
    test_id: tests.third&.id,
    body: "¿Cuál es el mejor reptiliano?",
    feedback: "El reptiliano es un ser mitológico, \ 
    por lo que no hay una respuesta correcta."
  }
]

questions = questions_data.map do |question|
  created_question = Question.create(question)
  puts created_question.errors.full_messages unless created_question.persisted?
  created_question
end

# Creación de alternativas para las preguntas
alternatives_data = [
  {
    question_id: questions.first&.id,
    body: "Escopeta",
    correct: true
  },
  {
    question_id: questions.first&.id,
    body: "Pistola",
    correct: false
  },
  {
    question_id: questions.second&.id,
    body: "Munición .308",
    correct: true
  },
  {
    question_id: questions.second&.id,
    body: "Munición 9mm",
    correct: false
  },
  {
    question_id: questions.third&.id,
    body: "Madera y clavos",
    correct: true
  },
  {
    question_id: questions.third&.id,
    body: "Plástico y cinta adhesiva",
    correct: false
  },
  {
    question_id: questions.fourth&.id,
    body: "Un edificio de varios pisos",
    correct: true
  },
  {
    question_id: questions.fourth&.id,
    body: "Una casa pequeña en el campo",
    correct: false
  },
  {
    question_id: questions.fifth&.id,
    body: "Un reptil",
    correct: true
  }
]

alternatives_data.map do |alternative|
  created_alternative = Alternative.create(alternative)
  puts created_alternative.errors.full_messages unless created_alternative.persisted?
end

# Creación de course_students
course_students_data = [
  {
    course_id: courses.first&.id,
    student_id: students.first&.id
  },
  {
    course_id: courses.second&.id,
    student_id: students.first&.id
  },
  {
    course_id: courses.second&.id,
    student_id: students.second&.id
  }
]

course_students = course_students_data.map do |course_student|
  created_course_student = CourseStudent.create(course_student)
  puts created_course_student.errors.full_messages unless created_course_student.persisted?
  created_course_student
end

# Creación de reviews
reviews_data = [
  {
    course_id: course_students.first&.course_id,
    student_id: course_students.first&.student_id,
    calification: 3,
    body: "Review genérica de Juanito. Aceptable dice Juanito."
  },
  {
    course_id: course_students.second&.course_id,
    student_id: course_students.second&.student_id,
    calification: 4,
    body: "Review genérica de Juanito. Buen curso dice Juanito."
  },
  {
    course_id: course_students.third&.course_id,
    student_id: course_students.third&.student_id,
    calification: 5,
    body: "Review genérica de Pablito. El mejor curso dice Pablito."
  },
  {
    course_id: course_students.third&.course_id,
    student_id: course_students.third&.student_id,
    calification: 5,
    body: "Review genérica de Pablito. El mejor curso dice Pablito."
  },
  
]

reviews_data.map do |review|
  created_review = Review.create(review)
  puts created_review.errors.full_messages unless created_review.persisted?
  created_review
end


# Creación de administrador

Administrator.create([name: "Admin_1", 
                      description: "El mejor administrador de todos",
                      phone: "56966612355",
                      email: "bestAdmin@pzcourses71.com", 
                      password: "nomegustanloszombies",
                      ])
