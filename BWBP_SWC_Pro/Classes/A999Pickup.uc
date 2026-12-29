// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=0a040d7d33b2
//=============================================================================
// A909Pickup.
//=============================================================================
class A999Pickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var float	ChargeLevel;
var float	ChargeTime;

function InitDroppedPickupFor(Inventory Inv)
{
    Super.InitDroppedPickupFor(None);

    if (A999SkrithBlades(Inv) != None)
    {
    	ChargeLevel = A999SkrithBlades(Inv).ChargeLevel;
    	ChargeTime = level.TimeSeconds;
    }
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.EnergyBlade.EnergyWristBladeSkin');
}

simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.EnergyBlades.EnergyBladesPick');
}
defaultproperties
{
	bOnSide=False
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.EnergyBlades.EnergyBladesPick'
	PickupDrawScale=0.300000
	InventoryType=Class'BWBP_SWC_Pro.A999SkrithBlades'
	RespawnTime=10.000000
	PickupMessage="You picked up the A999 Electrified Skrith Wrist Blades"
	PickupSound=Sound'BW_Core_WeaponSound.A909.A909Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.EnergyBlades.EnergyBladesPick'
	bOrientOnSlope=True
	Physics=PHYS_None
	DrawScale=0.350000
	CollisionHeight=4.000000
}
