-- DCS plugin entry for the Jester Survivability options page (Options > Special).
declare_plugin("Jester Survivability",
{
	image		= "JesterSurvivability.png",
	installed	= true,
	dirName		= current_mod_path,
	displayName	= "Jester Survivability",
	shortName	= "Jester Survivability",
	fileMenuName = "Jester Survivability",
	version		= "1.1.0",
	state		= "installed",
	info		= _("Settings for the Jester Survivability mod (missile detection, warning calls and countermeasure programs for the F-4E Jester)."),

	Skins =
	{
		{
			name	= "JesterSurvivability",
			dir		= "Theme",
		},
	},

	Options =
	{
		{
			name	= "Jester Survivability",
			nameId	= "JesterSurvivability",
			dir		= "Options",
		},
	},
})

plugin_done()
