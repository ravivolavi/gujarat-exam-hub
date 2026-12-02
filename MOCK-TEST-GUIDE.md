# No-login Mock Test
- Route: `/mock-test`
- 10-question sample GK test, Gujarati/English switch
- 10-minute timer and automatic submit
- Question palette, answer selection, mark for review
- Scoring: +1 correct, -0.25 wrong, 0 unanswered
- Result, answer key, explanations and retake

Run in Termux:
```bash
cd ~/gujarat-exam-hub
npm install
npm run dev -- --hostname 0.0.0.0
```
Open `http://localhost:3000/mock-test`.
The included questions are sample practice content, not an official recruitment paper.
