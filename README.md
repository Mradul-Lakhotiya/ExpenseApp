# Expense Tracker App – Specification

## Design Philosophy

**Minimal, black-and-white expense tracking app**
- Black and white primary theme
- Color used **only** for meaning: **Green = income**, **Red = expense**
- No clutter, no unnecessary numbers
- Current month focus on Home, detailed analysis on Analytics

**Color Usage Philosophy**:
- Home Page: Primarily black and white (graph, text, layout)
- Analytics Page: Intentional use of green and red for data interpretation
- Accent colors (if any): Limited to black, white, green, or red only
- No additional colors introduced beyond this palette

## Home Page – Required Changes & Clarifications

### 1. Monthly Expense Header

* Include **only expenses from the current calendar month**
* Include:

  * One-time expenses in the current month
  * Auto-generated recurring expenses for the current month
* Exclude:

  * Future recurring expenses
  * Expenses outside the current month
* This is the **primary visual element** on the Home Page

---

### 2. Monthly Income Display

* Include **only income from the current calendar month**
* Include:

  * One-time income in the current month
  * Auto-generated recurring income for the current month
* Must be visually **secondary** to Monthly Expenses
* Font size must be significantly smaller than Monthly Expense Header
* Displayed directly below Monthly Expense Header

---

### 3. 6-Month Expense Graph

* Show **monthly total expenses only**
* Data range: **last 6 calendar months including current month**
* Each data point represents:

  * Total expenses for that month
  * Includes one-time + recurring expenses
* Months with no expenses must display as zero
* Graph must NOT include:

  * Income data
  * Balance data
  * Savings data
  * Category breakdown
* Minimal styling:

  * Single line
  * Black & white
  * No legend
  * No grid lines

---

### 4. Transactions List

* Display **only transactions from the current month**
* Include:

  * Expenses (negative)
  * Income (positive)
* Sorted by date (newest first)
* Read-only list on Home Page
* No editing or filtering on Home Page
* Each item shows:

  * Icon
  * Title/description
  * Amount (+/-)
  * Date

---

### 5. Timeframe Constraints

* Home Page displays **one month at a time**
* Default view is the current month
* Month navigation allows viewing previous months individually
* No date range selector on Home Page
* All historical comparisons belong to Analytics Page only

---

### 6. Explicitly Excluded from Home Page

* Savings amount
* Budget progress
* Category-wise analytics
* Insight or recommendation text
* Income vs expense comparisons

---

### 7. Bottom Navigation (Home Context)

* Center Add button is **not navigation**
* Add button opens a contextual action menu
* Add menu must:

  * Rotate plus (`+`) into cross (`×`)
  * Dim background
  * Show two diagonal action buttons:

    * Add Income (green)
    * Add Expense (red)

---

### 8. Month Navigation (Home Page Only)

#### Purpose

Allow the user to view financial data for different **individual months**, one at a time.

---

#### Placement

* Month navigation control must appear:

  * **Directly below the 6-Month Expense Graph**
  * Above the Transactions List

---

#### UI Structure

* Centered month label in short format (e.g., `Sep 2024`)
* Left arrow (`←`) to move to previous month
* Right arrow (`→`) to move to next month

Visual hierarchy:

* Month text is small and subtle
* Arrows are minimal and unobtrusive
* Must not visually compete with expense header or graph

---

#### Behavior Rules

* Tapping left arrow:

  * Moves view to the previous calendar month
* Tapping right arrow:

  * Moves view to the next calendar month
* Navigation updates **all Home Page data**, including:

  * Monthly Expense Header
  * Monthly Income Display
  * 6-Month Expense Graph (shifts window)
  * Transactions List

---

#### Constraints

* No date picker
* No custom date range selection
* Only month-by-month navigation
* Cannot navigate beyond:

  * First month of recorded data (past)
  * Current real-world month (future)

---

#### Formatting Rules

* Month must be displayed in short form:

  * Example: `Jan 2024`, `Sep 2023`
* Year must always be visible

---

#### Explicit Exclusions

* No swipe gestures for month change
* No dropdown month selector
* No animation-heavy transitions
* No month switching on Analytics Page (unless added later intentionally)

---

#### State Management Requirement

* Selected month must be:

  * Stored in a single shared state (e.g., `selectedMonth`)
  * Used consistently by all Home Page components
* Default selected month:

  * Current calendar month on app launch

---

#### Acceptance Criteria (Month Navigation Is Correct When)

* Changing the month updates **all Home Page components consistently**
* User can move month-by-month without confusion
* UI remains minimal and uncluttered
* No analytical comparisons are introduced

---

#### Copilot Instruction Summary

> Implement month navigation on Home Page using left/right arrows and a centered month-year label.
> Treat each month as a standalone snapshot.
> Do not introduce range selection or comparisons.

---

## End Goal for Home Page

