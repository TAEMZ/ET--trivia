const fs = require('fs');
const path = require('path');

const dir = 'assets/questions';
const files = fs.readdirSync(dir);

files.forEach(file => {
    if (path.extname(file) === '.json') {
        const filePath = path.join(dir, file);
        const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
        const questions = data.questions;
        const seen = new Set();
        const duplicates = [];

        questions.forEach((q, index) => {
            const key = q.question_en;
            if (seen.has(key)) {
                duplicates.push({ index, id: q.id, question: key });
            } else {
                seen.add(key);
            }
        });

        if (duplicates.length > 0) {
            console.log(`\nFile: ${file}`);
            console.log(`Found ${duplicates.length} duplicates:`);
            duplicates.forEach(d => {
                console.log(`  - Index ${d.index}, ID: ${d.id}, Question: ${d.question}`);
            });
        } else {
            console.log(`\nFile: ${file} - No duplicates found.`);
        }
    }
});
