import consumer from "channels/consumer"

let chatSubscription;

// Connect user to chat
document.addEventListener('turbo:load', () => {
  const chatContainer = document.getElementById('chat');

  if (chatContainer) {

    const courseId = document.getElementById('chat').dataset.courseId;
    const userName = document.getElementById('chat').dataset.userName;
    const userId = document.getElementById('chat').dataset.userId;
    const userType = document.getElementById('chat').dataset.userType;
    const messages = document.getElementById('messages');
  
    function updateScroll() {
      const element = document.getElementById('messages');
      element.scrollTop = element.scrollHeight;
    }
  
    updateScroll();
  
    if (courseId && userName && userId && userType) {
      chatSubscription = consumer.subscriptions.create({ channel: "ChatChannel", course_id: courseId, user_name: userName, user_id: userId, user_type: userType }, {

        received(data) {
          const messageElement = document.createElement('div');
          messageElement.className = 'message ';
          if (data.user_type === 'Professor') {
            messageElement.className += 'professor_chat_message';
          }
          else if (data.user_type === 'Administator') {
            messageElement.className += 'admin_chat_message';
          }
          messageElement.innerHTML = `<strong>${data.user}:</strong> ${data.body}`;
          messages.appendChild(messageElement);
          updateScroll();
        },
  
        speak(message) {
          return this.perform('speak', { message });
        }
      });
      
      document.getElementById('chat-input').addEventListener('keypress', function(event) {
        if (event.key === 'Enter') {
          const messageContent = event.target.value;
          if (messageContent !== '') {
            consumer.subscriptions.subscriptions[0].speak(messageContent);
            event.target.value = '';  // Clear input
            // updateScroll();
          }
        }
      });
    }

  }
  
});

// Disconnect user from chat
document.addEventListener(`turbo:before-cache`, () => {
  if (chatSubscription) {
    consumer.subscriptions.remove(chatSubscription);
  }
});
