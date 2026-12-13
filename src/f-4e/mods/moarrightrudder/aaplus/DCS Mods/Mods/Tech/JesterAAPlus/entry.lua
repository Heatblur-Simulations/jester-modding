-- DCS plugin entry for the Jester A/A+ options page (Options > Special).
declare_plugin("Jester A/A+",
{
	image		= "JesterAAPlus.png",
	installed	= true,
	dirName		= current_mod_path,
	displayName	= "Jester A/A+",
	shortName	= "Jester A/A+",
	fileMenuName = "Jester A/A+",
	version		= "1.0.0",
	state		= "installed",
	info		= _("Settings for the Jester A/A+ mod (air-to-air radar search, lock, IFF and AWACS cues for the F-4E Jester)."),

	Skins =
	{
		{
			name	= "JesterAAPlus",
			dir		= "Theme",
		},
	},

	Options =
	{
		{
			name	= "Jester A/A+",
			nameId	= "JesterAAPlus",
			dir		= "Options",
		},
	},
})

plugin_done()
