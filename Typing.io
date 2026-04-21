<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Typing Trainer</title>

<style>
body {
  font-family: Arial, sans-serif;
  text-align: center;
  background: linear-gradient(135deg, #ff7e5f, #feb47b);
  color: white;
  padding: 40px;
}

#container {
  background: rgba(0,0,0,0.2);
  padding: 30px;
  border-radius: 20px;
  max-width: 700px;
  margin: auto;
}

#text {
  font-size: 28px;
  margin-bottom: 20px;
  letter-spacing: 2px;
}

.correct {
  color: #00ffcc;
}

.current {
  border-bottom: 3px solid yellow;
}

.wrong {
  color: red;
}

#message {
  margin-top: 20px;
  font-size: 18px;
}
</style>
</head>

<body>

<h1>🎯 Typing Trainer</h1>

<div id="container">
  <div id="text"></div>
  <div id="message">Start typing...</div>
</div>

<script>
const lessons = [
  "asdf jkl;",
  "hello world",
  "quick brown fox",
  "practice makes perfect"
];

let lessonIndex = 0;
let charIndex = 0;

const textEl = document.getElementById("text");
const messageEl = document.getElementById("message");

function loadLesson() {
  const lesson = lessons[lessonIndex];
  textEl.innerHTML = "";

  lesson.split("").forEach((char, i) => {
    const span = document.createElement("span");
    span.textContent = char;

    if (i === 0) span.classList.add("current");

    textEl.appendChild(span);
  });

  charIndex = 0;
}

document.addEventListener("keydown", (e) => {
  const spans = textEl.querySelectorAll("span");
  const currentChar = lessons[lessonIndex][charIndex];

  if (!currentChar) return;

  if (e.key === currentChar) {
    spans[charIndex].classList.remove("current");
    spans[charIndex].classList.add("correct");

    charIndex++;

    if (charIndex < spans.length) {
      spans[charIndex].classList.add("current");
    } else {
      messageEl.textContent = "✅ Lesson complete!";
      lessonIndex = (lessonIndex + 1) % lessons.length;
      setTimeout(loadLesson, 1000);
    }
  } else {
    spans[charIndex].classList.add("wrong");
    messageEl.textContent = "❌ Wrong key!";
  }
});

loadLesson();
</script>

</body>
</html>
