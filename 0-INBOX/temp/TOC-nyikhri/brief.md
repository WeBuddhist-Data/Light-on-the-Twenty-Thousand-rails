# Task: extract the structural divisions stated by the text itself (part X = your letter)

Text: Vimuktisena's commentary (vritti) on the Abhisamayalamkara, in Tibetan (D3787).
Folder: C:/Users/LENOVO/Obside/Light-on-the-Twenty-Thousand-rails/0-INBOX/temp/TOC-nyikhri/
Input: X-text.txt ("L<source line><TAB>text"). Output: out-X.tsv. No python/node (use Read, grep, perl). NEVER edit anything under 1-SOURCES. Edit nothing except your own out-X.tsv (temporary helper files: your scratchpad). Do not open other vaults.

## The user's rule (most important)
We are making a table of contents (dkar chag / TOC tree). If the text has no sa bcad for something, DO NOT create it. Every entry must be a division that THIS TEXT ITSELF states, in its own words. Never supply names from your knowledge of the Abhisamayalamkara's eight topics / seventy points, of the sutra, or of other commentaries. It is better to have fewer entries than one invented entry.

## What counts as a stated division
1. The chapter closing colophons (...ལེའུ་སྟེ་...པའོ).
2. The text's own enumerations: "X is threefold/fourfold..." followed by the items, when the text then actually takes the items up in turn (these structure the exposition).
3. The text's own announcements that a topic now begins ("ད་ནི་X བཤད་པར་བྱའོ", "X བརྗོད་པར་བྱ་སྟེ", "X་གང་ཞེ་ན" opening a new topic, a verse of the root followed by "ཞེས་བྱ་བ་འདིས་ནི་X བསྟན་ཏོ") and closing statements that a topic is finished ("དེ་དག་ནི་X ཡིན་ནོ", "X བཤད་ཟིན་ཏོ", "X འོ།།" as a sub-heading line).
Do NOT list: every doctrinal enumeration or definition that does not organise the exposition (e.g. a list of the kinds of some dharma mentioned inside a gloss), quoted sutra lists, or objections and replies.

## Nesting
Level 1 = the chapters (8) and, if the text states them, the opening part before chapter 1's first topic and the concluding part after chapter 8 (only if the text itself names them). Level 2, 3, ... = divisions inside, nested only as the text's own statements show (what enumerates what). Give entries in text order, including your part's chapter entry.

## Title rule
The title is a phrase copied EXACTLY (verbatim substring) from the text, normally from the statement in your evidence column: the topic's name as the text writes it (e.g. drop the surrounding "ད་ནི ... བཤད་པར་བྱ་སྟེ"). Do not reword, do not join separate pieces, do not add case particles. No final shad in the title column.

## Output: out-X.tsv, UTF-8, tab separated, no header, rows in text order
level <TAB> title <TAB> L<line where that division's discussion BEGINS> <TAB> L<line of the statement> <TAB> evidence: verbatim quote of 20-120 characters from that statement line, containing the title <TAB> confidence H/M/L <TAB> short note (may be empty)
H = the text explicitly states this as a division; M = clearly a topic the text names, but its place in the hierarchy is judged; L = doubtful.

Read the WHOLE of X-text.txt (in pages; lines are long, so use small page limits, or cut long lines into pieces with perl into your scratchpad, if a read is truncated). Do not build the list from keyword search alone. Then run (in the folder): perl check.pl X   and fix until errors 0.

Final reply (short): row count and H/M/L, how this text states its divisions (2-3 sentences), the doubtful places (at most 10), and state plainly whether you read the whole file.
