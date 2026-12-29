// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=8a28840059d9
//=============================================================================
// Fifty9Pickup.
//=============================================================================
class Fifty6Pickup extends BallisticHandgunPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.TigerUzi.TigerUziSkin');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.TigerUzi.TigerUziPickupHi');
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.TigerUzi.TigerUziPickupLo');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.TigerUzi.TigerUziPickupLo'
	PickupDrawScale=0.350000
	InventoryType=Class'BWBP_SWC_Pro.Fifty6MachinePistol'
	RespawnTime=20.000000
	PickupMessage="You picked up the Fifty-6 Machinegun Pistol"
	PickupSound=Sound'BW_Core_WeaponSound.XK2.XK2-Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.TigerUzi.TigerUziPickupHi'
	Physics=PHYS_None
	DrawScale=0.600000
	PrePivot=(Y=-16.000000)
	CollisionHeight=4.000000
}
