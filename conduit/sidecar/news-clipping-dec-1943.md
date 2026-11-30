CHICAGO SCIENTISTS REDUCE HUMAN BRAIN TO PURE LOGIC
New Mathematical Paper Maps Nervous System as Network of "All-or-None" Electrical Switches; Hints at Thinking Machines
CHICAGO, Dec. 1943 — In a dense, thirteen-page treatise published this month in the Bulletin of Mathematical Biophysics, two University of Chicago researchers have accomplished what philosophers and physicians have debated for centuries: they have translated the tangled web of the human nervous system into the cold, exact language of symbolic logic.
Dr. Warren S. McCulloch, a neuropsychiatrist at the Illinois Neuropsychiatric Institute, and Walter Pitts, a twenty-year-old mathematical prodigy, contend that the brain operates not through mysterious vital humors, but as a vast, interlocking switchboard of discrete binary decisions.
Their paper, "A Logical Calculus of the Ideas Immanent in Nervous Activity," demonstrates that every thought, memory, and reflex can be reduced to propositions of truth and falsehood—represented physically by whether a microscopic nerve cell fires or remains silent.

The "All-or-None" Switchboard

Drawing upon recent physiological discoveries regarding the "all-or-none" law of nervous impulses, McCulloch and Pitts model each neuron as a simple relay unit operating in discrete ticks of time. A nerve cell either discharges an electrical impulse (assigned the logical value 1, or True) or it does not (0, or False).
To bridge biology and mathematics, the authors establish five foundational physical assumptions governing any neural net:
1. Binary Activity: The activity of any neuron is an "all-or-none" process.
2. Threshold Summation: A certain fixed number of synapses must be excited within a brief period of latent addition to excite a neuron at any time, and this number is independent of previous activity and position on the neuron.
3. Synaptic Delay: The only significant delay within the nervous system is the synaptic delay—taken as one uniform unit of time (t).
4. Absolute Inhibition: The activity of any inhibitory synapse absolutely prevents excitation of the neuron at that time, regardless of how many excitatory signals arrive simultaneously.
5. Fixed Structure: The structure of the net does not change with time.

Technical Specification: The Threshold Firing Rule

Under the McCulloch-Pitts calculus, the state of any neuron i at time t + 1 is determined strictly by the signals arriving from connected neurons at time t. Using the logical notation of Bertrand Russell and Alfred North Whitehead’s Principia Mathematica, the authors express the firing condition of a neuron \(N_{i}\) with threshold θ as:
\(N_{i}(t+1)\equiv \left(\sum _{j=1}^{n}w_{ij}N_{j}(t)\ge \theta \right)\land \neg I_{i}(t)\)
Where:
• \(N_j(t) \in \{0, 1\}\) denotes whether an incoming excitatory neuron j fired at time t.
• \(w_{ij}\) represents the number of excitatory end-bulbs (synapses) from neuron j terminating on neuron i.
• θ is the fixed firing threshold of neuron i.
• \(I_i(t) \in \{0, 1\}\) represents the presence of an active inhibitory signal at time t.

Proof by Construction: Logic Gates Built of Living Tissue

To prove that a physical network of cells can execute any deductive reasoning, McCulloch and Pitts construct elementary logical operators out of idealized neurons:
• Logical Conjunction ("AND"): Consider a neuron N₃ with a threshold θ = 2, receiving one excitatory synapse each from input neurons N₁ and N₂. Because neither N₁ nor N₂ alone can reach the threshold of 2, N₃ fires at time t + 1 if and only if both N₁ and N₂ fired simultaneously at time t:
\(N_{3}(t+1)\equiv N_{1}(t)\land N_{2}(t)\)
• Logical Disjunction ("OR"): If the threshold of N₃ is lowered to θ = 1, a single impulse from either N₁ or N₂ suffices to trigger a discharge:
\(N_{3}(t+1)\equiv N_{1}(t)\lor N_{2}(t)\)
• Logical Negation ("AND NOT"): By routing an excitatory fiber from N₁ (threshold θ = 1) alongside an inhibitory fiber from N₂ onto N₃, the output fires at t + 1 only when N₁ is active and N₂ is silent:
\(N_{3}(t+1)\equiv N_{1}(t)\land \neg N_{2}(t)\)

Reverberating Loops and the Turing Equivalence Theorem

Where nets contain no closed loops, McCulloch and Pitts prove that every neural circuit corresponds directly to a static formula in propositional logic. However, by introducing regenerative loops—circuits where a neuron’s output feeds back into its own earlier pathway—a network gains the capacity for memory, sustaining a circulating impulse indefinitely without external stimulation.
Most remarkably, the Chicago team proves that a neural network equipped with such regenerative loops and an external tape mechanism is mathematically equivalent to the universal computing machine proposed in 1936 by the British mathematician Alan Turing. As the authors note in their concluding theorem, "every net, if furnished with a tape, scanners connected to afferents, and suitable efferents to perform the necessary motor-operations, can compute only such numbers as can a Turing machine"—and conversely, any number computable by a Turing machine can be computed by a net of threshold neurons.
While engineers in Washington and London are presently occupied with vacuum-tube calculators for ballistics and codebreaking, Dr. McCulloch and Mr. Pitts have quietly handed the postwar world a blueprint for building an artificial brain out of ordinary electrical relays.

