const fs = require('fs');

function checkFile(filename) {
  const content = fs.readFileSync(`./assets/questions/${filename}`, 'utf8');
  try {
    JSON.parse(content);
    console.log(`${filename} is VALID`);
  } catch (e) {
    console.log(`\n--- ERROR IN ${filename} ---`);
    console.log(e.message);
    const match = e.message.match(/position (\d+)/);
    if (match) {
      const pos = parseInt(match[1], 10);
      const start = Math.max(0, pos - 150);
      const end = Math.min(content.length, pos + 150);
      console.log("Context:");
      console.log(content.substring(start, end));
      console.log("^".padStart(pos - start + 8));
    }
  }
}

checkFile('culture.json');
checkFile('food_coffee.json');
