// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=8d2f2ddce9ef
//=============================================================================
// A73Pickup.
//=============================================================================
class A62Pickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
/*#exec OBJ LOAD FILE=BallisticWeapons2.utx
*/
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithStaff.SkrithStaffBladeSkin');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithStaff.SkrithStaffSkinA');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithStaff.SkrithStaffSkinB');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.SkrithStaff.SkrithStaffPick');
}
defaultproperties
{
	bOnSide=False
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.SkrithStaff.SkrithStaffPick'
	PickupDrawScale=0.700000
	InventoryType=Class'BWBP_SWC_Pro.A62SkrithStaff'
	RespawnTime=20.000000
	PickupMessage="You picked up the A62 Skrith Staff"
	PickupSound=Sound'BW_Core_WeaponSound.A73.A73Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.SkrithStaff.SkrithStaffPick'
	bOrientOnSlope=True
	Physics=PHYS_None
	DrawScale=0.600000
	PrePivot=(Z=7.000000)
	CollisionHeight=4.500000
}
