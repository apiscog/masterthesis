# AGENTS.md

## Project overview

This repository contains the LaTeX sources for the Master's Final Project of
Andrés Pisco Granda in the Master's Degree in Computer Engineering at the UOC.

PAC1 defines the approved project proposal. PAC2 is the validated state of the
art. PAC3 produced the QueueScope prototype and its technical documentation.
The current deliverable is PAC4, the final master's thesis and defense
materials. QueueScope is a web platform that simulates and compares scheduling
policies for asynchronous backend tasks.

The document must be written in Catalan.

## Project context

Before modifying the topic, scope, objectives, academic content, bibliography
or structure of any deliverable, read `Instructions_PAC1_TFM.md`.

Treat that file as the authoritative source for:

- the approved project proposal;
- the functional scope;
- the technical approach;
- the student's professional background and motivation;
- the required writing style;
- the PAC1 requirements;
- the excluded topics;
- the bibliography and citation criteria.

Do not reintroduce Citta, administrative appointments, scraping, bots, CAPTCHAs
or automation of public websites.

For PAC4, read `PLAN_PAC4.md` and `Enunciats/PAC_4.txt` when available. Start
from `PAC_4/README.md` for the agreed chapter order, page budget, build commands
and review status. Use `PAC_4/evidencies/registre.md` for technical evidence.
Some source documents and examples are local to the thesis workspace. If a
local source is missing, use the tracked material for the work it supports and
identify which claim or requirement still needs confirmation.

## PAC4 editorial decisions

- Keep `PAC_4/main.tex` and its LaTeX inputs as the single master source. Place
  chapter text in `PAC_4/capitols/`, styling and cover layout in
  `PAC_4/config/`, figures in `PAC_4/figures/`, and shared references in
  `PAC_4/bibliografia/referencies.bib`.
- Use XeLaTeX and Biber for the reference PDF. Generate the editable DOCX
  from LaTeX with Pandoc, as demonstrated in `PAC_4/README.md`. Make content
  corrections in LaTeX and propagate them to both formats. Keep generated
  files and conversion tools under the ignored `PAC_4/out/` directory.
- Integrate the validated PAC2 into the body as chapter 2, «Marc conceptual i
  estat de l’art». Preserve its conceptual coverage, comparative tables,
  citations and justification of the research gap. Adapt the transitions to
  the final thesis and use one bibliography for the complete document.
- Retain the agreed cover composition, inspired by Pablo Fernández Fernández’s
  example. Use the existing UOC logo from PAC2 and Andrés’s project information.
  Keep the approved title. Confirm the scope of any license notice before
  adding it.
- Use A4, Arial 11 pt and 1.5 line spacing for the body under the current
  layout. Preserve PAC2’s numbered citations in square brackets and
  alphabetical bibliography. Compare the layout with the recommended UOC
  template if it becomes available, and apply the CCEG guide across the
  design, evaluation and conclusions.
- The confirmed deadline is **5 January 2027 at 23:59** (Europe/Madrid).
  The submission ZIP contains the editable DOCX and PDF thesis, a PPTX with
  at most 20 slides, and an MP4. The narrated presentation may run for up to
  10 minutes, with up to 5 additional minutes for a demonstration and a
  maximum total of 15 minutes. Keep the final thesis within 50–90 pages
  unless the tutor authorizes a longer submission. Use the page budget in
  `PAC_4/README.md` for planning and the compiled PDF for the actual count.

## Chapter workflow and integration

1. Check Git status and the progress table in `PAC_4/README.md`. Work on one
   chapter at a time in the agreed order. Announce its objective, sources and
   scope before drafting. An instruction to proceed to the next chapter
   authorizes opening it.
2. Draft in Catalan, integrate the chapter into the accumulated thesis and
   link claims to the evidence when needed. Make only the supporting changes
   required by the chapter, such as connecting transitions, bibliography,
   figures and shared formatting.
3. Compile the complete thesis after meaningful content or layout changes.
   Review the PDF and report the chapter’s page count, the accumulated count
   when relevant and any unverified claims or format issues. Check the
   DOCX conversion at the agreed checkpoints and open it in Word before
   final delivery.
4. Present the chapter for Andrés’s review with links to the PDF and LaTeX
   source. Include a ready-to-copy commit message in the same handoff.
   Follow Andrés’s explicit instruction **«Después de cada capítulo, dame un mensaje de commit.»**
   Use a descriptive Catalan subject in the form
   `docs(pac4): ...`. Add a short body when it helps describe the changes.
   Include the message proactively, without waiting for a separate request.
5. Incorporate review feedback and reverify changes in the same chapter.
   Andrés handles the commit and integration into `main`, unless he
   explicitly delegates those actions. Record the integration commit once
   it is observable. Keep unrelated PAC changes and generated artifacts out
   of the chapter’s changes. Wait for Andrés to indicate that work may
   continue before opening the next chapter.
6. Update the progress table and evidence register as work advances. Use the
   agreed statuses `Pendent`, `En redacció`, `En revisió`, `Aprovat` and
   `Integrat`. Use the remainder of the planning document for chapter
   details and final delivery checks.

## Technical evidence

- Consult the PAC3 technical dossier and decisions before describing the
  engine, architecture, interface or deployment. Use the sibling
  `../queuescope-tfm` repository in read-only mode to check implementation
  details. The proposed evaluation baseline is `b8e4e65`. Use the evidence
  register to confirm the version and reconcile the code, inputs, tests,
  captures and deployment before attributing results to it.
