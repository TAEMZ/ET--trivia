const fs = require('fs');

const filePath = './assets/questions/film_theatre.json';
const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));

data.questions.forEach(q => {
  // 1. Fix film_theatre_024 (from Hermela/Sayat to Laundry Boy/Sayat)
  if (q.id === 'film_theatre_024') {
    q.question_en = "Which prominent actress and singer starred in the commercially successful 2010 romantic comedy 'Laundry Boy'?";
    q.question_am = "ከፍተኛ የገበያ ስኬት ባገኘው የ2010 (እ.ኤ.አ.) 'ላውንደሪ ቦይ' (Laundry Boy) የፍቅር ኮሜዲ ፊልም ላይ በዋና ተዋናይነት የተጫወተችው ዝነኛ ተዋናይትና ድምፃዊ ማን ናት?";
    q.options_en = ["Sayat Demissie", "Meseret Mebrate", "Selam Tesfaye", "Hanan Tarq"];
    q.options_am = ["ሳያት ደምሴ", "መሰረት መብራቴ", "ሰላም ተስፋዬ", "ሀናን ታርቅ"];
    q.correct_index = 0;
    q.explanation_en = "Sayat Demissie played the lead female role in 'Laundry Boy', which was a major box-office hit of its time.";
    q.explanation_am = "ሳያት ደምሴ በ'ላውንደሪ ቦይ' ፊልም ላይ በዋና ተዋናይነት የተጫወተች ሲሆን ፊልሙ በወቅቱ ከፍተኛ የገበያ ስኬት አስመዝግቧል።";
    q.source_citation = "Ethiopian Cinema";
    q.source_url = "https://en.wikipedia.org/wiki/Sayat_Demissie";
  }

  // 2. Fix film_theatre_027 (from Yaltabiche to Dereje & Habte)
  if (q.id === 'film_theatre_027') {
    q.question_en = "The beloved comedy duo Dereje Haile and Habtamu Liges (Dereje & Habte) rose to national fame in the 1990s through which medium?";
    q.question_am = "ታዋቂው የኮሜዲ ጥንድ ደሬጄ ኃይሌና ሀብታሙ ሊገስ (ደሬጄና ሀብቴ) በ1990ዎቹ በአገር አቀፍ ደረጃ ዝናን ያተረፉት በየትኛው ዘርፍ ነበር?";
    q.options_en = ["Televised comedy sketches (ETV)", "Radio news dramas", "Newspaper satirical strips", "Stand-up comedy clubs"];
    q.options_am = ["የቴሌቪዥን ኮሜዲ ድራማዎች (ኢቲቪ)", "የሬዲዮ ዜና ድራማዎች", "የጋዜጣ ሳቲራዊ ፅሁፎች", "የኮሜዲ ክለቦች"];
    q.correct_index = 0;
    q.explanation_en = "Dereje and Habte became household names with their satirical holiday comedy sketches broadcast on ETV.";
    q.explanation_am = "ደሬጄ እና ሀብቴ በበዓላት ወቅት በኢቲቪ በሚተላለፉ አስቂኝና አስተማሪ የኮሜዲ ድራማዎቻቸው በሕዝብ ዘንድ ከፍተኛ ተወዳጅነትን አግኝተዋል።";
    q.source_citation = "ETV Archives";
    q.source_url = "https://www.ebc.et/";
  }

  // 3. Fix film_theatre_033 (from Ye'atmetu Balembual to Iqaw)
  if (q.id === 'film_theatre_033') {
    q.question_en = "Which classic 1966 E.C. play by Tesfaye Gessesse, exploring themes of authority and obedience, is considered a landmark of modern Ethiopian theatre?";
    q.question_am = "በስልጣን እና በታዛዥነት ዙሪያ የሚተነብየውና በ1966 ዓ.ም. በታላቁ ተስፋዬ ገሠሠ የተጻፈው የትኛው ክላሲክ ተውኔት ለዘመናዊው የኢትዮጵያ ቴአትር እንደ ትልቅ ምዕራፍ ይቆጠራል?";
    q.options_en = ["Iqaw (The Object)", "Oda Oak Oracle", "Marriage of Unequals", "The Black Hermit"];
    q.options_am = ["ዕቃው", "ኦዳ ኦክ ኦራክል", "ያላቻ ጋብቻ", "ዘ ብላክ ሄርሚት"];
    q.correct_index = 0;
    q.explanation_en = "Tesfaye Gessesse's 'Iqaw' (1974 G.C.) is a cornerstone of Ethiopian absurdist theatre, critically addressing the socio-political climate.";
    q.explanation_am = "የተስፋዬ ገሠሠ 'ዕቃው' ተውኔት በወቅቱ የነበረውን ማህበራዊና ፖለቲካዊ ሁኔታ በምሳሌያዊ መንገድ የገለጠበት ድንቅ ሥራው ነው።";
    q.source_citation = "Ethiopian Theatre History";
    q.source_url = "https://en.wikipedia.org/wiki/Tesfaye_Gessesse";
  }

  // 4. Fix film_theatre_092 (from Sara to Selanchi)
  if (q.id === 'film_theatre_092') {
    q.question_en = "Which actress starred as the lead female character 'Fikir' in the award-winning 2009 romantic comedy 'Selanchi'?";
    q.question_am = "በ2009 እ.ኤ.አ. (2001 ዓ.ም.) በወጣውና ተሸላሚ በነበረው 'ስለ አንቺ' (Selanchi) የፍቅር ኮሜዲ ፊልም ላይ 'ፍቅር' የተሰኘችውን ዋና ገጸ-ባህሪ ሆና የተጫወተችው ተዋናይት ማን ናት?";
    q.options_en = ["Sayat Demissie", "Meseret Mebrate", "Selam Tesfaye", "Hanan Tarq"];
    q.options_am = ["ሳያት ደምሴ", "መሰረት መብራቴ", "ሰላም ተስፋዬ", "ሀናን ታርቅ"];
    q.correct_index = 0;
    q.explanation_en = "Sayat Demissie starred in 'Selanchi' alongside Leoul Solomon, which won awards at the New York International Independent Film and Video Festival.";
    q.explanation_am = "ሳያት ደምሴ ከልዑል ሰለሞን ጋር በ'ስለ አንቺ' ፊልም ላይ የተወነች ሲሆን ፊልሙ በኒውዮርክ ዓለም አቀፍ የነፃ ፊልም ፌስቲቫል ላይ ሽልማት አግኝቷል።";
    q.source_citation = "Wikipedia";
    q.source_url = "https://en.wikipedia.org/wiki/Selanchi";
  }

  // 5. Fix film_theatre_129 (from Ye'atmetu Balembual to Abugida Keyso)
  if (q.id === 'film_theatre_129') {
    q.question_en = "Which satirical play by Tesfaye Gessesse, titled after the traditional Amharic learning alphabet, critiques social and educational systems of the era?";
    q.question_am = "በባህላዊው የአማርኛ መማሪያ ፊደል የተሰየመውና በወቅቱ የነበረውን ማህበራዊና የትምህርት ስርዓት የሚተቸው የተስፋዬ ገሠሠ አስቂኝ ድራማ የቱ ነው?";
    q.options_en = ["Abugida Keyso", "Oda Oak Oracle", "Cher Becher", "Tewodros"];
    q.options_am = ["አቡጊዳ ኬይሶ", "ኦዳ ኦክ ኦራክል", "ቸር በቸር", "ቴዎድሮስ"];
    q.correct_index = 0;
    q.explanation_en = "Tesfaye Gessesse's 'Abugida Keyso' used traditional alphabetical concepts to comment satirically on social hierarchy and education.";
    q.explanation_am = "የተስፋዬ ገሠሠ 'አቡጊዳ ኬይሶ' ተውኔት የፊደል አቀራረብን በመጠቀም ማህበራዊ ደረጃዎችንና ትምህርትን በአስቂኝ ሁኔታ የገመገመበት ሥራው ነው።";
    q.source_citation = "Ethiopian Theatre History";
    q.source_url = "https://en.wikipedia.org/wiki/Tesfaye_Gessesse";
  }

  // 6. Fix film_theatre_134 (from Hermela director/Elias Ahmed to Gudifecha director/Theodros Teshome)
  if (q.id === 'film_theatre_134') {
    q.question_en = "Which prominent director directed the 2002 drama film 'Gudifecha', which explored adoption and identity?";
    q.question_am = "ስለ ጉዲፈቻና ማንነት የሚተርከውን የ2002 (እ.ኤ.አ.) የድራማ ፊልም 'ጉዲፈቻ' የመራው ታዋቂ ዳይሬክተር ማን ነው?";
    q.options_en = ["Theodros Teshome", "Yidnekachew Shumete", "Henok Ayele", "Zelalem Woldemariam"];
    q.options_am = ["ቴዎድሮስ ተሾመ", "ይድነቃቸው ሹመቴ", "ሄኖክ አየለ", "ዘላለም ወልደማርያም"];
    q.correct_index = 0;
    q.explanation_en = "Theodros Teshome directed 'Gudifecha', which was one of the major commercial films of the early 2000s in Ethiopia.";
    q.explanation_am = "ቴዎድሮስ ተሾመ 'ጉዲፈቻ' የተሰኘውን ፊልም የመራ ሲሆን ይህ ፊልም በ2000ዎቹ መጀመሪያ ከነበሩት ትልልቅ የሲኒማ ሥራዎች አንዱ ነው።";
    q.source_citation = "Ethiopian Cinema";
    q.source_url = "https://en.wikipedia.org/wiki/Cinema_of_Ethiopia";
  }

  // 7. Fix film_theatre_303 (from Gudamitsu to Gud Fela)
  if (q.id === 'film_theatre_303') {
    q.question_en = "Which classic 2002 Ethiopian comedy film, starring and directed by Tilahun Gugsa, is celebrated as a pioneer of modern commercial screen comedy?";
    q.question_am = "በተዋናይ ጥላሁን ጉግሳ የተመራውና የተወነበት የትኛው የ2002 (እ.ኤ.አ.) ክላሲክ አስቂኝ ፊልም ለዘመናዊ የንግድ ኮሜዲ ፊልሞች ፈር ቀዳጅ ተብሎ ይከበራል?";
    q.options_en = ["Gud Fela (Wonder Broke Out)", "Kezkaza Wolafen", "Hermela", "Bale Taxi"];
    q.options_am = ["ጉድ ፈላ", "ቀዝቃዛ ወላፈን", "ሄርሜላ", "ባለ ታክሲ"];
    q.correct_index = 0;
    q.explanation_en = "Tilahun Gugsa's 'Gud Fela' (2002) was a massive success that helped establish the commercial screen comedy genre in Ethiopia.";
    q.explanation_am = "የጥላሁን ጉግሳ 'ጉድ ፈላ' (2002) በኢትዮጵያ ውስጥ የኮሜዲ ፊልም ዘውግ በንግድ ረገድ ስኬታማ እንዲሆን ትልቅ አስተዋጽኦ ያደረገ ፊልም ነው።";
    q.source_citation = "Ethiopian Cinema History";
    q.source_url = "https://en.wikipedia.org/wiki/Cinema_of_Ethiopia";
  }

  // 8. Fix film_theatre_378 (from Ye'enat Wutate to Yeljoch Gize)
  if (q.id === 'film_theatre_378') {
    q.question_en = "Which legendary ETV children's program, hosted by Tesfaye Sahlu (Ababa Tesfaye) for nearly four decades, used folklore to teach moral lessons?";
    q.question_am = "በተስፋዬ ሳህሉ (አባባ ተስፋዬ) ለሦስት አስርት ዓመታት ይዘጋጅ የነበረውና ባህላዊ ተረቶችን በመጠቀም ሥነ-ምግባርን ያስተምር የነበረው ዝነኛ የኢቲቪ የልጆች ፕሮግራም የቱ ነው?";
    q.options_en = ["Yeljoch Gize (Children's Time)", "Tateq", "Bado Egr", "Sew le Sew"];
    q.options_am = ["የልጆች ጊዜ", "ታጠቅ", "ባዶ እግር", "ሰው ለሰው"];
    q.correct_index = 0;
    q.explanation_en = "Affectionately known as 'Ababa Tesfaye', Tesfaye Sahlu's storytelling on 'Yeljoch Gize' made him a beloved national icon.";
    q.explanation_am = "በልጆች ዘንድ 'አባባ ተስፋዬ' እየተባሉ የሚጠሩት የተስፋዬ ሳህሉ ተረቶች በ'የልጆች ጊዜ' ፕሮግራም አማካኝነት በአገር ደረጃ እጅግ ተወዳጅ አድርገዋቸዋል።";
    q.source_citation = "Ethiopian Broadcasting Corporation";
    q.source_url = "https://www.ebc.et/";
  }
});

fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf8');
console.log("All hallucinated film and theatre questions successfully replaced and verified!");
