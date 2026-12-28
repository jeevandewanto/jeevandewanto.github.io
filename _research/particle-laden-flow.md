---
title: Particle-laden flow in porous media
order: 1
# One sentence for the card on Home.
summary: "Particle-laden flow through porous media is present in many geophysical and industrial processes."
# Figure for the card on Home.
image: /assets/img/research/porous-flow-card.jpg
image_alt: "Simulated fluid velocity in a porous section, with small particles carried between larger grains"
---

Particle-laden flow through porous media is present in many geophysical and industrial processes. However, the micromechanics of transport are often described only in broad and intuitive terms, with limited reference to computations based on the underlying physics.

In our two-dimensional simulations of particle-laden flow, the triangular finite element (FEM) mesh conforms to the outline of the polygonal discrete element (DEM) particles: the particle boundary nodes are simultaneously the boundary nodes of the fluid. The hydrodynamic forces can therefore be computed directly from the velocity and pressure on the particle surface, without empirical drag laws.

![Simulated pressure and fluid velocity around a small polygonal particle between larger grains](/assets/img/research/particle-between-grains.jpg){: w="1030" h="566"}
_Snapshot of the coupled DEM–FEM simulation showing a small polygonal particle moving between larger particles of the porous medium. Arrows show the FEM-resolved fluid velocity, while the pressure contour highlights higher pressure upstream and lower pressure downstream of the particle, generating the driving force. ([WCPT10 abstract](https://researchmap.jp/dewanto/presentations/55617529))_

By extracting subsamples of increasing size from a larger porous domain, we find a clear convergence from micro-geometry dependence to bulk behavior. This identifies the size of the Representative Elementary Volume (REV) of approximately 20 times the maximum particle diameter. We compare a disordered granular configuration with ordered square and staggered grid arrangements, all having the same porosity. The ordered systems exhibit higher permeability and more regular flow patterns, demonstrating the strong influence of pore structure on macroscopic flow.

The FEM and the DEM are solved separately (a partitioned coupling). The partitioned coupling is stable for sand in water, but it becomes unstable around neutral buoyancy. An adaptive time step can stabilize a neutrally buoyant particle at the cost of a small time step, but no time step stabilizes particles that are lighter than the fluid.

Text from: [WCPT10 abstract](https://researchmap.jp/dewanto/presentations/55617529), [Winter Symposium 2026 abstract](https://researchmap.jp/dewanto/presentations/55617577), [Powders & Grains 2025 paper](https://doi.org/10.1051/epjconf/202534008008)
{: .work-meta }
