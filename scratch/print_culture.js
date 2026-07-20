const fs = require('fs');
const lines = fs.readFileSync('./assets/questions/culture.json', 'utf8').split('\n');
for (let i = 195; i < 215; i++) {
  console.log(`${i + 1}: ${lines[i]}`);
}
