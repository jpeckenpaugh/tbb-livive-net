AN INTRODUCTION TO THE BASIC PROGRAMMING SYSTEM
A Non-Technical Guide for Students, Engineers, and Commercial Users of Time-Sharing Teletypewriter Terminals

I. The Purpose of BASIC and the Time-Sharing Revolution

For the past decade, access to electronic digital computers has remained largely restricted to full-time mathematical specialists and trained systems programmers. Under conventional "batch processing" methods, a user must punch a problem onto a deck of eighty-column Hollerith cards, deliver the deck to a closed computation center, and wait hours—or even days—for a high-speed line printer to return the results. A single misplaced comma or forgotten punctuation mark often invalidates the entire run, forcing the user to repunch cards and re-enter the queue.
In 1964, Professors John G. Kemeny and Thomas E. Kurtz of Dartmouth College introduced a fundamentally different approach to man-machine communication. Working in conjunction with the General Electric Company, they developed BASIC—an acronym for Beginner’s All-purpose Symbolic Instruction Code—specifically designed to operate within a time-sharing computing environment.
Under a time-sharing executive system (such as the Dartmouth Time-Sharing System or General Electric’s Mark I and Mark II networks), dozens of simultaneous users communicate directly with a central high-speed processor from remote Teletypewriter consoles (most commonly the ASR-33 Teletype) connected via ordinary voice-grade telephone lines and acoustic couplers. Because the central processor switches among terminals in fractions of a second, each operator enjoys the illusion of possessing an entire digital computer exclusively for personal use.
To match the immediacy of the Teletype terminal, BASIC eliminates the cumbersome declarations, rigid column alignments, and hardware-specific bookkeeping required by older algebraic languages such as FORTRAN or ALGOL. Instead, BASIC relies on a small vocabulary of ordinary English imperatives and standard algebraic notation, allowing a novice to write, debug, and execute a working program during a single half-hour session at the console.

II. Anatomy of a BASIC Program

Every BASIC program consists of a sequence of numbered statements. Unlike punched-card languages that rely on physical card order, BASIC uses explicit integer line numbers (typically ranging from 1 to 99999) to establish the logical sequence of execution and to permit effortless editing at the keyboard.
Programmers customarily number lines in increments of ten (10, 20, 30, and so forth). This convention allows new statements to be inserted between existing steps simply by typing an intermediate line number. To alter an existing line, the operator merely types the same line number followed by the corrected text; to delete a line, the operator types the line number alone followed by a carriage return.
Every statement follows a uniform grammatical structure:
[Line Number] [KEYWORD] [Expression or Parameter List]
Consider a brief routine designed to convert temperatures from degrees Fahrenheit to degrees Celsius:
basic
10 REM FAHRENHEIT TO CELSIUS CONVERSION ROUTINE
20 PRINT "ENTER TEMPERATURE IN FAHRENHEIT";
30 INPUT F
40 LET C = (5 / 9) * (F - 32)
50 PRINT F; "DEGREES FAHRENHEIT EQUALS"; C; "DEGREES CELSIUS"
60 GOTO 20
70 END
Use code with caution.
Notice several fundamental characteristics of the language illustrated in this example:
• No Variable Declarations: The programmer does not need to inform the compiler in advance whether F or C will hold whole integers or fractional decimal numbers. All numeric variables in standard BASIC are automatically stored in floating-point representation (typically carrying six to nine significant digits of precision).
• Restricted Variable Naming: Standard Dartmouth BASIC permits single letters (A through Z) or a single letter followed by a single decimal digit (A0 through Z9), yielding 286 distinct scalar numeric variable names. Later commercial extensions also support alphanumeric string variables, denoted by appending a dollar sign (A$, N$), capable of storing text characters such as names or labels.
• Standard Algebraic Operators: Arithmetic is written on a single horizontal line using five standard symbols:
	• + (Addition)
	• - (Subtraction)
	• * (Multiplication — always written explicitly; 2X must be written 2 * X)
	• / (Division)
	• ^ or ↑ (Exponentiation, depending on the Teletype character set)
• Terminal END Statement: Every program must conclude with an END statement carrying the highest line number in the routine, signaling the compiler that no further source statements follow.

III. The Core Vocabulary of Standard BASIC

One of the principal virtues of BASIC is its economy of vocabulary. Fewer than twenty English keywords suffice to construct sophisticated numerical algorithms, business simulations, and statistical analyses.

1. Assignment and Annotation

• LET: Assigns the evaluated result of an arithmetic expression on the right side of the equals sign to the variable named on the left. It is vital to recognize that LET X = X + 1 is not an algebraic equation, but a dynamic command instructing the central processor to fetch the current value of X, add one to it, and store the new sum back into location X.
• REM (Remark): Permits the programmer to insert explanatory English commentary directly into the listing. The BASIC translator ignores all text following REM, treating the line purely as documentation for human readers.

2. Input and Output Operations

• READ and DATA: For problems involving fixed tables of numbers, values are embedded within the program using one or more DATA statements. When the processor encounters a READ statement, it sequentially fetches the next available values from an internal data block assembled from all DATA lines in the program. RESTORE resets the internal pointer back to the first DATA item.
• INPUT: Enables conversational computing. When INPUT is reached during execution, the Teletype prints a question mark (?) and halts, awaiting numbers typed directly by the operator at the keyboard before continuing.
• PRINT: Transmits numbers, text literals enclosed in quotation marks, or calculated expressions to the Teletype paper roll. Separating items with a comma advances the print carriage to the next preset 15-column tab zone, automatically aligning neat tabular columns. Separating items with a semicolon packs output closely together.

