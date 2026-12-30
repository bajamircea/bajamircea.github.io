---
layout: post
title: 'Nature of light'
categories: physics quantum
---

What is light, enough so that you can be dangerous when talking about quantum
computers.

{% include mathjax.html %}

# Mid to late 1600s: refraction. Particle or wave? Particle!

Optical phenomena have been studied for a long time. The ancient Greeks,
Ptolemy, the Arabs, all had their discoveries and contributions.

<div align="center">
{% include assets/2026-12-20-nature-of-light/1-lens-mirror.svg %}
</div>

By the second half of the 1600s they had plenty of experimental evidence. They
knew that light travels mostly in a straight line. Mirrors and lenses were
understood, leading to geometric models for light and interaction with optic
devices.

Galileo, who was trained as a musical instrument maker, made an income building
telescopes. He then pointed it to the sky leading to [further scientific
discoveries][galileo]. The Danish astronomer Ole Roemer gave an estimate for
the speed of light in space, based on timings of the eclipses of the Io
satellite of Jupiter. Newton used the prism to produce a spectrum: the sunlight
breaks into components of different colours.

Refraction is light changing angle as it travels into a different medium. It's
what explains behaviour of lenses. The angle is different for different
colours, which explains the behaviour of the prism.

What is the nature of the light? Huygens says it's a wave, and this gives a
nice explanation for Snell's law of refraction. But Newton says it's particles.
Newton had such a reputation at the time, that the idea that light is particles
won.


# Detour: Snell's law of refraction wave explanation

In this diagram two rays refract from air at an angle $$\theta_1$$ from
vertical into glass at a smaller angle $$\theta_2$$ from vertical.

<div align="center">
{% include assets/2026-12-20-nature-of-light/2-refraction.svg %}
</div>

In Huygens' wave explanation, each point generates a tiny ripple, a wavelet
that causes the wave to propagate. The wavelet from $$A_1$$ propagates to
$$A_2$$ through air in the same time as the wavelet from $$B_1$$ to $$B_2$$
through glass. $$B_1B_2$$ is shorter than $$A_1A_2$$ due to the light being
slower through glass than through air.

This leads to:
- speed of light in air: $$v_1 = \dfrac{A_1 A_2}{\Delta t}$$, in glass $$v_2 =
  \dfrac{B_1 B_2}{\Delta t}$$, in vacuum: $$c$$
- index of refraction in air: $$n_1 = \dfrac{c}{v_1}$$, in glass: $$n_2 =
  \dfrac{c}{v_2}$$
- therefore $$A_1 A_2 = \dfrac{c \Delta t}{n_1}$$ and $$B_1 B_2 = \dfrac{c
  \Delta t}{n_2}$$
- same segment two ways: $$B_1 A_2 = \dfrac{A_1 A2}{\sin(\theta_1)} =
  \dfrac{B_1 B2}{\sin(\theta_2)}$$
- substitute and invert gives Snell's law of refraction: $$n_1 \sin(\theta_1) =
  n_2 \sin(\theta_2)$$. Dutch mathematician Willebrord Snell found the law
  experimentally in 1621, and it was known previously by Ibn Sahl in 984, but
  the wave theory provides an explanation.


# Early to mid 1800s: diffraction and interference. Wave!

So what happens if light is blocked and it can only pass through narrow
apertures?

<div align="center">
{% include assets/2026-12-20-nature-of-light/3-diffraction_patterns.svg %}
</div>

The first picture, on the left, shows the projection on a wall for
monochromatic red light passing through a single small circular aperture. You
would expect a central spot, maybe larger than the aperture, but that's about
it. Instead after the central spot you get concentric rings of dark and light.
If the light were white instead of monochromatic, the central spot would look
white, but then the rings for different colours would not overlap creating some
rainbow/spectrum effect. Turns out that the wave theory has a good explanation
for this phenomenon of **diffraction, the spread of light around obstacles**,
including the ring positions.

The second picture, in the middle, shows what you would expect to see for two
circular apertures near one another, basically a shifted overlap of the pattern
for one aperture, but it turns out that you only get that if for example you
use an independent source of light for each aperture.

The third picture, on the right, shows the unexpected behaviour for two
circular apertures if light waves arrive with the same phase at both apertures.
You end up with a superimposed pattern of additional fringes on top of the
pattern for a single aperture. The wave theory has a good explanation for this
fringe as **interference between the waves in each aperture**.

Narrow slits rather than pinhole circular apertures are easier to analyze.

Thomas Young used a double slit setup in 1801, with sunlight rather than
monochromatic, and an additional aperture preceding the double slit so that the
light arrives in phase.

Below is a setup using monochromatic light and the additional preceding slit
(though modern experiment setups can use laser light and remove the need for
the additional preceding slit). Note things are not to scale.

<div align="center">
{% include assets/2026-12-20-nature-of-light/4-double_slit.svg %}
</div>

In a famous science competition debate in 1818 around the French Academy of
Sciences, Poisson pointed out that Fresnel's revival of wave nature of light
would imply a spot of light at a certain distance range behind a circular
obstacle, and Arago, the head of committee decided to actually perform the
experiment that found the spot.

