
// -------------- ARCHIVO JAVASCRIPT DE PRUEBA -------------------

/*
* PERMITIR AL USUARIO AÑADIR TESTS DINÁMICAMENTE.
*/

document.addEventListener('DOMContentLoaded', function() {
  const addTestLink = document.getElementById('add_test');
  const testsContainer = document.getElementById('tests');

  let testIndex = testsContainer.children.length; // Contador para el índice de tests

  // Añadir un nuevo test dinámicamente
  addTestLink.addEventListener('click', function(e) {
    e.preventDefault(); // Prevenir el comportamiento predeterminado del enlace

    let newTest;

    if (testsContainer.children.length === 0) {
      // Crear una nueva estructura de test desde cero si no hay ninguno
      newTest = document.createElement('div');
      newTest.classList.add('test-fields');
      newTest.innerHTML = `
        <label for="test_name">Nombre del Test</label>
        <input type="text" name="course[tests][${testIndex}][name]" />
        <label for="test_questions_amount">Cantidad de preguntas</label>
        <input type="text" name="course[tests][${testIndex}][name]" />
        <div class="questions"></div>
        <a href="#" class="add_question">Agregar Pregunta</a>
        <a href="#" class="remove_test">Eliminar Test</a>
      `;
    } else {
      // Clonar el primer test existente
      newTest = testsContainer.children[0].cloneNode(true);
      newTest.querySelectorAll('input, select').forEach(input => {
        if (input.name) {
          const name = input.name.replace(/\[\d+\]/, `[${testIndex}]`);
          input.name = name;
          input.value = '';
        }
      });
      newTest.querySelectorAll('input[type="hidden"]').forEach(hidden => {
        hidden.remove();
      });
    }

    testsContainer.appendChild(newTest);
    testIndex++;
  });

  // Añadir un evento para manejar la eliminación de tests dinámicamente
  testsContainer.addEventListener('click', function(e) {
    if (e.target.classList.contains('remove_test')) {
      e.preventDefault();
      e.target.closest('.test-fields').remove();
    }
  });

  // Manejo de agregar nuevas preguntas dentro de cada test
  testsContainer.addEventListener('click', function(e) {
    if (e.target.classList.contains('add_question')) {
      e.preventDefault();
      const testFields = e.target.closest('.test-fields');
      const questionsContainer = testFields.querySelector('.questions');

      let questionIndex = questionsContainer.children.length;

      let newQuestion;
      if (questionIndex === 0) {
        // Crear una nueva estructura de pregunta desde cero si no hay ninguna
        newQuestion = document.createElement('div');
        newQuestion.classList.add('question-fields');
        newQuestion.innerHTML = `
          <label for="question_content">Pregunta</label>
          <input type="text" name="course[tests][${testIndex}][questions][${questionIndex}][content]" />
          <div class="alternatives">
            <div class="alternative-fields">
              <label for="alternative_content">Alternativa</label>
              <input type="text" name="course[tests][${testIndex}][questions][${questionIndex}][alternatives][0][content]" />
              <input type="checkbox" name="course[tests][${testIndex}][questions][${questionIndex}][alternatives][0][correct]" />
              <label for="alternative_correct">Es correcta?</label>
            </div>
          </div>
          <a href="#" class="add_alternative">Agregar Alternativa</a>
        `;
      } else {
        // Clonar la primera pregunta existente si ya hay alguna
        newQuestion = questionsContainer.children[0].cloneNode(true);
        newQuestion.querySelectorAll('input, select').forEach(input => {
          if (input.name) {
            const name = input.name.replace(/\[\d+\]/g, `[${questionIndex}]`);
            input.name = name;
            input.value = '';
          }
        });
        newQuestion.querySelectorAll('input[type="hidden"]').forEach(hidden => {
          hidden.remove();
        });
      }

      questionsContainer.appendChild(newQuestion);
      questionIndex++;
    }
  });

  // Manejo de agregar nuevas alternativas dentro de cada pregunta
  testsContainer.addEventListener('click', function(e) {
    if (e.target.classList.contains('add_alternative')) {
      e.preventDefault();
      const questionFields = e.target.closest('.question-fields');
      const alternativesContainer = questionFields.querySelector('.alternatives');

      let alternativeIndex = alternativesContainer.children.length;

      let newAlternative;
      if (alternativeIndex === 0) {
        // Crear una nueva estructura de alternativa desde cero si no hay ninguna
        newAlternative = document.createElement('div');
        newAlternative.classList.add('alternative-fields');
        newAlternative.innerHTML = `
          <label for="alternative_content">Alternativa</label>
          <input type="text" name="course[tests][${testIndex}][questions][0][alternatives][${alternativeIndex}][content]" />
          <input type="checkbox" name="course[tests][${testIndex}][questions][0][alternatives][${alternativeIndex}][correct]" />
          <label for="alternative_correct">Es correcta?</label>
        `;
      } else {
        // Clonar la primera alternativa existente si ya hay alguna
        newAlternative = alternativesContainer.children[0].cloneNode(true);
        newAlternative.querySelectorAll('input, select').forEach(input => {
          if (input.name) {
            const name = input.name.replace(/\[\d+\]/g, `[${alternativeIndex}]`);
            input.name = name;
            input.value = '';
          }
        });
        newAlternative.querySelectorAll('input[type="hidden"]').forEach(hidden => {
          hidden.remove();
        });
      }

      alternativesContainer.appendChild(newAlternative);
      alternativeIndex++;
    }
  });
});
