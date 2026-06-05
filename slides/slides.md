---
marp: true
theme: default
paginate: true
---

# Influence of Structural Parameters on NPN Transistors

In this study, we evaluate how changing three key structural parameters affects the performance of an NPN transistor:

1. **Base Width ($W_B$)**
2. **Emitter Doping ($N_D$)**
3. **Collector Doping ($N_C$)**

---

# 1. Changing the Base Width

![Base Width diagram](base_width.svg)

**What it does:** 
A narrower base significantly increases the collector current ($I_C$) and reduces the base current ($I_B$).

**Why this happens:** 
With a narrower base, electrons have a much shorter distance to travel. They cross to the collector quickly, giving them less time to recombine with holes. 
- More electrons successfully reach the collector (higher $I_C$).
- Fewer holes are lost to recombination, so the base needs to supply fewer holes (lower $I_B$).

---

# 2. Changing the Emitter Doping

![Emitter Doping diagram](emitter_doping.svg)

**What it does:** 
A higher emitter doping concentration further reduces the base current ($I_B$).

**Why this happens:** 
The high density of dopants in the emitter acts as a strong barrier. This barrier effectively blocks holes in the base from diffusing (or leaking) backward into the emitter. By restricting this backward flow, the overall demand for base current drops.

---

# 3. Changing the Collector Doping

![Collector Doping diagram](collector_doping.svg)

**What it does:** 
Higher collector doping increases the "Early Effect", which causes the collector current to rise unintentionally as the output voltage ($V_{CE}$) increases.

**Why this happens:** 
When voltage increases, a depletion region forms. A highly doped collector acts as a wall, blocking this region from expanding into the collector. Forced backward, the depletion region expands into the base instead. This physically shrinks the effective base width even further, artificially speeding up electron flow.

---


# Understanding the Early Effect

![Early Effect diagram](early_effect.svg)

**What is the Early Effect?**
Also known as **base-width modulation**, the Early Effect is the variation in the effective width of the base in a Bipolar Junction Transistor (BJT) due to a variation in the applied base-to-collector voltage.

**Mechanism:**
As the collector-emitter voltage ($V_{CE}$) increases, the reverse bias across the collector-base junction also increases. This widens the depletion region at this junction. Because the depletion region extends into the base, it reduces the effective neutral base width. 
This expansion leads to a steeper concentration gradient of minority carriers in the base, which consequently causes an unintended increase in the collector current ($I_C$) without any increase in the base current.

---

# Experimental Confirmation: Output Characteristics

![Output Characteristics](../Combined%20-%20Common%20Emitter%20Output%20Characteristics.png)

**Agreement with Theory:** 
- The significantly higher lines for Transistor A confirm that a narrower base produces a much larger collector current ($I_C$).
- The upward slope of the lines (instead of being flat) confirms the Early Effect caused by collector doping shrinking the base.

---

# Experimental Confirmation: Current Gain ($\beta$)

![Beta vs IC Plot](../Combined%20-%20Beta%20vs%20IC%20Plot.png)

**Agreement with Theory:** 
- Current gain ($\beta$) is the ratio of $I_C$ to $I_B$. 
- The massively higher peak gain for Transistor A confirms that the combination of a narrower base (higher $I_C$) and higher emitter doping (lower $I_B$) successfully maximizes transistor efficiency.
