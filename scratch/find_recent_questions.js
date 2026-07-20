const fs = require('fs');
const path = require('path');

const questionsDir = './assets/questions';
const files = fs.readdirSync(questionsDir).filter(f => f.endsWith('.json'));

files.forEach(file => {
  const filePath = path.join(questionsDir, file);
  try {
    const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
    if (!data.questions) return;
    
    const recent = [];
    data.questions.forEach((q, index) => {
      const text = (q.question_en + " " + q.explanation_en + " " + q.question_am + " " + q.explanation_am).toLowerCase();
      
      // Match years 2000-2029 (Gregorian or Ethiopian)
      // Look for 2000s, 2010s, 2020s, or individual years 2000 to 2029
      const yearMatch = text.match(/\b(20\d{2})\b/);
      // Also look for "millennium", "2000", "2008", "2012", etc.
      // And check for years in Amharic or English
      
      let reason = "";
      if (yearMatch) {
        const year = parseInt(yearMatch[1], 10);
        if (year >= 2000 && year <= 2030) {
          reason = `Year ${year}`;
        }
      }
      
      // Look for specific recent keywords
      if (text.includes("millennium") || text.includes("ሚሊኒየም") || text.includes("ህዳሴ") || text.includes("gibe iii") || text.includes("gerd")) {
        reason = reason ? reason + ", Keyword" : "Keyword";
      }

      if (reason) {
        recent.push({ index, id: q.id, qEn: q.question_en, reason });
      }
    });

    if (recent.length > 0) {
      console.log(`\n--- ${file} (Found ${recent.length} recent/millennium questions) ---`);
      recent.forEach(r => {
        console.log(`[${r.index}] (${r.reason}) ID: ${r.id}`);
        console.log(`    Q: ${r.qEn.substring(0, 100)}...`);
      });
    }
  } catch (e) {
    console.error(`Error processing ${file}: ${e.message}`);
  }
});
