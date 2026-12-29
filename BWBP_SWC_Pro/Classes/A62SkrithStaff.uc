// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=b1a6a7273f1f
//=============================================================================
// A73SkrithRifle.
//
// An alien energy weapon that fires fast moving projectiles that burns through
// enemies. It also has a vicious bayonette for melee attack.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A62SkrithStaff extends BallisticMeleeWeapon;

#exec OBJ LOAD FILE=WeaponSounds.uax
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var Actor GlowFX;
var Sound       ShieldHitSound;
var String		ShieldHitForce;
var float NextAmmoTickTime;

replication
{
    reliable if (Role == ROLE_Authority)
        ClientTakeHit;
}

simulated function Notify_ShortenLength()
{
	GunLength = 1;
}

simulated function Notify_NormalLength()
{
	GunLength = Default.GunLength;
}

simulated function vector CenteredEffectStart()
{
    local Vector X,Y,Z;

    GetViewAxes(X, Y, Z);
    return (Instigator.Location +
        Instigator.CalcDrawOffset(self) +
        EffectOffset.X * X +
        EffectOffset.Z * Z);
}


function bool CanAttack(Actor Other)
{
	return true;
}


simulated event Tick (float DT)
{
	super.Tick(DT);

	if (NextAmmoTickTime < level.TimeSeconds)
	{
		if (MagAmmo <= Default.MagAmmo - 2)
			MagAmmo+=2;
		NextAmmoTickTime = level.TimeSeconds + 3.0;
	}

}

simulated event RenderOverlays( Canvas Canvas )
{
    local int m;

    if ((Hand < -1.0) || (Hand > 1.0))
    {
		for (m = 0; m < NUM_FIRE_MODES; m++)
		{
			if (FireMode[m] != None)
			{
				FireMode[m].DrawMuzzleFlash(Canvas);
			}
		}
	}
    Super.RenderOverlays(Canvas);
}

simulated function BringUp(optional Weapon PrevWeapon)
{
	Super.BringUp(PrevWeapon);
	SoundPitch = 56;

	GunLength = default.GunLength;

    if (Instigator.IsLocallyControlled() && level.DetailMode == DM_SuperHigh && class'BallisticMod'.default.EffectsDetailMode >= 2 && (GlowFX == None || GlowFX.bDeleteMe))
		class'BUtil'.static.InitMuzzleFlash (GlowFX, class'A73GlowFX', DrawScale, self, 'tip');

	if ( !AmmoMaxed(1) )
	{
		while ( (FireMode[1].NextTimerPop < Level.TimeSeconds) && (FireMode[1].TimerInterval > 0.f) )
		{
			FireMode[1].Timer();
			if ( FireMode[1].bTimerLoop )
				FireMode[1].NextTimerPop = FireMode[1].NextTimerPop + FireMode[1].TimerInterval;
			else
				FireMode[1].TimerInterval = 0.f;
		}
	}
}


function FireHack(byte Mode)
{
	if ( Mode == 0 )
	{
		FireMode[0].PlayFiring();
		FireMode[0].FlashMuzzleFlash();
		FireMode[0].StartMuzzleSmoke();
		IncrementFlashCount(0);
	}
}


function AdjustPlayerDamage( out int Damage, Pawn InstigatedBy, Vector HitLocation,
						         out Vector Momentum, class<DamageType> DamageType)
{
    local int Drain;
	local vector Reflect;
    local vector HitNormal;
    local float DamageMax;

	DamageMax = 800.0;//100//500
	if ( DamageType == class'Fell' )
		DamageMax = 400.0;//200
    else if( !DamageType.default.bArmorStops || !DamageType.default.bLocationalHit || (DamageType == class'DamTypeShieldImpact' && InstigatedBy == Instigator) )
        return;

    if ( CheckReflect(HitLocation, HitNormal, 0) )
    {
        Drain = Min( MagAmmo*2, Damage );
		Drain = Min(Drain,DamageMax);
	    Reflect = MirrorVectorByNormal( Normal(Location - HitLocation), Vector(Instigator.Rotation) );
        Damage -= Drain;
        Momentum *= 1.25;
        if ( (Instigator != None) && (Instigator.PlayerReplicationInfo != None) && (Instigator.PlayerReplicationInfo.HasFlag != None) )
        {
			Drain = Min(MagAmmo, Drain);
			ConsumeMagAmmo(1,Drain);
			DoReflectEffect(Drain);
		}
        else
        {
			ConsumeMagAmmo(1,Drain/2);
			DoReflectEffect(Drain/2);
		}
    }
}

