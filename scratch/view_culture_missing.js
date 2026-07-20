const fs = require('fs');
const path = require('path');

const culture = JSON.parse(fs.readFileSync('./assets/questions/culture.json', 'utf8'));

const indices = [71, 103, 122, 142, 246];

indices.forEach(idx => {
  console.log(`\n--- INDEX ${idx} ---`);
  console.log(JSON.stringify(culture.questions[idx], null, 2));
});
