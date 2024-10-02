
// -------------- ARCHIVO JAVASCRIPT DE PRUEBA -------------------

/*
* PERMITIR AL USUARIO AÑADIR TESTS DINÁMICAMENTE.
*/

document.addEventListener("DOMContentLoaded", () => {
    const addTestLink = document.getElementById('add_test');
    const testsDiv = document.getElementById('tests');

    addTestLink.addEventListener('click', (e) => {
        e.preventDefault();
        const newTestFields = testsDiv.querySelector('.test-fields').cloneNode(true);
        
        // Limpiamos los nuevos tests generados.
        newTestFields.querySelectorAll('input').forEach(input => {
            input.value = '';
        });
        
        testsDiv.appendChild(newTestFields);
    });

    testsDiv.addEventListener('click', (e) => {
        if (e.target.classList.contains('remove_test')) {
            e.preventDefault();
            e.target.closest('.test-fields').remove();
        }
    });
});
