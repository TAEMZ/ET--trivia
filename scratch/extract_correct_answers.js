const fs = require('fs');
const filePath = './assets/questions/film_theatre.json';
const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));

const answers = new Set();
data.questions.forEach(q => {
  const ans = q.options_en[q.correct_index];
  answers.add(ans);
});

console.log(Array.from(answers).sort());
