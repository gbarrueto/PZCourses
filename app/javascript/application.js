// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"
//= import Rails from "@rails/ujs";
//= Rails.start();
//= require activestorage

//= require jquery
//= require jquery_ujs
//= require_tree .


document.addEventListener("turbo:load", function() {
    var loginBtn = document.getElementById('loginBtn');
    var registerBtn = document.getElementById('registerBtn');
    var bubble = document.getElementById('optionsBubble');
    var studentLoginBtn = document.getElementById('studentLogin');
    var professorLoginBtn = document.getElementById('professorLogin');
  
    function showBubble() {
      bubble.classList.remove('hidden');
    }
  
    function hideBubble() {
      bubble.classList.add('hidden');
    }
  
    // Mostrar burbuja al hacer hover sobre login o register
    loginBtn.addEventListener('mouseenter', function() {
      studentLoginBtn.setAttribute('onclick', "window.location.href='/students/sign_in'");
      professorLoginBtn.setAttribute('onclick', "window.location.href='/professors/sign_in'");
      showBubble();
    });
  
    registerBtn.addEventListener('mouseenter', function() {
      studentLoginBtn.setAttribute('onclick', "window.location.href='/students/sign_up'");
      professorLoginBtn.setAttribute('onclick', "window.location.href='/professors/sign_up'");
      showBubble();
    });
  
    // Mantener la burbuja visible mientras el mouse esté en la burbuja
    bubble.addEventListener('mouseenter', function() {
      showBubble();
    });
  
    // Ocultar la burbuja cuando el mouse salga de la burbuja
    bubble.addEventListener('mouseleave', hideBubble);
  
    // También ocultar la burbuja cuando el mouse salga de los botones de login o register
    loginBtn.addEventListener('mouseleave', function() {
        if (!bubble.matches(':hover')) {
          hideBubble();
        }
    });
  
    registerBtn.addEventListener('mouseleave', function() {
        if (!bubble.matches(':hover')) {
          hideBubble();
        }
    });
  });
  import "channels"
