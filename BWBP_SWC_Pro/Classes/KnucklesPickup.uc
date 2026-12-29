// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=f42c14db6bb8
//=============================================================================
// A909Pickup.
//=============================================================================
class KnucklesPickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
/*simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.A909.WristBladeSkin');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.Decals.A73BladeCut');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.Decals.A73BladeCutWood');
}*/
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.Knuckles.KnucklesPick');
}
defaultproperties
{
	bOnSide=False
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.Knuckles.KnucklesPick'
	PickupDrawScale=0.300000
	InventoryType=Class'BWBP_SWC_Pro.KnucklesWeapon'
	RespawnTime=10.000000
	PickupMessage="You picked up the metal knuckles."
	PickupSound=Sound'BW_Core_WeaponSound.A909.A909Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.Knuckles.KnucklesPick'
	bOrientOnSlope=True
	Physics=PHYS_None
	DrawScale=0.350000
	CollisionHeight=4.000000
}
