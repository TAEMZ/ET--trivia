const fs = require('fs');
const path = require('path');

const questionsDir = './assets/questions';
const files = fs.readdirSync(questionsDir).filter(f => f.endsWith('.json'));

files.forEach(file => {
  const filePath = path.join(questionsDir, file);
  try {
    const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
    if (!data.questions) return;
    
    data.questions.forEach((q, index) => {
      const keys = Object.keys(q);
      const pushKeys = keys.filter(k => k.includes('push') || k.includes('pull'));
      if (pushKeys.length > 0 || !q.question_en || !q.question_am) {
        console.log(`\n[TYPO] ${file} Index ${index} (ID: ${q.id}):`);
        console.log(`  Keys:`, keys);
        if (q.question_en) console.log(`  Q_EN: ${q.question_en}`);
        if (q.question_am) console.log(`  Q_AM: ${q.question_am}`);
        if (q.push_am) console.log(`  PUSH_AM: ${q.push_am}`);
      }
    });
  } catch (e) {
    console.error(`Error reading ${file}: ${e.message}`);
  }
});
