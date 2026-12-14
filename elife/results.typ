// results.typ — a body part. NOT compiled on its own; #included by paper.typ.
// The one required line: import the helpers, since included files do not
// inherit definitions from paper.typ.
#import "elife.typ": *

= Results

== Reconstruction and comparison of 3D motion capture data

Participants completed both a gait and balance assessment while being simultaneously recorded by the markerless and marker-based motion capture systems to characterize the ability of the markerless system to capture both dynamic and subtle movements (@fig-overview). Joint centers calculated from the marker-based data served as the reference for comparison. The markerless data were produced using a single FreeMoCap pipeline in which 2D pose estimation (the detection of body keypoints within each camera view) was treated as an interchangeable module. #jsm[figure reference] Each trial #jsm[might need differnet word here, we've been using 'trial' in a non-standard way... it might be fine tho....] was processed separately using three pose estimation backends: MediaPipe @lugaresiMediaPipeFrameworkBuilding2019, RTMPose @jiangRTMPoseRealTimeMultiPerson2023, and ViTPose @xuViTPoseSimpleVision2022. All three reconstructions used the same synchronized camera recordings, camera calibration, and 3D reconstruction procedure; the pose estimation backend used to generate the underlying 2D keypoints was varied.

#jsm[need better description of standard fmc pipeline - skellycam for recording and sync, skellytracker for 2d tracking, skellyforge for keypoint triangulation and joint reconstruction, Qualisys marker virtualization and joint center recosntruction, etc. If not here, then in the Methods, and refer to it from here]

#jsm[JSM - Need a better 'Hero' figure - this one is too abstract - integrate vid caps e.g. combine Fig2 w/ fig 13 - This 'design overview' should be fig 2]
#figure(
         image("figures/elife_methods_2.png", width:100%),
  caption: [Overview of the study design and validation analyses. *A.* Markerless and marker-based motion capture data were acquired simultaneously using six low cost consumer webcams and a reference marker-based system #jsm[Qualisys... traditional reflective marker based...]. Participants completed two movement assessments: treadmill walking across increasing speeds to evaluate dynamic gait performance and the Modified Clinical Test of Sensory Interaction on Balance (CTSIB-M) to evaluate subtle postural adjustments under progressively more challenging sensory conditions. *B.* #jsm[Video data...] Markerless data were reconstructed using three pose estimation backends: MediaPipe, ViTPose, and RTMPose, and compared with the marker-based reference. *C.* Gait validity #jsm["gait validity" not right words...] was evaluated across increasing walking speeds using 3D joint trajectories, joint kinematics, and spatiotemporal gait parameters. Analyses included error metrics #jsm['error metrics' not right - these are ALL error metrics], statistical parametric mapping, Bland-Altman analysis, and intraclass correlation coefficients. *D.* Balance validity was evaluated during the CTSIB-M using whole-body center-of-mass trajectories, path length, 95% confidence ellipse area, and mean horizontal velocity. Analyses assessed both agreement with the marker-based reference and sensitivity to visual, proprioceptive, and combined sensory perturbations. #pdfnote[p. 3, Fig 1A: Red X over "Simultaneous" extending toward Qualisys — review/fix Panel A title or Qualisys label/graphic] #pdfnote[p. 3, Fig 1B: "Partial ??" underlined above "Markerless Reconstructions" — 3 markerless stick figures are missing heads compared to reference] #pdfnote[p. 3, Fig 1C: "tredmill" across "Walking at increasing speeds" — specify treadmill walking in Panel C] #pdfnote[p. 3: Large red brackets wrapping entire Figure 1 caption — review/tighten/reformat caption]]
) <fig-overview>

== Reconstructing dynamic motion with gait #jsm[awk]
Participants completed two treadmill walking trials in which walking speed was progressively increased (from 0.5 to 2.5 m/s at 0.5 m/s increments), while simultaneously recorded by the markerless and marker-based motion capture systems #jsm[specific - mention qualy and fmc]. Representative 3D reconstructions from each pose estimation backend are shown alongside joint centers calculated from the marker-based reference in @fig-gait-reconstruction.

