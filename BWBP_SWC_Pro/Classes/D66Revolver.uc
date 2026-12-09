// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=3b23d823c787
//=============================================================================
// D49Revolver.
//
// A powerful handgun that behaves like a revolver. Primary fire is a single
// powerful round, secondary fire both barrels at once, if possible.
// Info is stored for the state of each of the six chambers in order to ensure
// proper behaviour. This way the dry firing of empty chambers and altering the
// appearance of fired and missing shells is possible.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class D66Revolver extends D49Revolver;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
var() float			LaserAmmo;

replication
{
	reliable if (Role == ROLE_Authority)
		LaserAmmo;
}

simulated event Tick (float DT)
{
	super.Tick(DT);
	

	if (LaserAmmo < default.LaserAmmo && ( !FireMode[1].IsFiring() ))
		//LaserAmmo = FMin(default.LaserAmmo, LaserAmmo + (DT / 5) * (1 + LaserAmmo/default.LaserAmmo) );
		LaserAmmo += 0.0035;
	//log("Laserammo is: "$LaserAmmo);


}


simulated function float ChargeBar()
{
	return FClamp(LaserAmmo/default.LaserAmmo, 0, 1);
}

// Rechargable laser unit means it always has ammo!
simulated function bool HasAmmo()
{
	return true;
}
defaultproperties
{
	LaserAmmo=5.000000
	BigIconMaterial=Texture'BWBP_SkrithWar_Tex.Main.BigIcon_D66'
	bWT_Energy=True
	FireModeClass(0)=Class'BWBP_SWC_Pro.D66PrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.D66SecondaryFire'
	bShowChargingBar=True
	Description="D66 'Blondie' High-tech Revolver|Manuacturer: Black & Wood|Primary: Fire Single|Secondary: Energy Ball|Special: Laser Pointer||The fine folks at Black and Wood have finally announced the winner of their 'Build a Better Gun' competition. Introducing the D66 'Blondie' - a new take on a classic weapon. Did you fire six shots, or only five? Turns out, it doesn't matter - the D66's secondary shoots energy balls and has a rechargeable cell!"
	Priority=25
	PickupClass=Class'BWBP_SWC_Pro.D66Pickup'
	AttachmentClass=Class'BWBP_SWC_Pro.D66Attachment'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.SmallIcon_D66'
	ItemName="D66 High-tech Revolver"
	Skins(1)=Shader'BWBP_SkrithWar_Tex.Main.D66-Shiny'
	ParamsClasses(0)=Class'D66RevolverWeaponParamsClassic'
	ParamsClasses(1)=Class'D66RevolverWeaponParamsClassic'
	ParamsClasses(2)=Class'D66RevolverWeaponParamsClassic'
	ParamsClasses(3)=Class'D66RevolverWeaponParamsClassic'
}
