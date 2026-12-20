// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=f0e5f21c9b91
//=============================================================================
// A73SkrithRifle.
//
// An alien energy weapon that fires fast moving projectiles that burns through
// enemies. It also has a vicious bayonette for melee attack.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A74SkrithRifle extends BallisticWeapon;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_CC_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var Actor GlowFX;

var   Pawn			Target;
var   float			TargetTime;
var() float			LockOnTime;
var	  bool			bLockedOn, bLockedOld;
var() BUtil.FullSound	LockOnSound;
var() BUtil.FullSound	LockOffSound;


var() Material	ScopeViewOverlayTex;


replication
{
	reliable if(Role==ROLE_Authority)
		Target, bLockedOn;
}

simulated function OnScopeViewChanged()
{
	super.OnScopeViewChanged();

	if (!bScopeView)
	{
		Target = None;
		TargetTime=0;
	}
	if (Level.NetMode == NM_Client)
	{

		if (!bScopeView && Target != None && TargetTime >= LockOnTime)
		    class'BUtil'.static.PlayFullSound(self, LockOffSound);
	}
	if (Role == ROLE_Authority)
	{
	if (!bScopeView)
	{
		Target = None;
		TargetTime=0;
	}
	}
}


simulated event RenderOverlays (Canvas C)
{
	local float	ScaleFactor, ImageScaleRatio;

	if (!Instigator.IsLocallyControlled())
		return;

	if (!bScopeView)
	{
		Super.RenderOverlays(C);
		return;
	}

	if (bScopeView)
	    DrawTargeting(C);

	SetLocation(Instigator.Location + Instigator.CalcDrawOffset(self));
	SetRotation(Instigator.GetViewRotation());
	ScaleFactor = C.ClipX / 1600;

	if (ScopeViewTex != None)
	{
    	// Draw Violet overlay
   		C.SetDrawColor(255,255,255,255);
		C.SetPos(C.OrgX, C.OrgY);
		C.DrawTile(ScopeViewOverlayTex, C.SizeX, C.SizeY, 0, 0, 256, 256);

		// Draw Scope view
   		C.SetDrawColor(255,255,255,255);
		C.SetPos(C.OrgX, C.OrgY);
		// This is the ratio the images in the package were saved at, we took a 1280x1024 image and scaled it down to a 1024x1024 image.
		// Thus if we draw them as a perfect square, they will be squashed looking.
		ImageScaleRatio = 1.3333333;
		C.DrawTile(ScopeViewTex, (C.SizeX - (C.SizeY*ImageScaleRatio))/2, C.SizeY, 0, 0, 1, 1);

		C.SetPos((C.SizeX - (C.SizeY*ImageScaleRatio))/2, C.OrgY);
		C.DrawTile(ScopeViewTex, (C.SizeY*ImageScaleRatio), C.SizeY, 0, 0, 1024, 1024);

		C.SetPos(C.SizeX - (C.SizeX - (C.SizeY*ImageScaleRatio))/2, C.OrgY);
		C.DrawTile(ScopeViewTex, (C.SizeX - (C.SizeY*ImageScaleRatio))/2, C.SizeY, 0, 0, 1, 1);
	}


	//Super.RenderOverlays(C);
}


simulated event DrawTargeting (Canvas C)
{
	local Vector V, V2, X, Y, Z;
	local float ScaleFactor;

	if (Target == None || !bLockedOn)
		return;

	ScaleFactor = C.ClipX / 1600;
	GetViewAxes(X, Y, Z);
	V  = C.WorldToScreen(Target.Location - Y*Target.CollisionRadius + Z*Target.CollisionHeight);
	V.X -= 32*ScaleFactor;
	V.Y -= 32*ScaleFactor;
	C.SetPos(V.X, V.Y);
	V2 = C.WorldToScreen(Target.Location + Y*Target.CollisionRadius - Z*Target.CollisionHeight);
	C.SetDrawColor(255,0,128,255);//all 255
//	C.DrawTile(Texture'BW_Core_WeaponTex.G5.G5TargetBox', V2.X - V.X, V2.Y - V.Y, 0, 0, 1, 1);
	C.DrawTileStretched(Texture'BWBP_CC_Tex.Crosshairs.Misc10', (V2.X - V.X) + 32*ScaleFactor, (V2.Y - V.Y) + 32*ScaleFactor);
}

simulated function WeaponTick(float DT)
{
	local float BestAim, BestDist;
	local Vector Start;
	local Pawn Targ;
	local bool bWasLockedOn;

	Super.WeaponTick(DT);

	//if (Instigator != None && Instigator.IsLocallyControlled())
	//	TickLaser(DT);

	if (!bScopeView || Role < Role_Authority)
		return;

	bWasLockedOn = TargetTime >= LockOnTime;

	Start = Instigator.Location + Instigator.EyePosition();
	BestAim = 0.995;
	Targ = Instigator.Controller.PickTarget(BestAim, BestDist, Vector(Instigator.GetViewRotation()), Start, 20000);
	if (Targ != None)
	{
		if (Targ != Target)
		{
			Target = Targ;
			TargetTime = 0;
		}
		else if (Vehicle(Targ) != None)
			TargetTime += 1.2 * DT * (BestAim-0.95) * 20;
		else
			TargetTime += DT * (BestAim-0.95) * 20;
	}
	else
	{
		TargetTime = FMax(0, TargetTime - DT * 0.5);
	}
	if (Instigator.IsLocallyControlled())
	{
		if (!bWasLockedOn && TargetTime >= LockOnTime)
		    class'BUtil'.static.PlayFullSound(self, LockOnSound);
		else if (TargetTime < LockOnTime && bWasLockedOn)
		    class'BUtil'.static.PlayFullSound(self, LockOffSound);
	}
	bLockedOn = TargetTime >= LockOnTime;
}

