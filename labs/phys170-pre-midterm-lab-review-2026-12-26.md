# PHYS 170 — Review of Laboratories 1–6

**Planning memo | 26 December 2026**  
**Course:** Acoustics, Spring 2027  
**Text:** Rossing, Moore, and Wheeler, *The Science of Sound*, 3rd ed.  
**Scope:** Six Thursday laboratories leading up to the midterm (week of 23 February 2027)

## Executive assessment

The first six laboratories are **substantively more coherent than their unfinished worksheets suggest**. They trace a clear progression from vibrating systems and waves, through hearing and measurement, to timbre and musical tuning. This sequence is well suited to an introductory acoustics course for music students and should be preserved.

The central problem is **scope and implementation**, not a shortage of good laboratory ideas. Developing apparatus, Max/MSP demonstrations, the web toolkit, worksheets, assessment procedures, and textbook coordination all at once creates an enormous amount of scaffolding. Not every worthwhile demonstration needs to become a full experiment, and not every experiment needs new software.

**Guiding principle:** Give each lab **one principal empirical question and one quantitative result**. Supplement with one or two short demonstrations only if time permits.

## The six-laboratory sequence

The following chapter mapping follows the current working plan and should be checked against the assigned readings in the course syllabus.

| Lab | Thursday, 2027 | Working Rossing alignment | Main teaching opportunity | Current state |
|---|---|---|---|---|
| **1. Vibrating Systems** | 14 January | Chs. 1–2: sound and vibrating systems | Compare predicted and measured frequency as vibrating length changes | Most complete; needs testing and editing |
| **2. Wave Propagation and Resonance** | 21 January | Chs. 3–4: waves and resonance | Quantify propagation or reflection, rather than simply observing it | Very preliminary; too many candidate activities |
| **3. Perception of Sound** | 28 January | Ch. 5: hearing | Measure an auditory discrimination threshold | Conceptually promising; protocol undeveloped |
| **4. Sound Pressure and Loudness** | 4 February | Ch. 6: sound pressure, power, and loudness | Interpret level measurements and environmental noise | Useful ideas; needs a clearer center |
| **5. Spectral Comparisons** | 11 February | Ch. 7: pitch and timbre | Quantify harmonic differences among sound sources | Strong premise; needs a structured analysis |
| **6. Beats, Phase, Ratios and Tuning** | 18 February | Chs. 8–9: combination tones/harmony and tuning | Measure beat rate and relate frequency ratios to tuning | Musically engaging; overloaded |

**Calendar note:** The LyX worksheets still display **2026** in their date headings; the listed Thursdays fall in **2027**. Lab 4's file and heading also still call it *Perception of Sound*, although its contents concern sound pressure, loudness, and environmental sound. These are straightforward editorial fixes.

## Laboratory-by-laboratory observations

### Lab 1 — Vibrating Systems

**What works**

- The strongest and most nearly complete worksheet: explicit procedures, tables, equations, and report questions.
- The 3D-printed whistles and Baroque violin offer two distinct systems in which frequency depends on vibrating length.
- Students make predictions and compare them against measured fundamentals using Phyphox and the course calculator.

**What needs attention**

- The whistles are not ideal open/stopped pipes. End correction, the fipple and labium geometry, effective acoustic length, and differences among printed prototypes can produce real deviations from simple formulas.
- Ensure length units are consistent with the assumed speed of sound; the draft has contained conflicting references to centimeters and meters.
- Finish incomplete instructions and test how long the whistle measurements actually take.

**Recommendation:** Finish and pilot this lab first. Use it as the **model worksheet** for the remaining labs. Treat theory–measurement disagreements as scientific evidence to interpret, not failures of the exercise.

### Lab 2 — Wave Propagation and Resonance

**What works**

- Its topics follow naturally from the first lab and the wave/resonance chapters.
- A slinky, joined ropes, an echo recording, and standing waves all offer vivid ways to observe waves.

