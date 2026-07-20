import json

INPUT_FILE = "film_theatre.json"
OUTPUT_FILE = "film_theatre.json"  # overwrite in place

# Betoch-specific character trivia questions (trivial soap opera details,
# not relevant to a serious Ethiopian knowledge quiz)
BETOCH_QUESTION_IDS = {
    "film_theatre_040",  # "The popular TV sitcom 'Betoch' focuses on the daily life..."
    "film_theatre_050",  # "Which character in 'Betoch' is played by Tsegaye Alemu?"
    "film_theatre_070",  # "Which character in 'Betoch' is known for her 'Ye-Betoch' phrase?"
    "film_theatre_102",  # "Which actor is famous in 'Mogachoch' and 'Betoch'?"
    "film_theatre_111",  # "Which actor plays the son looking for business in 'Betoch'?"
    "film_theatre_131",  # "Which character in 'Betoch' is the wise but humorous maid?"
    "film_theatre_141",  # "In 'Betoch', who is the mother and manager of the household?"
    "film_theatre_151",  # "Which character in 'Betoch' is known for her signature phrase?"
    "film_theatre_161",  # "Which character in 'Betoch' manages the household with patience?"
    "film_theatre_162",  # "Who directed the film 'Ye-Betoch'?"
    "film_theatre_171",  # "Which character in 'Betoch' is the daughter who is a medical student?"
}

with open(INPUT_FILE, "r", encoding="utf-8") as f:
    data = json.load(f)

original_count = len(data["questions"])

# Filter out questions whose IDs are in the removal set
data["questions"] = [
    q for q in data["questions"]
    if q.get("id") not in BETOCH_QUESTION_IDS
]

removed_count = original_count - len(data["questions"])

with open(OUTPUT_FILE, "w", encoding="utf-8") as f:
    json.dump(data, f, ensure_ascii=False, indent=2)

print(f"Done! Removed {removed_count} questions. Remaining: {len(data['questions'])}")
