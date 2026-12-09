// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=85063b7e8be6
//=============================================================================
// B14R7Pistol
// Modified MD24 with different ammo types
// Ammo switch code is a mess
//=============================================================================
class B14R7Pistol extends MD24Pistol;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var Emitter		TazerEffect;
var float		TazerTime;
var() bool		bRubberBullets;
var   float		AmmoSwitchTime;

replication
{
	// functions on client, called by server
	reliable if (Role == ROLE_Authority)
		ClientSwitchAmmoType, AdjustB14R7Properties, ClientNotify_ChangeAmmoSkin; 
	// functions on server, called by client
	reliable if (Role < ROLE_Authority)
		ServerSwitchAmmoType;
	// Things the server should send to the client.
	unreliable if( bNetOwner && bNetDirty && (Role==ROLE_Authority) )
		bRubberBullets;
}


function Notify_ChangeAmmoSkin()
{
	if (bRubberBullets && Skins[2] != (Texture'BWBP_SkrithInv_Tex.B14R7.B14R7_Clip') )
	{
		Skins[2] = Texture'BWBP_SkrithInv_Tex.B14R7.B14R7_Clip';
     		WeaponModes[0].ModeName="Semi-Auto (Slowing Bullets)";
     		WeaponModes[1].ModeName="Burst (Slowing Bullets)";
     		WeaponModes[2].ModeName="Full Auto (Slowing Bullets)";
	}
	else if (!bRubberBullets && Skins[2] != (Texture'BW_Core_WeaponTex.MD24.MD24_Clip') )
	{
		Skins[2] = Texture'BW_Core_WeaponTex.MD24.MD24_Clip';
	     	WeaponModes[0].ModeName=default.WeaponModes[0].ModeName;
	     	WeaponModes[1].ModeName=default.WeaponModes[1].ModeName;
	     	WeaponModes[2].ModeName=default.WeaponModes[2].ModeName;
	}
	if (Role == ROLE_Authority)
		ClientNotify_ChangeAmmoSkin();
}

simulated function ClientNotify_ChangeAmmoSkin()
{
	if (bRubberBullets && Skins[2] != (Texture'BWBP_SkrithInv_Tex.B14R7.B14R7_Clip') )
	{
		Skins[2] = Texture'BWBP_SkrithInv_Tex.B14R7.B14R7_Clip';
     		WeaponModes[0].ModeName="Semi-Auto (Slowing Bullets)";
     		WeaponModes[1].ModeName="Burst (Slowing Bullets)";
     		WeaponModes[2].ModeName="Full Auto (Slowing Bullets)";
	}
	else if (!bRubberBullets && Skins[2] != (Texture'BW_Core_WeaponTex.MD24.MD24_Clip') )
	{
		Skins[2] = Texture'BW_Core_WeaponTex.MD24.MD24_Clip';
	     	WeaponModes[0].ModeName=default.WeaponModes[0].ModeName;
	     	WeaponModes[1].ModeName=default.WeaponModes[1].ModeName;
	     	WeaponModes[2].ModeName=default.WeaponModes[2].ModeName;
	}
}

simulated state PendingSwitchAmmo extends PendingDualAction
{
	simulated function BeginState()	{	OtherGun.LowerHandGun();	}
	simulated function HandgunLowered (BallisticHandgun Other)	{ global.HandgunLowered(Other); if (Other == Othergun) WeaponSpecial();	}
	simulated event AnimEnd(int Channel)
	{
		Othergun.RaiseHandGun();
		global.AnimEnd(Channel);
	}
}

simulated state Lowering// extends DualAction
{
Begin:
	SafePlayAnim(PutDownAnim, 1.75, 0.1);
	FinishAnim();
	GotoState('Lowered');
}

