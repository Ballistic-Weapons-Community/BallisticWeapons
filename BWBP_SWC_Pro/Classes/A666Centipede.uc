// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=f6103246cfdb
//=============================================================================
// A500Reptile.
//
// An alien acid weapon that fires corrosive projectiles that do extra damage to enemy armor.
// It also fires a large blob of residual corrosive acid.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class A666Centipede extends BallisticWeapon;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Sounds.uax
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
var bool	bArcOOA;			// Arcs have been killed cause ammo is out
var Actor	Arc1;				// The decorative side arc
var Actor	Arc2;				// The top arcs
var Actor	Arc3;
var Actor	Arc4;
var Actor	Arc5;
var Actor	Arc6;
var Actor	Arc7;

var   bool			bLaserOn;
var   LaserActor	Laser;
var   Emitter		LaserDot;
var   byte			ModeBefore;

var   float			lastModeChangeTime;



replication
{
	reliable if (Role == ROLE_Authority)
		ClientSwitchVPRMode, ClientSwitchLaser;

}

simulated event PostNetBeginPlay()
{
	super.PostNetBeginPlay();
	A666PrimaryFire(FireMode[0]).SwitchWeaponMode(CurrentWeaponMode);
	if (Laser == None)
		Laser = spawn(class'BWBP_SWC_Pro.LaserActor_A666B');
}


simulated event WeaponTick(float DT)
{
	super.WeaponTick(DT);

	if (!Instigator.IsLocallyControlled())
		return;
}


simulated event RenderOverlays (Canvas C)
{

	Super(Weapon).RenderOverlays(C);
	if (SightFX != None)
		RenderSightFX(C);
	DrawLaserSight(C);
	return;


	//DrawLaserSight(C);


}


simulated function ClientSwitchVPRMode (byte NewMode)
{
	A666PrimaryFire(FireMode[0]).SwitchWeaponMode(NewMode);
}



simulated function KillLaserDot()
{
	if (LaserDot != None)
	{
		LaserDot.bHidden=false;
		LaserDot.Kill();
		LaserDot = None;
	}
}
simulated function SpawnLaserDot(vector Loc)
{
	if (LaserDot == None)
		LaserDot = Spawn(class'BWBP_SWC_Pro.IE_A666LaserHit',,,Loc);
}

simulated function ClientSwitchLaser(bool bNewLaserOn)
{
	if (bLaserOn == bNewLaserOn || Role == ROLE_Authority)
		return;

	bLaserOn = bNewLaserOn;

	if (!bLaserOn)
		KillLaserDot();
}

simulated function SwitchLaser(bool bNewLaserOn)
{
	if (bLaserOn == bNewLaserOn)
		return;

	bLaserOn = bNewLaserOn;
	ClientSwitchLaser(bLaserOn);

	if (Role == ROLE_Authority && ThirdPersonActor != None)
		A666Attachment(ThirdPersonActor).bLaserOn = bLaserOn;

	if (!bLaserOn)
		KillLaserDot();
}

simulated function bool PutDown()
{
	if (super.PutDown())
	{


		/*if (Arc1 != None)	Arc1.Destroy();
		if (Arc2 != None)	Arc2.Destroy();
		if (Arc3 != None)	Arc3.Destroy();*/
		KillLaserDot();
		if (ThirdPersonActor != None)
			A666Attachment(ThirdPersonActor).bLaserOn = false;
		return true;
	/*	Instigator.AmbientSound = None;
		Instigator.SoundVolume = Instigator.default.SoundVolume;
		Instigator.SoundPitch = Instigator.default.SoundPitch;
		Instigator.SoundRadius = Instigator.default.SoundRadius;
		Instigator.bFullVolume = Instigator.default.bFullVolume; */
		return true;
	}
	return false;
}


simulated function ResetArcs()
{
	if (level.DetailMode>DM_Low)
	{

		if (Arc1==None && bArcOOA)
			return;
		InitArcs();
		/*HVCMk9_SideArc(Arc1).SetColorShift(0);
		HVCMk9_TopArc(Arc2).SetColorShift(0);
		HVCMk9_TopArc(Arc3).SetColorShift(0);*/
	}
}
simulated function InitArcs()
{
	/*if (Arc1 == None)
		class'bUtil'.static.InitMuzzleFlash(Arc1, class'HVCMk9_SideArc', DrawScale, self, 'Arc3');
	if (Arc2 == None)
		class'bUtil'.static.InitMuzzleFlash(Arc2, class'HVCMk9_TopArc',  DrawScale, self, 'Arc1');
	if (Arc3 == None)
		class'bUtil'.static.InitMuzzleFlash(Arc3, class'HVCMk9_TopArc',  DrawScale, self, 'Arc2');
	*/
}