**What needs attention**

- The current document is chiefly a list of possible demonstrations: slinky, impedance at a rope junction, an echo measurement, and a subwoofer standing-wave experiment.
- All of these cannot become independent quantitative activities within 75 minutes.
- The PVC impedance tube is intellectually appealing but still requires construction and validation; it should not become an implicit requirement for teaching this lab.

**Recommendation:** Choose **one primary measurement**—a sound-speed measurement from an echo is a plausible candidate. Use the slinky/ropes and perhaps a standing-wave example as short demonstrations. Keep the impedance-tube project as a prototype or extension until its measurement reliability is established.

### Lab 3 — Perception of Sound

**What works**

- An effective transition from sound as a physical phenomenon to the human auditory response.
- Potential activities include pitch discrimination, loudness discrimination, critical bands, and spatial hearing; the proposed room 109 audio setup could be helpful.
- The lab can introduce **cents** as a musically meaningful measure of frequency difference.

**What needs attention**

- The worksheet currently names topics but does not specify trials, recording procedures, measurements, or analysis.
- Attempting all forms of auditory discrimination in one session could produce demonstrations without a clear empirical result.

**Recommendation:** Center the lab on **one repeatable pitch-discrimination task**, with a fixed reference frequency, several test intervals, and multiple trials. Record the proportion of correct responses and interpret the result cautiously. Keep other auditory phenomena as demonstrations. Clarify that this is a teaching exercise, not a formally controlled human-subjects study.

### Lab 4 — Sound Pressure and Loudness

**What works**

- The campus loudest/quietest sound competition already has thoughtful collection guidelines: ten-second recordings, stationary microphone, metadata, no deliberately added sound, and avoidance of recorded conversations.
- RMS amplitude, peaks, spectra, and time variation are meaningful ways to analyze the files.
- Attenuation with distance and masking give additional ways to connect physical level and auditory experience.

**What needs attention**

- Measuring inverse-square attenuation indoors is difficult because reflected sound and room modes interfere with the ideal free-field model.
- **dBFS is not dB SPL.** Raw digital audio yields relative recording levels; absolute SPL and calibrated A-weighted equivalent levels require an appropriate calibrated measurement chain.
- Distance measurements, masking, equal-loudness curves, and the competition are too much to give equal weight during the session.

**Recommendation:** Make one level/attenuation measurement the main laboratory task, discuss the limitations of the room, and keep masking as a demonstration. Introduce the campus competition near the end of class; student teams collect and upload samples afterward. Retain the competition's privacy and metadata requirements.

### Lab 5 — Spectral Comparisons and Harmonic Content

**What works**

- A particularly good fit for music students: several instruments or voices produce nominally the same pitch, yet sound different.
- Recording and comparing their spectra directly connects harmonic content with aspects of timbre.

**What needs attention**

- The worksheet currently says little more than “record the same pitch” and “compare the spectra.”
- Without a defined set of measurements, students may settle for superficial visual descriptions of the spectral plots.
- The recording procedure should control pitch, microphone placement, and (as practicable) recording level and note duration.

**Recommendation:** Ask each group to locate the fundamental, identify several prominent partials, compare frequency ratios and relative amplitudes, and summarize one or two conspicuous differences. Note that timbre also depends on attacks, decays, noise, and spectral evolution—not just a steady-state harmonic spectrum.

### Lab 6 — Beats, Phase, Ratios and Tuning

**What works**

- Strongly connected to musicians' prior experience and to the textbook's chapters on intervals and tuning.
- Max/MSP makes it easy to generate pairs of precise sinusoids and visualize some relevant effects.

**What needs attention**

- Beats, phase cancellation, combination tones, just intonation, and equal temperament could each sustain an entire investigation.
- The current worksheet has placeholders rather than procedures.
- **Adding two pure sinusoids in a linear signal chain does not by itself create combination tones**; nonlinear processes are required for new frequency components to arise.

