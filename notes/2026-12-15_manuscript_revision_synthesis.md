# Manuscript Revision Synthesis & JSM Note Cross-Reference

> [!NOTE]
> This document organizes JSM's verbal brain dump into a coherent revision framework and cross-references it against all inline `#jsm[...]` and `#pdfnote[...]` annotations across `elife/*.typ` and [pdf_edit_checklist.md](old/pdf_edit_checklist.md).
>
> **Full transcript:** The complete verbatim transcript of the brain dump is preserved at the bottom of this document under [Full Brain-Dump Transcript](#full-brain-dump-transcript).

---

## 1. The Big-Picture Narrative & Conceptual Reframing

Right now the paper reads somewhat like a flat list of measurements. Your notes and brain dump point toward a much stronger, unified story built around **three pillars**:

### A. Historical Grounding (Introduction)
Don't treat markerless motion capture (MMC) as if it emerged from a vacuum. Ground the Introduction in a clear lineage:
1. **Movement recording as a scientific foundation** — opening hook: *"The ability to record movement is necessary to our ability to study, understand, and express it."* ([introduction.typ:3-4](../elife/introduction.typ#L3-L4))
2. **Historical arc** — Muybridge (video invented to answer a kinematic question) → Bernstein (earliest "mark the video to track movement" work) → marker-based optical mocap → early model-based MMC → deep-learning pose estimation (DeepPose, OpenPose + *Part Affinity Fields*, **DeepLabCut**, and the role/history of **COCO** datasets). ([introduction.typ:10-19](../elife/introduction.typ#L10-L19))
3. **Compositional pipelines** — *all* mocap systems (not just modern MMC) are compositional pipelines, and for complex scientific systems, **accuracy is not a fixed property of the software or system**—it depends on hardware, environment, task, and pipeline choices. ([introduction.typ:17-22](../elife/introduction.typ#L17-L22), echoing [appendix_practical.typ:10](../elife/appendix_practical.typ#L10))

### B. The Core Experimental Design (Make the "Cool Structure" Visible)
The study has a clean, multi-dimensional validation design that needs to be explicitly signposted upfront and echoed throughout:
- **Controlled Pipeline Swap**: Hold the entire FreeMoCap reconstruction pipeline fixed (`SkellyCam` → `SkellyTracker` → `SkellyForge`) and swap out *only* the 2D tracking model (`MediaPipe`, `RTMPose`, `ViTPose`), comparing both **against a gold-standard marker-based reference (Qualisys)** and **across tracking models**. ([results.typ:10-12](../elife/results.typ#L10-L12), [methods.typ:40](../elife/methods.typ#L40))
- **Escalating Levels of Measurement Complexity** (from raw geometry → kinematics → theory-driven behavioral domains):

```mermaid
flowchart LR
    L1["1. Global Scaling<br/>(Body size alignment)"] --> L2["2. 3D Keypoints<br/>(Joint center trajectories)"]
    L2 --> L3["3. Joint Kinematics<br/>(Sagittal joint angles)"]
    L3 --> L4A["4a. Dynamic Domain: Gait<br/>(Treadmill speeds, gait events,<br/>stride/step metrics)"]
    L3 --> L4B["4b. Subtle Domain: Balance<br/>(CTSIB-M, COM sway,<br/>sensory perturbation sensitivity)"]
```

### C. A Punchier, Confident Discussion
Stop burying the lede. Structure the Discussion around clear takeaways:
1. **Lead with the win**: This low-cost (~6 webcam) system *works remarkably well* and is well-validated—gait joint angles fall within the 2–5° clinical acceptability range ([discussion.typ:11](../elife/discussion.typ#L11)), and balance COM path length achieves ICC = 0.985 with near 1:1 perturbation sensitivity ([discussion.typ:18](../elife/discussion.typ#L18), [discussion.typ:56](../elife/discussion.typ#L56)).
2. **Unpack the model-specific trade-offs**: Explain *why* each tracking model behaves differently across tasks—MediaPipe's internal One-Euro filter helps quiet standing but lags/degrades at fast distal foot velocities (compounded by motion blur); ViTPose has a global scaling + vertical ankle/toe offset; RTMPose is strong in gait but noisy in quiet standing. ([discussion.typ:25-48](../elife/discussion.typ#L25-L48))
3. **Elevate the balance/CTSIB-M contribution**: Highlight that this is (to our knowledge) the first MMC validation of CTSIB-M, and reframe COM vs. COP accurately: they are *two descriptive aspects of a single mechanical system*, and historical reliance on COP was driven by force plates being cheaper/easier than full-body mocap—a dynamic that low-cost MMC is about to invert. ([discussion.typ:20-22](../elife/discussion.typ#L20-L22))
4. **Validation strategy takeaway**: Combine gold-standard comparison with theory-driven experimental contexts where you have principled expectations of the outcome. ([discussion.typ:50](../elife/discussion.typ#L50))

---

## 2. Structural Reordering & Content Movement

### A. Proposed Results Order (by Measurement Complexity)
| Proposed Order | Section | Current Location | Rationale / JSM Note |
| :--- | :--- | :--- | :--- |
| **1** | **Pipeline & Study Overview** | [results.typ:8-18](../elife/results.typ#L8-L18) | Establish the fixed FreeMoCap pipeline (`SkellyCam` / `SkellyTracker` / `SkellyForge`) vs. Qualisys, and define `<Model>-derived` terminology upfront. |
| **2** | **Global Scaling** *(move up from end!)* | [results.typ:166-183](../elife/results.typ#L166-L183) | Foundational check required before interpreting downstream positions, angles, or gait distances. |
| **3** | **Gait: 3D Joint Position / Trajectory Error** *(move above angles!)* | [results.typ:50-87](../elife/results.typ#L50-L87) | More fundamental than derived joint angles; must come before kinematics ([results.typ:36,52](../elife/results.typ#L36-L52)). |
| **4** | **Gait: Joint Kinematics (Angles)** | [results.typ:35-48](../elife/results.typ#L35-L48) | Lead with the <5° RMSE finding rather than burying it below SPM ([results.typ:47](../elife/results.typ#L47)). |
| **5** | **Gait: Events & Spatiotemporal Outcomes** | [results.typ:90-104](../elife/results.typ#L90-L104) | Lead with pooled agreement numbers + clear signposting of the 30 fps (33 ms) camera frame-interval constraint ([results.typ:91-98](../elife/results.typ#L91-L98)). |
| **6** | **Balance (CTSIB-M): COM Trajectories & Posturography** | [results.typ:106-139](../elife/results.typ#L106-L139) | Clearer domain transition + intuitive explanation & citation of CTSIB-M ([results.typ:107-109](../elife/results.typ#L107-L109)). |
| **7** | **Balance: MediaPipe Agreement, Sensitivity & Noise Floor** | [results.typ:143-163](../elife/results.typ#L143-L163) | Explicitly motivate why MediaPipe is examined in detail; promote the COM velocity violin plot to a main figure ([results.typ:144,156](../elife/results.typ#L144-L156)). |

### B. Moving Content Between Methods, Main Text & Appendices
- **Pull UP into Main Text (or surface prominently)**:
  - High-level overview of the FreeMoCap staged pipeline (`SkellyCam`, `SkellyTracker`, `SkellyForge`) + Qualisys reconstruction ([results.typ:12](../elife/results.typ#L12)).
  - Intuitive explanation of the CTSIB-M balance task ([results.typ:109](../elife/results.typ#L109), [methods.typ:123](../elife/methods.typ#L123)) and sensitivity perturbation definitions ([methods.typ:218](../elife/methods.typ#L218)).
  - Vertical-velocity noise floor explanation (currently awkwardly duplicated/split in [methods.typ:215](../elife/methods.typ#L215)).
  - **Appendix 4 (Practical Considerations)** ([appendix_practical.typ:9-17](../elife/appendix_practical.typ#L9-L17)): Currently too good to be buried at the very end—promote or integrate key points (e.g., marker-based IR retroreflection vs. raw video contrast/lighting/motion blur causal chain) and cross-reference it directly from Intro/Discussion.
- **Restructure Methods as a Staged Numerical Pipeline**:
  - Expand the software architecture beyond just calling it a "polyrepo" — describe the federated, domain-specific sub-repo design (`SkellyCam`, `SkellyTracker`, `SkellyForge`) and strengthen each weak subsection ([methods.typ:7-25](../elife/methods.typ#L7-L25)).
  - Present data processing and outlier rejection as **numbered, sequential pipeline steps** ([methods.typ:147](../elife/methods.typ#L147)).
  - Fix the heading hierarchy (`Experimental Setup` → `Participants`, etc.) ([pdf_edit_checklist.md:144](old/pdf_edit_checklist.md#L144)).

---

## 3. Figures, Videos & Preprint PDF Layout

### A. Figure Hierarchy & Redesign Plan
| Figure / Asset | Current Role | Needed Change | Source Note |
| :--- | :--- | :--- | :--- |
| **New Hero Figure (Fig 1)** | Currently `elife_methods_2.png` (too abstract) | Build a visually compelling hero figure incorporating actual video captures / 3D overlays (combining elements of Fig 2 + Fig 13/15). Move study-design overview to Fig 2. | [results.typ:14](../elife/results.typ#L14) |
| **Fig 15 (`validation_procedure_elife.png`)** | Buried in Methods | Better than current Fig 1 — merge with the main overview and add Qualisys to Panel A. | [methods.typ:90-93](../elife/methods.typ#L90-L93) |
| **Fig 10 (`freemocap_pipeline.png`)** | In Methods | Move higher up so readers see the modular `SkellyCam` / `SkellyTracker` / `SkellyForge` architecture early. | Brain dump; [methods.typ:11-14](../elife/methods.typ#L11-L14) |
| **Fig 11 & Fig 12 (Calibration)** | Separate figures in Methods | Combine/consolidate; improve contrast on ChArUco board photo (or pull from FreeMoCap docs). | Brain dump; [methods.typ:60-73](../elife/methods.typ#L60-L73) |
| **Split Violin Plot (`com_velocity_violin.png`)** | Fig 8—figure supplement 1 | **Promote to a main figure** in Balance results. | Brain dump; [results.typ:156](../elife/results.typ#L156) |
| **Balance Sway Plots (`com_xy_plane.png` & `balance_sway_metrics.svg`)** | Fig 6 & Fig 7 | Combine path-length / COM diffusion plots; use darker grey; spell out "Eyes Open" / "Eyes Closed" and "Solid" / "Foam" instead of `EO`/`EC`/`F`/`S`. | [results.typ:115,130](../elife/results.typ#L115-L130) |
| **Scaling Boxplot (`scaling_factor_boxplot.svg`)** | Fig 9 (at end of Results) | Move to top of Results; fix dot/box color contrast; add visual/video showing all 3 unaligned skeletons so ViTPose's 2–4% expansion is immediately obvious. | [results.typ:182-183](../elife/results.typ#L182-L183) |
| **Trajectory RMSE Grid (`trajectory_rmse_grid.png`)** | Fig 4 | Replace arbitrary `X, Y, Z` axis labels with anatomical labels (`ML`, `AP`, `Vertical`). | [results.typ:62](../elife/results.typ#L62) |
| **Videos (`gait.mp4`, `balance.mp4`, `calibration.mp4`)** | Text-only `#figvideo` blocks | Use video frame screenshots as inline placeholder images and include actual video clips/links in animations. | [results.typ:131-132](../elife/results.typ#L131-L132) |

### B. Preprint PDF vs. eLife Supplement Handling
- Currently [elife.typ:167-177](../elife/elife.typ#L167-L177) defers all `#figsupp` figures to the end of the 50-page PDF.
- For the **preprint PDF**, supplemental figures (like the ML/AP/Vertical trajectory plots) should render **inline** next to their parent figures so readers don't have to flip to the back of a 50-page PDF ([results.typ:63](../elife/results.typ#L63)). *(Implementation idea when ready: add a boolean toggle in `elife.typ`, e.g. `inline-supplements: true`, so you can compile either a reader-friendly preprint PDF or a strict eLife submission PDF from the exact same source!)*

---

## 4. Terminology, Signposting & Language Precision

| Current Term / Pattern | Issue | Direction / Fix | Locations |
| :--- | :--- | :--- | :--- |
| **"Pose estimation backend"** | Too loose/jargony for movement-science readers. | Frame clearly as the interchangeable **2D tracking / pose-estimation model** inside a fixed reconstruction pipeline. | [results.typ:10](../elife/results.typ#L10), [discussion.typ:27](../elife/discussion.typ#L27) |
| **"MediaPipe-derived" / "RTMPose-derived" / "ViTPose-derived"** | Readers outside the lab may think these are three separate mocap systems. | Define explicitly upfront: identical FreeMoCap pipeline, differing *only* in the 2D tracking model. | [results.typ:123,151](../elife/results.typ#L123-L151) |
| **"Spatial parameters"** (in gait) | Ambiguous in a 3D mocap paper. | Use explicit gait terminology (e.g., stride/step distance or spatiotemporal gait metrics). | [results.typ:98](../elife/results.typ#L98) |
| **"95% confidence ellipse area"** | Awkward phrasing (*"a measure often used in posturography"*—this *is* posturography). | Use clearer biomechanical framing (e.g., COM sway spread / excursion / diffusion). | [discussion.typ:30](../elife/discussion.typ#L30), [methods.typ:209](../elife/methods.typ#L209) |
| **"Significant" / p-values** | Over-reliance on NHST language. | Avoid "statistical significance" / p-value framing where possible; focus on effect sizes and practical magnitudes. | [results.typ:43](../elife/results.typ#L43) |
| **Miscellaneous phrasing fixes** | Multiple small clarity/accuracy slips. | Fix: `"gait validity"` & `"error metrics"` ([results.typ:17](../elife/results.typ#L17)); `"RMSE"` introduced as bare acronym ([results.typ:37](../elife/results.typ#L37)); `"comprised of"` → `"consisted of"` ([results.typ:145](../elife/results.typ#L145)); `"Unix timestamps"` → shared system clock / timebase ([methods.typ:158](../elife/methods.typ#L158)); `"relational gap-filling"` ([methods.typ:134](../elife/methods.typ#L134)); `"ground-plane calibration"` ([methods.typ:83](../elife/methods.typ#L83)); `"we found"` → physically grounded exposure/blur/error causal chain ([appendix_practical.typ:42](../elife/appendix_practical.typ#L42)). | See links |

---

## 5. Citations, Software Attribution & Missing Front/End Matter

### A. Citations to Add or Fix (Software & Publications Independently)
- **CTSIB-M**: Cite consistently in Introduction ([introduction.typ:31](../elife/introduction.typ#L31)), Results ([results.typ:109,115](../elife/results.typ#L109-L115)), and fix formatting in Methods ([methods.typ:124](../elife/methods.typ#L124)).
- **FreeMoCap ecosystem repos**: Cite `FreeMoCap` (with version `v1.7.4` surfaced in Intro & Methods), `SkellyCam`, `SkellyTracker`, `SkellyForge`, and the released `validation` pipeline repo ([methods.typ:23,25,38,53](../elife/methods.typ#L23-L53), [discussion.typ:56](../elife/discussion.typ#L56)).
- **Third-party software & models**: `QTM` (Qualisys Track Manager), `OpenCV`, `ArUco`/`ChArUco` + bundle adjustment prior art, `rtmlib v0.0.14`, `easy_ViTPose`, `RTMDet`, `YOLOv8`, `Python v3.11`, MediaPipe One-Euro filter docs/pub, Cardan XYZ decomposition, A-pose ([methods.typ:66,117,134,140,166,188](../elife/methods.typ#L66-L188), [discussion.typ:40](../elife/discussion.typ#L40)).
- **Historical & context refs**: Muybridge, Bernstein, DeepLabCut, COCO, `(e.g., Nagorny et al., 2025)`, quantitative numbers from prior FreeMoCap papers (Darici, Minogue, Núñez-Lisboa).

### B. Typst Formatting & Manuscript Polish
- **Section Headings**: Standardize heading levels and remove stray `*bold*` / broken linebreaks inside Typst headings (e.g., `=== *Data Collection\n*`, `==== \n\n * Postural metrics *`, `== Gait: ...` vs `== Balance: ...`) so the Gait vs. Balance and Methods pipeline hierarchy looks clean and professional.
- **Tables & Lists**:
  - Fix Table 1 awkward wrap (`Ankle Dorsi/` + `Plantar`) ([pdf_edit_checklist.md:64](old/pdf_edit_checklist.md#L64)).
  - Fix ugly/stretched Appendix 3 `tracker-config` table + typo `Trueor` ([appendices.typ:129,134](../elife/appendices.typ#L129-L134)).
  - Clean up the numbered list formatting for gait parameters ([methods.typ:176-184](../elife/methods.typ#L176-L184)).
  - Tighten verbose figure captions (flagged with red brackets on Figs 1, 3, 5, 6, 8, 11, 12, 15).
- **Front & End Matter ([paper.typ](../elife/paper.typ))**:
  - Title (currently just `"FreeMoCap"`), Authors, Affiliations, **Abstract** (≤150 words), Acknowledgements, Author Contributions, Funding, Data Availability, and expanded Participant Demographics ([methods.typ:100](../elife/methods.typ#L100)).

---

## 6. Open Technical & Editorial Questions to Resolve Before Editing

These items came up directly in your `#jsm` notes and need a quick check or decision before rewriting:

1. **ViTPose ankle offset vs. A-pose offset correction** ([methods.typ:166](../elife/methods.typ#L166), [results.typ:39](../elife/results.typ#L39)): Methods states joint angles were offset-corrected using the neutral A-pose, yet ViTPose shows a persistent plantarflexed ankle offset. Worth checking the analysis code to verify whether A-pose offset correction was actually applied to the ankle or if the A-pose vs. walking ankle geometry differs in ViTPose.
2. **Unscaled primary validation** ([methods.typ:161](../elife/methods.typ#L161)): Confirm no scaling was applied in the main results—if true, that's a strong point to highlight when moving the Scaling section to the top of Results.
3. **Outlier rejection framing** ([methods.typ:152](../elife/methods.typ#L152)): How to present the optional visual outlier rejection cleanly as part of the fixed pipeline (applied identically across all three tracking models on affected recordings) without weakening the "same pipeline, swapped tracking model" claim.
4. **Prior FreeMoCap validation studies** ([introduction.typ:29](../elife/introduction.typ#L29)): Verify whether all three (Darici, Minogue, Núñez-Lisboa) used MediaPipe (FreeMoCap v1 default), pull their key quantitative metrics, and decide how much of the v1 → v2 transition to mention.
5. **Hardware price (`$150`)** ([introduction.typ:31](../elife/introduction.typ#L31)): Decide whether to keep a specific dollar figure or frame hardware cost more generally (e.g., "six consumer-grade USB webcams").
6. **Appendix 4 destination** ([appendix_practical.typ:9](../elife/appendix_practical.typ#L9)): Decide whether to keep it as a prominently linked/upgraded Appendix 4, promote a summary box/subsection into the Discussion, or split it.

---

## Full Brain-Dump Transcript

> Okay, so I've added a bunch of notes and stuff like that, and I have a general sort of sense of what I want the paper, like what the edits that I want. So I'm going to just kind of do a little bit of a brain dump right now. I do not want you to make any changes at all, I just want some help kind of organizing some thoughts in sort of in conjunction with the JSM notes that I've left throughout the thing. So basically, like in general, it's all pretty good. I think there's just some changes that I want to make to kind of like give it a little bit of a better couching, better grounding, and a little more structure around kind of the whole just the outline of it, you know. Like in the beginning, it needs to be better couched like historically. It kind of talks about like marketless motion capture as if it just kind of like sprung out of a void, and it needs to be better couched in terms of the history of motion capture and just camera-based sort of, you know, movement, whatever, movement tracking in general. You know, yeah, there's notes about this throughout. It also, like, there's a little bit of muddiness, I think, in the general thrust of the thing because like there's this like discussion of how like we're using these different like he like he uses the term like like back end too loosely like pose estimation back end and that's just it's just not precise enough for what we're trying to do here and it's also not really clear about what's happening which is that we're keeping the full reconstruction pipeline fixed and then just like swapping out specifically the tracking model from the system and then comparing across these different dimensions against a gold standard and so of like the traditional motion capture system so you get these kind of like broad comparisons of like gold standard to the markerless reconstruction as well as across the different reconstruction models like the tracking models used and then in the different context of like the bare like like you know key point to key point measurement as well as along like increasing levels of sort of measurement complexity so from like you know scaling to trajectory analysis to to angle comparisons to the more like theory driven and sort of like semantically driven domains of like you know measuring the actual like gate parameters step length step width versus like center of math postural stuff so you kind of have like it's a very rich sort of like interrelated set of comparisons and validations and the cool structure that's just not being represented here so we have to find a way of better structuring like the whole thing around that really cool structure because as it is it just reads as really flat like it's kind of like a litany of comparisons and measurements and i'm i don't feel like the coolness of the design kind of like shining through so we need to add sort of we need to be doing that there's a couple places where like the you know like the figures aren't quite what they want to be like the like it doesn't start with the right like hero figure i have some notes about that throughout you know also in general i want to fix up the structure like fix up the types formatting just so that it's cleaner and better and sort of nicer like it looks more professional as we're going to move towards putting it up as a preprint we should do the work of making it look nice and in particular like a lot of the figures like it's just like you know poorly chosen like some stuff needs to be combined some stuff needs to be like you know like move like you know stuff like the split by a land plot which is really cool it needs to be brought up higher in the hierarchy the sort of like the different layers of you know additional figures is cool but we need to have a way like in a PDF especially in a preprint like we're kind of expecting that it's going to be eLife and they're going to have their own way of handling it but in the individual PDF all that data needs to be together and the figures need to be presented together and even though there are additionals and alternatives in line in the PDF it needs to be together you know I shouldn't have to flip to the back of a 50-page goddamn PDF to see everything that's important here yeah some of the language is not as clear as it could be calling things like spatial parameters like is like it's confusing in this context like it's gate stuff you know it's not being it's not better clean there's just there's a lot of stuff there's just a lot of stuff like that there's again there's a lot of notes everywhere yeah like the section headings is not clear like the domain distinctions between looking at you know gait versus posture is not as again like there's like those core structural elements are just not particularly well communicated we need to find better ways of making that happen making it kind of clear that that's what's happening yeah and then just like better better sort of signposting i think as well of like the conversation of like the language about like media pipe derive versus you know track these kind of like the naming around media pipe derived data versus this drive data again that needs to be really clear and upfront because right now it kind of I don't think it's clear and obvious what those terms mean so we need to make that make sure that happens you know and there's just like stuff I think about like the ordering of like how it's presented I think we need we want to be discussing it in terms of like the measurements of again like the levels of complexity so I do think it starts with the scaling comparison and then you know once we trust that we can look at things like the key point trajectories once we trust that we can look at things like the joint angles and once we trust that we can look at things like you know like the actual usage and experiment which is when we move into like the walking and postural stuff you know I think that there's stuff in the methods that would be better in the main text like things that would help to help explain and understand what's actually going on could be moved up i think there's some details in the main text that could probably move into the methods yeah the discussion is super weak i think it needs to be more punchy i think it needs to be again like couched in its own structure needs to be more clear there it needs to it needs to be clear like what is what is being presented here what do we learn now what do we think and the reality is it's like what we think is like this is a damn good system it works really well it's well validated we trust the shit out of it because everything really worked out nicely there's these little additional sort of foibles that we need to consider in terms of like which ones work for which context like you know media pipe doing good in some places and not in others and and rtmpos you know likewise you know again like it needs to be kind of discussed to be discussed in the context of those like multi-dimensional multi-layer sort of conversations and sort of the structural stuff there yeah in terms of yeah citations of stuff i want to make sure make sure that we're citing everything properly softwares and publications you know independently yeah there's a lot like i'm still not happy with the way that the language has been shared and discussion of like the like the structure of the software like the original text only just says like polyrepo there's like not nearly enough levels of conversation there yeah you know stuff like figure 10 needs to go higher up the conversations around the individual subparts are weak scally cam scaly tracker like the domain specific sub-repos and stuff like that yeah like the stuff in figure 11 needs to be combined with the stuff above and you know it's like figure fifteen is also you know like arguably needs to is like better than what's at the top level here again like inconsistent naming like the the section headings are really like this could be a formatting thing but like you know data collection the section called data collection the section called gate the section called balance they just don't look good you know they don't look professional they don't look nice they don't look and i don't know if that language is being sort of consistently applied throughout the whole manuscript the citation for the ctsib-m is inconsistent i think the formatting is wrong in its use in the methods and then it's not cited in the main text stuff like that needs to be fixed yeah ugh yeah yeah and i think we should be discussing it more in terms of a pipeline like stepped numerical pipelines you know we already have number numerical things for the gate parameters even though the formatting is is you know not bad formatting is really bad and ugly there i think we should talk about it in terms of like the staged pipeline of the actual code even though it may not actually match the code but you know what i mean oh we gotta figure that out come on god damn it so we need it yeah we need acknowledgements we need an abstract all that kind of stuff so that's a lot it's a lot that just sort of blah into the microphone right now so just help me organize those thoughts into something useful and then you know if you want to like make a structured sort of version of what I said and then like in the and then maybe cross-reference it against the JSM notes throughout the the paper manuscript
