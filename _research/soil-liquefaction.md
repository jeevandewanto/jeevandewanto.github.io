---
title: Soil liquefaction
order: 2
# One sentence for the card on Home.
summary: "The results illustrate the onset and progression of liquefaction, including particle escape through gaps on the surface of the system."
# Figure for the card on Home.
image: /assets/img/research/liquefaction.jpg
image_alt: "Simulated grains flowing up between two heavy blocks, with the force network drawn in black"
---

Liquefaction of saturated granular materials is often discussed in broad, intuitive terms, with limited reference to micro-mechanics or computations based on the governing equations of motion.

The solid phase is modeled using the discrete element method (DEM) with polygonal particles, while the surrounding fluid is resolved using the finite element method (FEM) for incompressible viscous flow on a body-fitted triangular mesh. The DEM computes particle motion based on Newton’s equations, while the FEM solves the incompressible Navier–Stokes equations. We emphasize the importance of capturing flow behavior along particle surfaces to accurately compute fluid–solid interactions, particularly the form drag and friction drag forces acting on the particles.

![Simulated grains flowing up between two heavy blocks, with the force network drawn in black](/assets/img/research/liquefaction.jpg){: w="433" h="340"}
_A liquefaction test case, showing two heavy blocks of pavements pressing down on a granular assembly, with particles flowing out from the central region while submerged in fluid, and the inter-particle force network visualized. ([Summer Symposium 2026 abstract](https://researchmap.jp/dewanto/presentations/55617552))_

The results illustrate the onset and progression of liquefaction, including particle escape through gaps on the surface of the system. We discuss the micromechanics of the liquefaction based on the evolution of the force network in the granular matrix.

Text from: [ICCM2025 abstract](https://researchmap.jp/dewanto/presentations/55617389)
{: .work-meta }