simulated function Notify_LGArcOff()
{
	//Instigator.AmbientSound = VentingSound;
	Instigator.SoundVolume = 128;
	/*if (Arc1 != None)
	{	Emitter(Arc1).Kill();	Arc1=None;	}
	if (Arc2 != None)
	{	Emitter(Arc2).Kill();	Arc2=None;	}
	if (Arc3 != None)
	{	Emitter(Arc3).Kill();	Arc3=None;	}*/
}

simulated function Destroyed()
{

	/*if (Arc1 != None)
		Arc1.Destroy();
	if (Arc2 != None)
		Arc2.Destroy();
	if (Arc3 != None)
		Arc3.Destroy();*/
	if (Laser != None)
		Laser.Destroy();
	if (LaserDot != None)
		LaserDot.Destroy();

	super.Destroyed();
}


exec simulated function CockGun(optional byte Type);
function ServerCockGun(optional byte Type);

simulated function BringUp(optional Weapon PrevWeapon)
{
	Super.BringUp(PrevWeapon);

	if (AmmoAmount(0) > 0 && level.DetailMode>DM_Low)
		InitArcs();

	GunLength = default.GunLength;
}

// Draw a laser beam and dot to show exact path of bullets before they're fired
simulated function DrawLaserSight ( Canvas Canvas )
{
	local Vector HitLocation, Start, End, HitNormal, Scale3D, Loc;
	local Rotator AimDir;
	local Actor Other;
    	local bool bAimAligned;

	if (ClientState == WS_Hidden || !bLaserOn)
		return;

	AimDir = BallisticFire(FireMode[0]).GetFireAim(Start);
	//if (bScopeView)
	//	Loc = Instigator.Location + vect(0,0,1)*(Instigator.EyeHeight-8);
	//else
	Loc = GetBoneCoords('tip2').Origin;

	End = Start + Normal(Vector(AimDir))*3000;
	Other = FireMode[0].Trace (HitLocation, HitNormal, End, Start, true);
	if (Other == None)
		HitLocation = End;

	// Draw dot at end of beam
	if (ReloadState == RS_None && ClientState == WS_ReadyToFire)
		bAimAligned = true;

	if (bAimAligned && Other != None)
		SpawnLaserDot(HitLocation);
	else
		KillLaserDot();
	if (LaserDot != None)
	{
		LaserDot.SetLocation(HitLocation);
		LaserDot.SetRotation(rotator(HitNormal));
		LaserDot.Emitters[5].AutomaticInitialSpawning = Other.bWorldGeometry;
		Canvas.DrawActor(LaserDot, false, false, Instigator.Controller.FovAngle);
	}

	// Draw beam from bone on gun to point on wall(This is tricky cause they are drawn with different FOVs)
	Laser.SetLocation(Loc);
	HitLocation = ConvertFOVs(End, Instigator.Controller.FovAngle, DisplayFOV, 400);
	if (bAimAligned)
		Laser.SetRotation(Rotator(HitLocation - Loc));
	else
	{
		AimDir = GetBoneRotation('tip2');
		Laser.SetRotation(AimDir);
	}

	Scale3D.X = VSize(HitLocation-Loc)/128;
	Scale3D.Y = 4;
	Scale3D.Z = 4;
	//log(Laser);

	Laser.SetDrawScale3D(Scale3D);
	Canvas.DrawActor(Laser, false, false, DisplayFOV);
}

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

