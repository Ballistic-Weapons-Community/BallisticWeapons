// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=b53bfd60c9f8
//=============================================================================
// HVCMk9Pickup.
//=============================================================================
class HPSCMk3Pickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var float	HeatLevel;
var float	HeatTime;

function InitDroppedPickupFor(Inventory Inv)
{
    Super.InitDroppedPickupFor(None);

    if (HPSCMk3LightningGun(Inv) != None)
    {
    	HeatLevel = HPSCMk3LightningGun(Inv).HeatLevel;
    	HeatTime = level.TimeSeconds;
    }
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.PurpleLightningGun.PurpleLightGunSkin');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.PurpleLightningGun.PurpleLightGlassSkin');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.PurpleLightningGun.PurpLGPackSkin');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.PurpleLightningGun.PurpLGPackEnergy');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.PurpLG.PurpLGAmmoPack');
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.PurpLG.PurpLGPack');
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.PurpLG.PurpLGPickupHi');
}
defaultproperties
{
	bOnSide=False
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.PurpLG.PurpLGPickupHi'
	PickupDrawScale=0.250000
	InventoryType=Class'BWBP_SWC_Pro.HPSCMk3LightningGun'
	RespawnTime=20.000000
	PickupMessage="You got the HPSC-Mk3 Lightning Gun"
	PickupSound=Sound'BW_Core_WeaponSound.LightningGun.LG-Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.PurpLG.PurpLGPickupHi'
	Physics=PHYS_None
	DrawScale=0.400000
	PrePivot=(Z=-3.000000)
	CollisionHeight=4.500000
}
