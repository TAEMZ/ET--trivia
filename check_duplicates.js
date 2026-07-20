const fs = require('fs');
const path = require('path');

const dir = './assets/questions';
const files = fs.readdirSync(dir).filter(f => f.endsWith('.json'));

files.forEach(file => {
  const content = JSON.parse(fs.readFileSync(path.join(dir, file), 'utf8'));
  const seen = new Set();
  const duplicates = [];

  content.forEach((q, i) => {
    const text = q.questionEn.toLowerCase().trim();
    if (seen.has(text)) {
      duplicates.push({ index: i, text: q.questionEn });
    }
    seen.add(text);
  });

  if (duplicates.length > 0) {
    console.log(`Duplicates in ${file}:`);
    duplicates.forEach(d => console.log(`  - [${d.index}] ${d.text}`));
  } else {
    console.log(`No duplicates in ${file}`);
  }
});
