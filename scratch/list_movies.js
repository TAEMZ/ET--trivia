const fs = require('fs');
const filePath = './assets/questions/film_theatre.json';
const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));

console.log(`Total questions: ${data.questions.length}`);
data.questions.forEach((q, index) => {
  console.log(`\n[${index + 1}] ID: ${q.id} (Level ${q.level})`);
  console.log(`Q (EN): ${q.question_en}`);
  console.log(`Options: ${q.options_en.join(' | ')} (Correct: ${q.options_en[q.correct_index]})`);
  console.log(`Explanation: ${q.explanation_en}`);
});
