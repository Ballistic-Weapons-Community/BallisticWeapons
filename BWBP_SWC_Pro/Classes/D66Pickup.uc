// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=b184249ce17a
//=============================================================================
// D49Pickup.
//=============================================================================
class D66Pickup extends BallisticHandgunPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithWar_Tex.Main.D66RevolverSkin');
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BW_Core_WeaponStatic.D49.D49PickupLo'
	PickupDrawScale=0.300000
	InventoryType=Class'BWBP_SWC_Pro.D66Revolver'
	RespawnTime=10.000000
	PickupMessage="You picked up the D66 Revolver"
	PickupSound=Sound'BW_Core_WeaponSound.M806.M806Putaway'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.D49.D49PickupHi'
	Physics=PHYS_None
	DrawScale=0.600000
	Skins(0)=Shader'BWBP_SkrithWar_Tex.Main.D66-Shiny'
	CollisionHeight=4.000000
}