- For each technical claim or requirement that needs evidence, record the
  source and commit, procedure, observed result, status and limitation.
  Distinguish historical evidence from reproduced results and pending checks.
  Prefer the code and tests at the evaluation commit when they disagree with
  earlier documentation.
- Distinguish virtual ticks from real server latency, implementation checks
  from policy experiments, tests using database doubles from verification
  against PostgreSQL, and deployment configuration from an observed public
  end-to-end run. Use the same synthetic load and resources across policies.
  Report results within the assumptions of the experiments.

## PAC2 assessment and implementation scope

The professor validated PAC2 without requesting corrections. The feedback
specifically recognized its academic register, layout, Vancouver citations,
bibliographic coverage, comparative analysis and justification of the gap
addressed by the project. Preserve these qualities in subsequent deliverables.

The PAC3 and implementation scope decisions remain the basis for what PAC4
describes and evaluates:

- Treat the synthetic workload generator as a bounded configuration component.
  Prioritize task count, arrivals, durations, types, priorities, worker capacity,
  reproducible scenarios and random seeds. Consider advanced distributions,
  failures, retries and external imports optional until the core flow works.
- Treat metric visualization as a focused comparison interface. Prioritize a
  concise table and a small number of interpretable charts for waiting times,
  completed tasks, throughput, worker utilization and results by priority.
  Custom dashboards, real-time updates and advanced statistical analysis are
  optional.
- The web platform is the main product. The custom TypeScript simulation engine
  is an internal backend component that enables controlled and reproducible
  comparisons. Do not let the project drift into a general-purpose simulator.
- Complete the minimum end-to-end flow before optional features: define or load
  one synthetic scenario, run the same input with the selected policies,
  persist the execution data and compare the resulting metrics in the web UI.

## Writing style

Write in natural Catalan using the voice of a Computer Engineering master's
student with professional backend experience.

Use first person mainly in the personal motivation section.

Prefer direct and concrete sentences. Avoid generic academic filler, commercial
claims and overly formal or artificial phrasing.

Do not present planned functionality as already implemented or evaluated.

Do not claim that one scheduling policy is better before the experiments have
been carried out.

Avoid repeating the same ideas in the summary, justification and personal
motivation.

## Language and linguistic application guidelines

Apply these guidelines to every future PAC, section and chapter of the final
master's thesis, not only to the state-of-the-art deliverable:

- Write for two audiences at the same time. A reader without a technical
  background must be able to follow the main argument, while a knowledgeable
  reader must still find precise information about the problem, model and
  technical decisions.
- Review every section for technologies, tools, stack components, metrics and
  specialist concepts that appear without prior context. At their first
  relevant occurrence, introduce what they are and why they matter with one
  concise sentence or clause before discussing their details.
- Explain terms such as `backend`, `frontend`, API, worker, broker, workflow,
  throughput, makespan, logs, random seed and non-preemptive execution when they
  first become necessary. Give the Catalan equivalent or a plain-language
  explanation when an English term is retained.
- Introduce named technologies such as Node.js, TypeScript, Redis, BullMQ,
  RabbitMQ, SimPy, SimuQ or n8n by briefly identifying their category and role.
  Do not assume that the reader already knows the product merely because its
  name or citation appears in the text.
- Keep these explanations short and integrated into the argument. Do not turn
  the document into a glossary or interrupt the discussion with unnecessary
  implementation detail.
- Use varied discourse connectors to make the relationship between ideas
  explicit. Appropriate examples include «tanmateix», «per tant», «d'altra
  banda», «en relació amb», «encara que», «en conseqüència», «així mateix» and
  «finalment».
- Use connectors only when their meaning fits the relationship between the
  sentences. Avoid repeating the same connector mechanically or adding one to
  every paragraph.
- Do not use semicolons in the prose or in table cells. Prefer a full stop, a
  comma or a conjunction, depending on the relationship between the ideas.
- Prefer short or medium-length sentences and paragraphs with one clear main
  idea. Split sentences that combine definitions, comparisons and conclusions
  in a way that makes them difficult to follow.
- Maintain consistent terminology across sections. Do not alternate between
  different names for the same concept unless the equivalence is explained.
- Check Catalan spelling, accents and syntax after every manual or automated
  edit. Avoid Spanish calques and malformed LaTeX commands embedded in the
  prose.
- Preserve academic caution. Explanations must clarify planned technologies
  and evaluation methods without presenting them as already implemented,
  validated or superior.
- After linguistic additions, compile the complete document and verify the
  actual number of content pages according to the limits of the current
  deliverable. Covers, tables of contents and bibliographies only remain
  outside the count when the corresponding instructions say so.
- Review the generated PDF for undefined citations, text outside the margins,
  awkward table wrapping, isolated headings and unintended blank pages.

## Historical academic requirements for PAC1

The final PAC1 PDF must contain:

1. A cover with the student's name and the project title.
2. A maximum of seven keywords.
3. A summary of the proposal.
4. A justification of its interest and relevance.
5. A personal motivation section.
6. A bibliography at the end.

The main content must occupy exactly four A4 pages.

The cover, optional table of contents and bibliography do not count toward
these four pages.

Use Arial 11 pt with 1.5 line spacing.

Use numbered citations in square brackets. The bibliography must be ordered
alphabetically by the surname of the first author or by the responsible entity.

## LaTeX workflow

Use XeLaTeX or LuaLaTeX because the document requires the Arial system font.

Compile the document after every meaningful content or layout change.

Preferred command:

```bash
latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex
```

For PAC4, run the following command from `PAC_4/`:

```bash
latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=out main.tex
```
