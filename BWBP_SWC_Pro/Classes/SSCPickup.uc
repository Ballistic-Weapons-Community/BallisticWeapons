// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=f5622776d538
//=============================================================================
// HVCMk9Pickup.
//=============================================================================
class SSCPickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
defaultproperties
{
	bOnSide=False
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithWar_Static.SoundCannonPickup'
	PickupDrawScale=0.250000
	InventoryType=Class'BWBP_SWC_Pro.SSCSoundBlaster'
	RespawnTime=20.000000
	PickupMessage="You got the SSC Sound Blaster"
	PickupSound=Sound'BW_Core_WeaponSound.LightningGun.LG-Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithWar_Static.SoundCannonPickup'
	Physics=PHYS_None
	DrawScale=0.400000
	PrePivot=(Z=-3.000000)
	CollisionHeight=4.500000
}
