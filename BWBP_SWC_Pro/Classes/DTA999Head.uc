// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=0b791471f59c
//=============================================================================
// DTA999Head.
//
// Damagetype for A999 Blades to the head
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class DTA999Head extends DTA999Blades;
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
