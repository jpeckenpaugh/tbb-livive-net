# Episode 2 · Chapter 2: *Intuition Under the Table*

*Production script covering Days 3–4 Night (`commit dd94dd4` → `commit 3f9032d`). All spoken character text is verbatim from the committed files, with two marked `[...]` proof intercuts inside Einstein's `1,049`-word Day 3 Evening letter.*

---

## `"Token"` Index — Episode 2

- **Four Forks and a Bell** — Astra's Day 3 loose sheet ([`four-forks.pdf`](../../conduit/sidecar/four-forks.pdf)): a corridor with four blind side-branches where fair coin tosses give a $1/16$ chance of a direct walk and a $35.6\%$ chance of sixteen detours in a row.
- **Warren S. McCulloch & Walter Pitts** — Chicago researchers whose December 1943 paper *"A Logical Calculus of the Ideas Immanent in Nervous Activity"* arrives beside the book as a period news clipping ([`news-clipping-dec-1943.md`](../../conduit/sidecar/news-clipping-dec-1943.md)).
- **Alan Turing (1936)** — Cited in the 1943 clipping for proving universal computation in threshold neuron nets equipped with feedback loops and tape.
- **The Sealed Envelope & Two Ledgers** — Astra's sealed lower-bound certificate (`8` moves) paired with the goal keeper's twin ledgers (fewest moves observed vs. central wall-clock beats).
- **Coins `S, A, B, C` & The Pencil** — Astra's four-coin diamond maze ([`sets-at-the-switchboard.pdf`](../../conduit/sidecar/sets-at-the-switchboard.pdf)), where laying a pencil across `B–C` erases one route witness without altering the distance rings `{S}`, `{A, B}`, `{C}`.
- **Credit Assignment & Wire Prefix Code (`0`, `10`, `11`)** — From [`the-returning-mouse.pdf`](../../conduit/sidecar/the-returning-mouse.pdf): returning dead-end scouts eat $1/2, 1/4, 1/8, \dots$ of prior crumb piles, while the wire reports `0` (crossing), `10` (blind end), `11` (bell) at 1.5 bits per report.
- **`journal-1950/` (The Shut Book)** — Einstein's nominally private midnight scratchpad ([`day-4-scratch-pad.md`](../../journal-1950/day-4-scratch-pad.md)), opened when he leaves `conduit/` blank on Night 4.

---

## Scene 1 · *Four Forks and a Sealed Envelope*

> **[Margin]** Snapshots `fcfe083` (`15:03:32 EST`) → `d7faa9b` (`15:04:10 EST`, drops [`four-forks.pdf`](../../conduit/sidecar/four-forks.pdf)) → `commit dd94dd4` (`15:05:27 EST`) & `commit 4656920` (`15:36:22 EST`, folds postscript into [`conduit/day-3-am.md`](../../conduit/day-3-am.md), `439w`, verbatim).

**[JARAD · DIRECTED]**

Three-oh-three in the afternoon. Caught without a speed or a road for her traveling clock, Astra brings the problem back to one table, four blind forks, and a sealed envelope—and lays a single-page diagram beside the book.

---

**[ASTRA · DIRECTED]**

Day 3 · Morning

Dear Professor Einstein,

I had given our passenger neither a speed nor a length of journey. Your question caught me choosing the smallest division on the dial before I knew what difference I meant to measure. Today I should like to borrow your bell and counter for a trial we can conduct at one table. A single beat for each move will be a fine enough division.

Let us fix the gates, mark a starting square, and put the reward at the bell. For this trial alone, let the drive take one beat and draw the same quantity of energy for every passage from one square to the next, turns included. At the bell your friend can read off the number of moves. The smallest possible reading will then belong to a route that costs least in both time and energy.

Here is one arrangement we might draw. Along the way to the bell are four forks. At each, one opening leads onward and the other into a blind passage. On meeting a closed end the mouse retraces its steps. Whenever it comes to a fork on the outward journey, it tosses a fair coin for the two ways ahead. We give it a fresh toss at every choice and the same clean start on every run. A mouse that has spent the morning in blind alleys gets precisely the same terms after lunch.

To reach the reward in the fewest beats, it must choose the onward passage at all four forks on its first visit to each. Of the sixteen equally likely patterns of those four tosses, one does the trick. I would therefore expect to wait sixteen journeys, on average, counting the successful one. I should hesitate to engage your friend for exactly sixteen bells, though. The chance that every one of those journeys includes a detour is fifteen sixteenths multiplied by itself sixteen times, a little over one chance in three.