function DoReflectEffect(int Drain)
{
    PlaySound(ShieldHitSound, SLOT_None);
    A62SecondaryFire(FireMode[1]).TakeHit(Drain);
    ClientTakeHit(Drain);
}

simulated function ClientTakeHit(int Drain)
{
	ClientPlayForceFeedback(ShieldHitForce);
    A62SecondaryFire(FireMode[1]).TakeHit(Drain);
}

simulated function float AmmoStatus(optional int Mode) // returns float value for ammo amount
{
	if ( Instigator == None || Instigator.Weapon != self )
	{
		if ( (FireMode[1].TimerInterval != 0.f) && (FireMode[1].NextTimerPop < Level.TimeSeconds) )
		{
			FireMode[1].Timer();
  			if ( FireMode[1].bTimerLoop )
				FireMode[1].NextTimerPop = FireMode[1].NextTimerPop + FireMode[1].TimerInterval;
			else
				FireMode[1].TimerInterval = 0.f;
		}
	}
	return Super.AmmoStatus(Mode);
}


function bool CheckReflect( Vector HitLocation, out Vector RefNormal, int AmmoDrain )
{
    local Vector HitDir;
    local Vector FaceDir;

    if (!FireMode[1].bIsFiring || MagAmmo == 0) return false;

    FaceDir = Vector(Instigator.Controller.Rotation);
    HitDir = Normal(Instigator.Location - HitLocation + Vect(0,0,8));
    //Log(self@"HitDir"@(FaceDir dot HitDir));

    RefNormal = FaceDir;

   // if ( FaceDir dot HitDir < -0.37 ) // 68 degree protection arc //-0.37
   // {
        if (AmmoDrain > 0)
            ConsumeMagAmmo(0,AmmoDrain);
        return true;
   // }
    return false;
}

simulated function AnimEnd(int channel)
{
    if (!FireMode[1].bIsFiring)
    {
        Super(weapon).AnimEnd(channel);//was just super
    }
	if (Role == ROLE_Authority)
		bServerReloading = false;
}


exec simulated function CockGun(optional byte Type);
function ServerCockGun(optional byte Type);



simulated event Timer()
{
	local Bot B;

	if (Clientstate == WS_PutDown)
		class'BUtil'.static.KillEmitterEffect (GlowFX);
	/*if (ClientState == WS_BringUp)
    	{
		// check if owner is bot waiting to do impact jump
		B = Bot(Instigator.Controller);
		if ( (B != None) && B.bPreparingMove && (B.ImpactTarget != None) )
		{
			B.ImpactJump();
			B = None;
		}
    	}*/
	Super.Timer();
	if ( (B != None) && (B.Enemy != None) )
		BotFire(false);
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

	/*if (ReloadState == RS_None)
	{
		//log("reload state == rs_none");
		return;
	}*/
	//above was uncommented for some reason
	ReloadState = RS_PostClipIn;
	/*if (ReloadState == RS_PostClipIn) 
	{
		//log("RS_PostClipIn");
		//log("ReloadState: "$ReloadState);
	}*/	

	PlayOwnedSound(ClipInSound.Sound,ClipInSound.Slot,ClipInSound.Volume,ClipInSound.bNoOverride,ClipInSound.Radius,ClipInSound.Pitch,ClipInSound.bAtten);
	if (Level.NetMode != NM_Client)
	{
		// Not all A73 clips are alike...
		AmmoNeeded = default.MagAmmo+(-10 + Rand(21)) - MagAmmo;
		if (AmmoNeeded > Ammo[0].AmmoAmount)
			MagAmmo+=Ammo[0].AmmoAmount;
		else
			MagAmmo += AmmoNeeded;
		Ammo[0].UseAmmo (AmmoNeeded, True);
	}
	if (Role == ROLE_Authority)
		bServerReloading=false;
	//ClientState = WS_ReadyToFire;

}

