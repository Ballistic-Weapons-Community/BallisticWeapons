// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=3dba2fe3f68f
//=============================================================================
// BOGPPickup.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class WBOGPPickup extends BallisticHandgunPickup
	placeable;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.M806.M806_Main');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.Brass.EmptyPistolRound');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.M806.PistolMuzzleFlash');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.Ammo.M806Clip');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.WBOGP.WBOGPPickHi'
	PickupDrawScale=0.500000
	InventoryType=Class'BWBP_SWC_Pro.WBOGPPistol'
	RespawnTime=10.000000
	PickupMessage="You picked up the WBORT-99 Pistol"
	PickupSound=Sound'BW_Core_WeaponSound.M806.M806Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.WBOGP.WBOGPPickHi'
	Physics=PHYS_None
	DrawScale=0.500000
	Skins(0)=Texture'BWBP_SkrithInv_Tex.WBOGP.whiteBOGP_Main'
	CollisionHeight=4.000000
}
