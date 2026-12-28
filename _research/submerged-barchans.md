---
title: Submerged barchan dunes
order: 3
# One sentence for the card on Home.
summary: "Suitable velocity-pressure boundary conditions should stabilize fluid simulations with ambiguous obstacles and flow patterns."
# Figure for the card on Home.
image: /assets/img/research/barchan-lee-vortex.png
image_alt: "Simulated flow vortices behind a submerged dune of polygonal grains"
---

Particle interactions within the heap and collision from entrained particles induce instabilities in the flow computation due to the changing forces between the flow field and the granular assembly.

Particle surfaces effectively are the boundaries for the FEM. Integrating the Form Drag and the Friction Drag of the fluid acting on the surface gives us the effective drag force acting on the particles.

![Simulated flow vortices behind a submerged dune of polygonal grains](/assets/img/research/barchan-lee-vortex.png){: w="1338" h="648"}
_Formation of leeward vortice with a double vortex in the wake and a single Moffat-eddy on the closed boundary on top. ([DEM10 poster](https://researchmap.jp/dewanto/presentations/55617267))_

We have found that additional pressure boundary conditions stabilize inflow-outflow simulations at least for *Re* < 300 (*Re* is the Reynolds number). We hope that our approach will help to improve both physicality and stability in flow problems where the obstacle shape actually changes.

Text from: [DEM10 poster](https://researchmap.jp/dewanto/presentations/55617267)
{: .work-meta }
