// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=7ada9af77987
//=============================================================================
// SARPrimaryFire.
//
// Average power, 600RpM, rifle range, low accuracy assault rifle fire.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class CSARPrimaryFire extends SARPrimaryFire;

//Spawn shell casing for first person
/*
     Damage=(Min=20.000000,Max=30.000000)
     DamageHead=(Min=75.000000,Max=110.000000)
     DamageLimb=(Min=8.000000,Max=15.000000)

     Damage=(Min=30.000000,Max=40.000000)
     DamageHead=(Min=75.000000,Max=110.000000)
     DamageLimb=(Min=10.000000,Max=15.000000)
*/
defaultproperties
{
	DamageType=Class'BWBP_SWC_Pro.DTCSARRifle'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTCSARRifleHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTCSARRifle'
}
