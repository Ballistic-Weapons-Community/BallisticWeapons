// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=53b51f98a8ec
//=============================================================================
// AP_MD24Clip.
//
// Clips for the MD24.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_B14R7Clip extends BallisticAmmoPickup;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
defaultproperties
{
	AmmoAmount=24
	InventoryType=Class'BWBP_SWC_Pro.Ammo_B14R7Clip'
	PickupMessage="You got two 12 round 10mm B14R7 Clips"
	PickupSound=Sound'BW_Core_WeaponSound.Ammo.ClipPickup'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.B14R7.B14R7Ammo'
	DrawScale=0.500000
	Skins(0)=Texture'BW_Core_WeaponTex.MD24.MD24_Clip'
	Skins(1)=Texture'BWBP_SkrithInv_Tex.B14R7.B14R7_Clip'
	CollisionRadius=8.000000
	CollisionHeight=16.000000
}
