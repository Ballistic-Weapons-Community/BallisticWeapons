// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=9a258e9292be
//=============================================================================
// DTA909Head.
//
// Damagetype for A909 Blades to the head
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA999HeadNoCharge extends DTA999BladesNoCharge;
defaultproperties
{
	DeathStrings(0)="%k scalped %o with %kh wrist blades."
	DeathStrings(1)="%k scraped the flesh off %o's head."
	DeathStrings(2)="%o lost %vh head in a whirl of %k's blades."
	DeathStrings(3)="%k went Skrith on %o's face."
	DeathString="%k went Skrith on %o's face."
	bAlwaysSevers=True
	bSpecial=True
}
