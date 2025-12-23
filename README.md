# 🧮 Solving Erdős Problems with AI

> *"In the last 21 days, everything changed. An AI called Aristotle solved a 40-year-old math problem. DeepSeek cracked another. And yesterday, I watched Fields Medalist Terence Tao use AI to check his own proofs. Mathematics just hit a tipping point."*

This repository contains the complete code from a 24-hour experiment: **three AI models, three unsolved Erdős problems, and one machine-verified proof**.

## 🌟 What Is This?

This isn't just code. This is a **glimpse into the future of mathematical discovery**.

We used **Lean 4**—a programming language where mathematical statements are code, and if the code compiles, the proof is correct. No ambiguity. No human error. The computer literally cannot accept a lie.

And now, **AI can speak this language**.

## 🎯 The Three Problems

### ✅ Problem 379: **THE WIN**
**Status:** Fully proved with zero `sorry` statements  
**What it proves:** For infinitely many n, there exists a prime power that divides all binomial coefficients C(n,k) where 1 ≤ k < n.

This is your **green checkmark moment**. A complete, machine-verified proof written with AI assistance.

### ❌ Problem 64: **THE $1,000 CHALLENGE**
**Status:** Still open (has `sorry`)  
**Bounty:** $1,000 from Paul Erdős  
**The conjecture:** Every graph with minimum degree ≥ 3 contains a cycle whose length is a power of 2.

Nobody has proven this since 1978. We tried. We failed. That `sorry` isn't a cheat—it's a marker of where human knowledge stops.

### 🎯 Problem 124: **THE ATTEMPT**
**Status:** Partial progress (lemma proved, main conjecture open)  
**The problem:** Can every large integer be represented as a sum of distinct powers from multiple bases?

We proved a key lemma showing the gcd condition is necessary, and made a serious attempt at the full conjecture using the "greedy gap" method.

## 🚀 Quick Start

### Prerequisites
- **Lean 4** installed ([Installation guide](https://leanprover-community.github.io/get_started.html))
- **Python 3** (for the runner script)
- Basic familiarity with terminal commands

### Installation

1. **Clone this repository:**
```bash
git clone https://github.com/llSourcell/Solving_Erdos_Problems_with_AI.git
cd Solving_Erdos_Problems_with_AI
```

2. **Install Lean dependencies:**
```bash
lake exe cache get   # Downloads Mathlib cache (this may take a few minutes)
```

3. **Build the project:**
```bash
lake build
```

If you see `Build completed successfully` with no errors, you're ready!

4. **Run the status checker:**
```bash
python3 scripts/run_agents.py
```

This will show you which problems are solved, which are open, and log the results to `runs.log`.

## 📁 Project Structure

```
erdos_ai/
├── ErdosAI/
│   ├── Problem379.lean      # ✅ The WIN - Fully proved
│   ├── Problem64.lean       # ❌ The FAIL - $1,000 bounty, still open
│   └── Problem124.lean       # 🎯 The ATTEMPT - Partial progress
├── scripts/
│   └── run_agents.py        # Status checker and logger
├── lean-toolchain           # Pins Lean version
├── lakefile.lean            # Project configuration
└── README.md                # This file!
```

## 🎓 Understanding the Code

### What is Lean 4?

Lean 4 is a **proof assistant**—a programming language designed for writing mathematical proofs. Think of it as a compiler for truth:

- If your code compiles → Your proof is correct
- If it doesn't compile → There's a logical error
- If you use `sorry` → You're admitting you don't have a proof yet

### Reading the Proofs

Each `.lean` file contains:
- **Comments** (lines starting with `/-` or `--`) explaining the problem
- **Definitions** of mathematical concepts
- **Theorems** stating what we're trying to prove
- **Proofs** (the `by` blocks) showing how we prove it

### The `sorry` Keyword

In Lean, `sorry` isn't an apology—it's a placeholder that means "I don't have a proof for this yet." A file with even one `sorry` is incomplete. Problem 379 has **zero** `sorry` statements. That's why it's special.

## 🔬 What Actually Happened?

### The Process

1. **Feed the problem to AI** (Claude, GPT, or Gemini)
2. **AI generates Lean code**
3. **Lean rejects it** (wrong imports, type mismatches, logical errors)
4. **Feed the error back to AI**
5. **Repeat** until Lean says yes

This loop happened **dozens of times** for each problem. The AI wasn't perfect—it made mistakes, hallucinated functions, and got confused. But with persistence, we got there.

### The Results

- **Problem 379:** Complete success. A fully verified proof.
- **Problem 64:** Honest failure. We formalized the conjecture but couldn't prove it.
- **Problem 124:** Partial breakthrough. We proved a lemma and made real progress.

## 🌍 Why This Matters

In 2020, writing a Lean proof like Problem 379 would have been a **research project**—months of work by a specialist.

In 2023, it would have taken **weeks** from someone who really knew what they were doing.

In 2025, we did it in a **day**.

The barrier to entry for serious mathematics just collapsed. You don't need to be a Fields Medalist. You need curiosity, stubbornness, and the patience to watch an AI fail seventeen times before it lands on something Lean will accept.

## 📚 Resources

- **Learn Lean 4:** [leanprover-community.github.io/learn.html](https://leanprover-community.github.io/learn.html)
- **Erdős Problems:** [erdosproblems.com](https://www.erdosproblems.com/)
- **Mathlib Documentation:** [leanprover-community.github.io/mathlib4_docs/](https://leanprover-community.github.io/mathlib4_docs/)
- **Terence Tao's Blog:** [terrytao.wordpress.com](https://terrytao.wordpress.com/)

## 🤝 Contributing

Found a bug? Want to improve a proof? Have an idea for another Erdős problem to tackle?

1. Fork this repository
2. Create a branch (`git checkout -b feature/amazing-improvement`)
3. Make your changes
4. Commit (`git commit -m 'Add amazing improvement'`)
5. Push (`git push origin feature/amazing-improvement`)
6. Open a Pull Request

## 💡 What's Your Problem?

There are **hundreds** of unsolved Erdős problems. Thousands of open conjectures across number theory, combinatorics, and graph theory.

Some are out of reach for decades. But some of them—especially structured special cases like Problem 379—might be one determined human and one AI away from falling.

**The tools are ready. The problems are waiting.**

## 📺 Watch the Video

This repository accompanies the video: *"Math Just Hit a Tipping Point: AI Solved a 40-Year-Old Problem"*

[Link to video will be added here]

## 📄 License

This project is open source and available under the MIT License.

## 🙏 Acknowledgments

- **Paul Erdős** for leaving behind these beautiful problems
- **The Lean community** for building an incredible tool
- **Terence Tao** for showing us what's possible
- **The AI teams** at Anthropic, OpenAI, and Google for building the models that made this possible

---

**Remember:** Every unsolved problem was once considered impossible. Right up until someone—or something—solved it.

**What problem will you tackle next?**
