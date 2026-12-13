local DbOption = require("Options.DbOption")
local Range = DbOption.Range
local i18n = require("i18n")
local _ = i18n.ptranslate

-- Combo values are whole numbers (the index into the item list, from 0).

return {
	rootMenu = DbOption.new():setValue(true):checkbox(),
	rootMenuNames = DbOption.new():setValue(true):checkbox(),
	paveAutoReacquire = DbOption.new():setValue(true):checkbox(),
	paveLead = DbOption.new():setValue(true):checkbox(),
	paveLeadTimeout = DbOption.new():setValue(2):combo({ DbOption.Item(_("20 seconds")):Value(0), DbOption.Item(_("25 seconds")):Value(1), DbOption.Item(_("30 seconds")):Value(2), DbOption.Item(_("35 seconds")):Value(3), DbOption.Item(_("40 seconds")):Value(4), DbOption.Item(_("45 seconds")):Value(5), DbOption.Item(_("50 seconds")):Value(6), DbOption.Item(_("55 seconds")):Value(7), DbOption.Item(_("60 seconds")):Value(8) }),
	paveRemoveDead = DbOption.new():setValue(true):checkbox(),
	strikeAutoFill = DbOption.new():setValue(true):checkbox(),
	strikeAutoAdvance = DbOption.new():setValue(true):checkbox(),
	paveText = DbOption.new():setValue(1):combo({ DbOption.Item(_("Off")):Value(0), DbOption.Item(_("Non-spoken only")):Value(1), DbOption.Item(_("All")):Value(2) }),
	contextListSource = DbOption.new():setValue(0):combo({ DbOption.Item(_("Strike List slots")):Value(0), DbOption.Item(_("Full Target List")):Value(1) }),
	laserAnyDigits = DbOption.new():setValue(false):checkbox(),
	mavAutoOn = DbOption.new():setValue(true):checkbox(),
	mavRequireMasterArm = DbOption.new():setValue(true):checkbox(),
	mavAarHandover = DbOption.new():setValue(true):checkbox(),
	mavPickDwell = DbOption.new():setValue(2):combo({ DbOption.Item(_("0.5 seconds")):Value(0), DbOption.Item(_("1.0 seconds")):Value(1), DbOption.Item(_("1.5 seconds")):Value(2), DbOption.Item(_("2.0 seconds")):Value(3), DbOption.Item(_("3.0 seconds")):Value(4) }),
	mavPickEarlyCage = DbOption.new():setValue(true):checkbox(),
	mavSearchLook = DbOption.new():setValue(true):checkbox(),
	mavSteerDg = DbOption.new():setValue(true):checkbox(),
	mavTrimStartOn = DbOption.new():setValue(true):checkbox(),
	insMaxRange = DbOption.new():setValue(120):slider(Range(30, 120)),
	insBearingMax = DbOption.new():setValue(150):slider(Range(50, 150)),
	insBearingWarn = DbOption.new():setValue(30):slider(Range(10, 60)),
	logToFile = DbOption.new():setValue(false):checkbox(),
}
