// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=0d5a4064f249
//=============================================================================
// A52ESecondaryFire.
//
// A52E Grenade rolled underhand
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A52ESecondaryFire extends A52EPrimaryFire;
defaultproperties
{
	NoClipPreFireAnim="RollNoClip"
	SpawnOffset=(Z=-14.000000)
	PreFireAnim="PrepRoll"
	FireAnim="Roll"
	ProjectileClass=Class'BWBP_SWC_Pro.A52ERolled'
}
