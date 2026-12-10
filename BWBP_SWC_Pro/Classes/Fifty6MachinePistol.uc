// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=b67e5281aa5a
//=============================================================================
// Fifty9MachinePistol.
//
// Dual wieldable weapon with select-fire, bullet style primary, melee blades
// for secondary and a special togglable stock that affect aim properties.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class Fifty6MachinePistol extends Fifty9MachinePistol;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var() Vector			AltSightOffset;


replication
{
	
}



// ==================================================================
// Begin aim offset stuff

simulated function PlayIdle()
{

	if (IdleAnim != Default.IdleAnim)
	{
		SightOffset.X = Default.AltSightOffset.X;
		SightOffset.Y = Default.AltSightOffset.Y;
		SightOffset.Z = Default.AltSightOffset.Z;
	}
	else if (IdleAnim == 'IdleAltFire')
	{
		SightOffset.X = Default.SightOffset.X;
		SightOffset.Y = Default.SightOffset.Y;
		SightOffset.Z = Default.SightOffset.Z;
	}
	super(BallisticHandgun).PlayIdle();


	if (!bLaserOn || bPendingSightUp || SightingState != SS_None || bScopeView || !CanPlayAnim(IdleAnim, ,"IDLE"))
		return;
	FreezeAnimAt(0.0);
}

simulated event AnimEnd (int Channel)
{
    local name Anim;
    local float Frame, Rate;

    	GetAnimParams(0, Anim, Frame, Rate);
	Super.AnimEnd(Channel);
	if (Anim == ReloadAnim /*FireMode[0].FireAnim*/)
	{
		if (IdleAnim != Default.IdleAnim) IdleAnim = Default.IdleAnim;
		SightOffset.X = Default.SightOffset.X;
		SightOffset.Y = Default.SightOffset.Y;
		SightOffset.Z = Default.SightOffset.Z;
	}
}

simulated function PlayScopeUp()
{
	if (IdleAnim != Default.IdleAnim)
	{
		SightOffset.X = Default.AltSightOffset.X;
		SightOffset.Y = Default.AltSightOffset.Y;
		SightOffset.Z = Default.AltSightOffset.Z;
	}
	else if (IdleAnim == 'IdleAltFire')
	{
		TweenAnim('IdleAltFire',0.5,0.5);
		SightOffset.X = Default.SightOffset.X;
		SightOffset.Y = Default.SightOffset.Y;
		SightOffset.Z = Default.SightOffset.Z;
	}

	if (HasAnim(ZoomInAnim))
	    SafePlayAnim(ZoomInAnim, 1.0);
	else
		SightingState = SS_Raising;

	Instigator.Controller.bRun = 1;
}


simulated function ReloadFinished()
{

	/*if (IdleAnim == 'IdleAltFire')
	{
		TweenAnim('IdleAltFire',0.5,0.5);
	}*/

	IdleAnim = Default.IdleAnim;

	SightOffset.X = Default.SightOffset.X;
	SightOffset.Y = Default.SightOffset.Y;
	SightOffset.Z = Default.SightOffset.Z;

	Super.ReloadFinished();
/*
	if (Role == ROLE_Authority)
		bServerReloading=false;
	if (BFireMode[0] != None)
		BFireMode[0].WeaponReloaded();
	if (BFireMode[1] != None)
		BFireMode[1].WeaponReloaded();
*/
}
// ===================================================================================
// End aim offset stuff

simulated event PostNetReceive()
{
	if (level.NetMode != NM_Client)
		return;
	if (bLaserOn != default.bLaserOn)
	{
		if (bLaserOn)
			AimComponent.Recalculate();
		else
			AimComponent.Recalculate();
		default.bLaserOn = bLaserOn;
		ClientSwitchLaser();
	}
	Super.PostNetReceive();
}

exec simulated function WeaponSpecial(optional byte i)
{
	Super(BallisticHandgun).WeaponSpecial(i);
}


function ServerWeaponSpecial(optional byte i)
{
	ServerSwitchlaser(!bLaserOn);
}