exec simulated function WeaponSpecial(optional byte i)
{
	//log("1 - WeaponSpecial");
	if (level.TimeSeconds < AmmoSwitchTime || ReloadState != RS_None)
		return;
	if (bIsPendingHandGun || PendingHandGun!=None)
		return;
	if (Clientstate != WS_ReadyToFire)
		return;
	if (Othergun != None)
	{
		if (Othergun.Clientstate != WS_ReadyToFire)
			return;
		if (IsinState('DualAction'))
			return;
		if (!bRubberBullets && !Othergun.IsinState('Lowered'))
		{
			GotoState('PendingSwitchAmmo');
			return;
		}
	}
	TemporaryScopeDown(0.4);
	AmmoSwitchTime = level.TimeSeconds + 1.5;

	//log("Weapon special: bRubberBullets is: "$bRubberBullets);
	ServerSwitchAmmoType(bRubberBullets);
	ClientSwitchAmmoType(bRubberBullets);
	ServerWeaponSpecial(i);//was after adjustb14r7
	AdjustB14R7Properties(OtherGun != None && !Othergun.IsinState('Lowered'));
	//log("1a - WeaponSpecial end");
}

function ServerWeaponSpecial(optional byte i)
{
	//log("2 - ServerWeaponSpecial");
	bRubberBullets = !bRubberBullets; //was uncommented
	AdjustB14R7Properties(False);
	AmmoSwitchTime = level.TimeSeconds + 1.5;
	bServerReloading = true;
	CommonStartReload(CurrentWeaponMode);
	if (Level.NetMode == NM_Client)
	{
		ClientStartReload(CurrentWeaponMode);
	}
	CommonWeaponSpecial(i);
	ClientWeaponSpecial(i);
}


simulated function CommonWeaponSpecial(optional byte i)
{
	Super.CommonWeaponSpecial(i);//was last line
	//log("4 - commonWeaponSpecial");
	ServerSwitchAmmoType(bRubberBullets);
	ClientSwitchAmmoType(bRubberBullets);

}

simulated function ClientSwitchAmmoType(bool bNewValue)
{
	//log("5 - SwitchAmmoType");
	AdjustB14R7Properties(False);
	AmmoSwitchTime = level.TimeSeconds + 1.5;
	bServerReloading = true;
	CommonStartReload(CurrentWeaponMode);
	//if (Level.NetMode == NM_Client)
	//{
		ClientStartReload(CurrentWeaponMode);
	//}
}

function ServerSwitchAmmoType(bool bNewValue)
{
	//log("6 - ServerSwitchAmmoType");
	//log("bRubberBullets: "$bRubberBullets);
	//log("bNewValue: "$bNewValue);
	//log("bRubberBullets(2): "$bRubberBullets);
	if (!Instigator.IsLocallyControlled())
	{
		//log("going to primary switch");
		B14R7PrimaryFire(FireMode[0]).SwitchAmmoType(bRubberBullets);
		//log("done with primary switch");
	}
	if (Role == ROLE_Authority /*Level.NetMode != NM_Client*/)
	{
		//log("6a - ServerSwitchAmmo NetMode if");
		AdjustB14R7Properties(OtherGun != None && !Othergun.IsinState('Lowered'));//keep uncommented?
	}
}




