const fs = require('fs');

const content = fs.readFileSync('film_theatre.json', 'utf8');

// Split into lines and filter out orphaned JSON fragment lines
const lines = content.split('\n');
const cleanLines = [];
let prevWasBlank = false;

for (const line of lines) {
  const stripped = line.trim();
  
  // Skip orphaned JSON fragment lines that start with "options_en" or "options_am"
  // These are leftover from incomplete Betoch question deletions
  if (stripped.startsWith('"options_en":') || stripped.startsWith('"options_am":')) {
    console.log('Removing orphan line:', stripped.substring(0, 60) + '...');
    continue;
  }
  
  // Collapse multiple blank lines into one
  if (stripped === '') {
    if (prevWasBlank) continue;
    prevWasBlank = true;
  } else {
    prevWasBlank = false;
  }
  
  cleanLines.push(line);
}

const cleanContent = cleanLines.join('\n');

// Validate JSON
try {
  const data = JSON.parse(cleanContent);
  console.log(`\n✓ Valid JSON! Total questions: ${data.questions.length}`);
  
  // Write prettified JSON back
  fs.writeFileSync('film_theatre.json', JSON.stringify(data, null, 2), 'utf8');
  console.log('✓ File written successfully!');
} catch (e) {
  console.error('✗ JSON parse error:', e.message);
  // Show context around error
  const errLine = parseInt(e.message.match(/line (\d+)/)?.[1]) || 0;
  if (errLine > 0) {
    const errLines = cleanContent.split('\n').slice(Math.max(0, errLine-3), errLine+2);
    console.log('Context around error:');
    errLines.forEach((l, i) => console.log(`  ${errLine-2+i}: ${l}`));
  }
}
