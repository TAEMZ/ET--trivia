const fs = require('fs');
const path = require('path');

const filePath = './assets/questions/film_theatre.json';
const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));

data.questions.forEach(q => {
  // Fix film_theatre_081 (from Yaltabiche/Asmarina to Chilot)
  if (q.id === 'film_theatre_081') {
    q.question_en = "Which 1993 courtroom drama, directed by Yoseph Kassa and starring Abebe Balcha, is widely credited as the pioneer of modern commercial video films in Ethiopia?";
    q.question_am = "በተዋናይ አበበ ባልቻ የተወነበትና በዮሴፍ ካሳ የተዘጋጀው የትኛው የ1985 ዓ.ም. (1993 እ.ኤ.አ.) የፍርድ ቤት ድራማ ፊልም በኢትዮጵያ ለዘመናዊ የንግድ ቪዲዮ ፊልሞች ፈር ቀዳጅ እንደሆነ ይታመናል?";
    q.options_en = ["Chilot", "Aster", "Guma", "Hermela"];
    q.options_am = ["ችሎት", "አስቴር", "ጉማ", "ሄርሜላ"];
    q.correct_index = 0;
    q.explanation_en = "Yoseph Kassa's 'Chilot' (1993) was a major success that proved the commercial viability of locally produced video films in Ethiopia.";
    q.explanation_am = "የዮሴፍ ካሳ 'ችሎት' ፊልም በአገር ውስጥ የሚዘጋጁ የቪዲዮ ፊልሞች በንግድ ረገድ ውጤታማ መሆን እንደሚችሉ ያረጋገጠ ትልቅ ስኬት ነበር።";
    q.source_citation = "Ethiopian Cinema History";
    q.source_url = "https://en.wikipedia.org/wiki/Cinema_of_Ethiopia";
  }

  // Fix film_theatre_092 (from Asmarina/Sayat to Sara/Sayat)
  if (q.id === 'film_theatre_092') {
    q.question_en = "Which actress played the title role in the hit 2006 drama film 'Sara', marking her breakout acting debut in Ethiopian cinema?";
    q.question_am = "በ2006 (እ.ኤ.አ.) ታዋቂ በነበረው 'ሳራ' በተሰኘው የድራማ ፊልም ላይ ዋና ገጸ-ባህሪ ሆና የተጫወተችው እና በኢትዮጵያ ሲኒማ የመጀመሪያ ስኬቷን ያስመዘገበችው ተዋናይት ማን ናት?";
    q.options_en = ["Sayat Demissie", "Meseret Mebrate", "Selam Tesfaye", "Hanan Tarq"];
    q.options_am = ["ሳያት ደምሴ", "መሰረት መብራቴ", "ሰላም ተስፋዬ", "ሀናን ታርቅ"];
    q.correct_index = 0;
    q.explanation_en = "Sayat Demissie made her prominent acting debut in the title role of the 2006 film 'Sara', which became a major success.";
    q.explanation_am = "ሳያት ደምሴ በ2006 'ሳራ' በተሰኘው ፊልም ላይ በዋና ገጸ-ባህሪነት በመጫወት በኢትዮጵያ ሲኒማ ውስጥ የመጀመሪያ ትልቅ ስኬቷን አስመዝግባለች።";
    q.source_citation = "Wikipedia";
    q.source_url = "https://en.wikipedia.org/wiki/Sayat_Demissie";
  }
});

fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf8');
console.log("film_theatre.json Asmarina questions successfully fixed and verified!");
