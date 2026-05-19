---
name: time-cost-calculator
description: Calculates current time cost in hours and dollars for any process, then projects savings after automation. Use whenever the user wants ROI on an automation.
---

# Time Cost Calculator

Quantify what a workflow currently costs and what it costs after install.

## Inputs

A workflow (ideally already mapped via `process-mapping`) plus:
- Frequency: how often does it run (per day, per week, per client)
- Time per run: minutes
- Owner billable rate (default $100/hr blended if not given)

## Calculation

```
weekly_runs = runs per week (calculate from frequency)
weekly_minutes = weekly_runs * minutes_per_run
weekly_hours = weekly_minutes / 60
annual_hours = weekly_hours * 52
current_cost = annual_hours * billable_rate

post_install_minutes_per_run = <ops time after automation, often 0 to 5 min review>
post_install_weekly_hours = (weekly_runs * post_install_minutes_per_run) / 60
post_install_annual_hours = post_install_weekly_hours * 52

annual_hours_saved = annual_hours - post_install_annual_hours
annual_dollar_saved = annual_hours_saved * billable_rate
```

## Output

```
## Time Cost: <workflow name>

### Current state
- Frequency: <per day | per week | per client>
- Weekly runs: <X>
- Time per run: <X minutes>
- Weekly hours: <X>
- Annual hours: <X * 52>
- Annual cost at $<rate>/hr: $<value>

### After install
- Time per run: <X minutes (review only)>
- Weekly hours: <X>
- Annual hours: <X>
- Annual cost: $<value>

### Recovery
- Hours saved per year: <X>
- Dollars saved per year: $<value>
- Payback period (using your install fee): <weeks>

### Assumptions
- Billable rate: $<rate>/hr (label as user provided or default)
- Frequency assumption: <one line>
```

## Rules

- Always label the billable rate as "user provided" or "default $100/hr"
- Round annual hours to whole numbers
- Round dollar amounts to nearest $100 unless they are below $1,000
- Never write "could save up to" hedges. State the calculation. If the user wants conservative, double the post install minutes
