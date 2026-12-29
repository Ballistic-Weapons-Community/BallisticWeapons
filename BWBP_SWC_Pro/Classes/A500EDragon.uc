// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=13d2d7f99113
//=============================================================================
// A500EReptile.
//
// An alien acid weapon that fires corrosive projectiles that do extra damage to enemy armor.
// It also fires a large blob of residual corrosive acid.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class A500EDragon extends BallisticWeapon;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponAnim.ukx
var   A500EFlameSpray		Flame;
exec simulated function CockGun(optional byte Type);

/*replication
{
	reliable if (Role == ROLE_Authority)
		ClientSwitchA500EMode;
}*/


function ServerCockGun(optional byte Type);

simulated function BringUp(optional Weapon PrevWeapon)
{
	Super.BringUp(PrevWeapon);

	GunLength = default.GunLength;
}

simulated function float RateSelf()
{
	if (PlayerController(Instigator.Controller) != None && Ammo[0].AmmoAmount < 1 && MagAmmo < 1)
		CurrentRating = Super.RateSelf() * 0.2;
	else
		return Super.RateSelf();
	return CurrentRating;
}
// AI Interface =====
// choose between regular or alt-fire
function byte BestMode()
{
	local Bot B;
	local float Result, Height, Dist, VDot;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return 0;

	if (AmmoAmount(1) < 1)
		return 0;
	else if (MagAmmo < 1)
		return 1;

	Dist = VSize(B.Enemy.Location - Instigator.Location);
	Height = B.Enemy.Location.Z - Instigator.Location.Z;
	VDot = Normal(B.Enemy.Velocity) Dot Normal(Instigator.Location - B.Enemy.Location);

	Result = FRand()-0.3;
	// Too far for grenade
	if (Dist > 800)
		Result -= (Dist-800) / 2000;
	// Too close for grenade
	if (Dist < 500 &&  VDot > 0.3)
		result -= (500-Dist) / 1000;
	if (VSize(B.Enemy.Velocity) > 50)
	{
		// Straight lines
		if (Abs(VDot) > 0.8)
			Result += 0.1;
		// Enemy running away
		if (VDot < 0)
			Result -= 0.2;
		else
			Result += 0.2;
	}
	// Higher than enemy
//	if (Height < 0)
//		Result += 0.1;
	// Improve grenade acording to height, but temper using horizontal distance (bots really like grenades when right above you)
	Dist = VSize(B.Enemy.Location*vect(1,1,0) - Instigator.Location*vect(1,1,0));
	if (Height < -100)
		Result += Abs((Height/2) / Dist);

	if (Result > 0.5)
		return 1;
	return 0;
}

function float GetAIRating()
{
	local Bot B;
	local float Result, Dist;
	local vector Dir;
	local DestroyableObjective O;
	local Vehicle V;

	B = Bot(Instigator.Controller);
	if ( B == None )
		return AIRating;

	if (HasMagAmmo(0) || Ammo[0].AmmoAmount > 0)
	{
		V = B.Squad.GetLinkVehicle(B);
		if ( (V != None)
			&& (VSize(Instigator.Location - V.Location) < 1.5 * FireMode[0].MaxRange())
			&& (V.Health < V.HealthMax) && (V.LinkHealMult > 0) )
			return 1.2;

		if ( Vehicle(B.RouteGoal) != None && B.Enemy == None && VSize(Instigator.Location - B.RouteGoal.Location) < 1.5 * FireMode[0].MaxRange()
		     && Vehicle(B.RouteGoal).TeamLink(B.GetTeamNum()) )
			return 1.2;

		O = DestroyableObjective(B.Squad.SquadObjective);
		if ( O != None && B.Enemy == None && O.TeamLink(B.GetTeamNum()) && O.Health < O.DamageCapacity
	    	 && VSize(Instigator.Location - O.Location) < 1.1 * FireMode[0].MaxRange() && B.LineOfSightTo(O) )
			return 1.2;
	}

	if (B.Enemy == None)
		return Super.GetAIRating();

	Dir = B.Enemy.Location - Instigator.Location;
	Dist = VSize(Dir);

	Result = Super.GetAIRating();
	if (!HasMagAmmo(0) && Ammo[0].AmmoAmount < 1)
	{
		if (Dist > 400)
			return 0;
		return Result / (1+(Dist/400));
	}
	// Enemy too far away
	if (Dist > 1000)
		Result -= (Dist-1000) / 3000;
	if (Dist < 500)
		Result += 0.5;

	return Result;
}

