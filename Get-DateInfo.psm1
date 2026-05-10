function Get-DateInfo
{
	# .ExternalHelp .\docs\Get-DateInfo-Help.xml

	[CmdletBinding(DefaultParameterSetName = 'Date')]

	#region PARAMETERS

	param(
		[Parameter(Position = 0)]
		[datetime] $Date = (Get-Date),

		[Parameter(ParameterSetName = 'DayOfWeek')]
		[switch] $DayOfWeek,

		[Parameter(ParameterSetName = 'DayOfYear')]
		[switch] $DayOfYear,

		[Parameter(ParameterSetName = 'IsWeekDay')]
		[switch] $IsWeekDay,

		[Parameter(ParameterSetName = 'IsWeekEnd')]
		[switch] $IsWeekEnd
	)

	#endregion PARAMETERS


	#region MAIN

	$WeekDays = @(
		[System.DayOfWeek]::Monday
		[System.DayOfWeek]::Tuesday
		[System.DayOfWeek]::Wednesday
		[System.DayOfWeek]::Thursday
		[System.DayOfWeek]::Friday
	)

	$WeekEnds = @(
		[System.DayOfWeek]::Saturday
		[System.DayOfWeek]::Sunday
	)

	switch ($PSCmdlet.ParameterSetName)
	{
		'Date' { $Date }
		'DayOfWeek' { $Date.DayOfWeek }
		'DayOfYear' { $Date.DayOfYear }
		'IsWeekDay' { $Date.DayOfWeek -in $WeekDays }
		'IsWeekEnd' { $Date.DayOfWeek -in $WeekEnds }
	}

	#endregion MAIN

}