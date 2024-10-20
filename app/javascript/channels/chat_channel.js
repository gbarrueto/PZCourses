import consumer from "channels/consumer"

document.addEventListener('turbo:load', () => {
  const courseId = document.getElementById('chat').dataset.courseId;
  const messages = document.getElementById('messages');

  if (courseId) {
    consumer.subscriptions.create({ channel: "ChatChannel", course_id: courseId }, {
      received(data) {
        const messageElement = document.createElement('div');
        messageElement.innerHTML = `<strong>${data.body}</strong>`;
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
