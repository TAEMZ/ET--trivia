const fs = require('fs');
const filePath = './assets/questions/film_theatre.json';
const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));

const movieKeywords = ['film', 'movie', 'series', 'star', 'director', 'actress', 'actor', 'play', 'theatre', 'theater'];

const filteredQuestions = data.questions.filter(q => {
  const text = (q.question_en + " " + q.explanation_en).toLowerCase();
  return movieKeywords.some(keyword => text.includes(keyword));
});

console.log(`Found ${filteredQuestions.length} questions about film/theatre.`);
filteredQuestions.forEach((q, index) => {
  console.log(`\n--- [${index + 1}] ID: ${q.id} (Level ${q.level}) ---`);
  console.log(`Q: ${q.question_en}`);
  console.log(`Answers: ${q.options_en.join(' | ')} (Correct: ${q.options_en[q.correct_index]})`);
  console.log(`Expl: ${q.explanation_en}`);
});
