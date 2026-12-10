// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=c77657bad040
//=============================================================================
// FP7Pickup.
//=============================================================================
class AdrenShotPickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
/*
*/

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.AdrenShot.AdrenSyringe');

}

simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.AdrenShotPick');
}
defaultproperties
{
	bOnSide=False
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.AdrenShot.AdrenShotPick'
	PickupDrawScale=0.150000
	bWeaponStay=False
	InventoryType=Class'BWBP_SWC_Pro.AdrenShot'
	RespawnTime=20.000000
	PickupMessage="You picked up the AD-420 Stimpack"
	PickupSound=Sound'BW_Core_WeaponSound.Ammo.GrenadePickup'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.AdrenShot.AdrenShotPick'
	bOrientOnSlope=True
	Physics=PHYS_None
	DrawScale=0.150000
	Skins(0)=Shader'BWBP_SkrithInv_Tex.AdrenShot.AdrenShotShader'
	Skins(1)=Shader'BWBP_SkrithInv_Tex.AdrenShot.AdrenShotShader'
	CollisionRadius=8.000000
	CollisionHeight=3.500000
}
