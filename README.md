# 🩺 FieldMedic: A Rule-Based Expert System for Immediate First Aid in War Zones

[![CLIPS](https://img.shields.io/badge/Engine-CLIPS-red.svg)](http://www.clipsrules.net/)
[![Python](https://img.shields.io/badge/GUI-Python%20%2F%20Tkinter-blue.svg)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](#license)

## 📌 Overview

FieldMedic is a **forward-chaining expert system** built in **CLIPS** that delivers offline, context-aware first aid guidance for civilians in war zones and other resource-limited settings — environments where trained medical help and internet access are unavailable. The system takes five real-time inputs (injury type, bleeding severity, consciousness, available resources, environment) and reasons over **30+ hand-engineered production rules** to return medically-grounded, step-by-step instructions in under 10 seconds.

This project was as much an exercise in **knowledge engineering and system evaluation** as it was in software development — every rule was derived from authoritative first aid references (WHO guidance, the Band-Aid First Aid Handbook) and validated through structured testing with real users.

## 🧠 Why This Project Stands Out

- **Symbolic AI, not just ML** — demonstrates fluency in classical AI techniques (production rules, forward chaining, conflict resolution via salience) that remain foundational to explainable, auditable decision-support systems in safety-critical domains like healthcare
- **Genuine requirements-to-deployment thinking** — inputs, rule structure, and interaction design were all shaped by a real constraint set: offline-only, non-expert users, life-or-death stakes, <10-second response time
- **Rigorous, honest evaluation** — the system wasn't just built and shipped; it was benchmarked against a defined success threshold (80%) using both scripted test cases and a **17-participant user study** with a validated 7-point Likert instrument
- **Transparent about limitations** — the write-up candidly documents a real integration blocker (the `clipspy` bridge between CLIPS and Python didn't work as planned) and explains the fallback architecture, rather than glossing over it — a trait recruiters specifically look for in engineering maturity

## ⚙️ How It Works

**Architecture:** `User Input → Fact Assertion (CLIPS working memory) → Rule Matching → Salience-Ranked Firing → Guidance Output → Interactive Follow-Up`

- **Knowledge representation:** A `deftemplate` models each patient case across 5 slots (`injury`, `bleeding`, `conscious`, multislot `resources`, `environment`); additional templates support multi-turn follow-up state (e.g. `frostbite-check`, `poison-intake`)
- **Rule base:** 30+ `defrule` productions covering gunshot wounds, blast trauma, fractures, burns (thermal & chemical), frostbite, heatstroke, choking, poisoning, and shock — each an IF–THEN mapping from asserted facts to validated first aid actions
- **Conflict resolution:** `salience` levels control rule firing order (e.g. safety disclaimer fires first at salience 200; default fallback fires last at salience -10), ensuring critical checks always take priority
- **Branching / interactive logic:** Certain scenarios (unconscious frostbite victim, unknown poisoning) trigger **follow-up questions mid-inference** — the system asserts a new fact based on the live response and re-evaluates, mimicking real clinical triage decision trees rather than a flat lookup table
- **Safety-by-design:** A mandatory disclaimer/licensed-medic check runs before any advice is given, and an explicit default rule ensures the system never fails silently when no rule matches
- **Prototype GUI:** A standalone Python/Tkinter interface was built to validate the intended user experience and input flow for a future fully-integrated version

## 📊 Evaluation & Results

| Metric | Score | Target |
|---|---|---|
| Bench testing (scripted scenarios vs. Band-Aid Guide protocols) | 100% correct rule firing | — |
| Field/GUI usability score (7-point Likert, n participants) | **84%** (23.5/28) | ≥80% |
| Field/GUI accuracy score | **86%** (24.1/28) | ≥80% |
| Questionnaire (17 users, 10-question Likert survey) | Avg. 5.65–6.00 / 7 | — |

The system exceeded its own pre-defined 80% success threshold on both accuracy and usability, with the highest-rated dimension being recommendation accuracy — validating the rule engineering approach even under time and resource constraints.

## 🛠️ Tech Stack

`CLIPS (C Language Integrated Production System)` · `Python` · `Tkinter` · Forward-chaining inference · Rule-based knowledge engineering · Likert-scale user evaluation design

## 📁 Repository Structure

```
├── feildmedic_rules.bat     # Full CLIPS rule base (templates, rules, salience, I/O logic)
├── feildmedic.py            # Python/Tkinter GUI prototype
├── Documentation Report.docx # Full write-up: methodology, evaluation, results, references
└── README.md
```

## 🚀 Running the Project

**CLIPS engine (full rule-based reasoning):**
1. Install the [CLIPS IDE](https://sourceforge.net/projects/clipsrules/)
2. Open CLIPS → `Environment` → `Load Batch` → select `feildmedic_rules.bat`
3. Answer the prompts (licensed medic check, injury type, bleeding, consciousness, resources, environment) — the system will infer and print first aid guidance

**Python GUI (interface prototype only — not yet wired to the CLIPS engine):**
```bash
python feildmedic.py
```

## 🔮 Future Work

- Full integration between the CLIPS inference engine and the Python GUI (resolving the `clipspy` compatibility gap)
- Expanded rule base for pediatric and environmental injuries (snake bites, dehydration)
- Mobile deployment and multi-language support for broader field accessibility
- Voice- or touch-accessible interface for users with disabilities

## 📄 License

This project is available under the MIT License.

---

*⚠️ FieldMedic is an academic/research prototype for demonstrating expert-system design and evaluation methodology. It is not a certified medical device and is not intended for real-world emergency use without professional validation.*
