const fs = require('fs');
const path = require('path');

const questionsDir = './assets/questions';
const requiredFields = [
  'id', 'level', 'question_en', 'question_am', 
  'options_en', 'options_am', 'correct_index', 
  'explanation_en', 'explanation_am', 'source_citation', 'source_url'
];

const files = fs.readdirSync(questionsDir).filter(f => f.endsWith('.json'));

files.forEach(file => {
  const filePath = path.join(questionsDir, file);
  try {
    const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
    if (!data.questions || !Array.isArray(data.questions)) {
      console.error(`[ERROR] ${file}: Missing 'questions' array`);
      return;
    }
    
    console.log(`[OK] ${file}: Found ${data.questions.length} questions`);
    
    const ids = new Set();
    data.questions.forEach((q, index) => {
      // Check for required fields
      requiredFields.forEach(field => {
        if (q[field] === undefined) {
          console.error(`[ERROR] ${file} (Index ${index}): Missing field '${field}'`);
        }
      });
      
      // Check for duplicate IDs
      if (ids.has(q.id)) {
        console.warn(`[WARN] ${file} (Index ${index}): Duplicate ID '${q.id}'`);
      }
      ids.add(q.id);
    });
    
  } catch (e) {
    console.error(`[CRITICAL] ${file}: ${e.message}`);
  }
});
