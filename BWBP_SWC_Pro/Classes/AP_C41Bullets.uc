// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=d8bb54630d80
//=============================================================================
// AP_556mmClip.
//
// A 30 round 5.56mm magazine.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_C41Bullets extends BallisticAmmoPickup;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
var   Pickup			C41Grenades;
var() class<Pickup>		C41GrenadesClass;

event PostBeginPlay()
{
	local Vector S, V, HitLoc, HitNorm, E;
	local Actor T;
	local Rotator R;

	Super.PostBeginPlay();

	V = VRand()*64;
	V.Z = 0;
	S = Location;
	S.Z += C41GrenadesClass.default.CollisionHeight - CollisionHeight;
	E.X = C41GrenadesClass.default.CollisionRadius;
	E.Y = C41GrenadesClass.default.CollisionRadius;
	E.Z = C41GrenadesClass.default.CollisionHeight;

	T = Trace(HitLoc, HitNorm, S+V, S, false, E);
	if (T == None)
		HitLoc = S+V;

	R.Yaw = Rand(65536);
	C41Grenades = Spawn(C41GrenadesClass,,,HitLoc, R);
}

simulated function Destroyed()
{
	if (C41Grenades != None)
		C41Grenades.Destroy();
	 super.Destroyed();
}
defaultproperties
{
	C41GrenadesClass=Class'BWBP_SWC_Pro.AP_M920Grenades'
	AmmoAmount=100
	InventoryType=Class'BWBP_SWC_Pro.Ammo_C41Bullets'
	PickupMessage="You got 100 C41 bullets."
	PickupSound=Sound'BW_Core_WeaponSound.Ammo.ClipPickup'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.C41.C41AmmoPickup'
	DrawScale=0.400000
	CollisionRadius=8.000000
	CollisionHeight=5.200000
}
