# Cycle Flow Monitor — Interactive Bicycle Traffic Visualization

An interactive data visualization made in **Processing (Java)** that turns bicycle commuter survey data (`data.csv`, 129 rows) into an animated three-lane road with live stats.

---
## Motivation
A few months ago, I was hit by a car while cycling and sent flying. Thankfully, I was wearing a helmet and walked away with nothing worse than a bruise. That experience prompted me to collect real-world commuter data across different times of day to see how many cyclists actually prioritize safety on the road. Run the sketch to explore the patterns for yourself.
## How to Read the Visuals

Every bike riding across the screen represents one row from `data.csv`:

| Data Column | What It Looks Like | Meaning |
| :--- | :--- | :--- |
| **Time (`Time`)** | **Road Lane** | **Lane 1:** Morning Rush (`08:00`) • **Lane 2:** Afternoon Rush (`16:00`) • **Lane 3:** Off-Peak (`07:00`–`17:00`) |
| **Bike Type (`Type`)** | **Wheel Color** | **Yellow Wheels:** Electric Bike • **White Wheels:** Regular Bike |
| **Rider Sex (`Sex`)** | **Bike Frame** | **Straight Top Bar:** Male (`M`) • **Pink Curved Frame:** Female (`F`) |
| **Helmet (`Helmet`)** | **Helmet Shape** | **Green Half-Circle** above the seat: Yes (`Y`) • **Nothing:** No (`N`) |

---

## Controls & Features

* **Filter by Time:** Click the buttons in the top bar (`0: ALL`, `1: 08:00 RUSH`, `2: 16:00 RUSH`, `3: OFF-PEAK`) or press keys **`0`**, **`1`**, **`2`**, **`3`**.
* **Check Individual Bikes:** **Hover** over any bike to see its details, or **click** a bike to pin its info card while it moves (click the empty road to unpin).
* **Pause / Play:** Press **`Space`** to pause or resume the traffic (the dot in the top-left turns green when playing and yellow when paused).

---

## Design Process (SCAMPER Method)

I used the **SCAMPER** method to improve the design step by step:

* **Substitute:** Instead of using normal bar charts or pie charts, I used an animated road where each row of data is a moving bike.
* **Combine:** I combined moving bikes (showing individual rows) with live stats in the HUD (showing overall totals and percentages) on the same screen.
* **Adapt:** I adapted the straight men's bike frame into a pink curved `bezier()` line for the female bikes.
* **Modify:** I split the road from 2 lanes into 3 lanes (`08:00`, `16:00`, and Off-Peak) so the 8 AM rush hour wasn't too crowded, and made the HUD text bigger so it's easy to read on screen.
* **Put to Another Use:** I used basic Processing shapes (`arc`, `circle`, `ellipse`, `bezier`, and `line`) to represent data—like using wheel colors for electric bikes and a green arc for helmets.
* **Eliminate:** Instead of a big text-heavy legend table, I drew one small example bike at the bottom with labels pointing to each part.
* **Reverse / Rearrange:** Instead of just letting bikes ride past, I added controls so the user can pause the sketch, filter by lane, and click bikes to inspect their exact CSV data.

---

## Live Stats

* **Top Bar:** Shows the status, clickable lane filter buttons, a **Helmet % Gauge**, a **Male/Female Bar**, and the count of visible riders and electric bikes.
* **Lane Stat Boxes:** Small boxes on the right side of each lane showing how many bikes are in that lane.
* **Bottom Key:** A small diagram at the bottom of the screen explaining what the colors and shapes mean.

### AI Use & Credits

* **AI Tool Used:** Google Gemini (used for debugging and layout feedback).
* **How AI Was Used:**
  * Helped troubleshoot style bleeding in Processing (`pushStyle()` / `popStyle()`) and scaling math for the `bezier()` curve.
  * Helped check coordinate spacing for the HUD layout.
  * Helped in formatting the README.md file
* **My Own Work:** I came up with the visual concept, designed the bike illustrations, mapped the CSV data to the visuals, and wrote and assembled the sketch.

---
© 2026 Hussein. All rights reserved.