exec simulated function CockGun(optional byte Type);
function ServerCockGun(optional byte Type);

simulated function BringUp(optional Weapon PrevWeapon)
{
	Super.BringUp(PrevWeapon);
	SoundPitch = 56;

	GunLength = default.GunLength;

    if (Instigator.IsLocallyControlled() && level.DetailMode == DM_SuperHigh && class'BallisticMod'.default.EffectsDetailMode >= 2 && (GlowFX == None || GlowFX.bDeleteMe))
		class'BUtil'.static.InitMuzzleFlash (GlowFX, class'A74GlowFX', DrawScale, self, 'tip');
}

simulated event Timer()
{
	if (Clientstate == WS_PutDown)
		class'BUtil'.static.KillEmitterEffect (GlowFX);
	super.Timer();
}

simulated event Destroyed()
{
	if (GlowFX != None)
		GlowFX.Destroy();
	super.Destroyed();
}

// Animation notify for when the clip is stuck in
simulated function Notify_ClipIn()
{
	local int AmmoNeeded;

	ReloadState = RS_PostClipIn;
	PlayOwnedSound(ClipInSound.Sound,ClipInSound.Slot,ClipInSound.Volume,ClipInSound.bNoOverride,ClipInSound.Radius,ClipInSound.Pitch,ClipInSound.bAtten);
	if (Level.NetMode != NM_Client)
	{
		// Not all A73 clips are alike...
		AmmoNeeded = default.MagAmmo+(-10 + Rand(15)) - MagAmmo;//Rand(21)
		if (AmmoNeeded > Ammo[0].AmmoAmount)
			MagAmmo+=Ammo[0].AmmoAmount;
		else
			MagAmmo += AmmoNeeded;
		Ammo[0].UseAmmo (AmmoNeeded, True);
	}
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
	local float Dist;
	local Vector Dir;
	local Vehicle V;

	if (MagAmmo < 1)
		return 1;

	B = Bot(Instigator.Controller);
	if ( B == None  || B.Enemy == None)
		return Rand(2);

	Dir = Instigator.Location - B.Enemy.Location;
	Dist = VSize(Dir);

	if ( ( (DestroyableObjective(B.Squad.SquadObjective) != None && B.Squad.SquadObjective.TeamLink(B.GetTeamNum()))
		|| (B.Squad.SquadObjective == None && DestroyableObjective(B.Target) != None && B.Target.TeamLink(B.GetTeamNum())) )
	     && (B.Enemy == None || !B.EnemyVisible()) )
		return 0;
	if ( FocusOnLeader(B.Focus == B.Squad.SquadLeader.Pawn) )
		return 0;

	if (Dist > 300)
		return 0;

	V = B.Squad.GetLinkVehicle(B);
	if ( V == None )
		V = Vehicle(B.MoveTarget);
	if ( V == B.Target )
		return 0;
	if ( (V != None) && (V.Health < V.HealthMax) && (V.LinkHealMult > 0) && B.LineOfSightTo(V) )
		return 0;

	if (Dist < FireMode[1].MaxRange())
		return 1;
//	if (vector(B.Enemy.Rotation) dot Normal(Dir) < 0.0 && (VSize(B.Enemy.Velocity) < 100 || Normal(B.Enemy.Velocity) dot Normal(B.Velocity) < 0.5))
//		return 1;
//	if (FRand() > Dist/500)
//		return 1;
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

function bool FocusOnLeader(bool bLeaderFiring)
{
	local Bot B;
	local Pawn LeaderPawn;
	local Actor Other;
	local vector HitLocation, HitNormal, StartTrace;
	local Vehicle V;

	B = Bot(Instigator.Controller);
	if ( B == None )
		return false;
	if ( PlayerController(B.Squad.SquadLeader) != None )
		LeaderPawn = B.Squad.SquadLeader.Pawn;
	else
	{
		V = B.Squad.GetLinkVehicle(B);
		if ( V != None )
		{
			LeaderPawn = V;
			bLeaderFiring = (LeaderPawn.Health < LeaderPawn.HealthMax) && (V.LinkHealMult > 0)
							&& ((B.Enemy == None) || V.bKeyVehicle);
		}
	}
	if ( LeaderPawn == None )
	{
		LeaderPawn = B.Squad.SquadLeader.Pawn;
		if ( LeaderPawn == None )
			return false;
	}
	if (!bLeaderFiring)
		return false;
	if ( (Vehicle(LeaderPawn) != None) )
	{
		StartTrace = Instigator.Location + Instigator.EyePosition();
		if ( VSize(LeaderPawn.Location - StartTrace) < FireMode[0].MaxRange() )
		{
			Other = Trace(HitLocation, HitNormal, LeaderPawn.Location, StartTrace, true);
			if ( Other == LeaderPawn )
			{
				B.Focus = Other;
				return true;
			}
		}
	}
	return false;
}

// tells bot whether to charge or back off while using this weapon
function float SuggestAttackStyle()	{	 if (!HasNonMagAmmo(0) && !HasMagAmmo(0)) return 1.2; return 0.5;	}
// tells bot whether to charge or back off while defending against this weapon
function float SuggestDefenseStyle()	{	return -0.5;	}

function bool CanHeal(Actor Other)
{
	if (DestroyableObjective(Other) != None && DestroyableObjective(Other).LinkHealMult > 0)
		return true;
	if (Vehicle(Other) != None && Vehicle(Other).LinkHealMult > 0)
		return true;

	return false;
}
// End AI Stuff =====
defaultproperties
{
	LockOnTime=1.000000
	LockOnSound=(Sound=Sound'BW_Core_WeaponSound.FP9A5.FP9-LaserOn',Volume=1.250000,Pitch=1.500000)
	LockOffSound=(Sound=Sound'BW_Core_WeaponSound.FP9A5.FP9-LaserOff',Volume=1.250000,Pitch=1.500000)
	ScopeViewOverlayTex=FinalBlend'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRScopeFB'
	PlayerSpeedFactor=0.825000
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny')
	UsedAmbientSound=Sound'BW_Core_WeaponSound.A73.A73Hum1'
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.SkrithHR.BigIcon_SkrithHR'
	bWT_RapidProj=True
	bWT_Energy=True
	SpecialInfo(0)=(Info="240.0;20.0;0.9;80.0;0.0;0.4;0.1")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Pullout')
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Putaway')
	MagAmmo=25
	ClipHitSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73-ClipHit')
	ClipOutSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73-ClipOut')
	ClipInSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73-ClipIn')
	ClipInFrame=0.700000
	bNonCocking=True
	WeaponModes(1)=(Value=4.000000)
	ZoomInAnim="ZoomIn"
	ZoomOutAnim="ZoomOut"
	ScopeViewTex=Texture'BW_Core_WeaponTex.SRS900.SRS900ScopeView'
	ZoomInSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78ZoomIn',Volume=0.500000,Pitch=1.000000)
	ZoomOutSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78ZoomOut',Volume=0.500000,Pitch=1.000000)
	FullZoomFOV=2.000000
	bNoCrosshairInScope=True
	SightPivot=(Pitch=768)
	SightOffset=(X=-12.000000,Z=14.300000)
	SightDisplayFOV=40.000000
	FireModeClass(0)=Class'BWBP_SWC_Pro.A74PrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.A74SecondaryFire'
	BringUpTime=0.500000
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.600000
	CurrentRating=0.600000
	bMeleeWeapon=True
	bSniping=True
	Description="A74 Skrith Heavy Rifle||Manufacturer: Unknown Skrith Engineers|Primary: High-Velocity Energy Charge|Secondary: Blade Stab||The A74 is less notorious than its sibling, the A73, but only due to its relative rarity thanks to its exclusive use by Skrith elites. It forgoes the A73's high rate of fire and light weight for high-speed projectiles, a scope, a target tracking system, and an extra set of blades that make an already deadly weapon even more terrifying on the battlefield."
	Priority=51
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=5
	GroupOffset=3
	PickupClass=Class'BWBP_SWC_Pro.A74Pickup'
	PlayerViewOffset=(X=-4.000000,Y=10.000000,Z=-10.000000)
	BobDamping=1.600000
	AttachmentClass=Class'BWBP_SWC_Pro.A74Attachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.SkrithHR.SmallIcon_SkrithHR'
	IconCoords=(X2=127,Y2=31)
	ItemName="A74 Skrith Heavy Rifle"
	LightType=LT_Pulse
	LightEffect=LE_NonIncidence
	LightHue=180
	LightSaturation=100
	LightBrightness=192.000000
	LightRadius=12.000000
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.SkrithHR'
	DrawScale=0.187500
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(1)=Texture'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRAmmoSkin'
	Skins(2)=Shader'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRSkinA_SD'
	Skins(3)=Texture'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRSkinB'
	Skins(4)=Shader'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRBladeA_SD'
	Skins(5)=Shader'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRBladeBShiny'
	Skins(6)=Shader'BWBP_SkrithInv_Tex.SkrithHR.SkrithHRScope_SD'
	SoundPitch=56
	SoundRadius=32.000000
	ParamsClasses(0)=Class'A74SkrithRifleWeaponParamsClassic'
	ParamsClasses(1)=Class'A74SkrithRifleWeaponParamsClassic'
	ParamsClasses(2)=Class'A74SkrithRifleWeaponParamsClassic'
	ParamsClasses(3)=Class'A74SkrithRifleWeaponParamsClassic'
}
