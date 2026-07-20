const fs = require('fs');
const path = require('path');

const questionsDir = './assets/questions';

// --- 1. PRE-FIX RAW STRINGS FOR MALFORMED FILES ---

// Fix culture.json missing commas
console.log("Fixing raw culture.json...");
let cultureRaw = fs.readFileSync(path.join(questionsDir, 'culture.json'), 'utf8');
cultureRaw = cultureRaw.replace(/}\s*{"id":/g, '},\n    {"id":');
fs.writeFileSync(path.join(questionsDir, 'culture.json'), cultureRaw, 'utf8');
console.log("culture.json raw fix completed.");

// Fix food_coffee.json
console.log("Fixing raw food_coffee.json...");
let foodRaw = fs.readFileSync(path.join(questionsDir, 'food_coffee.json'), 'utf8');

// 1. Fix the food_coffee_073 broken segment
const fixedSegment = `{"id":"food_coffee_073","level":3,"question_en":"What is 'Tej'?","question_am":"'ጠጅ' ምንድን ነው?","options_en":["Honey wine","Barley beer","Coffee drink","Fruit juice"],"options_am":["ጠጅ (የማር መጠጥ)","ጠላ","የቡና መጠጥ","የፍራፍሬ ጭማቂ"],"correct_index":0,"explanation_en":"Tej is an ancient Ethiopian honey wine flavored with gesho leaves.","explanation_am":"ጠጅ በጌሾ ቅጠል የሚዘጋጅ ባህላዊ የማር ወይን ነው።","source_citation":"Britannica","source_url":"https://www.britannica.com/"},\n  {"id":"food_coffee_101"`;
foodRaw = foodRaw.replace(/\{\s*"id"\s*:\s*"food_coffee_073"[\s\S]*?\{\s*"id"\s*:\s*"food_coffee_101"/, fixedSegment);

// 2. Fix the "}ww.who.int/\"}," typo in food_coffee.json
foodRaw = foodRaw.replace(/}ww\.who\.int\/"},/g, '},');

// 3. Fix general missing commas in food_coffee.json
foodRaw = foodRaw.replace(/}\s*{"id":/g, '},\n  {"id":');

fs.writeFileSync(path.join(questionsDir, 'food_coffee.json'), foodRaw, 'utf8');
console.log("food_coffee.json raw fix completed.");


// --- 2. FILTER QUESTIONS AFTER ETHIOPIAN 2000s ---

const files = [
  'architecture_landmarks.json',
  'culture.json',
  'film_theatre.json',
  'food_coffee.json',
  'general.json',
  'geography.json',
  'history.json',
  'language_script.json',
  'music.json',
  'sports.json',
  'traditions_customs.json'
];

function shouldRemove(q) {
  const text = (
    (q.question_en || '') + " " + 
    (q.explanation_en || '') + " " + 
    (q.question_am || '') + " " + 
    (q.explanation_am || '') + " " + 
    (q.options_en || []).join(" ") + " " + 
    (q.options_am || []).join(" ")
  ).toLowerCase();
  
  // Check for Gregorian years 2008 to 2029 (since Ethiopian year 2000 started in Sept 2007,
  // 2008 GC and onwards is after Ethiopian 2000s/Millennium).
  const gregYears = text.match(/\b(200[89]|201\d|202\d)\b/);
  if (gregYears) {
    return true;
  }
  
  // Check for Ethiopian years >= 2000 E.C.
  const ecMatch = text.match(/\b(20\d{2})\s*(e\.c\.|ec|ዓ\.ም|ዓ\.ም\.)/i);
  if (ecMatch) {
    const yr = parseInt(ecMatch[1], 10);
    if (yr >= 2000) return true;
  }
  
  // Check for "millennium" or "ሚሊኒየም"
  if (text.includes("millennium") || text.includes("ሚሊኒየም")) {
    return true;
  }
  
  // Modern events / keywords
  const modernKeywords = [
    "grand ethiopian renaissance dam", "gerd", "ህዳሴ ግድብ", "ህዳሴው ግድብ",
    "gibe iii", "gibe 3", "ጊቤ 3", "ጊቤ iii",
    "robel the whale", "ሮቤል ኪሮስ",
    "2012 london", "2016 rio", "2020 tokyo", "2024 paris",
    "afcon 2013", "2013 afcon", "afcon 2015", "2015 afcon",
    "tedros adhanom", "ቴዎድሮስ አድሓኖም",
    "prime minister abiy", "ዐቢይ አሕመድ", "አብይ አህመድ"
  ];
  for (const kw of modernKeywords) {
    if (text.includes(kw)) return true;
  }
  
  return false;
}

files.forEach(file => {
  const filePath = path.join(questionsDir, file);
  try {
    const fileContent = fs.readFileSync(filePath, 'utf8');
    let data = JSON.parse(fileContent);
    
    // Normalise array format if needed
    let isWrapped = true;
    if (Array.isArray(data)) {
      isWrapped = false;
      data = {
        category: "food_coffee",
        category_am: "ምግብና ቡና",
        questions: data
      };
    }
    
    if (!data.questions || !Array.isArray(data.questions)) {
      console.log(`[SKIP] ${file}: No questions array found.`);
      return;
    }
    
    const originalCount = data.questions.length;
    const filteredQuestions = [];
    const seenIds = new Set();
    
    data.questions.forEach((q, idx) => {
      // 1. Repair missing fields
      if (q.source_citation === undefined) q.source_citation = "";
      if (q.source_url === undefined) q.source_url = "";
      
      // 2. Skip duplicates
      if (seenIds.has(q.id)) {
        return; // skip duplicate ID
      }
      seenIds.add(q.id);
      
      // 3. Filter post-2000s EC
      if (shouldRemove(q)) {
        return;
      }
      
      filteredQuestions.push(q);
    });
    
    data.questions = filteredQuestions;
    
    // Save prettified JSON
    fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf8');
    console.log(`[SUCCESS] ${file}: Finished. Count: ${originalCount} -> ${data.questions.length} (Removed: ${originalCount - data.questions.length})`);
  } catch (e) {
    console.error(`[ERROR] Failed to process ${file}:`, e.message);
  }
});

console.log("\nAll JSON files fixed, filtered, and validated!");
