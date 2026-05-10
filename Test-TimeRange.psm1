function Test-TimeRange
{
	<#
	.SYNOPSIS
		Tests whether the current time is within a specified time range.


	.DESCRIPTION
		The Test-TimeRange function checks whether the current time falls within a specified
		start and end time.

		The function supports both same-day ranges, such as 01:00 to 07:00, and overnight
		ranges, such as 22:00 to 07:00.

		The start and end times are both inclusive.

		For example:
			01:00 to 07:00 means 01:00 through 07:00.

		If Start and End are the same value, the function treats the range as a full-day
		match and returns True.


	.PARAMETER Start
		Specifies the start of the time range.

		The value must be a valid TimeSpan between 00:00 and 23:59:59.999.

	.PARAMETER End
		Specifies the end of the time range.

		The value must be a valid TimeSpan between 00:00 and 23:59:59.999.


	.EXAMPLE
		Test-TimeRange -Start '01:00' -End '07:00'

		Returns True if the current time is between 01:00 and 07:00.

	.EXAMPLE
		if (Test-TimeRange -Start '01:00' -End '07:00') {
			.\Run-NightlyScript.ps1
		}

		Runs a script only if the current time is within the specified time range.

	.EXAMPLE
		Test-TimeRange -Start '22:00' -End '07:00'

		Returns True if the current time is between 22:00 and 07:00, crossing midnight.

	.EXAMPLE
		Test-TimeRange -Start '00:00' -End '00:00'

		Returns True because identical Start and End values are treated as a full-day match.


	.INPUTS
		None.

		This function does not accept pipeline input.


	.OUTPUTS
		System.Boolean

		Returns True if the current time is within the specified time range.
		Returns False if the current time is outside the specified time range.


	.NOTES
		This function was originally created as a helper for another project,
		but it has no dependencies and works well as a standalone utility.

		Disclaimer:
			The code is provided "as is", with all possible faults,
			defects or errors, and without warranty of any kind.
			Use this script at your own risk.

		© DoubleThePsycho Development.


	.LINK
		Developer's Github: https://github.com/DoubleThePsycho


	.COMPONENT
		PowerScript


	.ROLE
		Utility


	.FUNCTIONALITY
		Time range evaluation

#>

	# .ExternalHelp .\docs\Test-TimeRange-Help.xml

	#region PARAMETERS

	[CmdletBinding()]

	[Alias('Test-TimeWindow')]

	[OutputType([System.Boolean])]

	param(

		#MARK: Start
		[Parameter(Mandatory, Position = 0 )]
		[Alias('From', 'After')]
		[ValidateScript({
				if ($_ -lt [System.TimeSpan]::Zero -or $_ -ge [System.TimeSpan]::FromDays(1))
				{
					throw 'Start must be a time between 00:00 and 23:59:59.999.'
				}

				return $true
			})]
		[System.TimeSpan]
		${Start},

		#MARK: End
		[Parameter(Mandatory, Position = 1)]
		[Alias('To', 'Before')]
		[ValidateScript({
				if ($_ -lt [System.TimeSpan]::Zero -or $_ -ge [System.TimeSpan]::FromDays(1))
				{
					throw 'End must be a time between 00:00 and 23:59:59.999.'
				}

				return $true
			})]
		[System.TimeSpan]
		${End}
	)

	#endregion PARAMETERS


	#region MAIN

	$CurrentTime = (Get-Date).TimeOfDay

	$CrossesMidnight = $Start -gt $End

	if ($CrossesMidnight)
	{
		return (($CurrentTime -ge $Start) -or ($CurrentTime -le $End))
	}

	return (($CurrentTime -ge $Start) -and ($CurrentTime -le $End))

	#endregion MAIN

}