const fs = require('fs');
const filePath = './assets/questions/film_theatre.json';
const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));

console.log("Analyzing film and theatre database questions...");
data.questions.forEach((q, idx) => {
  // Let's find questions with specific film titles or actor associations
  const text = (q.question_en + " " + q.explanation_en).toLowerCase();
  
  // Print any questions that reference film names
  if (text.includes("film") || text.includes("movie")) {
    console.log(`[${idx+1}] ID: ${q.id} | Q: ${q.question_en} | Ans: ${q.options_en[q.correct_index]}`);
  }
});
