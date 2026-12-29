// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=f88f19de3bfc
//=============================================================================
// G5Pickup.
//=============================================================================
class A700Pickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var bool bEmptyMesh;		// Thrown without a rocket in it

replication
{
	reliable if (Role==ROLE_Authority)
		bEmptyMesh;
}

simulated event PostNetBeginPlay()
{
	Super.PostNetBeginPlay();
	if (Role < ROLE_Authority && bEmptyMesh)
		ShowEmptyMesh();
}

simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithRL.SkrithRLScreenBase');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithRL.SkrithRocketBack');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithRL.SkrithRocketBaseSkin');
	Level.AddPrecacheMaterial(Texture'BWBP_SkrithInv_Tex.SkrithRL.SkrithRocketLauncher_Main');

}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.SkrithRL.SkrithRLPick');
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.SkrithRL.SkrithRLPickEmpty');
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.SkrithRL.SkrithRocket');
	Level.AddPrecacheStaticMesh(StaticMesh'BWBP_SkrithInv_Static.SkrithRL.SkrithRocketAmmo');

}

function InitDroppedPickupFor(Inventory Inv)
{
    Super.InitDroppedPickupFor(None);

    if (A700SkrithRocketLauncher(Inv) != None)
    {
	MagAmmo = A700SkrithRocketLauncher(Inv).MagAmmo;
	ChangePickupMesh();
    }
}

simulated event Tick(float DT)
{
	local PlayerController PC;

	if (ChangeTime > 0 && level.TimeSeconds > ChangeTime && (IsInState('Sleeping') || /*!level.Game.bWeaponStay || */!PlayerCanSeeMe()))
		OnItemChange(self);

	super(UTWeaponPickup).Tick(DT);


	if (level.NetMode == NM_DedicatedServer)
		return;

	PC = Level.GetLocalPlayerController();
	if (PC==None)
		return;
	if (PC.ViewTarget != None && VSize(Location - PC.ViewTarget.Location) > LowPolyDist * (90 / PC.FOVAngle))
	{
		if (StaticMesh != LowPolyStaticMesh)
			SetStaticMesh(LowPolyStaticMesh);
	}
	//Prevents mesh from changing from the correct mesh if the gun has no ammo
	else if (StaticMesh != default.StaticMesh && StaticMesh != StaticMesh'BWBP_SkrithInv_Static.SkrithRL.SkrithRLPickEmpty')
	{
		//log("MagAmmo: "$MagAmmo);
		SetStaticMesh(default.StaticMesh);
	}
}

simulated function ChangePickupMesh()
{
	if (MagAmmo == 0)
	{
		bEmptyMesh = true;
		ShowEmptyMesh();
	}
}

simulated function ShowEmptyMesh()
{
		SetStaticMesh(StaticMesh'BWBP_SkrithInv_Static.SkrithRL.SkrithRLPickEmpty');
		LowPolyStaticMesh = StaticMesh'BWBP_SkrithInv_Static.SkrithRL.SkrithRLPickEmpty';
}
defaultproperties
{
	LowPolyStaticMesh=StaticMesh'BWBP_SkrithInv_Static.SkrithRL.SkrithRLPick'
	PickupDrawScale=0.250000
	InventoryType=Class'BWBP_SWC_Pro.A700SkrithRocketLauncher'
	RespawnTime=20.000000
	PickupMessage="You picked up the A700 Skrith rocket launcher"
	PickupSound=Sound'BW_Core_WeaponSound.G5.G5-Putaway'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.SkrithRL.SkrithRLPick'
	Physics=PHYS_None
	DrawScale=0.250000
	CollisionHeight=4.500000
}
