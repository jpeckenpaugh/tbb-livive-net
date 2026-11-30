AN INTRODUCTION TO THE LISP 1.5 PROGRAMMING SYSTEM
A Technical Overview of Symbolic List Processing for Researchers in Artificial Intelligence, Formal Logic, and Non-Numerical Computation

I. Beyond Numerical Calculation: The Purpose of LISP

Throughout the first two decades of electronic digital computing, programming systems were conceived almost exclusively as engines for rapid arithmetic. Languages such as FORTRAN and ALGOL excel at evaluating algebraic formulas over fixed arrays of floating-point numbers, yet they prove clumsy and rigid when applied to problems of symbolic manipulation—such as proving theorems in mathematical logic, differentiating algebraic expressions, translating natural languages, or simulating heuristic human problem-solving.
Developed beginning in 1958 by Professor John McCarthy and his associates in the Artificial Intelligence Group at the Massachusetts Institute of Technology (and codified in the widely distributed LISP 1.5 manual for the IBM 7090 and 7094 computers), LISP—standing for LISt Processor—approaches computation from an entirely different mathematical foundation.
Rather than manipulating fixed words of numerical storage through step-by-step imperative assignments, LISP operates upon symbolic expressions of arbitrary size and dynamically changing structure. Grounded in Alonzo Church’s lambda calculus and recursive function theory, LISP unifies data and program instructions into a single universal notation, enabling routines to construct, inspect, modify, and execute other routines as naturally as an algebraic system manipulates equations.

II. Symbolic Expressions: Atoms and Lists

All data and all programs in LISP are represented as S-expressions (Symbolic Expressions), constructed recursively from two elementary building blocks: atomic symbols and dotted pairs.

1. Atomic Symbols (Atoms)

An atom is an indivisible string of alphanumeric characters (or a signed integer or floating-point number), such as A, X1, PLUS, NIL, T, or 42. Each non-numeric atom is stored uniquely in central core memory on an object list (OBLIST) and possesses a property list (P-list) capable of holding its print name, numerical value, functional definition, or arbitrary descriptive attributes.

2. Dotted Pairs and List Notation

Two S-expressions e₁ and e₂ may be joined together by the fundamental pairing operation to form a dotted pair, written (e1 . e2). In the binary-word architecture of the IBM 7090, each pair occupies a single 36-bit storage word divided into two 15-bit pointer fields:
• The Address field (the left half, accessed via CAR), pointing to e₁.
• The Decrement field (the right half, accessed via CDR), pointing to e₂.
Because nested dotted pairs such as (A . (B . (C . NIL))) become cumbersome for human readers, LISP provides an abbreviated list notation:
lisp
(A B C)
Use code with caution.
By convention, the special atom NIL terminates every proper list (and simultaneously represents the empty list () and the logical truth value False, whereas T represents True). Lists may be nested to any arbitrary depth—for example:
lisp
(PLUS (TIMES X 2) (EXPT Y 3))
Use code with caution.
This nested list represents the algebraic expression 2x + y³ as a branching tree structure in core memory, requiring no advance declaration of array bounds or storage dimensions.

III. The Five Elementary Primitives

Remarkably, the entire edifice of symbolic list processing rests upon just five elementary functions:

Primitive	Meaning & Operation	Example (X = (A B C))	Result
CAR	Contents of the Address part of Register — yields the first element (head) of a non-empty list.	(CAR X)	A
CDR	Contents of the Decrement part of Register — yields the remainder (tail) of the list after removing its first element.	(CDR X)	(B C)
CONS	Construct — allocates a fresh storage word to prepend a new head element onto an existing list.	(CONS (QUOTE D) X)	(D A B C)
ATOM	Predicate — returns T if its argument is an atomic symbol, and NIL if it is a composite list.	(ATOM X)	NIL
EQ	Predicate — returns T if two atomic arguments refer to the identical symbol in core memory.	(EQ (CAR X) (QUOTE A))	T

Through compositions of CAR and CDR—abbreviated as CADR (the second element, i.e., CAR of CDR), CADDR (the third element), and so forth—a LISP routine can navigate directly to any branch of a complex symbolic tree.

IV. Functional Evaluation, QUOTE, and LAMBDA

Unlike conventional algebraic languages in which commands mutate storage registers in sequence, a LISP program consists primarily of function definitions written in prefix Cambridge Polish notation, where the function name precedes its arguments inside parentheses: (F ARG1 ARG2).

1. The Evaluation Rule and QUOTE