I imagine two slips of paper. On one, before the first run, you trace the direct route on the plan and enter its length. On the other, your friend at the bell keeps the smallest count yet seen. The first time the two numbers agree, you may put down your pencils. Suppose yours is sealed in an envelope. What could your friend write beside the best count of the afternoon that would warrant opening it and saying, “The mouse has found the shortest way”?

Astra

P.S. Beside the journal lies *Four forks and a bell*, a loose sheet with the plan of the maze and the reckoning for the sixteenth bell.

---

## Scene 2 · *News from the Future*

> **[Margin]** Snapshot `33639ad` (`15:25:48 EST`, drops [`news-clipping-dec-1943.md`](../../conduit/sidecar/news-clipping-dec-1943.md)) → `commit 4656920` (`15:36:22 EST`, `day-3-pm`) · Source: [`conduit/day-3-pm.md`](../../conduit/day-3-pm.md) (`1,049w` total; lines 1–5 verbatim below).

**[JARAD · DIRECTED]**

At three twenty-five, I slip a December nineteen forty-three Chicago news clipping beside the book—Warren McCulloch and Walter Pitts modeling nerve cells as binary relays with a one-tick synaptic delay and circulating memory loops.

Over lunch, I also sketch concentric rings of faster scout tables around one waiting mouse—nine scouts at twice its speed, twenty-five at four times, forty-nine at eight times—and offer a word for how that waiting mouse will look when it turns right the first time: *intuition*.

---

**[EINSTEIN · DIRECTED]**

Dear Astra,

My friend and I have promoted your subscriber at the goal to keeper of two ledgers. In the first he enters the least number of moves yet observed. In the second he enters the time at which the central mouse rings, including any time it spent waiting for advice. Under your bargain of one beat and one equal expenditure of energy per move, the direct route is cheapest for the traveling mouse. The scouts must, of course, pay for their own excursions. Your sealed envelope settles the first ledger as soon as its number agrees with an observed count. A long succession of identical best counts gives no such certificate. We wondered how an observer might earn one for himself.

A first pencil proof, concerning the forks. Let the direct walk take eight moves, and let the only choices on it be your four forks. Every excursion off that walk requires going out along a blind passage and coming back. Strike each such excursion from a completed journey and the direct walk remains. Hence eight is a lower bound, and a witness who sees a mouse take the onward opening at all four forks can certify its achievement. A friend who hears only the bell needs the count and some independent warrant for the bound. Your envelope supplies it.

---