simulated function AdjustB14R7Properties (bool bDualMode)
{
	//log("7 - AdjustB14R7Properties");
//	AimAdjustTime		= default.AimAdjustTime;

//	RecoilMax			= default.RecoilMax;
     	WeaponModes[0].ModeName=default.WeaponModes[0].ModeName;
     	WeaponModes[1].ModeName=default.WeaponModes[1].ModeName;
     	WeaponModes[2].ModeName=default.WeaponModes[2].ModeName;

	if (bDualMode)
	{
		//log("In bDualMode if");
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


	if (bRubberBullets)
	{
		//log("8 - AdjustB14R7Properties - bRubberBullets if");
     		WeaponModes[0].ModeName="Semi-Auto (Slowing Bullets)";
     		WeaponModes[1].ModeName="Burst (Slowing Bullets)";
     		WeaponModes[2].ModeName="Full Auto (Slowing Bullets)";

		B14R7PrimaryFire(FireMode[0]).KickForce = 20000;//9999;
     		B14R7PrimaryFire(FireMode[0]).Damage = 3.75;
     		B14R7PrimaryFire(FireMode[0]).HeadMult = 1.733;
     		B14R7PrimaryFire(FireMode[0]).LimbMult = 1;

		B14R7PrimaryFire(FireMode[0]).DamageType=(Class'BWBP_SWC_Pro.DTB14R7PistolRubber');
		B14R7PrimaryFire(FireMode[0]).DamageTypeHead=(Class'BWBP_SWC_Pro.DTB14R7PistolHeadRubber');
		B14R7PrimaryFire(FireMode[0]).DamageTypeArm=(Class'BWBP_SWC_Pro.DTB14R7PistolRubber');
	}
	else
	{
		//log("9 - AdjustB14R7Properties - else if");
	     	WeaponModes[0].ModeName=default.WeaponModes[0].ModeName;
	     	WeaponModes[1].ModeName=default.WeaponModes[1].ModeName;
	     	WeaponModes[2].ModeName=default.WeaponModes[2].ModeName;

		
		B14R7PrimaryFire(FireMode[0]).KickForce = B14R7PrimaryFire(FireMode[0]).Default.KickForce;
     		B14R7PrimaryFire(FireMode[0]).ApplyFireEffectParams(B14R7PrimaryFire(FireMode[0]).Params.FireEffectParams[0]); // back to the params' damage
		//BFireMode[0].FireRecoil = BFireMode[0].default.FireRecoil;
		

		B14R7PrimaryFire(FireMode[0]).DamageType=B14R7PrimaryFire(FireMode[0]).Default.DamageType;
		B14R7PrimaryFire(FireMode[0]).DamageTypeHead=B14R7PrimaryFire(FireMode[0]).Default.DamageTypeHead;
		B14R7PrimaryFire(FireMode[0]).DamageTypeArm=B14R7PrimaryFire(FireMode[0]).Default.DamageTypeArm;
	}
}


//// client only ////
simulated event ClientStartFire(int Mode)
{
    if (mode == 1)
    {
    	if (TazerEffect == None)
    		StartTazer();
    }
	super.ClientStartFire(Mode);
}

simulated function StartTazer()
{
   	TazerTime = 0;
	if (Role==ROLE_Authority)
		B14R7Attachment(ThirdPersonActor).bTazerOn = true;
	if (Instigator.IsLocallyControlled() && TazerEffect == None)
	{
		TazerEffect = Spawn(class'B14R7TazerEffect',self,,location);
		class'BallisticEmitter'.static.ScaleEmitter(TazerEffect, DrawScale);
		AttachToBone(TazerEffect, 'tip2');
	}
}

simulated function KillTazer()
{
	if (TazerEffect != None)
		TazerEffect.Kill();
	if (Role==ROLE_Authority && ThirdPersonActor != None)
		B14R7Attachment(ThirdPersonActor).bTazerOn = false;
}

// Animation notify for when the clip is stuck in
simulated function Notify_ClipIn()
{
	Super.Notify_ClipIn();

	SetBoneScale(0,1.0,BulletBone);
}

simulated function Notify_ClipOut()
{
	Super.Notify_ClipOut();

	if(MagAmmo < 1)
		SetBoneScale(0,0.0,BulletBone);
}

simulated function bool SlaveCanUseMode(int Mode)
{
	if(B14R7Pistol(OtherGun) != None)
		return (Mode == 0 || (Mode == 1 && Level.TimeSeconds >= FireMode[Mode].NextFireTime));

	return Mode == 0;
}

simulated function bool MasterCanSendMode(int Mode)
{
	if(B14R7Pistol(OtherGun) != None)
		return Mode < 2;

	return Mode == 0;
}

simulated function bool CanAlternate(int Mode)
{
	return true;

	if(B14R7Pistol(OtherGun) == None && Mode != 0)
		return false;
	else if(B14R7Pistol(OtherGun) != None)
		return true;

	return super.CanAlternate(Mode);
}

simulated function PlayIdle()
{
	super.PlayIdle();

	if (!bLaserOn || bPendingSightUp || SightingState != SS_None || bScopeView || !CanPlayAnim(IdleAnim, ,"IDLE"))
		return;
	FreezeAnimAt(0.0);
}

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

/*function ServerWeaponSpecial(optional byte i)
{
	ServerSwitchlaser(!bLaserOn);
}*/

function ServerSwitchLaser(bool bNewLaserOn)
{
	bLaserOn = bNewLaserOn;
	if (ThirdPersonActor!=None)
		B14R7Attachment(ThirdPersonActor).bLaserOn = bLaserOn;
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
	Super(BallisticHandGun).BringUp(PrevWeapon);
	if (Instigator != None && Laser == None && PlayerController(Instigator.Controller) != None)
		Laser = Spawn(class'BallisticProV55.LaserActor');
	if (Instigator != None && LaserDot == None && PlayerController(Instigator.Controller) != None)
		SpawnLaserDot();
	if (Instigator != None && AIController(Instigator.Controller) != None)
		ServerSwitchLaser(FRand() > 0.5);

	if (MagAmmo - BFireMode[0].ConsumedLoad < 1)
	{
		IdleAnim = 'OpenIdle';
		ReloadAnim = 'OpenReload';
	}
	else
	{
		IdleAnim = 'Idle';
		ReloadAnim = 'Reload';
	}

	if ( ThirdPersonActor != None )
		B14R7Attachment(ThirdPersonActor).bLaserOn = bLaserOn;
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
			B14R7Attachment(ThirdPersonActor).bLaserOn = false;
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

	End = Start + Normal(Vector(AimDir))*5000;
	Other = FireMode[0].Trace (HitLocation, HitNormal, End, Start, true);
	if (Other == None)
		HitLocation = End;

	// Draw dot at end of beam
	if (!bStriking && ReloadState == RS_None && ClientState == WS_ReadyToFire && !IsInState('DualAction') && Level.TimeSeconds - FireMode[0].NextFireTime > 0.2)
		SpawnLaserDot(HitLocation);
	else
		KillLaserDot();
	if (LaserDot != None)
		LaserDot.SetLocation(HitLocation);
	Canvas.DrawActor(LaserDot, false, false, Instigator.Controller.FovAngle);

	// Draw beam from bone on gun to point on wall(This is tricky cause they are drawn with different FOVs)
	Laser.SetLocation(Loc);
	HitLocation = ConvertFOVs(End, Instigator.Controller.FovAngle, DisplayFOV, 400);
	if (!bStriking && ReloadState == RS_None && ClientState == WS_ReadyToFire && !IsInState('DualAction') && Level.TimeSeconds - FireMode[0].NextFireTime > 0.2)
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
	local Vector TazLoc;
	local Rotator TazRot;

	super(BallisticHandgun).RenderOverlays(Canvas);

	if (TazerEffect!= None)
	{
		TazLoc = GetBoneCoords('tip2').Origin;
		TazRot = GetBoneRotation('tip2');
		if (TazerEffect != None)
		{
			TazerEffect.SetLocation(TazLoc);
			TazerEffect.SetRotation(TazRot);
			Canvas.DrawActor(TazerEffect, false, false, DisplayFOV);
		}
	}

	if (!IsInState('Lowered'))
		DrawLaserSight(Canvas);
}

simulated event AnimEnd (int Channel)
{
    local name Anim;
    local float Frame, Rate;

    GetAnimParams(0, Anim, Frame, Rate);

	if(Anim != 'PrepMelee')
		bStriking = false;
	if (Anim == 'OpenFire' || Anim == 'Fire' || Anim == CockAnim || Anim == ReloadAnim)
	{
		if (MagAmmo - BFireMode[0].ConsumedLoad < 1)
		{
			IdleAnim = 'OpenIdle';
			ReloadAnim = 'OpenReload';
		}
		else
		{
			IdleAnim = 'Idle';
			ReloadAnim = 'Reload';
		}
	}
	bServerReloading = false;
	Super.AnimEnd(Channel);
}

// Secondary fire doesn't count for this weapon
simulated function bool HasAmmo()
{
	//First Check the magazine
	if (!bNoMag && FireMode[0] != None && MagAmmo >= FireMode[0].AmmoPerFire)
		return true;
	//If it is a non-mag or the magazine is empty
	if (Ammo[0] != None && FireMode[0] != None && Ammo[0].AmmoAmount >= FireMode[0].AmmoPerFire)
			return true;
	return false;	//This weapon is empty
}
// Change some properties when using sights...
// Steadier in sights (BW 2.5's SetScopeBehavior); its view recoil in sights is ADSViewBindFactor in the params
simulated function ApplyADSAimModifiers()
{
	super.ApplyADSAimModifiers();
	AimComponent.ChaosDeclineTime *= 1.5;
}

// AI Interface =====
// choose between regular or alt-fire
function byte BestMode()
{
	local Bot B;
	local float Dist;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return 0;

	if (!HasAmmoLoaded(0))
		return 1;

	Dist = VSize(Instigator.Location - B.Enemy.Location);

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
		return AIRating;

	Dir = B.Enemy.Location - Instigator.Location;
	Dist = VSize(Dir);

	Result = AIRating;
	if (Dist > 800)
		Result -= (Dist-800) / 2000;
	else if (Dist < 500 && B.Enemy.Weapon != None && B.Enemy.Weapon.bMeleeWeapon)
		Result -= 0.2;
	return Result;
}

// tells bot whether to charge or back off while using this weapon
function float SuggestAttackStyle()	{	return 0.3;	}
// tells bot whether to charge or back off while defending against this weapon
function float SuggestDefenseStyle()	{	return 0.5;	}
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
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.B14R7.BigIcon_B14R7'
	WeaponModes(2)=(bUnavailable=False)
	CurrentWeaponMode=2
	FireModeClass(0)=Class'BWBP_SWC_Pro.B14R7PrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.B14R7SecondaryFire'
	Description="B14R7 Personal Defense Pistol||Manufacturer: UTC Defense Tech|Primary: Medium damage bullets.|Secondary: Held Tazer Attack|Special: Switch Ammo (Regular/Expanding Neo-Rubber Bullets)||The B14R7 was based on the MD24 pistol and modified with defense in mind, particularly for guards and law enforcement officers. It is fully automatic, and includes a tazer for stunning enemies in melee range. It can also shoot neo-rubber bullets, which latch on to the target and slowly increase in weight, which slows the victim until the bullets fall off. The 'Blart' was named after a movie from the early 21st century, now considered a classic."
	Priority=12
	PickupClass=Class'BWBP_SWC_Pro.B14R7Pickup'
	AttachmentClass=Class'BWBP_SWC_Pro.B14R7Attachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.B14R7.SmallIcon_B14R7'
	ItemName="B14R7 Pistol"
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.B14R7'
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(1)=Texture'BWBP_SkrithInv_Tex.B14R7.B14R7_Main'
	Skins(2)=Texture'BW_Core_WeaponTex.MD24.MD24_Clip'
	ParamsClasses(0)=Class'B14R7PistolWeaponParamsClassic'
	ParamsClasses(1)=Class'B14R7PistolWeaponParamsClassic'
	ParamsClasses(2)=Class'B14R7PistolWeaponParamsClassic'
	ParamsClasses(3)=Class'B14R7PistolWeaponParamsClassic'
}
