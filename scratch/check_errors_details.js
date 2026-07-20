const fs = require('fs');

function checkFile(filename, position) {
  const content = fs.readFileSync(`./assets/questions/${filename}`, 'utf8');
  const pos = parseInt(position, 10);
  const start = Math.max(0, pos - 150);
  const end = Math.min(content.length, pos + 150);
  console.log(`\n--- CONTEXT FOR ${filename} (pos: ${pos}) ---`);
  console.log(content.substring(start, end));
  console.log("^".padStart(pos - start + 8));
}

checkFile('food_coffee.json', 64242);
