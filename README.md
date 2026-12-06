# DearDataProject
Creative coding Dear Data Project

# Cyclist Traffic Data Visualization

An interactive Processing sketch that visualizes cyclist traffic patterns from a CSV dataset (`data.csv`). Each cyclist is procedurally rendered based on their recorded attributes—distinguishing between bike frame styles, electric vs. standard bikes, helmet usage, and rush-hour vs. non-rush-hour travel times.

---

## Visual Encoding

Each bike on the road represents a single row from `data.csv`:

* **Frame Style:**
  * **Standard Diamond Frame:** Male riders (`M`)
  * **Pink Step-Through Frame:** Female riders (`F`)
* **Wheel Color:**
  * **Yellow Wheels:** Electric bikes (`Electric`)
  * **White Wheels:** Standard/non-electric bikes
* **Safety Gear:**
  * **Green Helmet:** Drawn above the seat for riders wearing a helmet (`Y`)
* **Road Lanes & Layout:**
  * **Split View (Default - Mode `0`):** The road is divided by a dashed yellow line. Rush-hour cyclists (`8:00` and `16:00`) travel in the top lane, while non-rush-hour cyclists travel in the bottom lane.
  * **Unified View (Modes `1` & `2`):** When filtering by a single time period, the center divider disappears and cyclists spread across the full width of the road.

---

## Controls & Interactions

### Keyboard Controls
| Key | Action |
| :--- | :--- |
| **`0`** | **All Traffic (Default):** Displays both rush-hour and non-rush-hour cyclists in split lanes. |
| **`1`** | **Rush Hour Only:** Filters for `8:00` and `16:00` traffic across the full road. |
| **`2`** | **Non-Rush Hour Only:** Filters for all other hours across the full road. |
| **`SPACE`** | **Pause / Resume:** Freezes or resumes traffic movement. |

### Mouse Controls
* **Hover over a bike:** Highlights the bike with a white bounding box and displays a live tooltip at the cursor showing its CSV details (Type, Hour, Rider Sex, and Helmet status).
* **Click a bike:** Locks onto the bike with a yellow highlight box so the info card follows it across the screen.
* **Click another bike / empty road:** Switches the lock to the newly clicked bike, or clears the active selection if clicking empty asphalt.
