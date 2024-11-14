
function abandon_course(course_student_id) {
  const abandon_button = document.getElementById(`abandon-button-${course_student_id}`);
  abandon_button.disabled = true;
  // Confirmar abandonar curso
  if (!confirm('¿Seguro que quieres abandonar el curso?')) {
    abandon_button.disabled = false;
    return;
  }

  fetch(`/course_students/${course_student_id}`, {
    method: 'DELETE',
    headers: {
      'X-CSRF-Token': document.querySelector('meta[name="csrf-token"]').getAttribute('content'),
      'Content-Type': 'application/json'
    }
  })
  .then(response => {
    if (response.ok) {
      window.location.reload();
    }
    else {
      alert("Couldn't abandon course");
      abandon_button.disabled = false;
    }
  })
  .catch(error => {
    console.error('Error:', error)
    abandon_button.disabled = false;
  });
}