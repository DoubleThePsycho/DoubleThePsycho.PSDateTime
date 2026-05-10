function Convert-TimeSpanToString
{
	# .ExternalHelp .\docs\Convert-TimeSpanToString-Help.xml

	[Alias('Convert-TimeToString')]

	[CmdletBinding()]

	param(
		[Parameter(Mandatory, Position = 0, ValueFromPipeline)]
		[timespan]$TimeSpan,

		[switch]$Milliseconds
	)

	$days  = 0
	$weeks = [Math]::DivRem($TimeSpan.Days, 7, [ref]$days)

	$parts = [System.Collections.Generic.List[string]]::new()

	if ($weeks                 -gt 0) { $parts.Add(('{0} week{1}'        -f $weeks,                 $(if ($weeks                 -ne 1) { 's' } else { '' }))) }
	if ($days                  -gt 0) { $parts.Add(('{0} day{1}'         -f $days,                  $(if ($days                  -ne 1) { 's' } else { '' }))) }
	if ($TimeSpan.Hours        -gt 0) { $parts.Add(('{0} hour{1}'        -f $TimeSpan.Hours,        $(if ($TimeSpan.Hours        -ne 1) { 's' } else { '' }))) }
	if ($TimeSpan.Minutes      -gt 0) { $parts.Add(('{0} minute{1}'      -f $TimeSpan.Minutes,      $(if ($TimeSpan.Minutes      -ne 1) { 's' } else { '' }))) }
	if ($TimeSpan.Seconds      -gt 0) { $parts.Add(('{0} second{1}'      -f $TimeSpan.Seconds,      $(if ($TimeSpan.Seconds      -ne 1) { 's' } else { '' }))) }
	if ($Milliseconds -and
	    $TimeSpan.Milliseconds -gt 0) { $parts.Add(('{0} millisecond{1}' -f $TimeSpan.Milliseconds, $(if ($TimeSpan.Milliseconds -ne 1) { 's' } else { '' }))) }

	$parts -join ', '
}
