import consumer from "channels/consumer"

document.addEventListener('turbo:load', () => {
  const courseId = document.getElementById('chat').dataset.courseId;
  const userName = document.getElementById('chat').dataset.userName;
  const messages = document.getElementById('messages');

  if (courseId && userName) {
    consumer.subscriptions.create({ channel: "ChatChannel", course_id: courseId, user_name: userName }, {
      received(data) {
        const messageElement = document.createElement('div');
        messageElement.innerHTML = `<strong>${data.user}:</strong> ${data.body}`;
        messages.appendChild(messageElement);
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
        }
      }
    });
  }
});