function ServerSwitchLaser(bool bNewLaserOn)
{
	bLaserOn = bNewLaserOn;
	if (ThirdPersonActor!=None)
		Fifty6Attachment(ThirdPersonActor).bLaserOn = bLaserOn;
	if (bLaserOn)
		AimComponent.Recalculate();
	else
		AimComponent.Recalculate();
    if (Instigator.IsLocallyControlled())
		ClientSwitchLaser();
}

simulated function ClientSwitchLaser()
{
	if (bLaserOn)
	{
		SpawnLaserDot();
		PlaySound(LaserOnSound,,0.7,,32);
	}
	else
	{
		KillLaserDot();
		PlaySound(LaserOffSound,,0.7,,32);
	}
	if (!IsinState('DualAction') && !IsinState('PendingDualAction'))
		PlayIdle();
}

//Draw special weapon info on the hud
simulated function NewDrawWeaponInfo(Canvas C, float YPos)
{
	if (bLaserOn)	{
		NDCrosshairCfg.Color1.A /= 2;
		NDCrosshairCfg.Color2.A /= 2;
	}
	Super.NewDrawWeaponInfo (C, YPos);

	if (bLaserOn)	{
		NDCrosshairCfg.Color1.A = default.NDCrosshairCfg.Color1.A ;
		NDCrosshairCfg.Color2.A = default.NDCrosshairCfg.Color2.A ;
	}
}


simulated function BringUp(optional Weapon PrevWeapon)
{
	Super.BringUp(PrevWeapon);
	if (Instigator != None && Laser == None && PlayerController(Instigator.Controller) != None)
		Laser = Spawn(class'BallisticProV55.LaserActor');
	if (Instigator != None && LaserDot == None && PlayerController(Instigator.Controller) != None)
		SpawnLaserDot();
	if (Instigator != None && AIController(Instigator.Controller) != None)
		ServerSwitchLaser(FRand() > 0.5);

	/*if (MagAmmo - BFireMode[0].ConsumedLoad < 1)
	{
		IdleAnim = 'OpenIdle';
		ReloadAnim = 'OpenReload';
	}
	else
	{
		IdleAnim = 'Idle';
		ReloadAnim = 'Reload';
	}*/

	if ( ThirdPersonActor != None )
		Fifty6Attachment(ThirdPersonActor).bLaserOn = bLaserOn;
}

simulated function KillLaserDot()
{
	if (LaserDot != None)
	{
		LaserDot.Kill();
		LaserDot = None;
	}
}
simulated function SpawnLaserDot(optional vector Loc)
{
	if (LaserDot == None)
		LaserDot = Spawn(class'BallisticProV55.MD24LaserDot',,,Loc);
}

simulated function bool PutDown()
{
	if (Super.PutDown())
	{
		KillLaserDot();
		if (ThirdPersonActor != None)
			Fifty6Attachment(ThirdPersonActor).bLaserOn = false;
		return true;
	}
	return false;
}