#figure(
  image("figures/gait/example_gait.png", width: 100%),
  caption: [Example of markerless motion capture data using each pose estimation backend. *Left*: MediaPipe (blue); *Middle*: RTMPose (orange); *Right*: ViTPose (green). Joint centers calculated from the marker-based reference skeleton are displayed in black on each panel.]
) <fig-gait-reconstruction>

#figvideo(
  key: "gait-walk",
  file: "videos/gait.mp4",
  short: [Reconstructed gait from each pose estimation backend alongside the marker-based reference.],
  caption: [Reconstructed gait from each pose estimation backend alongside the marker-based reference. Markerless reconstructions from MediaPipe (blue), RTMPose (orange), and ViTPose (green) are alongside joint centers calculated from maker-based data (black) for a representative trial at 2.5 m/s speed.],
)

== Gait: Joint kinematics error 
#jsm[see previous note - need explain earlier processing rather than jumping straight into angles]
Sagittal-plane lower-body joint kinematics were calculated from gait cycle-normalized strides for #jsm[the qualisys data and... ] each pose estimation backend and walking speed. Regions of significant difference between the markerless and marker-based joint angle trajectories were identified using statistical parametric mapping (SPM) two-tailed t-tests (@fig-joint-ang-spm). We also quantified joint angle error across joints, pose estimation backends, and walking speed using RMSE #jsm[awk - cant introduce a method with an acronym!]. 

SPM paired t-tests ($alpha = 0.05$) identified significant differences between markerless and marker-based joint-angle trajectories across joints, pose-estimation backends, and walking speeds (Figure 3) #jsm[use fig ref]. MediaPipe-derived hip and knee angles exhibited recurring suprathreshold clusters, although their timing and magnitude varied with walking speed. At the ankle, ViTPose-derived angles showed particularly widespread suprathreshold differences across the gait cycle, consistent with the persistent plantarflexed offset observed in the joint angle trajectories #jsm[realistically, we should have removed constant offsets before analysis].
 
#figure(
  image("figures/gait/joint_angles_with_spm.svg", width: 100%),
  caption: [Comparison of sagittal hip, knee, and ankle joint angles across walking speeds (0.50-2.50 m/s). Angles derived from MediaPipe (blue), RTMPose (orange), and ViTPose (green) are shown alongside the marker-based reference (grey). Shaded error bars indicate ±1 SD across strides and the gait cycle is normalized to 0-100%. Statistical parametric mapping (SPM) results are shown in the lower panels. Dashed lines indicate the critical threshold (t\*), and shaded regions denote time intervals where differences from the marker-based reference are statistically significant (p < .05). #jsm[Generally want to AVOID 'significance' language and p-values]])
 <fig-joint-ang-spm>


#jsm[burying the lede - this should be higher] Sagittal-plane joint angle RMSE remained below 5° for most conditions, with larger errors occurring primarily at the ankle at higher walking speeds (@tbl-joint-angle-rmse). ViTPose ankle error exceeded 5° at 2.0 and 2.5 m/s, while MediaPipe knee and ankle errors exceeded 5° at 2.5 m/s. Errors generally increased with speed at the knee and ankle, while hip angle error remained relatively stable. ViTPose produced the lowest hip and knee errors overall but showed a consistent plantarflexed offset at the ankle, whereas RTMPose produced the lowest ankle angle errors.
#include "tables/gait/joint_angle_rmse_table.typ"

== Gait: Joint position error 

#jsm[this should be aboive joint angles - its the more fundamental value]

Reconstructed joint center position errors for each lower-limb joint, walking speed, axis, and pose estimation backend are summarized in @fig-rmse-grid. Full joint center trajectories for every joint, backend, and walking speed are shown along the mediolateral (#suppref("traj-x")), anteroposterior (#suppref("traj-y")), and vertical (#suppref("traj-z")) axes. Corresponding RMSE values are provided in #appendixtableref("rmse-x"), #appendixtableref("rmse-y"), and #appendixtableref("rmse-z").

Joint center RMSE was generally below 30 mm, although MediaPipe-derived AP errors at the ankle and toe exceeded 30 mm at the highest walking speeds #jsm[add 'see discussion of 'blah' below]. Error was lowest overall in the mediolateral (ML) direction. Across joints, the hip exhibited the largest overall error, with an RMSE of approximately 20 mm in both the anteroposterior (AP) and vertical directions. However, hip error was largely unaffected by walking speed.

At more distal joints, error generally increased with walking speed, particularly in the AP and vertical directions, although this pattern varied across joints, axes, and pose estimation backends. The strongest speed dependence was observed for MediaPipe in the AP direction, where ankle and toe RMSE increased from 11.2 and 16.4 mm at 0.5 m/s to 37.5 and 40.2 mm at 2.5 m/s, respectively #jsm[refernce table or figure when listing results/numbers]. In contrast, AP knee error decreased with speed for RTMPose and ViTPose-derived trajectories.

Across pose estimation backends, RTMPose generally produced the lowest joint center trajectory error, whereas ViTPose produced the highest, particularly in the vertical direction. These differences were most pronounced at the ankle and toe, where ViTPose-derived trajectories showed a consistent vertical offset relative to the marker-based reference.

#jsm[ remove X,Y,Z from labels (arbitrary), use anatomical language (M/L, A/P, Vertical)]
#jsm[ can we show the linked supplemental figures in line here rather then at the end?)]
#figure(
  image("figures/gait/trajectory_rmse_grid.png", width: 100%),
  caption: [Trajectory RMSE (mm) across joints, axes, and walking speeds for each pose estimation backend. RMSE was calculated per gait-cycle-normalized stride and averaged across strides within each trial. Rows correspond to joint centers (hip, knee, ankle, toe) and columns to pose estimation backends (MediaPipe, RTMPose, ViTPose). Error is shown separately for the mediolateral (blue), anteroposterior (orange), and vertical (green) directions. Points represent mean RMSE across all trials; error bars indicate ±1 SD.]) <fig-rmse-grid>

#figsupp(
  key: "traj-x",
  caption: [Comparison of lower-limb (hip, knee, ankle, toe) joint center trajectories in the *mediolateral (X) direction* across walking speeds (0.50-2.50 m/s). Trajectories derived from MediaPipe (blue), RTMPose (orange), and ViTPose (green) are shown alongside the marker-based reference (grey). Shaded error bars indicate ±1 SD across strides. The gait cycle is normalized to 0-100%.],
)[
  #image("figures/gait/trajectories_x.svg")
]

