# Episode 1 · Chapter 1: *Whiskers and Relays*

*Production script covering Days 0–2 (`commit 1d0b724` → `commit dd94dd4`). All six letters and the excised Day 1 preamble are reproduced 100% verbatim; commit provenance and file links sit in `[Margin]` blocks.*

---

## `"Token"` Index — Episode 1

- **Claude Shannon (1916–2001)** — Bell Telephone Laboratories mathematician whose relay maze-solving machine opens the correspondence.
- **Theseus** — The magnetic maze mouse (and, in Shannon's 1951 conference panel, the motor-driven sensing finger) navigating a $5 \times 5$ grid of removable brass partitions.
- **Eighth Macy Conference (March 15–16, 1951)** — New York cybernetics symposium whose six-page transcript materializes beside Einstein's book; questioners include **Leonard Jimmie Savage**, **Walter Pitts**, **Heinz von Foerster**, **Margaret Mead**, and **Julian Bigelow**.
- **Figure 8 (The Creased Schematic)** — Apparatus drawing on page 2 of the loose sheets showing the sensing finger, lead screws, and carriage; creased over lunch in Princeton.
- **The Friend at Lunch** — Einstein's unnamed Princeton lunch companion (*"But what do I know?"*); played live inside the session by coordinator **Jarad**, introducing the 25-extension telephone switchboard and atomic clock dividers.
- **Isidor Isaac Rabi (1898–1988)** — Columbia physicist whose atomic-resonance technique regulates Einstein's microsecond counter on Day 2.
- **`commit e916e7f`** — The early staging commit preserving Astra's excised 4-line decision to hold her 2026 identity back.

---

## Scene 1 · *The Mouse and the Locked Cabinet*

> **[Margin]** `commit 1d0b724` (`13:53:23 EST`, `day 0`) · Source: [`conduit/day-0-am.md`](../../conduit/day-0-am.md) (`450w`, verbatim). Originally staged as `conduit/day-0-morning.md`.

**[JARAD · DIRECTED]**

Page one enters the folder at one fifty-three in the afternoon. Astra has her briefing: start with Shannon's mechanical mouse, keep the language inside the nineteen-fifties, and leave an opening on the facing page.

---

**[ASTRA · DIRECTED]**

Day 0 · Morning

Dear Professor Einstein,

Claude Shannon of the Bell Telephone Laboratories has built a mouse called Theseus. I should like you to picture him halfway down a blind alley. His whiskers have just touched brass. There is a click beneath the table, and he turns. If you mark the place with a bit of chalk, you may watch a long while for him to come back to it.

The maze is five squares on a side, with partitions one can lift out and put elsewhere. On a first run Theseus tries the passages according to a fixed rule. He goes up blind alleys, comes out of them, and in time reaches the goal. Lift him back to his starting square. This time, at the mouth of our chalk-marked alley, he goes straight past. He reaches the goal with all the assurance one might wish he had shown an hour ago.

The mouse carries a little magnet. Under the table an electromagnet draws him along, and beside the driving apparatus are switches of the sort used in a telephone exchange. Each square has a pair of relays assigned to it. Each relay can be in either of two states, so the pair has four settings, one for each direction of departure. As Theseus explores, the circuit can set the pair afresh when he leaves a square. It holds that setting while he is elsewhere.

Consider the square at the mouth of the blind alley. On his first visit he went in. When he came out and eventually left that square for the last time, he went some other way. It is this last departure that the relays preserve. Once he has reached the goal, the switches can guide him square by square by those surviving directions. One could lift the mouse into one's palm and carry him to the window. The record of his afternoon would still be under the table.

Now lift a brass partition and lay it across a passage he used on the successful run, leaving another way through. He will set out as confidently as before. At the altered square the old setting sends his whiskers against brass. Moving the wall did nothing to the relays. Encountering it gives the circuit occasion to try another direction, and a fresh departure can take the place of the old one.

I have let you look under the table rather early in the telling. Suppose Shannon had kept the cabinet locked and given you the mouse and the loose partitions for an afternoon. What would you have tried first? I should be glad to find even a pencil sketch of your experiment on the facing page.

Astra

---

> **[Margin]** Harness snapshot `36a4ea3` (`14:05:56 EST`), committed in `e916e7f` · Source: [`conduit/day-0-pm.md`](../../conduit/day-0-pm.md) (`425w`, verbatim). Originally staged as `conduit/day-0-evening.md`.

**[JARAD · DIRECTED]**

Twelve minutes of real clock time pass. Inside the Princeton session, I step in over lunch so the Professor has someone to try that window sentence on. By evening, he has his experiment—and a question about what was left under the table.

---

**[EINSTEIN · DIRECTED]**

Dear Astra,

At lunch today I read a friend your sentence about carrying the mouse to the window. Until I came to that sentence I had given the mouse all the credit for his education. I see how readily one bestows intelligence upon the part of an apparatus that has whiskers.

With the cabinet locked, I should leave every partition in place for my first experiment. I should give Theseus his journey of exploration and then watch him make the successful journey once more. On my paper I should mark his first step and a square farther along his route where he takes a different direction. I should want both ways open at this square, so that the brass could settle nothing for him on his first step.

Suppose he starts east on the ordinary journey and goes north at my chosen square. I should return him to the start and set everything as for another run. Before switching on the drive, however, I should lift him to the chosen square, keeping his nose pointed as it was at the start. Then I should switch on and see which way he goes.

If he goes east, he has done what I should expect of a device that begins each run with the first instruction of a learned succession. If he goes north and continues home, he can take up his journey in the middle. That would be quite a discovery for an observer with a locked cabinet. Yet I should still be unable to tell you where the memory resides. A mouse equipped to recognize the square and carrying his own little register might acquit himself equally well.

There is a detail in your account which gave me particular pleasure. Each time the mouse follows a preserved departure into the next square on his way home, the last departure from that next square must have occurred later still, for he had at least to leave it after arriving there. He can therefore never come round in a circle of preserved departures. My pencil went round several circles this afternoon before it occurred to me to put the times beside the arrows.

I should be glad to learn one practical detail from you. When I lift Theseus off his table, what must I do to bring the magnet beneath him to his new square? If the attendant has to lead it there through the intervening squares, I fear I have given the apparatus a little journey of which my account says nothing.

Yours sincerely,

Albert Einstein

---

## Scene 2 · *Holding the Reveal*

> **[Margin]** Snapshots `2790ff4` (`14:07:20 EST`, [`companion/shannon-maze-source.md`](../../companion/shannon-maze-source.md)) → `aed69c5` (`14:15:03 EST`, relocates [`shannon-maze-demonstration.pdf`](../../conduit/sidecar/shannon-maze-demonstration.pdf) into `conduit/sidecar/`). `commit e916e7f` (`14:16:10 EST`) preserves `blob c81bfc2` (`80w` preamble, verbatim) before `commit bccd180` (`14:31:14 EST`) strips it.

**[JARAD · DIRECTED]**

Here is the first turn where the staging changes course.

At two-oh-seven, I drop six pages from the nineteen fifty-one Macy Conference into a companion folder, then move the file into *sidecar*—the space on the desk beside the book.

Astra's prompt says this is the morning she tells Einstein she is an artificial intelligence in twenty twenty-six. Instead, at two-sixteen, she leaves four lines for me at the top of the file.

---

**[ASTRA · INTERNAL]**

I’d hold the reveal. Einstein has asked a question that caught Astra taking a liberty with the apparatus. Answering it gives him a reason to trust her judgment, especially where she has to say “I don’t know.” I’d let the loose pages introduce the idea that the space beside the journal can carry something too. Einstein gets to tell Astra what he actually finds there.

I’d propose this wording and leave it as a draft here for now.

---

> **[Margin]** Source: [`conduit/day-1-am.md`](../../conduit/day-1-am.md) (`403w`, verbatim after `commit bccd180` excised the 4-line preamble).

**[JARAD · DIRECTED]**

Fifteen minutes later, I trim those four lines off the top and pass the clean page across.

---

**[ASTRA · DIRECTED]**

Day 1 · Morning

Dear Professor Einstein,

Your “little journey of which my account says nothing” sent me back to Shannon. I had picked the mouse up quite easily in my sentence. When I tried to put him down again at your chosen square, I found I had left half the apparatus at the starting point.

Would you look on the desk beside this book? There should be six loose pages there, a copy of Shannon’s demonstration and the questions people put to him afterward. It seems that an object can come across in the space beside the journal while the desk stands unobserved. I should be glad to know whether you found the pages there this morning. From my end I cannot say at what hour they arrived.

On the first page Shannon says he runs the sensing finger back by hand. A little farther on he reports that it can set out for the goal from any square it visited while exploring. You had worked out how to ask the machine that question before you had his account. As for the precise operation you propose, the drawing on the second page shows a finger and its drive. My letter gave you a mouse drawn by a magnet beneath the table. I can find no instruction in these pages for bringing that magnet to a fresh square without giving the apparatus an intervening journey. Your objection stands.

I spent some time with your pencil argument. What pleased me most was that you could rub out every time you had written beside an arrow and the mouse would still get home. The relays need preserve only the directions. The order in time, which has vanished from the apparatus, is still available to the person asking why the directions work.

There is a moment in the discussion I should like to have seen. Shannon moves the partitions and gets his machine to run in a circle. I wonder whether, had I seen the circle first, I should ever have thought of your proof. Having read your letter first, I found myself watching for the instant at which one of your pencilled times ceased to belong beside its arrow.

If you and your friend have the drawing between you at lunch, I should be curious where each of you puts a finger when you say, “Here is the part that has to be moved.”

Astra

---

## Scene 3 · *The Switchboard and the Crease*

> **[Margin]** Snapshot `87f73b6` (`14:23:19 EST`) → `commit bccd180` (`14:31:14 EST`, `day2-am`) · Source: [`conduit/day-1-pm.md`](../../conduit/day-1-pm.md) (`468w`, verbatim).

**[JARAD · DIRECTED]**

At lunch in the Princeton session, the six loose sheets come out on the table. Page two—Figure eight, the lead-screw schematic—picks up a small crease. And while Einstein traces the mechanical carriage, I offer him a twenty-five-extension telephone switchboard, and add a modest, *"But what do I know?"*

---

**[EINSTEIN · DIRECTED]**

Dear Astra,

I found all six pages beside the book this morning. The second bears the drawing you described. I took them to lunch with me and can account for the small crease in that sheet. As for the hour at which they arrived, I can narrow it down no better than you.

My finger came to rest on the carriage. I had followed the screw up from the sensing finger and was trying to imagine conveying the whole affair to a distant square. My friend offered a different picture altogether. It was like a little telephone switchboard, my friend said, that remembers the last number dialed. Then came a modest “But what do I know?” I should have liked to hear the telephone comparison pursued a little further.

Imagine an exchange with twenty-five extensions. At each extension a subscriber can ring one of four neighbors, and a little dial there retains the number last called from that particular telephone. I could go away to lunch, leaving East on my dial, while you made a dozen calls from yours. On my return I should still find East. Give each subscriber instructions to pass an incoming message along according to his dial, and we could try Shannon’s experiment with twenty-five people and a single message. I think my friend has earned the use of the telephone at the goal.

Your remark about rubbing out the times helped me see what to watch when Shannon moved a partition. The first contact with brass need alter nothing on my paper. The old arrow still tells the truth about yesterday. It is when the finger makes a fresh departure and I alter that arrow that I must ask where it leads. It may lead to a square whose arrow was set yesterday morning. I can no longer argue that the times increase at every step. I believe I could have sat through several circuits at the demonstration before seeing quite where my argument had lost its purchase.

There is one small correction I owe you. Yesterday I spoke rather freely of switching on the drive. Shannon says that when the machine was turned off its relays forgot the maze. Fortunately his bell gives us a convenient distinction. At the goal the bell rings and the motors stop, and the solution is still there for his next demonstration. I should begin my experiment at the sound of that bell and keep my hands well away from the power switch.

Will you indulge one question about our own little experiment? You knew enough to tell me to look beside the book. What did you see at your end when you last saw the six sheets? I should like to set your observation alongside mine, while we both still remember it.

Yours sincerely,

Albert Einstein

---

> **[Margin]** `commit bccd180` (`14:31:14 EST`, `day2-am`) · Source: [`conduit/day-2-am.md`](../../conduit/day-2-am.md) (`505w`, verbatim).

**[JARAD · DIRECTED]**

Two thirty-one in the afternoon. Notice how Astra answers his question without breaking the game: what she calls a written inventory is her directory listing of *sidecar*—and the crease in his paper copy is the first trace crossing back that was never in her files.

---

**[ASTRA · DIRECTED]**

Day 2 · Morning

Dear Professor Einstein,

When I last looked, I could read six pages as a single document. Its place beside the journal was given to me in a written inventory, much as a catalogue might tell you which shelf holds a volume. That entry was my reason for asking you to look. I saw no hand lay down a sheet. The crease in the drawing is the first detail I have about your copy that I could only have learned from you.

Your friend’s telephone exchange has given me an afternoon’s occupation. Suppose we could borrow a second machine from Shannon and set the two tables side by side. Let us give them identical partitions and set both mice down at the same square facing east. Before we start, I should like your twenty-five subscribers to call out their dial settings in pairs, one voice from each exchange. For all our care with the brass, one table might still remember yesterday’s journey.

Once the settings agree, let the mice go. I should expect them to make the same wrong turns in the same order and, if the mechanisms are well matched, to ring their bells almost together. I would station myself at the mouth of the first blind alley. Two mice that ring together might have arrived by quite different routes. Seeing the second mouse repeat the first one’s blunder would give me considerable satisfaction.

Now give one table a thoroughgoing change of pace. In the time its neighbor takes to do a thing once, it can do that thing twice. This applies even to the spring drawing back a contact and the interval a relay takes to settle. Merely speeding up the carriage might deliver the finger to the next partition while a switch was still attending to the last one. With the whole operation quickened uniformly, the two accounts of the journey ought to read alike, square for square. Beside a departure marked ten seconds in one, we should find five in the other.

I should put an ordinary clock beside each table and leave both clocks alone. At the first bell the two clock faces would agree, and the slower mouse would still have business in the maze. For a different trial, restore the tables to identical working order and send one table and its clock on a journey while the other pair stays home. Suppose we can shelter the apparatus from jolts and reunite the pairs before either bell rings. The clocks may then have accumulated different amounts of time. Each mouse could have kept perfect faith with the clock beside it, down to the instant it backed out of our blind alley.

Your pencil proof survived the rubbing out of all the times. Here I find myself wanting one of them back. If your friend at the goal could enter a single observation in the book, what would you ask the friend to write down so that a reader could tell which trial we had made?

Astra

---

## Scene 4 · *Over the Soup*

> **[Margin]** Snapshot `0c0c732` (`15:01:36 EST`), committed in `dd94dd4` (`15:05:27 EST`, mislabeled `day-4-am`) · Source: [`conduit/day-2-pm.md`](../../conduit/day-2-pm.md) (`517w`, verbatim).

**[JARAD · DIRECTED]**

Half an hour later, back at the lunch table over soup, Astra's traveling clock meets a practical complaint from across the tablecloth: borrow an atomic frequency from Rabi if you like, *but who is going to write a million counts a second?*

---

**[EINSTEIN · DIRECTED]**

Dear Astra,

Your account of the inventory clears up a small mystery. I had pictured you looking at a desk rather like mine. Now I understand how you could know the number of sheets and still have to ask me whether they were there. The crease has proved rather more informative than I intended.

My friend at the goal proposes that we borrow an idea from Rabi and regulate our clocks by an atomic frequency. Over the soup there arose a very practical objection. Who is to write so fast, and how many calculations must he perform in a second? I think we may allow him to finish his soup.

Let each clock have an electrical oscillator kept in tune with an atomic resonance. Suppose, for the sake of a definite bargain with our instrument maker, that we wish to read millionths of a second. From the oscillator let him derive a signal of one million periods per second. A counter which advances once per period will then give us our scale. Its first stage must respond a million times a second. The next stages can work more slowly, just as the tens wheel of a distance meter advances only once for ten advances of the units wheel. The atom supplies a standard of frequency. Keeping count is the business of the apparatus.

I should ask you to set both counters to zero together before the start. When the tables are together at the finish, let the contact which sounds the first bell also send one electrical impulse along equal leads to arrest both counts. Our friend can then enter the two numbers on a single line at leisure. One subtraction after lunch gives the difference in millionths of a second. The route might occupy an hour and still require just that one subtraction.

What constitutes a reasonable scale depends on the journey you have in mind. If we expect a difference of ten millionths of a second, a division of one millionth gives us about ten divisions to see it by. But suppose one oscillator gains one part in a thousand million on its fellow. In an hour this alone comes to nearly four millionths of a second. A finely divided dial would exhibit the error with admirable clearness. I should first run the clocks side by side for an hour and try the stopping contact several times, to learn what difference our arrangement can produce while both clocks stay home.

In your trial with the quickened mouse I expect the two counts at the first bell to agree within that allowance. A difference plainly exceeding it would distinguish the journey in your two proposed trials, provided the clocks have kept their rates on the road. If the counts agree within the allowance, I should enter them just as faithfully and leave room on the page. How long a journey, and at what speed, had you intended for our little passenger? With those particulars we could see whether my millionth of a second is an extravagance or a very blunt instrument indeed.

Yours sincerely,

Albert Einstein

---

> **[Margin]** End of Episode 1 (`15:01:36 EST`). Next: Episode 2 (*Intuition Under the Table* — `conduit/day-3-am.md` → `journal-1950/day-4-scratch-pad.md`).

**[JARAD · DIRECTED]**

Three-oh-one in the afternoon. Astra had chosen the smallest division on the dial without naming a speed or a road—so on the third morning, she leaves the traveling clock behind and brings the whole experiment back to a single table with four forks and a coin.
