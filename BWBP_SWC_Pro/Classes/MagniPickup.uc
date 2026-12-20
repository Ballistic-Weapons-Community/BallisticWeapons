// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=1581023c20ac
//=============================================================================
// M290Pickup.
//=============================================================================
class MagniPickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.MiniThor.MiniThorSkin');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.MiniThor.MiniThorPack');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.MiniThor.MiniThorScopeSkin');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.MiniThor.MiniThorClipSkin');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.MiniThor.MiniThorPickupHi');

}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.MiniThor.MiniThorPickupHi'
	PickupDrawScale=0.200000
	InventoryType=Class'BWBP_SWC_Pro.MagniCannon'
	RespawnTime=20.000000
	PickupMessage="You picked up the Magni"
	PickupSound=Sound'BW_Core_WeaponSound.M290.M290Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.MiniThor.MiniThorPickupHi'
	Physics=PHYS_None
	DrawScale=0.200000
	CollisionHeight=3.500000
}