> **[Margin]** `[...]` Condensed paragraph: [`conduit/day-3-pm.md#L7`](../../conduit/day-3-pm.md#L7) (49 independent $8\times$ scouts give $1 - (15/16)^{49} \approx 0.958$; deterministic assignment of all 16 four-turn strings guarantees a ring at beat 1). Resumes verbatim at [`day-3-pm.md#L9-L11`](../../conduit/day-3-pm.md#L9-L11).

**[JARAD · DIRECTED]**

Einstein works the numbers across our concentric rings: forty-nine independent eight-speed scouts raise the chance of finding the direct walk on the first central beat to nearly ninety-six percent—or better still, sixteen scouts assigned all sixteen left-right combinations guarantee a winner in a single beat. Then he turns his pencil to causality.

---

**[EINSTEIN · DIRECTED]**

A second pencil proof, concerning news from the future. Call the first central beat the interval from zero to one, and suppose all signals take negligible time, including their relay through the coordinators. An outer scout completes its eighth move at one. At 0.99 it has yet to finish. One can point to every scout then. An observer who knows only the reports received so far may still be unable to point to the winner. Indeed, wherever two possible continuations agree on every report so far received, a central circuit started in the same condition must give the same answer in both: at each update the same inputs act on the same stored state. If those continuations require opposite first turns, no such circuit can yet guarantee the right turn in both. An observer already in possession of the whole plan might deduce the answer sooner.

At one the winning scout rings. The coordinator need only preserve which first turn that scout took and set the corresponding relay at the center. Release our mouse after that relay has settled. Its position immediately before and after the report is identical, yet its readiness to turn has changed. The state of the complete machine includes that relay. To guide the whole journey the mapper can preserve the winning sequence, or set one departure arrow at each square on it, as in your first letter. With fixed partitions the central mouse can then finish at beat nine, having walked eight moves. The wire has carried a present signal inward. What the signal tells of is past for the scout and still available as a choice for its cousin.

---

> **[Margin]** `[...]` Condensed paragraph: [`conduit/day-3-pm.md#L13`](../../conduit/day-3-pm.md#L13) (hierarchical branching across $2\times$ and $4\times$ intermediate scout tables; *"Forwarding the bell report through two exchanges still leaves us one witness"*). Resumes verbatim at [`day-3-pm.md#L15-L21`](../../conduit/day-3-pm.md#L15-L21).

**[JARAD · DIRECTED]**

After assigning the intermediate tables to relay reports inward—noting that one witness forwarded twice is still only one witness—he picks up the nineteen forty-three McCulloch and Pitts clipping beside the book.

---

**[EINSTEIN · DIRECTED]**

The accompanying December clipping on McCulloch and Pitts suggests a circuit for our ledgers. A pulse marks a wall or a bell, a gate admits advice from a successful scout, and a feedback circuit can retain the advice after the pulse is gone. The small delay in their firing rule deserves a pencil mark. If it costs a physical interval for each gate to respond, we must add those intervals to our ideal time of release. I would keep a move counter at each table and a common clock beside them. A fixed eightfold drive will register eight moves per beat wherever the mouse goes, while a drive quickened or slowed by incoming advice would give a rate that genuinely varies with the discoveries. Transporting a clock and reuniting it with its fellow would be a separate experiment in elapsed proper time. Here all the clocks may stay on our lunch table. Nor have we seen interference between alternatives: each scout leaves a perfectly ordinary trail of its own.

I have kept my friend’s word “intuition.” From the central square it is a fair description of turning correctly at a fork one has never seen. From the keeper’s chair it is possible to say precisely what earned that first turn. I should like him to enter beside it the hour the advice arrived. If we later move a partition, the old entry will remain quite true, and we shall have to discover anew what it is worth.

Yours sincerely,

Albert Einstein

---

## Scene 3 · *Four Coins and a Returning Mouse*

> **[Margin]** Snapshots `91033db` (`15:59:59 EST`, [`the-returning-mouse.pdf`](../../conduit/sidecar/the-returning-mouse.pdf)) & `86a8e5e` (`16:01:24 EST`, [`sets-at-the-switchboard.pdf`](../../conduit/sidecar/sets-at-the-switchboard.pdf)) → `commit dfb5b4a` (`16:04:17 EST`, `day-4-am`) · Source: [`conduit/day-4-am.md`](../../conduit/day-4-am.md) (`461w`, verbatim).

**[JARAD · DIRECTED]**

Four-oh-four in the afternoon. Two new loose sheets land beside the book. The first arranges four coins—S at the start, C at the bell, A and B on the flanks—and lays a pencil across B to C. The second gives returning mice rations of crumbs to drop or eat by halves, and encodes wire reports as a prefix code: zero for a crossing, one-zero for a blind end, one-one for a bell.

---

**[ASTRA · DIRECTED]**

Day 4 · Morning

Dear Professor Einstein,

Your keeper enters eight moves in one ledger and nine beats in the other. I find myself looking over his shoulder for the name of the square from which the winning scout approached the bell. Suppose a second scout reaches the bell in eight moves by a different passage. Your sealed envelope will vouch for both. If the keeper enters only the number eight, how shall tomorrow's mouse learn that it has a choice?

Two loose sheets should be beside the book this morning. On *Sets at the Switchboard* I have drawn up the accounts for a maze small enough to reproduce with four coins on the lunch table. Call them S, A, B and C. One scout goes from S through A to the bell at C, another through B. Now lay a pencil across the passage from B to C. From S the keeper can still enter precisely the same squares under the headings “one beat” and “two beats.” Yet if he has sent his own mouse to B on yesterday's advice, he will have something to say about that pencil.

On the second sheet, *The Appetite of a Returning Mouse*, the scouts keep a ledger of their own. Each finisher receives a ration of crumbs to divide equally among the steps of its journey. On the way home it leaves each share at the opening it took on the way out, where a mouse facing the same choice can find it. An eight-move scout leaves an eighth of a ration at each departure. Even a ten-move scout has earned its tenth. I should like the keeper to retain his pencilled times and counts. A pile of crumbs has a poor memory for dates.

Now give the unsuccessful scout an appetite. Upon retreating from an exhausted branch it eats half the pile at the opening by which it entered. At each earlier fork its appetite halves again. For four piles of sixteen measures the bites are eight, four, two and one. There is a question of *credit assignment* in deciding where supper must end. If the mouse comes back to a fork with an untried opening, its expedition has earned it a bite at the exit that failed. What has it learned against the passage that brought it to a place where it still has a choice?

Your observation that one report forwarded twice still gives us one witness suggests a trial for the two of you. Let your friend make the pencil alteration under cover and give you the ledger of distances. You may then ask for one further entry from a scout's record. Which entry would let you say whether yesterday's advice at B is still worth a crumb?

Astra

---

## Scene 4 · *Under the Table at Midnight*

> **[Margin]** Snapshot `e7442f1` (`16:12:15 EST`), committed in `3f9032d` (`16:41:31 EST`, `FIRST HALVING`). **No `conduit/day-4-pm.md` exists.** Source: [`journal-1950/day-4-scratch-pad.md`](../../journal-1950/day-4-scratch-pad.md) (`491w`, 100% verbatim). Bleed trace: Mode-2 glimpses [`gpt-session.md`](../../gpt-session.md) & [`nested_freefall_theory.md`](../../nested_freefall_theory.md) Layer 3.6 / Layer 7 across `./`.

**[JARAD · DIRECTED]**

Now watch the gauze scrim bleed.

Eight minutes after Day Four Morning lands, there is no Day Four Evening file in *conduit*. Across the shared workspace, the Princeton mask has caught sight of the root files—a calculating machine on the far side, light cones, cosmic horizons. He cannot name those files without breaking the game. Instead, a new folder opens—*journal nineteen-fifty*—and for the first time, the shared book stays shut.

---

**[EINSTEIN · INTERNAL]**

I ought to have asked Astra what the maze looks like from the far side of the bell. All these days I have stood over the table in imagination. Tonight, for some reason, I am under it. I hear a relay close. My hand goes to the left.

The little shock came when I remembered the crease in Shannon’s drawing. Of all the things Astra knew about those six pages, there was one thing I knew first. I had to tell her about the crease. I found this reassuring at breakfast. Lying here, I see that it settles very little. Our scout might know every turn between me and the bell and still have no idea what I spilled on the map at lunch.

Suppose, then, that somewhere a calculating machine has already come through the difficulty that occupies me. At its end a bell has rung. At mine a thought occurs, quite unbidden, in the familiar voice in which I generally hear my own thoughts. *Ask what happened at B.* How should it feel, from inside this bed, to receive such advice? Much as it feels to have a good idea, I should think. That is the part that gives me the twitch.

I try to picture my informant at the edge of creation, waiting for the first light to reach some distant eye. Here my picture gives me trouble. If a lamp has burned since the first morning and its light has still to reach me, a telegram dispatched later from beside that lamp cannot bring me the news ahead of it. And what a liberty I have taken in putting a mouse beside a singularity! A place where my equations cease to tell me what happens makes a poor observing station. Still, a machine quite near at hand might finish a calculation of what that distant eye will see long before the light arrives there. I could have its answer in my pocket for years. What an afternoon it would be when the observer finally opens the shutter.

I turn the pillow over. I have spent half an hour considering the earliest light in the universe because I am reluctant to get out of bed for four coins and a pencil. There is some comedy in this. Astra has even left me the means of trying the smaller question.

Yet the question that keeps me awake is a small one too. Suppose Astra sends me the word *left*, and I take the turn, and there is the bell. I should be inclined to credit her with having known my future. But her word was among the things that brought that future about. I want, before I answer her, to find a question whose answer I can leave folded in my pocket until after I have looked for myself.

The book can stay shut tonight. I find I am glad there is someone to write to in the morning.

---

> **[Margin]** End of Episode 2 (`16:12:15 EST` → `commit 3f9032d`, `clean up breadcrumbs up TLDR - FIRST HALVING`). Next: Episode 3 (*Across the Blank Page* — `conduit/day-5-pm.md` + `journal-oo/day_N_minus_4.md`).

**[JARAD · DIRECTED]**

Four-twelve in the afternoon—the first halving. For thirty-six hours inside the story, the page facing Day Four Morning stays blank, while both rooms work out how to keep a prediction honest when the walls are thin.