simulated function Destroyed ()
{
	default.bLaserOn = false;
	if (Laser != None)
		Laser.Destroy();
	if (LaserDot != None)
		LaserDot.Destroy();
	Super.Destroyed();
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

// Draw a laser beam and dot to show exact path of bullets before they're fired
simulated function DrawLaserSight ( Canvas Canvas )
{
	local Vector HitLocation, Start, End, HitNormal, Scale3D, Loc;
	local Rotator AimDir;
	local Actor Other;

	if ((ClientState == WS_Hidden) || (!bLaserOn) || Instigator == None || Instigator.Controller == None || Laser==None)
		return;

	AimDir = BallisticFire(FireMode[0]).GetFireAim(Start);
	Loc = GetBoneCoords('tip2').Origin;
	//log("tip2 origin is: "$Loc);
	//log("Tip origin is: "$GetBoneCoords('tip').Origin);

	End = Start + Normal(Vector(AimDir))*5000;
	Other = FireMode[0].Trace (HitLocation, HitNormal, End, Start, true);
	if (Other == None)
		HitLocation = End;

	// Draw dot at end of beam
	if (ReloadState == RS_None && ClientState == WS_ReadyToFire && !IsInState('DualAction') && Level.TimeSeconds - FireMode[0].NextFireTime > 0.2)
		SpawnLaserDot(HitLocation);
	else
		KillLaserDot();
	if (LaserDot != None)
		LaserDot.SetLocation(HitLocation);
	Canvas.DrawActor(LaserDot, false, false, Instigator.Controller.FovAngle);

	// Draw beam from bone on gun to point on wall(This is tricky cause they are drawn with different FOVs)
	Laser.SetLocation(Loc);
	HitLocation = ConvertFOVs(End, Instigator.Controller.FovAngle, DisplayFOV, 400);
	if (ReloadState == RS_None && ClientState == WS_ReadyToFire && !IsInState('DualAction') && Level.TimeSeconds - FireMode[0].NextFireTime > 0.2)
		Laser.SetRotation(Rotator(HitLocation - Loc));
	else
	{
		AimDir = GetBoneRotation('tip2');
		Laser.SetRotation(AimDir);
	}
	Scale3D.X = VSize(HitLocation-Loc)/128;
	Scale3D.Y = 1;
	Scale3D.Z = 1;
	Laser.SetDrawScale3D(Scale3D);
	Canvas.DrawActor(Laser, false, false, DisplayFOV);
}

simulated event RenderOverlays( Canvas Canvas )
{
	super.RenderOverlays(Canvas);
	if (!IsInState('Lowered'))
		DrawLaserSight(Canvas);
}


/*
var   float		StockSwitchTime;

// This uhhh... thing is added to allow manual drawing of brass OVER the muzzle flash
struct UziBrass
{
	var() actor Actor;
	var() float KillTime;
};
var   array<UziBrass>	UziBrassList;
*/

/*replication
{
	reliable if (Role == ROLE_Authority)
		ServerSwitchStock;
}*/

simulated function bool CanAlternate(int Mode)
{
	if (Mode != 0)
		return false;
	return super.CanAlternate(Mode);
}

simulated function bool HasAmmoLoaded(byte Mode)
{
	if (Mode == 1)
		return true;
	if (bNoMag)
		return HasNonMagAmmo(Mode);
	else
		return HasMagAmmo(Mode);
}

static function class<Pickup> RecommendAmmoPickup(int Mode)
{
	return class'AP_Fifty9Clip';
}


simulated state Lowering// extends DualAction
{
Begin:
	SafePlayAnim(PutDownAnim, 1.75, 0.1);
	FinishAnim();
	GotoState('Lowered');
}

function ServerSwitchStock(bool bNewValue)
{

}
//simulated function DoWeaponSpecial(optional byte i)

simulated function SwitchStock(bool bNewValue)
{

}

simulated function AdjustUziProperties (bool bDualMode)
{
//	AimAdjustTime		= default.AimAdjustTime;

//	RecoilMax			= default.RecoilMax;

	if (bDualMode)
	{
		if (Instigator.IsLocallyControlled() && SightingState == SS_Active)
			StopScopeView();
		SetBoneScale(8, 0.0, SupportHandBone);
		if (AIController(Instigator.Controller) == None)
			bUseSpecialAim = true;
//		AimAdjustTime		*= 1.0;
//		RecoilMax			*= 1.0;
	}
	else
	{
		SetBoneScale(8, 1.0, SupportHandBone);
		bUseSpecialAim = false;
	}


		BFireMode[0].FireRecoil = BFireMode[0].default.FireRecoil;
}

simulated function SetStockRotation()
{

}



simulated function PostBeginPlay()
{
	SetBoneRotation('tip', rot(0,0,8192));
	super.PostbeginPlay();
}

simulated function Notify_Fifty9Melee()
{
	/*if (Role == ROLE_Authority)
		Fifty6SecondaryFire(BFireMode[1]).NotifiedDoFireEffect();
	PlayOwnedSound(BFireMode[1].BallisticFireSound.Sound,
		BFireMode[1].BallisticFireSound.Slot,
		BFireMode[1].BallisticFireSound.Volume,
		BFireMode[1].BallisticFireSound.bNoOverride,
		BFireMode[1].BallisticFireSound.Radius,
		BFireMode[1].BallisticFireSound.Pitch,
		BFireMode[1].BallisticFireSound.bAtten);*/
}

simulated function RenderSightFX(Canvas Canvas)
{
	local coords C;

	if (SightFX != None)
	{
		C = GetBoneCoords(SightFXBone);
		SightFX.SetLocation(C.Origin);
		if (RenderedHand < 0)
			SightFX.SetRotation( OrthoRotation(C.XAxis, -C.YAxis, C.ZAxis) - rot(0,0,8192) );
		else
			SightFX.SetRotation( OrthoRotation(C.XAxis, C.YAxis, C.ZAxis)  + rot(0,0,8192) );
		Canvas.DrawActor(SightFX, false, false, DisplayFOV);
	}
}

// AI Interface =====
// choose between regular or alt-fire
function byte BestMode()
{
	local Bot B;
	local float Dist;
	local Vector Dir;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return 0;

	if (!HasAmmoLoaded(0))
		return 1;

	Dir = Instigator.Location - B.Enemy.Location;
	Dist = VSize(Dir);

	if (Dist > 200)
		return 0;
	if (Dist < FireMode[1].MaxRange())
		return 1;
	return Rand(2);
}

function float GetAIRating()
{
	local Bot B;
	local float Result, Dist;
	local vector Dir;

	if (IsSlave())
		return 0;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return Super.GetAIRating();

	Dir = B.Enemy.Location - Instigator.Location;
	Dist = VSize(Dir);

	Result = Super.GetAIRating();
	if (!HasMagAmmo(0) && !HasNonMagAmmo(0))
	{
		if (Dist > 400)
			return 0;
		return Result / (1+(Dist/400));
	}

	if (Dist < 500)
		Result += 0.3;
	if (Dist > 1000)
		Result -= (Dist-1000) / 4000;

	return Result;
}

// tells bot whether to charge or back off while using this weapon
function float SuggestAttackStyle()	{	if (HasAmmoLoaded(0)) return 0.5;	return 1.0;	}
// tells bot whether to charge or back off while defending against this weapon
function float SuggestDefenseStyle()	{	return -0.5;	}
// End AI Stuff =====
// The laser slows aim adjusting (BW 2.5's AimAdjustTime * 1.5)
simulated function OnAimParamsChanged()
{
	super.OnAimParamsChanged();
	if (bLaserOn)
		AimComponent.AimAdjustTime *= 1.5;
}

defaultproperties
{
	LaserOnSound=Sound'BW_Core_WeaponSound.M806.M806LSight'
	LaserOffSound=Sound'BW_Core_WeaponSound.M806.M806LSight'
	AltSightOffset=(X=-28.000000,Y=6.500000,Z=7.750000)
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.TigerUzi.BigIcon_Fifty6'
	SightFXClass=Class'BWBP_SWC_Pro.Fifty6SightLEDs'
	FireModeClass(0)=Class'BWBP_SWC_Pro.Fifty6PrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.Fifty6SecondaryFire'
	Description="Fifty-6 Machine Pistol||Manufacturer: Krome Firepower|Primary: Fire bullets (fast)|Secondary: Sideways shooting (faster)|Special: Toggle Laser Sight||When Krome Firepower was in its infancy, the higher-ups saught to make as big an entrance in the world of weapons as they could. To do so, they tried to create a sleek uzi that combined style and function. While the Fifty-9 would go on to be their crown jewel, the company later decided that an unreleased iteration of the gun, the Fifty-6, was worth taking another look at. Primary fire shoots bullets at a slightly slower rate than Fifty-9; the secondary fire, while inaccurate, spews bullets at a much faster rate (to the point where the user is forced to hold the gun sideways). In order to help make up for the secondary fire's inaccuracy, the Fifty-6 has been given a secondary sight on the side, as well as a laser pointer to improve aiming."
	Priority=226
	PickupClass=Class'BWBP_SWC_Pro.Fifty6Pickup'
	AttachmentClass=Class'BWBP_SWC_Pro.Fifty6Attachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.TigerUzi.SmallIcon_Fifty6'
	ItemName="Fifty-6 Machine-Pistol"
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.TigerUzi'
	ParamsClasses(0)=Class'Fifty6MachinePistolWeaponParamsClassic'
	ParamsClasses(1)=Class'Fifty6MachinePistolWeaponParamsClassic'
	ParamsClasses(2)=Class'Fifty6MachinePistolWeaponParamsClassic'
	ParamsClasses(3)=Class'Fifty6MachinePistolWeaponParamsClassic'
}