3. Transfer of Control and Decision-Making

By default, the central processor executes statements strictly in ascending order of their line numbers. To construct repetitive calculations or respond to varying data, BASIC provides three control mechanisms:
• GOTO: Transfers execution unconditionally to the specified line number (e.g., 60 GOTO 20).
• IF ... THEN: Evaluates a relational comparison (=, <, >, <=, >=, or <> for "not equal"). If the condition holds true, control jumps immediately to the line number specified after THEN; otherwise, execution proceeds normally to the next sequential line.
• GOSUB and RETURN: Provides modular subroutine capability. GOSUB 500 transfers control to a reusable block of statements starting at line 500 while remembering the point of departure. When the subroutine completes its work and encounters RETURN, control automatically resumes at the line immediately following the GOSUB call.

4. Automated Loops (FOR and NEXT)

Because iterative counting loops occur constantly in numerical work, BASIC supplies a paired construct that handles loop initialization, incrementing, and termination automatically:
basic
100 FOR I = 1 TO 10 STEP 2
110 PRINT I, I ^ 2, SQR(I)
120 NEXT I
Use code with caution.
In this block, the control variable I begins at 1, executes the body through line 110, and increments by 2 upon reaching NEXT I until I exceeds 10. If the STEP clause is omitted, an increment of 1 is assumed. Loops may be nested cleanly one inside another, provided their ranges do not overlap.

IV. Built-In Functions, Arrays, and Matrix Operations

To spare users from programming common transcendental formulas from scratch, the BASIC library incorporates standard mathematical functions invoked directly within any expression:

Function	Mathematical Meaning
SIN(X), COS(X), TAN(X)	Trigonometric functions (X expressed in radians)
ATN(X)	Arctangent of X in radians
EXP(X)	Natural exponential \(e^{X}\)
LOG(X)	Natural logarithm \(\ln(X)\)
ABS(X)	Absolute value \(\vert{}X\vert{}\)
SQR(X)	Positive square root \(\sqrt{X}\)
INT(X)	Largest integer not greater than X
RND(X)	Generates a pseudo-random decimal between 0 and 1

Users may also define custom single-line functions using the DEF FN statement (for example, 10 DEF FNA(X) = X^3 + 2*X - 5).

Subscripted Variables and the DIM Statement

When handling lists or tables of related figures, programmers employ one-dimensional vectors (A(1), A(2)) or two-dimensional arrays (B(1,1) through B(10,10)). BASIC automatically reserves storage for subscripts up to 10 without explicit declaration; larger tables require a DIM (Dimension) statement, such as 10 DIM X(100), M(25,25), so the executive system can allocate sufficient core memory.

Advanced Matrix Extensions (MAT)

One of the most celebrated features of Dartmouth BASIC (beginning with the Fourth Edition in 1967–1968) is its native suite of MAT (Matrix) commands. Entire two-dimensional arrays can be read, printed, added, multiplied, transposed, or inverted with single statements—tasks that otherwise require dozens of nested loops in competing languages:
basic
10 DIM A(3,3), B(3,3), C(3,3)
20 MAT READ A, B
30 MAT C = A * B
40 MAT C = INV(C)
50 MAT PRINT C
Use code with caution.

V. Operating a Time-Sharing Session: System Commands

Unlike batch systems where control cards are separated from program decks, a BASIC terminal operates in an immediate conversational mode. Commands typed without a leading line number are not stored as part of the program; instead, they instruct the time-sharing monitor to perform an immediate supervisory action:
• NEW: Clears the user's active working area in core memory and prompts for a new program name.
• OLD: Retrieves a previously saved program from magnetic disk or drum storage into the active workspace.
• LIST: Prints a clean, sequentially ordered copy of all statements currently stored in the workspace onto the Teletype roll (and punches a paper-tape copy if the local tape punch is switched on).
• RUN: Compiles the source statements in the workspace into machine instructions and begins immediate execution. Note that unlike purely interpretive desk calculators, Dartmouth BASIC compiles the entire workspace in a single rapid pass before execution begins, achieving execution speeds comparable to compiled FORTRAN.
• SAVE: Copies the active workspace onto central secondary storage for future sessions.
• BYE or GOODBYE: Terminates the telephone connection, logs the elapsed central processor time and terminal connect time for accounting, and releases the communications port.

VI. Significance and Future Outlook

In the six years since its inception at Dartmouth, BASIC has spread rapidly across universities, secondary schools, engineering laboratories, and commercial time-sharing bureaus across North America and Europe. Hardware manufacturers such as Digital Equipment Corporation (on its PDP-8 and PDP-11 minicomputers) and Hewlett-Packard (on its HP 2000 time-shared systems) have adopted BASIC as their flagship interactive language.
By stripping away the syntactic barriers between human thought and machine execution, BASIC has demonstrated that computation need not remain an esoteric priesthood. Whether calculating orbital trajectories, simulating economic models, or introducing high-school students to algorithmic reasoning, BASIC stands as the clearest proof yet that the digital computer can serve as an everyday intellectual utility—as accessible and responsive as a slide rule or a telephone.