This settled the wave nature of light, culminating with Maxwell's equations.

Note that waves come in different forms:
- sound waves are longitudinal, the air compresses and extends in the direction
  of travel
- light/electromagnetic waves are transverse, the electric field oscillates
  perpendicular to the direction of travel
- water waves are somewhere in between


# Detour: single slit diffraction simple model

Light of wavelength $$\lambda$$ passes horizontally through an aperture of
width $$a$$, projecting on a vertical wall. The light projected on the wall
shows a diffraction pattern, based on the angle from horizontal $$\theta$$.

This phasor approach is called Fraunhofer diffraction that uses the far-field
approximation where incoming and outgoing rays are parallel. In reality it's
expected that they would meet, but this simplified approach makes geometry
easier assuming that the screen is relatively far.

First divide the slit into $$N$$ infinitesimal strips. Each strip has a width
$$a/N$$. The amplitude of the electric field is $$E/N$$ with phase changing
from one strip to another by $$2\pi/\lambda \cdot a/N \cdot \sin(\theta)$$.

<div align="center">
{% include assets/2026-12-20-nature-of-light/5-single_slit_model.svg %}
</div>

These can be represented as phasors, straight for $$\theta = 0$$, but then they
turn on the circumference of a circle, forming an arc from the start of the
first phasor to the end of the last. The length of the arc will be $$N$$ times
bigger, therefore $$E$$. The total phase $$\phi$$ will also be $$N$$ times
bigger, therefore $$\phi = 2\pi/\lambda \cdot a \cdot \sin(\theta)$$. Because
$$\phi$$ is in radians, the relation involving the radius $$R$$ is $$R \cdot
\phi = E$$, therefore the radius $$R = E/\phi$$. Surprisingly, this holds even
when we deal with more than a semicircle, $$\phi > \pi$$, including when we
deal with a closed circle $$\phi = 2\pi$$ (where minima occur), or as the
phasors curl onto themselves into a smaller circle $$\phi > 2\pi$$.

Then the combined phasor is the chord $$E(\theta)$$. Dividing that into half
gives a right triangle where $$\sin(\phi/2) = (E(\theta)/2) / R$$. This also
holds even if $$\phi$$ goes over $$\pi$$ or over $$2\pi$$. Therefore
$$E(\theta) = 2R \sin(\phi/2)$$.

Substitute radius you get: $$E(\theta) = E \sin(\phi/2) / (\phi/2)$$.

With the shortcut that $$\beta = \phi/2$$ we get $$E(\theta) = E \sin(\beta) /
\beta$$ where $$\beta = \pi/\lambda \cdot a \cdot \sin(\theta)$$.

For $$\theta = 0$$, $$E_0 = E $$. Also intensity $$I$$ is proportional to the
square of the electric field.

This gives:
- electric amplitude: $$E(\theta) = E_0 \cdot \sin(\beta) / \beta$$
- where: $$\beta = \pi/\lambda \cdot a \cdot \sin(\theta)$$
- intensity: $$I(\theta) = I_0 \cdot (\sin(\beta) / \beta)^2$$.


# Detour: double slit interference simple model

Light of wavelength $$\lambda$$ passes horizontally through two openings of
width $$a$$ at distance $$d$$ between their centers, projecting on a vertical
wall. The light arrives phase coherent at the two slits. The light projected on
the wall shows an interference pattern, of additional light bands compared with
diffraction, based on the angle from horizontal $$\theta$$.

This model also uses the same phasor approximations.

Each slit produces, centred on the slit, $$E_1 = E_2 = E_{slit} \cdot
\sin(\beta) / \beta$$, where $$\beta = \pi/\lambda \cdot a \cdot
\sin(\theta)$$, but the second one has the phase shifted by $$\delta =
2\pi/\lambda \cdot d \cdot \sin(\theta)$$.

<div align="center">
{% include assets/2026-12-20-nature-of-light/6-double_slit_model.svg %}
</div>

Putting the second phasor at the end of the first results in an isosceles
triangle with an exterior angle of $$\delta$$, so the internal equal angles are
$$\delta/2$$. The base is $$E_{total}$$ composed of two segments with property
$$\cos(\delta/2) = (E_{total}/2) / E_1$$, so  $$E_{total}(\theta) = 2 \cdot E_1
\cdot \cos(\delta/2)$$.

So then we have:
- electric amplitude: $$E_{total}(\theta) = 2 E_{slit} \cdot \sin(\beta) /
  \beta \cdot \cos(\delta/2)$$
- where $$\beta = \pi/\lambda \cdot a \cdot \sin(\theta)$$
- and $$\delta = 2\pi/\lambda \cdot d \cdot \sin(\theta)$$
- intensity: $$I(\theta) = I_0 \cdot (\sin(\beta) / \beta)^2 \cdot
  (\cos(\delta/2))^2$$.

So we see that the interference has practically the same envelope as single
slit diffraction, but with additional rapid inner fringes.


# Late 1800s, early 1900s: photon. Particle!

