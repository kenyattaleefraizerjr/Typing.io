<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Colorful Typing Practice</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      text-align: center;
      background: linear-gradient(135deg, #6a11cb, #2575fc);
      color: white;
      padding: 20px;
    }

    h1 {
      margin-bottom: 10px;
    }

    #container {
      background: rgba(255,255,255,0.1);
      padding: 20px;
      border-radius: 15px;
      backdrop-filter: blur(10px);
      max-width: 700px;
      margin: auto;
    }

    #text {
      font-size: 22px;
      margin-bottom: 20px;
      min-height: 50px;
    }

    #input {
      width: 90%;
      padding: 12px;
      font-size: 18px;
      border-radius: 10px;
      border: none;
      outline: none;
    }

    #result {
      margin-top: 20px;
      font-size: 18px;
      min-height: 40px;
    }

    .correct {
      color: #00ff9f;
    }

    .wrong {
      color: #ff4d4d;
    }

    button {
      margin-top: 15px;
      padding: 10px 20px;
      border: none;
      border-radius: 10px;
      background: #ffcc00;
      color: black;
      font-weight: bold;
      cursor: pointer;
    }

    button:hover {
      background: #ffd633;
    }
  </style>
</head>
<body>

  <h1>🌈 Colorful Typing Practice</h1>

  <div id="container">
    <p id="text"></p>
    <input type="text" id="input" placeholder="Start typing..." />
    <div id="result"></div>
    <button onclick="nextSentence()">Next Sentence</button>
  </div>

  <script>
    const sentences = [
      "An apple a day keeps the doctor away.",
      "Busy bees buzz brightly in the garden.",
      "Curious cats climb tall trees carefully.",
      "Dogs dig deep holes in the dirt.",
      "Elephants enjoy eating enormous leaves.",
      "Frogs find food near fresh water.",
      "Giraffes gracefully gather green leaves.",
      "Happy horses hop across the hills.",
      "Igloos in icy lands look interesting.",
      "Jaguars jump joyfully in the jungle.",
      "Kangaroos kick quickly and kindly.",
      "Lazy lions lounge in the sun.",
      "Mischievous monkeys swing through trees.",
      "Nightingales sing sweetly at night.",
      "Owls observe quietly in the dark.",
      "Playful penguins slide on polar ice.",
      "Quiet queens question quick answers.",
      "Rabbits run rapidly across fields.",
      "Snakes slither silently in the sand.",
      "Tigers travel through thick forests.",
      "Umbrellas are useful in the rain.",
      "Vultures view valleys from vast heights.",
      "Whales wander widely in the ocean.",
      "Xylophones make extraordinary sounds.",
      "Young yaks wander in yellow fields.",
      "Zebras zigzag across the zoo."
    ];

    let index = 0;
    let startTime;

    const textEl = document.getElementById("text");
    const inputEl = document.getElementById("input");
    const resultEl = document.getElementById("result");

    function loadSentence() {
      textEl.textContent = sentences[index];
      inputEl.value = "";
      resultEl.innerHTML = "";
      startTime = new Date().getTime();
    }

    function nextSentence() {
      index++;
      if (index >= sentences.length) index = 0;
      loadSentence();
    }

    inputEl.addEventListener("input", () => {
      const typed = inputEl.value;
      const currentText = sentences[index];

      if (typed === currentText) {
        const endTime = new Date().getTime();
        const timeTaken = (endTime - startTime) / 1000;
        const words = currentText.split(" ").length;
        const wpm = Math.round((words / timeTaken) * 60);

        resultEl.innerHTML = `
          <span class="correct">✅ Completed!</span><br>
          ⏱ Time: ${timeTaken.toFixed(2)}s<br>
          ⚡ Speed: ${wpm} WPM
        `;
      } else {
        let display = "";
        for (let i = 0; i < typed.length; i++) {
          if (typed[i] === currentText[i]) {
            display += `<span class="correct">${typed[i]}</span>`;
          } else {
            display += `<span class="wrong">${typed[i]}</span>`;
          }
        }
        resultEl.innerHTML = display;
      }
    });

    loadSentence();
  </script>

</body>
</html>