* Home Page answers **only**:

  * How much was spent this month
  * How much was earned this month
  * How spending has trended over recent months
  * What transactions happened recently

**"Snapshot" Definition**: Home shows one month at a time (via navigation). The 6-month expense graph provides minimal historical context but does not enable comparisons or analysis—that remains on Analytics. Home is a snapshot with trend awareness, not full analysis.

---

## Analytics Page – Required Components & Constraints

### Purpose

Analytics page answers **different questions than Home**:

* How much have I saved over time?
* How do income and expenses compare month by month?
* Where is my money mostly going *this month*?

**Analytics = interpretation** | **Home = snapshot**

**Important**: Analytics always shows data for the **real current month** and ignores Home's selected month. If user navigates to "September 2024" on Home, Analytics still shows current month (December 2025) data.

---

### 1. Total Savings Header

* Display total savings accumulated since first month of usage
* Savings formula:
  * `monthlySavings = monthlyIncome - monthlyExpenses`
  * `totalSavings = sum(monthlySavings over all months)`
* Include all months from app start to current month
* Primary visual element on Analytics Page
* Large text with label: "Total saved"
* Simple display, no cards or charts

---

### 2. Monthly Savings Bar Graph

* Display one bar per calendar month
* Each bar's **total height** represents **total income** for that month
* Bar composition:

  * Full bar (green) = total income for that month
  * Red overlay segment = total expenses for that month
  * Visible green portion = savings (income - expenses)
* Visual interpretation:

  * If green is fully visible above red: positive savings
  * If red equals green height: zero savings (broke even)
  * If expenses exceed income: red portion extends beyond green (negative savings)
* Includes one-time + recurring transactions
* No daily data
* Minimal axis labels
* Colors follow design philosophy: **Green = income, Red = expense**

---

### 3. Monthly Expense Summary

* Show category-wise expense breakdown
* Only for the **real current month** (not historical)
* Sorted by highest expense (descending)
* Highlight top spending category/categories
* Text-based or minimal bars (no pie chart)
* Black & white with optional subtle accent (accent must be red if used, for expense emphasis)
* Read-only display

**Timeframe Justification**: While the bar graph shows historical trends, the expense summary answers "Where is my money going **right now**?" — making current-month focus appropriate. Historical category analysis can be added later if needed.

---

### 4. Explicit Constraints

* No transaction editing on Analytics Page
* No recent transaction list on Analytics Page
* No timeframe switching
* No budgets or recommendations
* No duplicate content from Home Page
* **Page content is read-only**: Analytics displays data but does not allow editing within the page
* **Page actions are available**: Add FAB remains functional for creating new transactions

---

### 5. Bottom Navigation

* Same bottom navigation as Home Page
* Add button **is active and functional** on Analytics Page
* Tapping Add opens the same income/expense action menu
* Adding transactions from Analytics immediately updates graphs
* Analytics icon highlighted as active

---

## End Goal for Analytics Page

* Explain **how and where money was saved**
* Provide monthly-level insight only
* Remain clean, minimal, and read-only

**Dual-Timeframe Design Acknowledgment**: Analytics intentionally combines:
- Historical multi-month bar graph (savings trends)
- Current-month expense summary (where money is going now)

This is a deliberate design choice to answer both "How did I do?" and "What am I doing?" in one view.

---

## Settings Page – Content Description

### Purpose

The Settings page is used for **user context**, **safe data management**, and **basic appearance preferences**.
It is **not** used for daily transaction workflows or analytics.

---

### Overall Layout

The Settings page is vertically structured into **three clear sections**, ordered from top to bottom:

1. User Information
2. Data Management
3. Appearance

The page follows the same minimal black-and-white design as the rest of the app.

---

### 1. User Information Section (Top)

This section appears at the very top of the Settings page and provides basic user context.

**Content**

* Circular user avatar (placeholder or initials)
* Username or display name (local label, not account)
* Optional subtitle such as "Personal profile"

**Behavior**

* Read-only on initial version
* No login or authentication
* Username defaults to device name or "User" on first launch
* Used only as a visual anchor and identity reference
* **Not a full profile system**: This is informational context only, not user account management

**Future Extension**: Username editing can be added later if needed, but is not part of initial scope

---

### 2. Data Management Section

This section contains options for managing and deleting stored financial data.
All destructive actions are separated into dedicated screens.

**Data Consistency Rule**: All deletions immediately affect:
* Home Page calculations and lists
* Analytics Page graphs and summaries
* All historical data views

**Recurring Transaction Deletion**: Deleting a recurring transaction:
* Stops future auto-generation
* **Keeps** all past auto-generated entries
* Past savings calculations remain unchanged
* Only prevents new entries from being created

#### A. Delete Expenses

**Display**

* A button or list item labeled **"Delete Expenses"**

**Behavior**