If light was a wave, then the belief is that it needs some sort of medium to
propagate through: the aether. There were several theories of how the aether
interacts with the Earth movement. If only you could perform an experiment that
would see the light travelling at different speeds at different orientations,
that would provide more info on the nature of the aether.

This is what Michelson and Morley tried to establish in 1887 using a careful
setup involving interference. To their surprise, the result was a negative one:
they did not detect any difference, eventually abandoning the idea of aether
altogether.

Another key experiment was a series of experiments on the photoelectric effect.
A polished piece of metal, illuminated with ever shorter wavelength radiation,
starts at some point to emit electrons. But for wavelength longer than the
threshold, electrons are not emitted.

It was Einstein that provided the ideas to solve these issues. On one direction
he went to develop the theory of relativity. On the other, for the
photoelectric effect, he imagined that maybe light comes into distinct packets
of energy (1905), related to the wavelength, that the electrons are locked in
some energy valley and you need a certain amount of energy to set them free,
just increasing the intensity of light does not increase the energy of a
packet, but once the threshold to overcome the energy valley, the released
electrons' kinetic energy increases linearly. These packets were named photons
(1926) by the chemist Gilbert N. Lewis.

<div align="center">
{% include assets/2026-12-20-nature-of-light/7-photoelectric.svg %}
</div>

Now light is particles again. Though these are different from Newton's.
Newton's corpuscles are tiny classical projectiles with known speed and
trajectory. These new particles are packets of energy.


# 1926: quantum mechanics, Schrödinger. Wave!

If light is both a wave and a particle, then don't particles such as the
electron behave like a wave (De Broglie 1924)? The experimental evidence is
that yes, for example single particles fired one at a time through double slits
show statistical patterns that look like the wave interference.

That led in 1926 (100 years ago) to Schrödinger's wave function. But again,
this is a different wave from the classical ones, Born proposed (1926) that it
should be interpreted in terms of probabilities e.g. of finding a particle at a
given location.

Another aspect is the loss of determinism, even in principle, with examples
like Heisenberg's Uncertainty Principle (1927) ruling out the ability to
determine the exact position and momentum and John Bell's Theorem (1964) ruling
out hidden variables that would determine measurement outcomes in advance.


# Late 1900s, early 2000s: quantum computers work

Quantum computers use quantum phenomena to do calculations before eventually
translating it to binary results.

As an example of a task that they can do that is not possible with classical
computers see Elitzur–Vaidman bomb tester (1993) that can be used
probabilistically to check if a bomb trigger works without triggering it.

Via polarization, light gives us an option to use it to build a fundamental
state for the quantum computer, the qubit.

Classical light/electromagnetic waves can be polarized, referring to the
orientation of the electric field perpendicular to the direction of travel. It
can stay in a fixed orientation, but at its most general it can describe an
ellipse as a combination of two perpendicular fields of different amplitudes
and with a phase difference.

A polarizing beam splitter (PBS) is a glass cube built out of two right angle
prisms cemented together with a special coating at the 45 degrees hypotenuse.
When light enters it at 45 degrees to the coating, it splits it into light that
goes through with a linear horizontal polarization, and light reflected at 90
degrees from the initial direction, this time with a vertical polarization.

Light polarization is related to the quantum spin of a photon. The photon is a
spin-1 particle that can only have a $$+1\hbar$$ or $$-1\hbar$$ spin.

Concretely, you would describe the state of a photon in a quantum computer as
$$|\psi\rangle = \alpha |H\rangle + \beta |V\rangle$$.

$$|H\rangle$$ and $$|V\rangle$$ link to qubits $$|0\rangle$$ and $$|1\rangle$$
in that you can have a binary measurement that you can do to detect a photon in
one direction or the other after a PBS. The $$|H\rangle$$ and $$|V\rangle$$ are
the eigenstates for the PBS i.e. the states that the photon ends up in, which
the PBS does not change, if the photon is already in that state.

$$\alpha$$ and $$\beta$$ are complex numbers that can be manipulated via gate
devices (including a PBS), eventually being related to the probability of
ending in one of the two binary states.


# Conclusion

When looking at quantum computers, often people quote superposition and
entanglement, and say "well, it's confusing". The point I wanted to make is
that before we got there, if we look at just light, things have always been
complicated and confusing. Part of the confusion comes from unfamiliarity with
experimental data. But luckily we've been able to build theories that explain
the experimental observations. Theories have quirks out of the need to match
observations.


# Reference

- [OpenStax University Physics Volume 3
  2026](https://openstax.org/details/books/university-physics-volume-3)

- [MIT, Barton Zwiebach: 8.04, Spring 2016, Quantum Physics I, first three
  lectures](https://ocw.mit.edu/courses/8-04-quantum-physics-i-spring-2016/pages/video-lectures/part-1/)

- [Arago/Poisson/Fresnel spot](https://en.wikipedia.org/wiki/Arago_spot)

- [List of Galileo's discoveries using the telescope][galileo]

[galileo]:    {% post_url 2024-10-27-hume-first-enquiry %}
