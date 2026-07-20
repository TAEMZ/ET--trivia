const fs = require('fs');
const filePath = './assets/questions/film_theatre.json';
const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));

const targets = ['Gudamitsu', 'Hermela', 'Sara', 'Wonz Maibel', 'atmetu', 'enat wutate', 'Ye-Alem', 'Yaltabiche', 'Asmarina'];

data.questions.forEach((q, idx) => {
  const text = JSON.stringify(q).toLowerCase();
  const matched = targets.find(t => text.includes(t.toLowerCase()));
  if (matched) {
    console.log(`\nMatched: ${matched}`);
    console.log(`Index: ${idx} | ID: ${q.id} | Level: ${q.level}`);
    console.log(`Q (EN): ${q.question_en}`);
    console.log(`Q (AM): ${q.question_am}`);
    console.log(`Options: ${q.options_en.join(' | ')}`);
    console.log(`Correct: ${q.options_en[q.correct_index]}`);
    console.log(`Expl: ${q.explanation_en}`);
  }
});
