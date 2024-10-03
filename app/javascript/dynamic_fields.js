
// -------------- ARCHIVO JAVASCRIPT DE PRUEBA -------------------

/*
* PERMITIR AL USUARIO AÑADIR TESTS DINÁMICAMENTE.
*/

document.addEventListener("DOMContentLoaded", function() {
  let testIndex = document.querySelectorAll('.test-fields').length;

  // Añadir nuevo test
  document.getElementById("add-test").addEventListener("click", function() {
    let testsDiv = document.getElementById("tests");
    let newTestDiv = document.createElement("div");

    // Asignar un índice único para cada nuevo test
    let newTestHTML = testsDiv.querySelector(".test-fields").outerHTML;
    newTestHTML = newTestHTML.replace(/\[tests_attributes\]\[\d+\]/g, `[tests_attributes][${testIndex}]`);
    newTestDiv.innerHTML = newTestHTML;
    
    testsDiv.appendChild(newTestDiv);
    testIndex++;
  });

  document.body.addEventListener("click", function(event) {
    // Añadir pregunta
    if (event.target.classList.contains("add-question")) {
      let testFields = event.target.closest('.test-fields');
      let questionsDiv = testFields.querySelector('.questions');
      let questionIndex = testFields.querySelectorAll('.question-fields').length;
      
      let newQuestionDiv = document.createElement("div");
      let newQuestionHTML = questionsDiv.querySelector(".question-fields").outerHTML;
      newQuestionHTML = newQuestionHTML.replace(/\[questions_attributes\]\[\d+\]/g, `[questions_attributes][${questionIndex}]`);
      newQuestionDiv.innerHTML = newQuestionHTML;

      questionsDiv.appendChild(newQuestionDiv);
    }

    // Añadir alternativa
    if (event.target.classList.contains("add-alternative")) {
      let questionFields = event.target.closest('.question-fields');
      let alternativesDiv = questionFields.querySelector('.alternatives');
      let alternativeIndex = questionFields.querySelectorAll('.alternative-fields').length;

      let newAlternativeDiv = document.createElement("div");
      let newAlternativeHTML = alternativesDiv.querySelector(".alternative-fields").outerHTML;
      newAlternativeHTML = newAlternativeHTML.replace(/\[alternatives_attributes\]\[\d+\]/g, `[alternatives_attributes][${alternativeIndex}]`);
      newAlternativeDiv.innerHTML = newAlternativeHTML;

      alternativesDiv.appendChild(newAlternativeDiv);
    }

    // Eliminar test
    if (event.target.classList.contains("remove-test")) {
      event.target.closest(".test-fields").remove();
    }

    // Eliminar pregunta
    if (event.target.classList.contains("remove-question")) {
      event.target.closest(".question-fields").remove();
    }

    // Eliminar alternativa
    if (event.target.classList.contains("remove-alternative")) {
      event.target.closest(".alternative-fields").remove();
    }
  });
});