**Recommendation:** Make **beats and tuning** the central experiment. Have students predict and measure beat frequencies for nearby tones, then connect frequency ratios to one or two tuning comparisons. Phase and combination tones can remain carefully distinguished demonstrations rather than full graded investigations.

## Overall pedagogical observations

### A repeatable empirical structure

Lab 1 already supplies a useful template for the others:

1. **Question:** What physical or perceptual relationship is being tested?
2. **Measurement:** What exactly will students record, and in what units?
3. **Prediction or comparison:** Which equation, reference, or model can be checked?
4. **Analysis:** What calculation, graph, table, or comparison is required?
5. **Interpretation:** What do the results show, and what limits their reliability?

A lab need not be complicated to be empirical. **One defensible measurement and a thoughtful interpretation are better than several hurried demonstrations.**

### Preserve the weekly learning rhythm

The planned rhythm—**Tuesday lecture/skills → Thursday 75-minute laboratory → Thursday-to-Tuesday independent analysis → short report through Canvas**—is a strength. It means all analysis need not be completed during the laboratory period. Students can gather reliable observations collaboratively and do calculations, graphing, and reflection afterward.

For a small class working in pairs, a **one- or two-page report** with a data table, a calculation or graph, and a short interpretation is an appropriate default. Common expectations across the six reports will reduce both student confusion and grading burden.

### Separate the experiment from the infrastructure

The course currently involves several overlapping streams of work:

- Physical apparatus: whistles, violin, ropes, speakers, microphones, Raspberry Pis.
- Max/MSP generators, demonstrations, and meters.
- Flask-based laboratory toolkit and eventual audio-analysis functions.
- LyX worksheets, procedures, question sets, and reports.
- Textbook alignment and midterm preparation.

**These do not all need to be developed simultaneously.** A successful laboratory can use an existing smartphone app and a handwritten table. A new Max patch or website calculator should be added only when it simplifies an otherwise difficult measurement or analysis.

### Recognize the narrative across the six labs

- **Labs 1–2: Physical acoustics.** How do systems vibrate, and how do waves propagate, reflect, and resonate?
- **Labs 3–4: Perception and measurement.** How do we hear sound, and how do we quantify its level?
- **Labs 5–6: Musical acoustics.** How do harmonics, beats, and frequency ratios contribute to timbre and tuning?

That progression is coherent and worth retaining. It establishes a conceptual arc into the midterm without forcing major changes to the textbook order.

## Recommended priorities

**Priority 1 — Complete and test Lab 1.** Fix remaining text and unit inconsistencies, test the whistle/violin procedure against the 75-minute limit, and use the document as a template.

**Priority 2 — Give each later lab one central quantitative outcome.** Write a single sentence for Labs 2–6 in the form: *“By the end of this lab, students will have measured ___ and compared it with ___.”* This decision should precede further construction or programming.

**Priority 3 — Standardize reports and data collection.** Use consistent tables, units, predicted-versus-measured comparisons when appropriate, and short interpretations. Decide which calculations happen in class and which can happen afterward.

**Priority 4 — Pilot only the apparatus needed for the next upcoming lab.** Do not make the impedance tube, a new Max visualization, or a new web module a dependency unless it is essential to the selected core question.

**Priority 5 — Clean up the worksheets.** Correct the year to 2027, rename Lab 4, remove placeholders, and verify the exact chapter assignments and due dates in the syllabus.

## Closing judgment

The laboratory sequence does **not** need six new ideas. It already contains six viable intellectual centers. The next task is to **reduce each center to a reliable, measurable, teachable activity** and resist the temptation to turn every promising extension into required infrastructure.

The worksheets are unfinished, but the curriculum behind them is strong. A modest, repeatable experimental structure is likely to serve these students better than an elaborate apparatus or software system in every week.

---

*Prepared from the six LyX laboratory drafts supplied on 26 December 2026 and the accompanying discussion. This is a planning critique, not a revised student-facing set of worksheets.*