* Navigates to a separate Delete Expenses screen
* That screen shows a list of all expense transactions
* Each list item has a selectable circle on the left
* Users can:

  * Select individual expenses
  * Select multiple expenses
  * Use a "Select All" option
* A fixed bottom action button labeled **"Delete Selected"**
* Delete action requires a confirmation dialog
* Deletion is permanent

---

#### B. Delete Income

**Display**

* A button or list item labeled **"Delete Income"**

**Behavior**

* Navigates to a separate Delete Income screen
* That screen shows:

  * One-time income entries
  * Recurring income sources
* Each item has a selectable circle on the left
* Supports:

  * Multi-selection
  * Select all
* Deleting recurring income stops future auto-generation
* Confirmation required before deletion

---

### 3. Appearance Section

This section controls basic visual preferences.

**Content**

* Section label: **"Appearance"**
* Two selectable options:

  * Light Mode
  * Dark Mode

**Behavior**

* Only one option can be active at a time
* Changes apply immediately
* Preference is stored locally
* No additional appearance customization

---

### Interaction & Safety Rules

* No transaction creation UI **on** Settings page itself
* However, **Add FAB works** from Settings page (opens action menu)
* No analytics or charts on Settings page
* No swipe-to-delete actions
* All destructive actions require explicit confirmation
* **Page content is read-only**: Settings displays options but doesn't allow inline editing
* **Page actions are available**: Add FAB and navigation to management screens remain functional

### Bottom Navigation

* Same bottom navigation as Home and Analytics
* Add button **is active and functional** on Settings Page
* Settings icon highlighted as active

---

## End Goal for Settings Page

Provide a **clean, safe, and predictable environment** for:

* Viewing basic user information
* Managing stored financial data
* Adjusting app appearance

The Settings page must remain minimal and focused on maintenance rather than daily use.

---

## Design Trade-offs and Intentional Tensions

This section acknowledges philosophical edge cases that result from deliberate design choices.

### 1. Color Usage: "Black-and-white primary" vs Analytics Visual Weight

**Tension**: Design philosophy emphasizes black-and-white, but Analytics uses prominent green/red bars.

**Rationale**: Home maintains black-and-white primacy. Analytics uses color intentionally for **data interpretation**, where color communicates meaning (income vs expense). This is a conscious escalation from "decorative minimalism" to "semantic color."

**Outcome**: Accepted. Color serves purpose, not decoration.

---

### 2. Home Page: "Snapshot" with Historical Context

**Tension**: Home is described as a "snapshot," but includes a 6-month expense graph.

**Rationale**: "Snapshot" refers to showing **one month's financial state at a time**. The 6-month graph provides trend awareness without enabling comparisons or analysis. It answers "Is this month normal?" without requiring navigation to Analytics.

**Outcome**: Accepted. "Snapshot with trend awareness" is more precise but verbose.

---

### 3. "Read-only" Language vs Active Add FAB

**Tension**: Analytics and Settings are described as "read-only" but Add FAB is active.

**Rationale**: "Read-only" applies to **page content** (no inline editing), not **page actions** (Add FAB, navigation). This distinction is clarified explicitly in sections 4 (Analytics) and Interaction Rules (Settings).

**Outcome**: Accepted. Language is precise when read in context.

---

### 4. Analytics Ignores Home's Selected Month (UX Discontinuity)

**Tension**: User selects September 2024 on Home, switches to Analytics, sees December 2025 data.

**Rationale**: Analytics answers global questions ("How much have I saved overall?"). Tying it to Home's selected month would create **misleading historical analysis** for a non-current month. Analytics must always show **real current state**.

**Outcome**: Accepted. Documented explicitly. May require user education in-app.

---

### 5. Savings Bar Graph: Cognitive Density vs Minimal Philosophy

**Tension**: Savings bars encode three concepts (income, expense, savings) in one visual element.

**Rationale**: This is the **core insight visualization** of the entire app. The cognitive load is justified because it answers the primary Analytics question: "How much did I save and why?" A simpler graph would require multiple separate charts.

**Outcome**: Accepted. Complexity is concentrated in one place by design.

---

### 6. Mutable Financial History (Deletions Recalculate Analytics)

**Tension**: Deleting transactions recalculates "Total saved," mutating historical data.

**Rationale**: This app is a **personal tracking tool**, not an immutable audit log. Users must be able to correct mistakes. Historical accuracy improves with deletions, not degrades.

**Outcome**: Accepted. If audit-level immutability is needed later, add an "Archive" feature instead of deletion.

---

### 7. User Information Section Without Interaction

**Tension**: User Information exists but cannot be edited.

**Rationale**: Provides **visual anchor** and **personalization** without requiring account infrastructure. Editing can be added later if user feedback demands it. Omission is intentional scope control.

**Outcome**: Accepted. Minimally sufficient for v1.

---