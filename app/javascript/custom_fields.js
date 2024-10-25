$(document).on('turbo:load', function() {
  
  $('form').on('click', '.remove_record', function(event) {
    $(this).prev('input[type=hidden]').val('1');
    $(this).closest('tr').hide();
    return event.preventDefault();
  });

  $('form').on('click', '.add_fields', function(event) {
    var regexp, time;
    time = new Date().getTime();
    regexp = new RegExp($(this).data('id'), 'g');
    $('.fields').append($(this).data('fields').replace(regexp, time));
    return event.preventDefault();
  });

  $('form').on('click', '.add_fields_question', function(event) {
    console.log("BOTON DE AGREGAR PREGUNTA");
    var regexp, time;
    time = new Date().getTime();
    regexp = new RegExp($(this).data('id'), 'g');
    $('.question-fields').append($(this).data('fields').replace(regexp, time));
    return event.preventDefault();
  });


});