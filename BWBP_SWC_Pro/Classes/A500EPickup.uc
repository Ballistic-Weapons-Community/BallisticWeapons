// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=de2fa7a25bef
//=============================================================================
// A500EPickup.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class A500EPickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BW_Core_WeaponStatic.Reptile.Reptile_PickupLo'
	PickupDrawScale=0.250000
	InventoryType=Class'BWBP_SWC_Pro.A500EDragon'
	RespawnTime=20.000000
	PickupMessage="You picked up the A500E 'Dragon' Chemical Weapon"
	PickupSound=Sound'BW_Core_WeaponSound.A73.A73Putaway'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.Reptile.Reptile_PickupHi'
	Physics=PHYS_None
	DrawScale=0.250000
	Skins(0)=Texture'BWBP_SkrithWar_Tex.Main.Dragon_Main'
	CollisionHeight=4.500000
}
