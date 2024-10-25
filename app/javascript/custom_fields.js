$(document).on('turbo:load', function() {
  let regexp, time;
  
  $('form').on('click', '.remove_record', function(event) {
    $(this).prev('input[type=hidden]').val('1');
    $(this).closest('div').hide();
    return event.preventDefault();
  });

  $('form').on('click', '.remove_record_test', function(event) {
    $(this).prev('input[type=hidden]').val('1');
    $(this).closest('.test-section').hide();
    return event.preventDefault();
  });

  $('form').on('click', '.remove_record_question', function(event) {
    $(this).prev('input[type=hidden]').val('1');
    $(this).closest('.question-section').hide();
    return event.preventDefault();
  });

  $('form').on('click', '.remove_record_alternative', function(event) {
    $(this).prev('input[type=hidden]').val('1');
    $(this).closest('.alternative-section').hide();
    return event.preventDefault();
  });

  $('form').on('click', '.add_fields', function(event) {
    time = new Date().getTime();
    regexp = new RegExp($(this).data('id'), 'g');
    $('.fields').append($(this).data('fields').replace(regexp, time));
    return event.preventDefault();
  });

  $('form').on('click', '.add_fields_question', function(event) {
    time = new Date().getTime();
    regexp = new RegExp($(this).data('id'), 'g');
    $(this).closest('.test-section').find('.question-fields').append($(this).data('fields').replace(regexp, time));
    return event.preventDefault();
  });

  $('form').on('click', '.add_fields_alternative', function(event) {
    
    // Contar cuántas alternativas ya existen
    var questionContainer = $(this).closest('.question-section'); // Asegúrate de que este selector apunte al contenedor de preguntas
    var alternativeCount = questionContainer.find('.alternative-fields .alternative-section .alternative').length;

    console.log(`CANTIDAD DE ALTERNATIVAS: ${alternativeCount}`);

    if (alternativeCount >= 4) {
      alert("Solo se permiten un máximo de 4 alternativas por pregunta.");
      return event.preventDefault();
    }

    time = new Date().getTime();
    regexp = new RegExp($(this).data('id'), 'g');
    questionContainer.find('.alternative-fields').append($(this).data('fields').replace(regexp, time));
    return event.preventDefault();
  });


});