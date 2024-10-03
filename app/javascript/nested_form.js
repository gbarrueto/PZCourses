
// -------------- ARCHIVO JAVASCRIPT DE PRUEBA -------------------

/*
* PERMITIR AL USUARIO AÑADIR TESTS DINÁMICAMENTE.
*/

document.addEventListener('DOMContentLoaded', function() {
    const addTestLink = document.getElementById('add_test');
    const testsContainer = document.getElementById('tests');
  
    let testIndex = testsContainer.children.length; // Contador para el índice
  
    addTestLink.addEventListener('click', function(e) {
      e.preventDefault(); // Prevenir el comportamiento predeterminado del enlace
      
      // Clonamos el primer conjunto de campos
      const newTest = testsContainer.children[0].cloneNode(true); 
  
      // Cambiamos los nombres de los inputs para que contengan el nuevo índice
      newTest.querySelectorAll('input').forEach(input => {
        const name = input.name.replace(/\[\d+\]/, `[${testIndex}]`); // Cambiamos el índice
        input.name = name;
        input.value = ''; // Limpiamos los valores del campo
      });
      
      testsContainer.appendChild(newTest); // Agregamos el nuevo conjunto al contenedor
      testIndex++; // Incrementar el índice
    });
  
    testsContainer.addEventListener('click', function(e) {
      if (e.target.classList.contains('remove_test')) {
        e.preventDefault();
        e.target.closest('.test-fields').remove(); // Eliminar el conjunto de campos
      }
    });
  });
  