# modeling-and-control-of-an-everting-vine-robot
This project simulates a **DC pneumatic/hydraulic system** controlled using a **proportional (P) controller**.  
The system is modeled with nonlinear differential equations and solved numerically using `ode45`.
The goal is to regulate the **linear velocity** of the actuator (`ac` and `ge`) to a desired reference value.

The system includes:

- Electrical dynamics (current)
- Mechanical dynamics (velocity, inertia)
- Spring force interaction
- Friction modeling:
  - Static friction
  - Coulomb friction
- External pressure force
