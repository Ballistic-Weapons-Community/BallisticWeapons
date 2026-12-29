// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=c2f56ca77979
//=============================================================================
// Brass_Uzi.
//
// A pistol shell casing that flies out left
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class Brass_UziDown extends BWBrass_Default;

#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
defaultproperties
{
	StartVelocity=(Y=-60.000000,Z=-60.000000)
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.Brass.EmptyPistolRound'
	DrawScale=0.090000
}
