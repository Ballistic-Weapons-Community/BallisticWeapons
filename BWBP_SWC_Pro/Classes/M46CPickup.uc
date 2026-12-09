// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=a3e0f5ac7298
//=============================================================================
// M46Pickup.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class M46CPickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithWar_Static.M46CPickupLo'
	PickupDrawScale=0.400000
	InventoryType=Class'BWBP_SWC_Pro.M46CAssaultRifle'
	RespawnTime=20.000000
	PickupMessage="You picked up the M46C Combat Rifle"
	PickupSound=Sound'BW_Core_WeaponSound.M50.M50Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithWar_Static.M46CPickupHi'
	Physics=PHYS_None
	DrawScale=0.400000
	CollisionHeight=4.000000
}
