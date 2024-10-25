$(document).on('turbo:load', function() {
  let regexp, time;
  
  $('form').on('click', '.remove_record', function(event) {
    $(this).prev('input[type=hidden]').val('1');
    $(this).closest('div').hide();
    return event.preventDefault();
  });

  $('form').on('click', '.add_fields', function(event) {
    // var regexp, time;
    time = new Date().getTime();
    regexp = new RegExp($(this).data('id'), 'g');
    $('.fields').append($(this).data('fields').replace(regexp, time));
    return event.preventDefault();
  });

  $('form').on('click', '.add_fields_question', function(event) {
    console.log("BOTON DE AGREGAR PREGUNTA");
    // var regexp, time;
    time = new Date().getTime();
    regexp = new RegExp($(this).data('id'), 'g');
    $(this).closest('.test-section').find('.question-fields').append($(this).data('fields').replace(regexp, time));
    return event.preventDefault();
  });

  $('form').on('click', '.add_fields_alternative', function(event) {
    console.log("BOTON DE AGREGAR ALTERNATIVA");
    // var regexp, time;
    time = new Date().getTime();
    regexp = new RegExp($(this).data('id'), 'g');
    $(this).closest('.question-section').find('.alternative-fields').append($(this).data('fields').replace(regexp, time));
    return event.preventDefault();
  });


});