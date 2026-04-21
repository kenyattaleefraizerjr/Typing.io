<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Typing Practice</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      text-align: center;
      background: #f4f4f4;
      padding: 20px;
    }
    #text {
      font-size: 20px;
      margin-bottom: 20px;
    }
    #input {
      width: 80%;
      padding: 10px;
      font-size: 18px;
    }
    #result {
      margin-top: 20px;
      font-size: 18px;
    }
    .correct { color: green; }
    .wrong { color: red; }
  </style>
</head>
<body>

  <h1>Typing Practice</h1>
  <p id="text"></p>
  <input type="text" id="input" placeholder="Start typing here..." />
  <div id="result"></div>

  <script>
    const sentences = [
      "The quick brown fox jumps over the lazy dog.",
      "Typing fast requires practice and patience.",
      "JavaScript makes websites interactive and fun.",
      "Focus on accuracy before speed."
    ];

    let startTime, currentText;

    const textEl = document.getElementById("text");
    const inputEl = document.getElementById("input");
    const resultEl = document.getElementById("result");

    function startTest() {
      currentText = sentences[Math.floor(Math.random() * sentences.length)];
      textEl.textContent = currentText;
      inputEl.value = "";
      resultEl.textContent = "";
      startTime = new Date().getTime();
    }

    inputEl.addEventListener("input", () => {
      const typed = inputEl.value;

      if (typed === currentText) {
        const endTime = new Date().getTime();
        const timeTaken = (endTime - startTime) / 1000;
        const words = currentText.split(" ").length;
        const wpm = Math.round((words / timeTaken) * 60);

        resultEl.innerHTML = `
          <span class="correct">Completed!</span><br>
          Time: ${timeTaken.toFixed(2)} seconds<br>
          Speed: ${wpm} WPM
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

    startTest();
  </script>

</body>
</html>
