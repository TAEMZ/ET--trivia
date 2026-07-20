const fs = require('fs');
const path = require('path');

const culturePath = './assets/questions/culture.json';
const culture = JSON.parse(fs.readFileSync(culturePath, 'utf8'));

culture.questions.forEach((q) => {
  // Rename push_am to question_am if it exists
  if (q.push_am !== undefined) {
    q.question_am = q.push_am;
    delete q.push_am;
  }
  
  // Specific fix for culture_123 (mismatched question content)
  if (q.id === 'culture_123') {
    q.question_en = "What is the traditional leather cloak worn by monks or hermits called?";
    q.question_am = "መነኮሳት ወይም ባህታውያን የሚለብሱት ባህላዊ የቆዳ ልብስ ምን ይባላል?";
    q.explanation_en = "Daba is a traditional leather garment or skin cloak worn by Ethiopian Orthodox hermits or monks.";
    q.explanation_am = "ዳባ የኢትዮጵያ ኦርቶዶክስ ባህታውያን ወይም መነኮሳት የሚለብሱት ባህላዊ የቆዳ ልብስ ነው።";
  }
});

fs.writeFileSync(culturePath, JSON.stringify(culture, null, 2), 'utf8');
console.log("culture.json typos and mismatched questions successfully fixed!");