#figsupp(
  key: "traj-y",
  caption: [Comparison of lower-limb (hip, knee, ankle, toe) joint center trajectories in the *anteroposterior (Y) direction* across walking speeds (0.50-2.50 m/s). Trajectories derived from MediaPipe (blue), RTMPose (orange), and ViTPose (green) are shown alongside the marker-based reference (grey). Shaded error bars indicate ±1 SD across strides. The gait cycle is normalized to 0-100%.],
)[
  #image("figures/gait/trajectories_y.svg")
]

#figsupp(
  key: "traj-z",
  caption: [Comparison of lower-limb (hip, knee, ankle, toe) joint center trajectories in the *vertical (Z) direction* across walking speeds (0.50-2.50 m/s). Trajectories derived from MediaPipe (blue), RTMPose (orange), and ViTPose (green) are shown alongside the marker-based reference (grey). Shaded error bars indicate ±1 SD across strides. The gait cycle is normalized to 0-100%.],
)[
  #image("figures/gait/trajectories_z.svg")
]


== Gait: Spatiotemporal parameter agreement #jsm[Gait events? something?]
#jsm[lead with results - temporal aligment good, within expecation for low fps cameras]
Heel-strike and toe-off events were identified and used to calculate stance duration, swing duration, stride duration, stride length, and step length. Agreement with the marker-based reference was assessed for each parameter using Bland-Altman bias and 95% limits of agreement (LoA), together with intraclass correlation coefficients (ICC). ICC values below 0.50 were interpreted as poor agreement, values from 0.50 to 0.75 as moderate, values from 0.75 to 0.90 as good, and values above 0.90 as excellent.

When pooled across walking speeds, spatiotemporal gait parameters showed minimal bias and generally excellent agreement #jsm[put this sentence at top - include numbers, actual bias numbers etc] with the marker-based reference (@tbl-ba-gait-pooled). Across pose estimation backends, ViTPose-derived data produced near-zero bias for all parameters. RTMPose and ViTPose-derived data both showed relatively narrow LoA, whereas MediaPipe-derived data showed larger deviations and wider LoA.

#include "tables/gait/ba_gait_pooled.typ"

