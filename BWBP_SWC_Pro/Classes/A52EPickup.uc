// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=89fe508cd0f4
//=============================================================================
// A52EPickup.
//=============================================================================
class A52EPickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
defaultproperties
{
	bOnSide=False
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithWar_Static.SkrithGrenadePickupHi'
	PickupDrawScale=0.500000
	bWeaponStay=False
	InventoryType=Class'BWBP_SWC_Pro.A52EGrenade'
	RespawnTime=20.000000
	PickupMessage="You picked up the A52E Toxic Grenade"
	PickupSound=Sound'BW_Core_WeaponSound.Ammo.GrenadePickup'
	StaticMesh=StaticMesh'BWBP_SkrithWar_Static.SkrithGrenadePickupHi'
	bOrientOnSlope=True
	Physics=PHYS_None
	Skins(0)=Texture'BWBP_SkrithWar_Tex.Main.Dragon_Main'
	CollisionHeight=5.600000
}
