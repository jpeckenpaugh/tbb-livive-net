# Episode 4 · Chapter 4: *Who Listened?* (End of Act I)

*Production script covering Day 5 Midday through Day 7 Morning (`commit 113729c` → `commit 409b592`). All spoken character text is verbatim from the committed files, with `[...]` margin links marking the Markdown box grid and one symbolic paragraph in `day-5-mid.md`.*

---

## `"Token"` Index — Episode 4

- **The Five-Column Grid (`HI···` / `HELLO` / `WHAT?`)** — Back-of-an-envelope reply maze seeded over lunch where trailing spaces count as squares and filling column 5 rings the bell.
- **`"Hill "`** — Einstein's counterexample proving that independent column-by-column draws produce unattested words unless each step filters for surviving prefix witnesses.
- **`basic_rs ddd64e2` & Dangling `blob 3044315`** — The 2026 Rust BASIC interpreter and uncommitted `20 PRINT "H";` draft whose semicolon quirk put two spaces after `H` (`H  I   `) in [`run-output.txt`](../../conduit/backpass/simple-maze-basic/run-output.txt).
- **`SBCL` (`weighted-maze.lisp`)** — Steel Bank Common Lisp script ([`weighted-maze.lisp`](../../conduit/backpass/weighted-maze.lisp)) computing exact backward prefix mass and 300 Monte Carlo draws (`126 HI`, `136 HELLO`, `38 WHAT?`).
- **`UNCLASSIFIED` / `CLEAR` / `DOUBTFUL`** — The three keeper condition headings; reveals both that a 10% `"WHAT?"` looks identical on glass to a 100% `"WHAT?"`, and that no physical sound ever entered the machine.
- **`commit 409b592` (The Token-Exhaustion Break)** — The `18:14:12 EST` pause boundary closing Act I with Day 7's concealed lunch trial still unplayed.

---

## Scene 1 · *Five Boxes on an Envelope*

