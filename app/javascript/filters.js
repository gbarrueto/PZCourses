document.addEventListener("DOMContentLoaded", function() {
    console.log("Interactuando con filters.js...");
    // Cerrar el desplegable al hacer clic fuera
    document.addEventListener("click", function(event) {
      const dropdowns = document.querySelectorAll(".dropdown-content");
      dropdowns.forEach(dropdown => {
        if (!dropdown.contains(event.target) && !dropdown.previousElementSibling.contains(event.target)) {
          dropdown.classList.remove("show");
        }
      });
    });
  });
  
  function toggleDropdown(id) {
    const dropdown = document.getElementById(id);
    dropdown.classList.toggle("show");
  }
  