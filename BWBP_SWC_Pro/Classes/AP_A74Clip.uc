// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=5a0ee927a6a9
//=============================================================================
// AP_A73Clip
//
// The charge module from the A73 Skrith Rifle. Gives ammo between 30 amd 50.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_A74Clip extends BallisticAmmoPickup;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
// Some of these are good, some not so good
auto state Pickup
{
	function BeginState()
	{
		AmmoAmount = default.AmmoAmount + (-20 + Rand(25));//40
		Super.BeginState();
	}
}
defaultproperties
{
	AmmoAmount=80
	InventoryType=Class'BWBP_SWC_Pro.Ammo_A74Cells'
	PickupMessage="You picked up a Skrith A74 energy cell"
	PickupSound=Sound'BW_Core_WeaponSound.Ammo.A73CellPickup'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.Ammo.A73Clip'
	DrawScale=0.300000
	Skins(0)=Texture'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRAmmoSkin'
	CollisionRadius=8.000000
	CollisionHeight=4.800000
}