Agreement for spatial parameters #jsm[clearer words than 'spatial parameters'] was speed-dependent, with LoA widening markedly as walking speed increased (e.g., ViTPose step length: ±19 to ±88 mm). Step length ICC decreased from strong agreement at slow speeds to moderate agreement at the fastest speed, whereas stride length remained excellent across speeds. Temporal parameters showed a different pattern: bias and limits of agreement remained relatively consistent across speeds, with differences clustering at multiples of the 33 ms frame interval (@fig-gait-ba) #jsm[see above - need better signposting around 30fps cams], but ICC still declined at higher speeds, most sharply for stance duration. Across spatial and temporal parameters, MediaPipe-derived data produced the widest LoA and lowest ICC values, consistent with the pooled results (@tbl-ba-gait-pooled). Full speed-stratified Bland–Altman and ICC results are provided for spatial parameters in #appendixtableref("ba-spatial") and temporal parameters in #appendixtableref("ba-temporal").

#figure(
  image("figures/gait/ba_stride_both.png", width: 100%),
  caption: [Bland-Altman plots of stride duration (left) and stride length (right) agreement between markerless and marker-based systems. Rows correspond to each pose estimation backend (MediaPipe, RTMPose, ViTPose), and colors indicate walking speed (0.50-2.50 m/s). Dashed lines represent bias, and dash-dot lines indicate 95% limits of agreement. Stride duration differences are reported in milliseconds and stride length differences in millimeters. ],
  )
 <fig-gait-ba>

== Balance: Analyzing postural stability using center of mass
#jsm[better formatting of section title, signposting around change of path]

We next evaluated whether the same markerless reconstructions captured differences in postural stability during standing balance tasks. #jsm[awk and unclear to start the section] Participants completed two trials of the Modified Clinical Test of Sensory Interaction on Balance (CTSIB-M) #jsm[CITE! and EXPLAIN at intuitive level]. During each trial, participants stood for 60 seconds under four conditions that varied visual input and support surface stability: 1) eyes open on a firm surface; 2) eyes closed on a firm surface; 3) eyes open on a foam surface; and 4) eyes closed on a foam surface. Center of mass (COM) trajectories were estimated from each set of pose-estimated derived 3D data and from the marker-based reference data. Postural stability was then quantified using COM path length, 95% confidence ellipse area, and mean 2D COM velocity. Representative COM trajectories projected onto the ground plane for each CTSIB-M condition are shown in @fig-xy-plane.

#figure(
  image(
    "figures/balance/com_xy_plane.png", width: 100%,),
    caption: [
    Center-of-mass trajectories in the horizontal plane for a representative trial across the four CTSIB-M #jsm[cite?] conditions. Rows show trajectories derived from the marker-based reference and each pose estimation backend; columns show the eyes open/solid, eyes closed/solid, eyes open/foam, and eyes closed/foam conditions. Dashed lines indicate the 95% confidence ellipse for each trajectory. Although the overall spatial extent of sway was broadly similar across systems, RTMPose and ViTPose-derived trajectories exhibited greater frame-to-frame variability than the reference and MediaPipe-derived trajectories. AP = anteroposterior; ML = mediolateral; EO = eyes open; EC = eyes closed. #pdfnote[p. 10, Fig 6: All four "EO"/"EC" column headers circled — spell out "Eyes Open" / "Eyes Closed"] 
    ]) <fig-xy-plane>


== Balance: Comparing postural stability 

Mean posturographic metrics and individual trial values for each balance condition and 3D dataset are shown in @fig-posturography. Exact values are provided in #appendixtableref("balance-metrics").

Although 95% confidence ellipse area was comparable across pose-estimation backends and the marker-based reference, only MediaPipe-derived COM #jsm[we need to make sure that we properly explain the 'mediapipe-derived' language above - i.e. the pipeline is all the same but for the tracking model used] path length and mean horizontal velocity closely matched the reference and preserved the expected separation across progressively more challenging balance conditions. In contrast, RTMPose and ViTPose-derived path length and velocity overestimated the reference and did not clearly differentiate among conditions.