simulated function float ChargeBar()
{
	return FMax(0.0, (A666PrimaryFire(FireMode[0]).NextSGFireTime - level.Timeseconds)/1.5);
}
defaultproperties
{
	PlayerSpeedFactor=0.550000
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny')
	BigIconMaterial=Texture'BWBP_SkrithWar_Tex.Main.BigIcon_A666'
	bWT_Hazardous=True
	bWT_Projectile=True
	bWT_Energy=True
	bWT_Super=True
	SpecialInfo(0)=(Info="210.0;30.0;0.95;80.0;0.0;0.8;0.8")
	BringUpSound=(Sound=Sound'BWBP_SkrithWar_Sounds.SC_Pickup')
	PutDownSound=(Sound=Sound'BWBP_SkrithWar_Sounds.SC_PickupAmmo')
	MagAmmo=100
	ClipOutSound=(Sound=Sound'BW_Core_WeaponSound.Reptile.Rep_ClipOut',Volume=0.800000)
	ClipInSound=(Sound=Sound'BW_Core_WeaponSound.Reptile.Rep_ClipIn',Volume=0.800000)
	ClipInFrame=0.700000
	bNonCocking=True
	WeaponModes(0)=(ModeName="Rapid Fire",ModeID="WM_FullAuto")
	WeaponModes(1)=(ModeName="Black Hole",ModeID="WM_SemiAuto",Value=1.000000)
	WeaponModes(2)=(ModeName="Explosive Beam",bUnavailable=True)
	WeaponModes(3)=(bUnavailable=True)
	CurrentWeaponMode=0
	SightPivot=(Pitch=1024)
	SightOffset=(X=4.000000,Y=0.100000,Z=30.250000)
	SightDisplayFOV=40.000000
	GunLength=54.000000
	FireModeClass(0)=Class'BWBP_SWC_Pro.A666PrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.A666SecondaryFire'
	BringUpTime=0.500000
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.600000
	CurrentRating=0.600000
	bShowChargingBar=True
	Description="A666 'Centipede' Skrith Super Weapon||Manufacturer: Unknown Skrith Engineers|Primary: Various Energy Attacks:|   Fire Modes:|    Rapid Fire Projectiles|    Black Hole Launcher|Secondary: Explosive Beam||The UTC maintained a sizeable force in the mountains of Serris III. They delivered regular reports to the UTC headquarters on Earth, and despite the occasional skirmish with the Skrith, everything seemed to be going well. One day, however, all contact with the base was lost. Assuming techinical difficulties were responsible, the UTC dispatched a small group of scouts and techs in order to bring communications back online. |What they found horrified them.||Bodies were strewn across the land. Some had heavy burn marks, but those who didn't instead had chunks of their flesh missing - with nothing to suggest that any blade or laser was used in the process. Some personnel were completely unaccounted for. One of the base's recording devices was recovered. The culprit was not, as was first assumed, a large army, but rather a single Skrith warrior. The footage showed the Skrith first attacking with an energy beam that caused the area around the point of impact to explode. The few humans who were able to retailate were torn apart by the weapon's energy blasts. Some soldiers were able to get into a nearby tank - only to be swallowed by a black hole that the Skrith created and then fed with his energy beams.|The Skrith never claimed the planet, which suggests that the attack was simply a terrifyingly effective weapons test. The unknown warrior's weapon is quite possibly the most powerful gun to ever be held by any Skrith or human alike. The higher-ups within the UTC only have one plan to survive the wrath of the Skrith should they mass produce the 'Centipede' - run."
	DisplayFOV=55.000000
	Priority=53
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=7
	GroupOffset=6
	PickupClass=Class'BWBP_SWC_Pro.A666Pickup'
	PlayerViewOffset=(X=-9.000000,Y=13.000000,Z=-15.000000)
	PlayerViewPivot=(Pitch=600)
	BobDamping=1.600000
	AttachmentClass=Class'BWBP_SWC_Pro.A666Attachment'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.SmallIcon_A666'
	IconCoords=(X2=127,Y2=31)
	ItemName="A666 Skrith Super Weapon"
	LightType=LT_Pulse
	LightEffect=LE_NonIncidence
	LightHue=124
	LightSaturation=240
	LightBrightness=150.000000
	LightRadius=12.000000
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.SkrithSuperWeapon'
	DrawScale=0.187500
	SoundPitch=56
	SoundRadius=32.000000
	ParamsClasses(0)=Class'A666CentipedeWeaponParamsClassic'
	ParamsClasses(1)=Class'A666CentipedeWeaponParamsClassic'
	ParamsClasses(2)=Class'A666CentipedeWeaponParamsClassic'
	ParamsClasses(3)=Class'A666CentipedeWeaponParamsClassic'
}
