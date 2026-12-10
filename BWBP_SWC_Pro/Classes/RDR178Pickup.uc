// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=ab237afa4930
//=============================================================================
// FP9Pickup.
//=============================================================================
class RDR178Pickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.RadarGun.RadarGunSkin');

}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.RadarGun.RadarGunPick');
}
defaultproperties
{
	bOnSide=False
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.RadarGun.RadarGunPick'
	PickupDrawScale=0.370000
	bWeaponStay=False
	InventoryType=Class'BWBP_SWC_Pro.RDR178Radar'
	RespawnTime=20.000000
	PickupMessage="You picked up the RDR178 Radar Gun"
	PickupSound=Sound'BW_Core_WeaponSound.FP9A5.FP9-Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.RadarGun.RadarGunPick'
	bOrientOnSlope=True
	Physics=PHYS_None
	DrawScale=0.600000
	CollisionHeight=5.600000
}
