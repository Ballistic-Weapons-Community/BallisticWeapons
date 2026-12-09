// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=33bea28c5ffc
//=============================================================================
// M50Pickup.
//=============================================================================
class SARDPickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{

	Level.AddPrecacheMaterial(Shader'BWBP_SkrithInv_Tex.SARD.SARD-Shiny');
	Level.AddPrecacheMaterial(Combiner'BW_Core_WeaponTex.M50.NoiseComb');
	Level.AddPrecacheMaterial(Combiner'BW_Core_WeaponTex.M50.NoiseComb');

}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.SARD.SARDPickupHi');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.SARD.SARDPickupHi'
	InventoryType=Class'BWBP_SWC_Pro.SARDAssaultRifle'
	RespawnTime=20.000000
	PickupMessage="You picked up the SARD Assault Rifle"
	PickupSound=Sound'BW_Core_WeaponSound.M50.M50Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.SARD.SARDPickupHi'
	Physics=PHYS_None
	DrawScale=0.350000
	CollisionHeight=4.000000
}