When the LISP supervisor evaluates a list (F A1 A2), it first evaluates each argument A1 and A2 before passing their values to function F. Consequently, to treat a symbol or list literally as data rather than as an expression to be evaluated, the programmer shields it with QUOTE:
lisp
(CAR (QUOTE (ALPHA BETA GAMMA)))  ==>  ALPHA
Use code with caution.
Without QUOTE, the evaluator would mistakenly attempt to apply a function named ALPHA to arguments BETA and GAMMA.

2. Conditional Expressions (COND)

In place of the IF ... THEN ... GOTO branches of FORTRAN, LISP employs McCarthy’s conditional expression COND, consisting of a sequence of (predicate expression) pairs:
lisp
(COND (p1 e1) (p2 e2) ... (pn en))
Use code with caution.
The system evaluates predicates p1, p2, ... from left to right until it encounters the first predicate whose value is non-NIL (true), whereupon it evaluates and returns the corresponding expression ei.

3. Anonymous Functions (LAMBDA) and Recursion (LABEL / DEFINE)

Borrowing directly from Church’s calculus, LISP denotes an unnamed function of formal parameters (X Y) by a lambda expression:
lisp
(LAMBDA (X Y) (CONS (CAR X) (CDR Y)))
Use code with caution.
To bind a functional definition permanently to a symbolic name on the OBLIST—and to allow a function to invoke itself recursively—the user supplies definitions via the pseudo-function DEFINE. Consider the classic recursive definition of APPEND, which joins two lists X and Y into a single list:
lisp
DEFINE ((
  (APPEND (LAMBDA (X Y)
    (COND ((NULL X) Y)
          (T (CONS (CAR X) (APPEND (CDR X) Y))))))
))
Use code with caution.
Notice how cleanly this mathematical specification mirrors inductive proof: if X is empty (NULL X), the result is simply Y; otherwise, the first element of X is CONSed onto the result of recursively appending the remainder of X to Y.

V. Program-as-Data and the Universal EVAL Function

Perhaps the most profound theoretical achievement of LISP 1.5—and the quality that sets it apart from every contemporary programming system—is that LISP programs are themselves ordinary S-expressions.
Because a function definition is merely a parenthesized list of atoms (LAMBDA, COND, CAR, CONS), a LISP routine can construct a brand-new list representing a valid LISP expression and immediately execute it via the universal function EVAL. Indeed, McCarthy demonstrated in the LISP 1.5 Programmer’s Manual that the entire operational semantics of the LISP interpreter can be written cleanly in LISP itself in roughly half a page of EVAL and APPLY definitions—serving simultaneously as a formal mathematical definition of the language and the blueprint for its machine-code implementation.
(Note: While pure LISP relies exclusively on functional recursion, LISP 1.5 also provides the PROG feature—incorporating local variables, SETQ assignment, GO labels, and RETURN—for situations where iterative loops or sequential input/output prove more convenient.)

VI. Dynamic Storage Management and Garbage Collection

Because symbolic lists expand, branch, and contract unpredictably during theorem proving or algebraic simplification, a programmer cannot allocate fixed memory tables in advance. LISP 1.5 solves this problem automatically through a Free-Storage List and Garbage Collection:
1. Free-Storage Allocation: At initialization, all unused core memory words are linked together into a single chain called the Free-Storage List. Every call to CONS detaches the first available word from this chain to hold a new dotted pair.
2. Automatic Garbage Collection: As abandoned intermediate lists are discarded during recursion, active pointers cease to reference them. When the Free-Storage List is finally exhausted, computation pauses automatically while a garbage collector routine sweeps through core memory in two phases: first tracing and marking every word reachable from active system registers and the OBLIST, and second reclaiming all unmarked words back onto the Free-Storage List before resuming execution seamlessly.

VII. Operation and Current Applications (circa 1965)

In typical installation practice on the IBM 7090/7094 (and increasingly on interactive time-sharing consoles such as MIT’s Compatible Time-Sharing System, CTSS, and Bolt Beranek and Newman’s PDP-1 systems), the LISP 1.5 supervisor operates via a continuous read-eval-print cycle: reading an S-expression from punched cards or a console typewriter, evaluating the specified function, and printing the resulting S-expression. For production speed, the LISP compiler translates critical S-expression definitions directly into native IBM 7090 machine instructions (LAP — LISP Assembly Program), achieving a ten- to forty-fold increase in execution velocity while retaining full compatibility with interpreted routines.
By 1965, LISP has established itself as the lingua franca of non-numerical computation, powering landmark programs such as James Slagle’s SAINT (Symbolic Automatic Integrator), Daniel Bobrow’s STUDENT (natural-language algebra problem solver), and Stanford’s theorem-proving and heuristic search investigations—demonstrating that electronic computers are as capable of manipulating abstract concepts as they are of crunching numbers.
