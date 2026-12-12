-- DCS plugin entry for the Jester A/G+ options page (Options > Special).
declare_plugin("Jester A/G+",
{
	image		= "JesterAGPlus.png",
	installed	= true,
	dirName		= current_mod_path,
	displayName	= "Jester A/G+",
	shortName	= "Jester A/G+",
	fileMenuName = "Jester A/G+",
	version		= "1.1.0",
	state		= "installed",
	info		= _("Settings for the Jester A/G+ mod (Strike List, Jester Maverick, Pave Spike, WRCS and INS update for the F-4E Jester)."),

	Skins =
	{
		{
			name	= "JesterAGPlus",
			dir		= "Theme",
		},
	},

	Options =
	{
		{
			name	= "Jester A/G+",
			nameId	= "JesterAGPlus",
			dir		= "Options",
		},
	},
})

plugin_done()