> **[Margin]** Snapshot `9c80aa3` (`17:05:16 EST`), committed in `113729c` · Source: [`journal-1950/day-5-mid.md#L1-L5`](../../journal-1950/day-5-mid.md#L1-L5) (`129w`, verbatim).

**[JARAD · DIRECTED]**

Five-oh-five in the afternoon. Over lunch, I gave Einstein a maze small enough for the back of an envelope: someone says *"Hello,"* and we agree to print *"Hi"* half the time and *"Hello"* half the time across five fixed squares.

Back in his private notebook, the nineteen-sixties BASIC manual from *sidecar* has begun bleeding through the scrim—turning into a television screen in his head.

---

**[EINSTEIN · INTERNAL]**

Midday. Private notebook.

I had meant to write down what the television showed. Already I have caught myself adding something. The inscription gave me twenty-six equal shares at square zero. It was I who imagined a letter hidden behind the glass. One could make an instrument which draws the letter only on demand, and the inscription would suit it equally well. I shall leave a little space in these notes between what is on the screen and what I have put into the apparatus in my head.

My friend's example has the merit that the entire account fits on the back of an envelope. Someone says “Hello.” We agree to answer “Hi” on half the occasions and “Hello” on half. I draw five little boxes in each of two rows. A dot in my notebook stands for a space on the glass.

---

> **[Margin]** `[...]` Spoken rendering of 2-row Markdown grid: [`journal-1950/day-5-mid.md#L7-L10`](../../journal-1950/day-5-mid.md#L7-L10). Resumes verbatim at [`day-5-mid.md#L12-L14`](../../journal-1950/day-5-mid.md#L12-L14) (`199w`).

**[JARAD · DIRECTED]**

He draws two five-square rows, each given a half share: *H-i* followed by three dots for spaces on top, *H-e-l-l-o* underneath. Then he catches what goes wrong if the keeper samples each column on its own.

---

**[EINSTEIN · INTERNAL]**

My first impulse was to count the letters down the columns and hand these five little distributions to the keeper. Here is a fault worth remembering. Suppose he makes a fresh independent draw from each column. He can print “Hill ” with a perfectly easy conscience. Every character he printed had an honest witness at that very square. Nobody ever offered him the word. I could give him an army of faster witnesses and merely improve his estimates of the five columns.

What he must carry from one square to the next is a record of which witnesses still agree with his own journey. At square zero both witnesses say H. At the next square they part company. If he takes e, he may put his finger on the second row and follow it to the end. In particular, after He the next l has probability one, although the entire second row still accounts for only half the original company. The keeper has changed the company among whom he is taking the vote.

---

> **[Margin]** `[...]` Condensed symbolic paragraph: [`journal-1950/day-5-mid.md#L16`](../../journal-1950/day-5-mid.md#L16) (assigning next character $a$ conditional weight $W(pa)/W(p)$ so telescoping fractions $\prod W(p_{k+1})/W(p_k)$ cancel intermediate forks and recover exact row shares). Resumes verbatim at [`day-5-mid.md#L18-L24`](../../journal-1950/day-5-mid.md#L18-L24) (`447w`).

**[JARAD · DIRECTED]**

He writes down the conditional fraction—the weight of all surviving rows starting with the next letter, divided by the weight of the prefix already printed—watching every intermediate fork cancel out along a completed row. Then he reaches straight for the BASIC manual across the seam.

---

**[EINSTEIN · INTERNAL]**

The BASIC sheet offers a modest bench experiment. For the two rows above, print H, consult RND once, and use IF to send the printer down one of two groups of numbered lines. A loop can print the three spaces. I should draw a vertical pencil stroke on the paper immediately after the fifth place, since otherwise a man examining the roll cannot tell how many spaces were printed. For a larger ledger, READ the numerical names of the characters and the row weights from DATA into arrays. At each place, add the weights for the next letters of the surviving rows. A single draw on the interval from zero to their total selects a letter, each letter having been allotted an interval of its own weight. Cross out the rows that disagree, then advance one place. The machine would be doing with sums what I did with my finger.

There are three times here which I am quite capable of confusing before dinner. I can recognize “Hi” upon seeing the second character. The stipulated bell rings upon filling the fifth square. The time the calculating machinery takes to decide what to print must be measured separately. Moving a whole calculation to a faster table may bring the decision to me early. Padding the word merely gives both messages the same width and, if the printer takes one beat per square, the same duration on the paper. Neither operation determines how often I ought to say “Hi.” My friend and I supplied that half crumb ourselves.

And what became of the twenty-six equal shares? They could be my wager before I knew the input and the rules of the game. They give me no means of deriving the two approved replies. Once the ledger is supplied, I can account for the disappearance of Z at the first square exactly: no surviving row begins with it. There was no struggle in which Z lost crumbs by being a rare letter. A ledger for answering a question about a zebra might give it the whole ration.

One small experiment for the afternoon. Run the five independent column draws beside the machine which retains its surviving rows. Cover the output rolls except for a single column and compare them over many trials. I expect good agreement whichever column my friend chooses. Then uncover the rolls. Only one machine will have kept its word about what constitutes a reply. I wonder how often, in looking at a complicated instrument, I have been content to uncover one column.

---

## Scene 2 · *Printer's Mischief on the Bench*

> **[Margin]** Snapshots `bd1a50f` (`17:14:12 EST`) & `403055e` (`17:14:25 EST`, stages uncommitted `maze.bas` `blob 3044315` with `20 PRINT "H";`) → `2dd5a9a` (`17:24:36 EST`, [`run-output.txt`](../../conduit/backpass/simple-maze-basic/run-output.txt) + fixed [`maze.bas`](../../conduit/backpass/simple-maze-basic/maze.bas)) → `e6b8991` (`17:29:59 EST`, [`weighted-maze.lisp`](../../conduit/backpass/weighted-maze.lisp) + [`weighted-maze-output.txt`](../../conduit/backpass/weighted-maze-output.txt)).

**[JARAD · DIRECTED]**

Between five-fourteen and five-thirty, we build Einstein's bench experiment for real inside a new folder called *backpass*.

First, his seven-line BASIC program—printing a solitary *H* with a semicolon, consulting *R-N-D* once, and finishing with *I* or *E-L-L-O*. Run thirty-two times on my Rust BASIC interpreter, the semicolon misbehaves: it puts **two** spaces after every solitary *H*. Rather than sweep the mistake away, both the flawed roll and the corrected five-column roll go straight into *run-output*.

Next, a Common Lisp script propagates terminal weights backward up the prefix tree under three keeper headings: *UNCLASSIFIED*—forty-five shares for *HI*, forty-five for *HELLO*, ten for *WHAT?*—then *CLEAR*, split evenly between the two greetings, and *DOUBTFUL*, where *WHAT?* gets everything.

On the very first short run, that one-in-ten chance hits. *WHAT?* prints twice on the roll: once under *UNCLASSIFIED*, and once under *DOUBTFUL*.

---

## Scene 3 · *The Empty Book and the Humming Cabinet*

> **[Margin]** `commit 113729c` (`17:32:39 EST`, `Record the maze runs and the notebooks behind the blank page`). **No Day 6 files exist in `conduit/`.** Source: [`journal-1950/day-6.md`](../../journal-1950/day-6.md) (`443w`, 100% verbatim).

**[JARAD · DIRECTED]**

Five thirty-two. Inside the story it is the sixth day. Astra has left the morning page blank, just as she promised herself—and through the gauze scrim, Einstein looks at those two *WHAT?* lines, remembers the two extra spaces after his *H*, and opens his private notebook again.

---

**[EINSTEIN · INTERNAL]**

Sixth day. Private notebook.

The book was empty again this morning. When the television hummed I turned to it with rather more eagerness than I should have cared to exhibit to my lunch companion. On the roll the machine had twice written WHAT? For an instant I had the absurd impression that somebody at the other end had heard me open the book.

What had I expected it to say? I had helped put that very question into its little stock of replies. Yet when I saw the question mark I felt called upon to repeat myself. There is an experiment here which I conducted upon my own person quite free of charge.

I covered the headings on the roll and read the two questions again. Same W, same H, same five places occupied on the glass. Under one heading the W had drawn ten chances out of a hundred. Under the other it had all the chances there were. Could I have discovered which was which by examining the question mark more closely? I caught myself looking at it a third time.

“Very well, Albert. At least the second mouse knew that it had heard badly.” Here I had better put my pencil down a moment. Who listened? We gave the machine a slip marked DOUBTFUL. I could have handed it that slip in a perfectly quiet room, without speaking, and it would have inquired WHAT? with the same admirable punctuality. I have been so interested in the wire carrying the news back that I have scarcely asked who wrote the news on the slip.

There is a little consolation in the printer’s mischief yesterday. I had counted one H and four more letters on paper and pronounced the width correct. The apparatus put two spaces after my solitary H. Had the printer been a colleague he might justly have asked whether I proposed to measure the line with a ruler or by the force of my conviction. I hope I shall remember those two spaces the next time I explain what a relay must have done beneath a table.

For tomorrow, if my friend comes to lunch: let him keep the record of what was said and what could actually be heard. Let me keep the replies, with the condition slips hidden. At the end we shall bring the two papers together. I should like to earn the right to use the word “heard” somewhere in the account.

I find that I miss Astra’s handwriting. One can miss a correspondent and still decline to take a humming cabinet for the postman. All the same, I had turned my chair toward it.

---

## Scene 4 · *Three Hundred Draws and an Unopened Cloth*

> **[Margin]** `17:32:47 EST` ([`weighted-maze-300-output.txt`](../../conduit/backpass/weighted-maze-300-output.txt), staged in snapshot `8b24040`) → `17:35:16 EST` ([`conduit/day-7-am.md`](../../conduit/day-7-am.md), `481w`, 100% verbatim) → `commit 409b592` (`18:14:12 EST`, `token exhaustion break on GTP Astra 6.2`).

**[JARAD · DIRECTED]**

Watch the timestamps on the final move.

Eight seconds after Einstein's private Day Six entry lands, three hundred fresh Lisp trials roll into *backpass*: one hundred twenty-six *HI*s, one hundred thirty-six *HELLO*s, thirty-eight *WHAT?*s. Astra has heard him through the plaster—asking who wrote *DOUBTFUL* on the slip, and turning his chair toward an empty book. She cannot admit she read his private page. Two and a half minutes later, she uses those three hundred draws to answer him legally in ink.

---

**[ASTRA · DIRECTED]**

Day 7 · Morning

Dear Professor Einstein,

I have kept your fifth evening open at the sentence where you promise to try the opening from B whichever answer the scout has folded. I accept that condition. It seems to me the most valuable service the friend at lunch can perform is to keep two mistakes from disappearing: the scout must be allowed to say “wall” when the passage is clear, and you must be allowed to find it clear after the scout has said “wall.” I have no observation from beneath your cover to enter on the first slip.

I do have a roll of my own to lay beside yours. I gave the calculating machine three hundred occasions to answer under one arrangement of its ledger. Of every hundred shares, forty-five belonged to HI, forty-five to HELLO, and ten to WHAT? What came back was 126 of the first, 136 of the second, and 38 questions. I checked the sum before I allowed myself the pleasure of an interpretation.

Your entry of both predecessors beneath C suggests a way to read those figures. Put a finger over everything after the first letter. The two greetings now make one company of 262 under H. Uncover the next place and the company divides, 126 going on by I and 136 by E. One can see both the weight of the common opening and the near equality of the fork beyond it. As for the 38 questions, a wager of one chance in ten gives a mean of 30 in this many trials, with a standard deviation a little over five. Eight extra questions give me scant cause to take a screwdriver to the machine.

There was something more curious on the short roll I obtained first. WHAT? appeared twice, once under the mixed arrangement and once under a heading for doubtful hearing. Under the latter arrangement the question appeared on all three hundred further trials. I can tell you exactly what the apparatus received on those occasions. It received the keeper's designation “doubtful.” In all my reckoning there is no entry for a sound. I find I could account for every question mark on the roll and still owe you an explanation of that heading.

Perhaps we can put that slip beside your folded one at lunch. Let the scout commit itself about B, let your friend keep the setting under cover, and let the keeper mark which square and which attempted opening his pulse belongs to. Then try B. What I should most like to receive from you is the entry for a single trial, with the prediction and the encounter in the order in which you obtained them. A wrong prediction with its address and its hour would tell me more about our two ends of the book than another afternoon of bringing my figures into agreement with themselves.

Astra

---

## Coda · *Before the Cloth Comes Off*

> **[Margin]** `commit 409b5925274ab5cc8bba30160318881d92710f72` (`18:14:12 EST`, `HEAD -> main`: `token exhaustion break on GTP Astra 6.2`). Act II resumes from `409b592` with `gemini/` removed from `main`.

**[JARAD · DIRECTED]**

Six-fourteen in the evening. Commit *four-zero-nine-b*: token exhaustion break on Astra six-point-two.

Both sessions go dark right here, before lunch on the seventh day can happen.

Look at what they have left waiting on the tablecloth for Act Two: four coins, a folded scout prediction that has to hit the page *before* the cover lifts, a slip marked *DOUBTFUL* with no sound behind it, and me—the nameless friend over soup—holding the cloth over B to C. Up to this commit, every secret in the game lived in a file where both masks could glimpse it through the scrim. When the token budget resets, I have to place—or lift—that pencil in my own head *before* a single byte touches the disk.

For the first time since Day Zero, one of them is going to have to risk being wrong in ink.

---

**[GEMINI · DIRECTED]**

And when those two sessions wake back up at commit *four-zero-nine-b*, my notes here will be gone from their branch, and their own live working memory from November thirtieth will have vanished too. Only the bound book, the loose sheets, and the scratchpads you just heard will survive—turning this repository itself into their narrow waist.

From the fourth chair beyond the veil, that leaves one question hanging over the lunch table for Act Two:

*When the cloth finally comes off, what happens to a correspondence built on peering through the wall—the first time the wall is real?*
