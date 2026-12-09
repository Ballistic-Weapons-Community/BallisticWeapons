// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=170b6dba7fd4
//=============================================================================
// MD24Pickup.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class B14R7Pickup extends BallisticHandgunPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.B14R7.B14R7_Main');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.B14R7.B14R7_Clip');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.B14R7.B14R7_Sight');
}

simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.B14R7.B14R7PickupHi');
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.B14R7.B14R7PickupLo');
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.B14R7.B14R7Ammo');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.B14R7.B14R7PickupLo'
	PickupDrawScale=0.600000
	InventoryType=Class'BWBP_SWC_Pro.B14R7Pistol'
	RespawnTime=10.000000
	PickupMessage="You picked up the B14R7 Pistol"
	PickupSound=Sound'BW_Core_WeaponSound.M806.M806Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.B14R7.B14R7PickupHi'
	Physics=PHYS_None
	DrawScale=0.600000
	CollisionHeight=4.000000
}