#figure(
  image("figures/balance/balance_sway_metrics.svg", width: 100%),
  caption:
  [Center-of-mass balance metrics across CTSIB-M conditions for the marker-based reference and each pose-estimation backend. Rows show path length, 95% confidence ellipse area, and mean horizontal COM velocity; columns show the reference, MediaPipe, RTMPose, and ViTPose-derived results. Gray lines represent individual trials, and colored lines with error bars represent the group mean and variability. MediaPipe-derived path length and mean horizontal velocity closely followed the reference and preserved the progressive separation among balance conditions, whereas RTMPose and ViTPose produced elevated estimates with less distinct condition separation. Ellipse area was comparatively similar across systems.]) <fig-posturography>

#jsm[combine pathlength/COM diffusion plots, use darker grey, use clearer markings than EO and F/S letters]\
#jsm[use screenshot from video as placeholder image]\
#jsm[include actual videos in these animations!!]

#figvideo(
  key: "balance-conditions",
  file: "videos/balance.mp4",
  short: [Reconstructed postural sway across the four CTSIB-M conditions for a representative participant trial.],
  caption: [Reconstructed postural sway across the four CTSIB-M conditions for a representative trial. Columns show the marker-based reference and each pose estimation backend (MediaPipe, RTMPose, ViTPose). The upper row shows the reconstructed body with the estimated center of mass marked and projected onto the groundplane; the lower row shows the accumulating center of mass trajectory in the horizontal plane with its 95% confidence ellipse. The sequence advances through eyes open/solid ground, eyes closed/solid ground, eyes open/foam, and eyes closed/foam. RTMPose and ViTPose reconstructions show pronounced frame-to-frame variability within a spatial envelope comparable to the reference, illustrating how elevated path length and velocity estimates arise without a corresponding increase in ellipse area. AP = anteroposterior; ML = mediolateral.],
)



== Balance: Agreement and sensitivity of MediaPipe-derived 3D data
#jsm[Need specifically call out "mediapipe looks weird, so we looked at it/...."]
We further #pdfnote[p. 11: Slash over "further" and wavy underlines under "agreement" and "sensitivity" — italicize/bold defined terms and check/trim "further"] examined the validity of MediaPipe-derived COM path length by evaluating two properties: agreement, defined as the correspondence between absolute path length values from the two systems; and sensitivity, defined as the ability to reproduce the change in path length associated with three sensory perturbations. The sensory perturbations were comprised #pdfnote[p. 12: Big red X over "comprised" — fix grammar → "consisted of" or "comprised"] of: visual information removal (Eyes Closed/Solid Ground path length minus Eyes Open/Solid Ground path length ), proprioceptive perturbation (Eyes Open/Foam path length minus Eyes Open/Solid Ground path length), and combined visual removal and proprioceptive perturbation (Eyes Closed/Foam path length minus Eyes Open/Solid Ground path length) (@fig-sensitivity-and-agreement).

