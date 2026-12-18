# Pre-draft golden cases — cc-custody-sentence-calculation

Drafting family: OpenAI Codex GPT-6. Review date: 2026-12-17. Source: Justice Canada laws-lois-xml `855cdfc65207a6906c414e09a77d7f93267c5356`; Criminal Code EN/FR, XML current-date 2026-07-21, point in time 2026-07-18.

These expectations were fixed before the rule records were drafted.

1. **Two-year penitentiary threshold:** a person receives consecutive prison terms of 11 months and 13 months. Under s. 743.1(1)(c), the aggregate is at least two years, so sentence is to a penitentiary. Expected: mandatory penitentiary rule applies.
2. **Subsequent term after penitentiary sentence set aside:** a person serving a penitentiary term receives a 14-month sentence before it expires, then the earlier sentence is set aside. Under s. 743.1(2), the later term is served in a penitentiary while the earlier sentence stands; if set aside, s. 743.1(3) governs its place of service. Expected: conditional transition to subsection (3), not unconditional penitentiary placement.
3. **Long-term supervision exception to ordinary placement:** an offender subject to Part XXIV long-term supervision is sentenced for another offence during that supervision. Under s. 743.1(3.1), penitentiary placement applies despite subsection (3). Expected: override edge to 743.1(3) and mandatory penitentiary rule.
4. **Sentence calculation under s. 743.6:** for a qualifying 18-year sentence, one half is 9 years and the lesser of that amount and 10 years is 9 years. Expected typed formula result: 9.
5. **Sentence calculation cap under s. 743.6:** for a qualifying 30-year sentence, one half is 15 years and the lesser of that amount and 10 years is 10 years. Expected typed formula result: 10.
6. **French equivalent check:** the French texts of s. 743.1(1)(c) and s. 743.6(1.2) state the aggregate two-year placement threshold and the half-sentence/ten-year cap. Expected: encoded statements preserve the same threshold and cap, with any distinct wording noted.
