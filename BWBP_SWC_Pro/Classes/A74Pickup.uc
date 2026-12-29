// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=e354538ea6db
//=============================================================================
// A73Pickup.
//=============================================================================
class A74Pickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRAmmoSkin');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRBladeSkinA');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRBladeSkinB');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithHR.SkrithHREnergy');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRScopeSkin');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRSkinA');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRSkinB');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithHR.A74BladeCut');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithHR.A74BladeCutWood');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithHR.A74Scorch');
	/*
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.GunFire.A73MuzzleFlash');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.GunFire.A73Projectile');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.GunFire.A73Projectile2');*/
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.SkrithHR.SkrithHRPick');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.SkrithHR.SkrithHRPick'
	InventoryType=Class'BWBP_SWC_Pro.A74SkrithRifle'
	RespawnTime=20.000000
	PickupMessage="You picked up the A74 Skrith Hunting Rifle"
	PickupSound=Sound'BW_Core_WeaponSound.A73.A73Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.SkrithHR.SkrithHRPick'
	Physics=PHYS_None
	DrawScale=0.187500
	CollisionHeight=4.500000
}