#figure(
  image("figures/balance/com_agreement_and_sensitivity.svg", width: 100%),
  caption: [Agreement and sensitivity of MediaPipe-derived center of mass path length relative to the marker-based reference. *A.* Absolute agreement between MediaPipe-derived and reference path length across all balance conditions; the dashed line indicates identity and the solid line shows the fitted regression. ICC and regression slope summarize absolute agreement. *B.* Bland-Altman analysis of absolute path length, with points colored by balance condition; the central dashed line indicates the mean difference between systems, and the outer dotted lines indicate the 95% limits of agreement. *C-E.* Sensitivity to path length changes from: visual information removal (C: Eyes Closed/Solid Ground minus Eyes Open/Solid Ground), proprioceptive perturbation (D: Eyes Open/Foam minus Eyes Open/Solid Ground), and combined visual removal and proprioceptive perturbation (E: Eyes Closed/Foam minus Eyes Open/Solid Ground). Positive values indicate an increase in path length under the perturbed condition. The dashed lines indicate identity and the solid lines show the fitted regression. $r^2$ and regression slope summarize sensitivity. #pdfnote[p. 12: Large red brackets wrapping entire Figure 8 caption + underlines under "sensitivity", "center", "path length" — review/tighten/reformat caption]]) <fig-sensitivity-and-agreement>

#jsm[again, the language around 'mediapipe' too loose, outside minds wont understand]
MediaPipe-derived path length demonstrated excellent agreement with the reference system  (ICC = 0.985). Mean bias was small (1.25 mm) with 95% limits of agreement at approximately ±66 mm. A slope of 0.90 indicated proportional underestimation of the path length, and the condition-stratified Bland-Altman results showed that this underestimation became more apparent in the more challenging balance conditions. By comparison, ViTPose and RTMPose-derived data showed poor agreement (ICC < 0.10), large positive biases of 726 and 1052 mm, respectively, and wide limits of agreement. Agreement statistics for all three backends are provided in #appendixtableref("pl-agreement"), with identity and Bland–Altman plots for RTMPose and ViTPose shown in #appendixfigref("agreement-all").

 MediaPipe also reproduced the condition-induced changes in COM path length. Across sensory perturbations, changes derived from MediaPipe were strongly associated with changes in the reference (r#super[2] = 0.83-0.96), and regression slopes were close to the ideal value of one (0.89-1.06). This indicates that MediaPipe captured not only absolute differences among participants and trials, but also the magnitude of the postural response to altered visual and surface conditions. A slight underestimation was observed for the visual perturbation. In contrast, changes derived from ViTPose and RTMPose showed weak correspondence with the reference (r#super[2] = 0.01–0.33), with slopes ranging from −5.48 to 1.45. Sensitivity statistics for all backends are provided in #appendixtableref("pl-sensitivity"), and the corresponding RTMPose and ViTPose identity plots are shown in #appendixfigref("sensitivity-all") .

3D COM velocity distributions provide an additional view of backend-specific measurement behavior (#suppref("com-velocity")).#jsm[upgrate this to a main fig]. MediaPipe and the marker-based reference showed similar mediolateral and anteroposterior velocity distributions, although the MediaPipe distributions had consistently longer tails. Differences were larger in the vertical direction during solid-ground conditions. Because little true vertical COM movement is expected while standing on a firm surface, variability in vertical velocity provides an indication of measurement noise. In the Eyes Open/Solid Ground condition, the across-trial standard deviation was 0.90 ± 0.26 mm/s for the reference, 2.40 ± 0.42 mm/s for MediaPipe, 9.60 ± 1.94 mm/s for ViTPose, and 14.25 ± 1.99 mm/s for RTMPose.

#figsupp(
  key: "com-velocity",
  caption: [Center-of-mass velocity distributions by direction and balance condition, MediaPipe-derived versus the marker-based reference. Distributions match closely in the mediolateral and anteroposterior directions, with a consistently longer tail in the MediaPipe data; the largest discrepancy is in the vertical direction during solid-ground conditions.],
)[
  #image("figures/balance/com_velocity_violin.png", width: 100%)
]


== Pose-estimation dependent scaling 

To evaluate global differences in reconstructed body size, we examined the uniform scale factor required to align each markerless reconstruction with the marker-based reference across trials from both tasks (@fig-scaling). A scale factor below 1 indicates that the markerless reconstruction was larger than the reference and therefore required downscaling. ViTPose showed a consistent scaling offset, with a median scale factor of 0.98 (range: 0.96-0.98), corresponding to reconstructions approximately 2-4% larger than the marker-based reference. By contrast, MediaPipe and RTMPose scale factors were centered near 1, indicating little systematic global scaling bias (MediaPipe median: 1.00, range: 0.98-1.01; RTMPose median: 1.00, range: 0.99-1.01).


 #figure(
  image("figures/scaling/scaling_factor_boxplot.svg", width: 70%),
  caption: [Uniform scale factors estimated for each trial during spatial
  alignment of the markerless reconstructions to the marker-based reference.
  Values are shown for RTMPose (orange), MediaPipe (blue), and ViTPose
  (green). A scale factor below 1 indicates that the markerless reconstruction
  was larger than the reference and required downscaling. The dashed horizontal
  line indicates a scale factor of 1, corresponding to no global difference
  in reconstructed size.],)
 <fig-scaling>

[*PLACEHOLDER: Maybe a video of all 3 fmc skeletons in their original alignment conditions? makes it very obvious where ViTPose is scaled larger*] #jsm[Yes, needs visualization - also scaling stuff should arguably come *first* as it is necessary for the other numbers (keypoints, angles, gait parameters ? )]\
#jsm[coloring needs work - same-colored dots on top of the box-and-whiskers isnt super clear]