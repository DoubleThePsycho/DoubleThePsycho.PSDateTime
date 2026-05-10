# DoubleThePsycho.PSDateTime

A collection of Date/Time helper functions for Windows PowerShell.

## Requirements

- Windows PowerShell 5.1

## Installation

Clone into your modules directory:

```powershell
git clone https://github.com/DoubleThePsycho/DoubleThePsycho.PSDateTime `
    "$env:USERPROFILE\Documents\WindowsPowerShell\Modules\DoubleThePsycho.PSDateTime"
```

## Functions

---

### Convert-TimeSpanToString

Converts a `[System.TimeSpan]` to a human-readable duration string. Weeks, days, hours, minutes, and seconds are included when non-zero. Milliseconds are opt-in via `-Milliseconds`.

**Alias:** `Convert-TimeToString`

#### Parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `-TimeSpan` | `[timespan]` | Yes | The timespan to convert. Accepts pipeline input. |
| `-Milliseconds` | `[switch]` | No | Include milliseconds in the output. |

#### Examples

```powershell
Convert-TimeSpanToString 00:00:02
```
> 2 seconds

```powershell
Convert-TimeSpanToString "15.23:45:01.0332982"
```
> 2 weeks, 1 day, 23 hours, 45 minutes, 1 second

```powershell
Convert-TimeSpanToString "00:00:01.0134962" -Milliseconds
```
> 1 second, 13 milliseconds

```powershell
Write-Host ('Backup completed in {0}.' -f (Convert-TimeSpanToString $StopWatch.Elapsed))
```
> Backup completed in 15 minutes, 20 seconds.

Pipeline input is supported:

```powershell
$StopWatch.Elapsed | Convert-TimeSpanToString
```

---

### Get-DateInfo

Returns information about a date, or tests whether a date falls on a weekday or weekend. Defaults to the current date when no `-Date` is provided.

#### Parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `-Date` | `[datetime]` | No | The date to query. Defaults to today. |
| `-DayOfWeek` | `[switch]` | No | Returns the day of the week as a `[System.DayOfWeek]`. |
| `-DayOfYear` | `[switch]` | No | Returns the day of the year as an integer. |
| `-IsWeekDay` | `[switch]` | No | Returns `True` if the date falls on a weekday (Monday–Friday). |
| `-IsWeekEnd` | `[switch]` | No | Returns `True` if the date falls on a weekend (Saturday–Sunday). |

#### Examples

```powershell
Get-DateInfo
```
> Returns the current date as a `[datetime]`.

```powershell
Get-DateInfo -DayOfWeek
```
> Returns the current day of the week, e.g. `Saturday`.

```powershell
Get-DateInfo -IsWeekDay
```
> Returns `True` if today is a weekday.

```powershell
Get-DateInfo -Date '2000-01-01' -DayOfYear
```
> 1

---

### Test-TimeRange

Tests whether the current time falls within a specified time range. Supports same-day and overnight ranges. Both the start and end times are inclusive.

If `-Start` and `-End` are equal, the function returns `True` (treated as a full-day match).

**Alias:** `Test-TimeWindow`

#### Parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `-Start` | `[timespan]` | Yes | Start of the time range (00:00–23:59:59). Aliases: `From`, `After`. |
| `-End` | `[timespan]` | Yes | End of the time range (00:00–23:59:59). Aliases: `To`, `Before`. |

#### Examples

```powershell
Test-TimeRange -Start '01:00' -End '07:00'
```
> Returns `True` if the current time is between 01:00 and 07:00.

```powershell
Test-TimeRange -Start '22:00' -End '07:00'
```
> Returns `True` if the current time is between 22:00 and 07:00, crossing midnight.

```powershell
if (Test-TimeRange -Start '01:00' -End '07:00') {
    .\Run-NightlyScript.ps1
}
```
> Runs a script only if the current time is within the specified time range.
