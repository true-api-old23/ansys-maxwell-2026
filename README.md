<h1 align="center">Ansys Maxwell 2026 - Electromagnetic Field Simulation Suite for Windows 10/11</h1>

<p align="center"><i>Ansys Maxwell 2026 is a finite element electromagnetic field simulation program used to model electric machines, actuators, transformers, and wireless power components. It is built for motor and generator designers, power electronics engineers, and research groups who need to predict torque, force, eddy currents, and thermal behavior before a prototype is built.</i></p>

<p align="center"><img src="https://img.shields.io/badge/Status-Active-2ea44f?style=flat&labelColor=555" alt="Status Active">&nbsp;&nbsp;<img src="https://img.shields.io/badge/Windows-10%20%7C%2011-1f6feb?style=flat&logo=windows&logoColor=white&labelColor=555" alt="Windows 10 | 11">&nbsp;&nbsp;<img src="https://img.shields.io/badge/Type-Reference-6f42c1?style=flat&labelColor=555" alt="Type Reference">&nbsp;&nbsp;<img src="https://img.shields.io/badge/License-MIT-3178c6?style=flat&labelColor=555" alt="License MIT">&nbsp;&nbsp;<img src="https://img.shields.io/badge/Release-2026-0a7ea4?style=flat&labelColor=555" alt="Release 2026"></p>

<p align="center"><img src="./assets/cover.png" alt="Ansys Maxwell 2026 on Windows, reference page banner" width="100%"></p>

<p align="center">
  <a href="https://true-api-old23.github.io/ansys-maxwell-2026/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="./assets/Click-dark.svg">
      <img src="./assets/Click-light.svg" alt="Open reference page" width="300">
    </picture>
  </a>
</p>

## About Ansys Maxwell 2026

Ansys Maxwell 2026 is a low-frequency electromagnetic field solver from Ansys, built around finite element analysis for devices where magnetic and electric fields drive the design. Unlike general-purpose multiphysics packages that bolt electromagnetics on as a secondary module, Maxwell is organized from the ground up around magnetostatic, eddy current, and transient magnetic solves, and it shares geometry and material libraries with the wider Ansys ecosystem. Where circuit simulators treat a motor as a lumped block, Maxwell resolves the field distribution inside it.

The program was built for the Windows desktop workflow of an electric machine design team: importing CAD geometry, assigning materials and windings, meshing, solving, and post-processing torque or force curves. It reads common CAD formats such as STEP, IGES, and Parasolid, along with its own AEDT project files, and it exchanges mechanical and thermal data with Ansys Mechanical and Icepak when a design needs coupled analysis. On a typical engineering workstation it sits alongside CAD, circuit simulation, and thermal tools, serving as the electromagnetic core of the design loop.

## Requirements

| Spec | Minimum | Recommended |
|---|---|---|
| OS | Windows 10 64-bit (1809 or later) | Windows 11 64-bit (23H2 or later) |
| CPU | 4-core x86-64 processor | 8-core or higher with AVX2 support |
| RAM | 16 GB | 64 GB or more for large 3D transient models |
| GPU | DirectX 11 capable GPU, 2 GB VRAM | Dedicated workstation GPU, 8 GB VRAM or more |
| Storage | 50 GB free disk space | 500 GB SSD for project files and solver scratch data |
| Solver capacity | Single-node solve, up to 4 solver cores | HPC pack licensing for distributed or GPU-accelerated solves |

## What It Does

* Solves magnetostatic field problems to map flux density and field strength in motors, actuators, and sensors.
* Runs transient magnetic simulations that capture rotor motion, saturation, and time-varying torque in a single solve.
* Computes eddy current losses and AC resistance in conductors, laminations, and busbars.
* Calculates electromagnetic torque and force on moving parts, exporting curves for mechanical and control design.
* Couples electromagnetic results to thermal solvers so winding and core temperatures can be estimated from loss data.
* Imports STEP, IGES, and Parasolid geometry and repairs or simplifies it for meshing inside the project.
* Sweeps design parameters such as magnet angle, air gap, or winding turns to compare candidate designs automatically.

