// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=a8afd0706384
//=============================================================================
// A500Pickup.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class A666Pickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithWar_Static.SSWPickupHi'
	PickupDrawScale=0.250000
	InventoryType=Class'BWBP_SWC_Pro.A666Centipede'
	RespawnTime=20.000000
	PickupMessage="You picked up the A666 Skrith Super Weapon"
	PickupSound=Sound'BW_Core_WeaponSound.A73.A73Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithWar_Static.SSWPickupHi'
	Physics=PHYS_None
	DrawScale=0.250000
	CollisionHeight=4.500000
}