// tells bot whether to charge or back off while using this weapon
function float SuggestAttackStyle()	{	 if (!HasNonMagAmmo(0) && !HasMagAmmo(0)) return 1.2; return 0.5;	}
// tells bot whether to charge or back off while defending against this weapon
function float SuggestDefenseStyle()	{	return -0.5;	}





/*
// ================= Dark Star stuff ========================//
*/

simulated event RenderOverlays(Canvas C)
{
	super.RenderOverlays(C);
	if (Flame != None)
	{
		Flame.SetLocation(ConvertFOVs(GetBoneCoords('tip').Origin, DisplayFOV, Instigator.Controller.FovAngle, 32));
		Flame.SetRotation(rotator(Vector(GetAimPivot() + GetRecoilPivot()) >> GetPlayerAim()));
//		C.DrawActor(Flame, false, false, Instigator.Controller.FovAngle);
	}
}



/*function ServerSwitchWeaponMode ()
{
	if (CurrentWeaponMode > 0 && FireMode[0].IsFiring())
		return;
	super.ServerSwitchWeaponMode ();
	if (!Instigator.IsLocallyControlled())
		A500EPrimaryFire(FireMode[0]).SwitchA500EMode(CurrentWeaponMode);
	ClientSwitchA500EMode (CurrentWeaponMode);
}*/

simulated event WeaponTick(float DT)
{
	//local float AccelLimit;

	super.WeaponTick(DT);



	if (ThirdPersonActor != None && !Instigator.IsFirstPerson() && AIController(Instigator.Controller) == None)
	{
		if (Flame != None)
		{
			Flame.SetLocation(A500EAttachment(ThirdPersonActor).GetTipLocation());
			Flame.SetRotation(rotator(Vector(GetAimPivot() + GetRecoilPivot()) >> GetPlayerAim()));
		}
	}
}
/*

simulated function ClientSwitchA500EMode (byte newMode)
{
	A500EPrimaryFire(FireMode[0]).SwitchA500EMode(newMode);
}*/


simulated function vector ConvertFOVs (vector InVec, float InFOV, float OutFOV, float Distance)
{
	local vector ViewLoc, Outvec, Dir, X, Y, Z;
	local rotator ViewRot;

	ViewLoc = Instigator.Location + Instigator.EyePosition();
	ViewRot = Instigator.GetViewRotation();
	Dir = InVec - ViewLoc;
	GetAxes(ViewRot, X, Y, Z);

    OutVec.X = Distance / tan(OutFOV * PI / 360);
    OutVec.Y = (Dir dot Y) * (Distance / tan(InFOV * PI / 360)) / (Dir dot X);
    OutVec.Z = (Dir dot Z) * (Distance / tan(InFOV * PI / 360)) / (Dir dot X);
    OutVec = OutVec >> ViewRot;

	return OutVec + ViewLoc;
}


simulated function Destroyed()
{
	if (Flame != None)
		Flame.bHidden=false;



	if (Instigator.AmbientSound == UsedAmbientSound || Instigator.AmbientSound == RSDarkPrimaryFire(FireMode[0]).FireSoundLoop)
	{
		Instigator.AmbientSound = None;
		Instigator.SoundVolume = Instigator.default.SoundVolume;
		Instigator.SoundPitch = Instigator.default.SoundPitch;
		Instigator.SoundRadius = Instigator.default.SoundRadius;
		Instigator.bFullVolume = Instigator.default.bFullVolume;
	}

	super.Destroyed();
}

simulated function FirePressed(float F)
{
	if (bNeedReload && MagAmmo > 0)
		bNeedReload = false;
	super.FirePressed(F);
}