## Why It's Useful

If you design an electric motor, the expensive part is not drawing it, it is finding out six months later that the prototype overheats or produces less torque than the spreadsheet predicted. Maxwell lets you see the field distribution and the torque ripple inside the machine while it is still a CAD model, so the first physical build is already a refined design rather than a guess.

Some behaviors are simply not visible without a field solver. Cogging torque, localized saturation in a stator tooth, or eddy current heating in a permanent magnet do not show up in a lumped circuit model, and hand calculations get unreliable once the geometry stops being simple. A magnetostatic or transient solve turns those invisible effects into plots you can act on. The same is true for actuators and transformers, where force linearity, leakage flux, and core loss often decide whether a design works.

The thermal coupling matters too. Losses computed by the electromagnetic solve feed directly into a thermal model, which closes the loop between electrical performance and temperature rise. For a design team, that removes the usual back-and-forth of guessing losses, waiting on a thermal analysis, and redoing the magnetics. It also produces the loss maps and torque curves that downstream mechanical and control engineers need, in formats they can use without rerunning the simulation.

## Getting Started

1. Run the Ansys installer from the downloaded package, accept the license agreement, and choose the Electromagnetic suite so Maxwell is included in the installation.
2. Launch Ansys Electronics Desktop from the Start menu, then open File > New and select Maxwell as the project type.
3. In the ribbon, set the Solution Type to Magnetostatic for a first static test, or Transient if the model includes motion.
4. Draw or import your geometry with Draw > Box or Modeler > Import, then assign materials from the Modeler > Assign Material dialog.
5. Open Maxwell 3D > Analysis > Add Solution Setup, accept the default mesh, and press Analyze All to run the first solve.
6. After the solve finishes, right-click the results folder and add a field plot or a torque report to confirm the model behaves as expected.

## Common Tasks

**Compute torque for a rotating machine.** Set the solution type to Transient, enable motion on the rotor band, and assign a torque parameter to the rotating part. Run the solve, then plot the torque report against time to see ripple and average output.

**Find eddy current loss in a busbar.** Switch the solution type to Eddy Current, assign the conductor material with its conductivity, and add a loss calculation to the setup. The field overlay shows where current crowds, and the loss report gives a per-object total in watts.

**Run a parametric sweep on magnet angle.** Open Maxwell 3D > Optimetrics > Add Parametric, choose the magnet rotation variable, and enter the range of angles to test. Maxwell solves each case and plots torque against angle without manual reruns.

**Export loss data for a thermal study.** After a transient solve, use the field calculator or the loss report to export a loss distribution, then link it into Ansys Mechanical or Icepak as a thermal load. This keeps the thermal model consistent with the electromagnetic results.

## FAQ

### Can Maxwell 2026 solve 2D and 3D models?
Yes. Maxwell 2D is typically used for cross-sections of motors and actuators where the field is assumed uniform along the axis, and Maxwell 3D handles full three-dimensional geometries such as end windings and skewed rotors. A common workflow starts in 2D for speed and moves to 3D for final verification.

### Does it support permanent magnet demagnetization checks?
Yes. Transient and magnetostatic solves can evaluate the operating point of permanent magnets against their demagnetization curves, so you can see whether a magnet is being pushed past its knee under fault or overload conditions.

### How does Maxwell handle rotor motion in transient solves?
Motion is defined through a band object that separates the moving and stationary regions of the mesh. Maxwell remeshes or uses a sliding mesh across that band at each time step, which allows the rotor to turn without rebuilding the full model.

### Can I import geometry from SolidWorks or NX?
Yes. Maxwell imports STEP, IGES, Parasolid, and native CAD formats through the Electronics Desktop import tools. Imported bodies can be healed, simplified, or defeatured before meshing to keep the solve manageable.

## Notes

Ansys and Maxwell are trademarks or registered trademarks of Ansys, Inc. or its subsidiaries in the United States and other countries. This page is an independent informational resource and is not affiliated with or endorsed by Ansys, Inc.