//Animation notify for when reloading has finished
simulated function Notify_ReloadFinished()
{
	ReloadState = RS_None;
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
simulated function PostBeginPlay()
{
	Super(BallisticWeapon).PostBeginPlay();
	if (BallisticMeleeFire(BFireMode[0]) != None)
		MeleeSpreadAngle = BallisticMeleeFire(BFireMode[0]).GetCrosshairInaccAngle();
}

defaultproperties
{
	BlockUpAnim="Idle"
	BlockDownAnim="Idle"
	BlockIdleAnim="Idle"
	ShieldHitSound=ProceduralSound'WeaponSounds.ShieldGun.ShieldReflection'
	ShieldHitForce="ShieldReflection"
	PlayerSpeedFactor=1.000000
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny',SkinNum=4)
	UsedAmbientSound=Sound'BW_Core_WeaponSound.A73.A73Hum1'
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.SkrithStaff.BigIcon_SkrithStaff'
	SpecialInfo(0)=(Info="240.0;20.0;0.9;80.0;0.0;0.4;0.1")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Pullout')
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Putaway')
	MagAmmo=450
	ClipHitSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73-ClipHit')
	ClipOutSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73-ClipOut')
	ClipInSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73-ClipIn')
	ClipInFrame=0.700000
	bNonCocking=True
	WeaponModes(1)=(Value=4.000000)
	FireModeClass(0)=Class'BWBP_SWC_Pro.A62PrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.A62SecondaryFire'
	BringUpTime=0.500000
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.600000
	CurrentRating=0.600000
	bMeleeWeapon=True
	Description="A62 Skrith Energy Staff||Manufacturer: Unknown Skrith Engineers|Primary: Blade Stab|Secondary: Activate Shield||The A62 Skrith staff appears to have been the precursor to the A73 rifle. While it looks like a standard melee weapon at face value, the A62 was recently enhanced with the same high capacity energy cells used by the A800 'Behemoth' minigun. It features a shield that is capable of taking massive amounts of punishment from all directions, allowing particularly agile Skrith to safely close the gap between themselves and their foes. Tests by UTC Defense Tech indicate that the weapon's shield is not completely impenetrable, however, as certain melee weapons, thrown items, armor piercing rounds, and various gases are able to pass through it, some weapons and explosives are powerful enough to break through the barrier and damage the user, and various fast-firing weaponry can push the user back until the energy cells are drained. Should the Skrith overcome these flaws, the A62 will stand to be an extremely troublesome weapon indeed."
	EffectOffset=(X=55.000000,Y=5.500000,Z=2.000000)
	Priority=1
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	GroupOffset=1
	PickupClass=Class'BWBP_SWC_Pro.A62Pickup'
	PlayerViewOffset=(X=-4.000000,Y=10.000000,Z=-10.000000)
	BobDamping=1.600000
	AttachmentClass=Class'BWBP_SWC_Pro.A62Attachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.SkrithStaff.SmallIcon_SkrithStaff'
	IconCoords=(X2=127,Y2=31)
	ItemName="A62 Skrith Staff"
	LightType=LT_Pulse
	LightEffect=LE_NonIncidence
	LightHue=180
	LightSaturation=100
	LightBrightness=192.000000
	LightRadius=12.000000
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.SkrithStaff'
	DrawScale=0.187500
	Skins(0)=Shader'BWBP_SkrithInv_Tex.SkrithStaff.SkrithStaffSkinAShader'
	Skins(1)=Shader'BWBP_SkrithInv_Tex.SkrithStaff.SkrithStaffSkinBShader'
	Skins(2)=Shader'BWBP_SkrithInv_Tex.SkrithStaff.SkrithStaffBladeShader'
	Skins(3)=Texture'BW_Core_WeaponTex.A73.A73AmmoSkin'
	Skins(4)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	SoundPitch=56
	SoundRadius=32.000000
	ParamsClasses(0)=Class'A62SkrithStaffWeaponParamsClassic'
	ParamsClasses(1)=Class'A62SkrithStaffWeaponParamsClassic'
	ParamsClasses(2)=Class'A62SkrithStaffWeaponParamsClassic'
	ParamsClasses(3)=Class'A62SkrithStaffWeaponParamsClassic'
}