/*
     WeaponModes(1)=(ModeName="Chemical Spray")
     WeaponModes(2)=(bUnavailable=True)
*/
defaultproperties
{
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny')
	BigIconMaterial=Texture'BWBP_SkrithWar_Tex.Main.BigIcon_Dragon'
	bWT_Shotgun=True
	bWT_Hazardous=True
	bWT_RapidProj=True
	bWT_Projectile=True
	bWT_Super=True
	SpecialInfo(0)=(Info="210.0;30.0;0.95;80.0;0.0;0.8;0.8")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Pullout')
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Putaway')
	MagAmmo=20
	ClipOutSound=(Sound=Sound'BW_Core_WeaponSound.Reptile.Rep_ClipOut',Volume=0.800000)
	ClipInSound=(Sound=Sound'BW_Core_WeaponSound.Reptile.Rep_ClipIn',Volume=0.800000)
	ClipInFrame=0.700000
	bNonCocking=True
	WeaponModes(0)=(ModeName="Blast",ModeID="WM_FullAuto")
	WeaponModes(1)=(bUnavailable=True)
	WeaponModes(2)=(ModeName="Ignited chemical spray",bUnavailable=True)
	WeaponModes(3)=(bUnavailable=True)
	WeaponModes(4)=(bUnavailable=True)
	CurrentWeaponMode=0
	SightPivot=(Pitch=1024)
	SightOffset=(X=4.000000,Y=0.100000,Z=30.250000)
	SightDisplayFOV=40.000000
	GunLength=48.000000
	FireModeClass(0)=Class'BWBP_SWC_Pro.A500EPrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.A500ESecondaryFire'
	BringUpTime=0.500000
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.600000
	CurrentRating=0.600000
	Description="A500E 'Dragon' Skrith Chemical Weapon||Manufacturer: Unknown Skrith Engineers|Primary: Chemical Shot|Secondary: Ignited Chemical Spray||The rare chemical compound that gives the A500E its name was first discovered in the aftermath of a battle between a UTC regiment and a vast Krao swarm. For reasons unknown, UTC weapons triggered the eruption of a massive geyser that spit bright luminescent bacteria into the sky. Soldiers from both sides were dissolved instantly, and the few survivors were covered in burns from a compound that tore through flesh and armor alike. Unfortunately, the remainder of the UTC regiment was quickly overwhelmed by a mixed force of Krao, Cryons, and Skrith; not one human escaped the planet, and the bacteria was instantly monopolized by the Skrith. The Skrith now harvest the bacteria from the planet in order to mass-produce a modified version of the A500 'Reptile.' The A500E is more accurate than its cousin and can spew an ignited chemical spray, making it well-suited to both medium and short-range skirmishes."
	DisplayFOV=55.000000
	Priority=53
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=7
	GroupOffset=6
	PickupClass=Class'BWBP_SWC_Pro.A500EPickup'
	PlayerViewOffset=(X=-9.000000,Y=13.000000,Z=-15.000000)
	PlayerViewPivot=(Pitch=600)
	BobDamping=1.600000
	AttachmentClass=Class'BWBP_SWC_Pro.A500EAttachment'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.SmallIcon_Dragon'
	IconCoords=(X2=127,Y2=31)
	ItemName="A500E 'Dragon'"
	LightType=LT_Pulse
	LightEffect=LE_NonIncidence
	LightHue=32
	LightSaturation=59
	LightBrightness=199.000000
	LightRadius=12.000000
	Mesh=SkeletalMesh'BW_Core_WeaponAnim.A500AcidGun_FPm'
	DrawScale=0.187500
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(1)=Texture'BWBP_SkrithWar_Tex.Main.Dragon_Main'
	SoundPitch=56
	SoundRadius=32.000000
	ParamsClasses(0)=Class'A500EDragonWeaponParamsClassic'
	ParamsClasses(1)=Class'A500EDragonWeaponParamsClassic'
	ParamsClasses(2)=Class'A500EDragonWeaponParamsClassic'
	ParamsClasses(3)=Class'A500EDragonWeaponParamsClassic'
}
