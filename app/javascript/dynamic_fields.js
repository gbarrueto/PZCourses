document.addEventListener("turbo:load", function() {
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
      let testsDiv = document.getElementById("tests");
      if (testsDiv.querySelectorAll(".test-fields").length > 1) {
        event.target.closest(".test-fields").remove();
      } else {
        alert("No se puede eliminar el único test.");
      }
    }

    // Eliminar pregunta
    if (event.target.classList.contains("remove-question")) {
      let testFields = event.target.closest('.test-fields');
      let questionsDiv = testFields.querySelector('.questions');
      if (questionsDiv.querySelectorAll(".question-fields").length > 1) {
        event.target.closest(".question-fields").remove();
      } else {
        alert("No se puede eliminar la única pregunta.");
      }
    }

    // Eliminar alternativa
    if (event.target.classList.contains("remove-alternative")) {
      let questionFields = event.target.closest('.question-fields');
      let alternativesDiv = questionFields.querySelector('.alternatives');
      if (alternativesDiv.querySelectorAll(".alternative-fields").length > 1) {
        event.target.closest(".alternative-fields").remove();
      } else {
        alert("No se puede eliminar la única alternativa.");
      }
    }
  });
});
