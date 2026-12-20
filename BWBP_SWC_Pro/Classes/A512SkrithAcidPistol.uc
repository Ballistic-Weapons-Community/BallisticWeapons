// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=e4fe283ed476
//=============================================================================
// A512MachinePistol.
//
// Dual wieldable weapon with select-fire, bullet style primary, melee blades
// for secondary and a special togglable stock that affect aim properties.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class A512SkrithAcidPistol extends BallisticHandGun;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
var byte OldWeaponMode;
var float NextAmmoTickTime;
var Actor GlowFX;


var   float		StabilizerSwitchTime;
var   name		StabilizerOpenAnim;
var   name		StabilizerCloseAnim;
var   bool		bStabilizerOpen, bStabilizerOpenRotated;

//simulated function bool SlaveCanUseMode(int Mode) {return Mode == 0;}
//simulated function bool MasterCanSendMode(int Mode) {return Mode == 0;}

replication
{
	reliable if (Role == ROLE_Authority)
		ServerSwitchStabilizer;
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

simulated function bool CanAlternate(int Mode)
{
	if (Mode != 0)
		return false;
	return super.CanAlternate(Mode);
	//else
	//	return true;
}


simulated function BringUp(optional Weapon PrevWeapon)
{
	Super.BringUp(PrevWeapon);
	if (GlowFX != None)
		GlowFX.Destroy();
    if (Instigator.IsLocallyControlled() && level.DetailMode == DM_SuperHigh && class'BallisticMod'.default.EffectsDetailMode >= 2)
    {
    	GlowFX = None;
		class'BUtil'.static.InitMuzzleFlash (GlowFX, class'A512AmbientFX', DrawScale, self, 'tip');
		if (GlowFX != None)
		{
			if ((IsSlave() && Othergun.Hand >= 0) || (!IsSlave() && Hand < 0))
				GlowFX.SetRelativeRotation(rot(0,0,32768));
		}
	}
}

simulated state Lowering// extends DualAction
{
Begin:
	SafePlayAnim(PutDownAnim, 1.75, 0.1);
	FinishAnim();
	GotoState('Lowered');
}


simulated function PostBeginPlay()
{
	//SetBoneRotation('tip', rot(0,0,8192));
	super.PostbeginPlay();
}

simulated function Notify_A512Melee()
{
	if (Role == ROLE_Authority)
		A512SecondaryFire(BFireMode[1]).NotifiedDoFireEffect();
	PlayOwnedSound(BFireMode[1].BallisticFireSound.Sound,
		BFireMode[1].BallisticFireSound.Slot,
		BFireMode[1].BallisticFireSound.Volume,
		BFireMode[1].BallisticFireSound.bNoOverride,
		BFireMode[1].BallisticFireSound.Radius,
		BFireMode[1].BallisticFireSound.Pitch,
		BFireMode[1].BallisticFireSound.bAtten);
}

simulated state PendingSwitchStabilizer extends PendingDualAction
{
	simulated function BeginState()	{	OtherGun.LowerHandGun();	}
	simulated function HandgunLowered (BallisticHandgun Other)	{ global.HandgunLowered(Other); if (Other == Othergun) WeaponSpecial();	}
	simulated event AnimEnd(int Channel)
	{
		Othergun.RaiseHandGun();
		global.AnimEnd(Channel);
	}
}

function ServerSwitchStabilizer(bool bNewValue)
{
	bStabilizerOpen = bNewValue;
	AdjustA512Properties();
}

//simulated function DoWeaponSpecial(optional byte i)
exec simulated function WeaponSpecial(optional byte i)
{
	if (level.TimeSeconds < StabilizerSwitchTime || ReloadState != RS_None)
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
		if (!bStabilizerOpen && !Othergun.IsinState('Lowered'))
		{
			GotoState('PendingSwitchStabilizer');
			return;
		}
	}
	bStabilizerOpen = !bStabilizerOpen;
	TemporaryScopeDown(0.4);
	StabilizerSwitchTime = level.TimeSeconds + 1.5;
	ServerSwitchStabilizer(bStabilizerOpen);
	SwitchStabilizer(bStabilizerOpen);
	AdjustA512Properties();
}

simulated function SwitchStabilizer(bool bNewValue)
{
	//SetBoneRotation('Stabilizer', rot(0,0,0));
	if (bNewValue)
		PlayAnim(StabilizerOpenAnim);
	else
		PlayAnim(StabilizerCloseAnim);
}

// Stabilizer open: steadier aim and less kick per shot (BW 2.5 values)
simulated function AdjustA512Properties()
{
	if (bStabilizerOpen)
	{
		WeaponModes[0].ModeName="Stabilized Semi-Auto";
		WeaponModes[1].ModeName="Stabilized Burst";
		WeaponModes[2].ModeName="Stabilized Full Auto";
		BFireMode[0].FireRecoil = 64;
	}
	else
	{
		WeaponModes[0].ModeName=default.WeaponModes[0].ModeName;
		WeaponModes[1].ModeName=default.WeaponModes[1].ModeName;
		WeaponModes[2].ModeName=default.WeaponModes[2].ModeName;
		BFireMode[0].FireRecoil = BFireMode[0].default.FireRecoil;
	}
	if (RcComponent != None && RcComponent.Params != None)
		RcComponent.Recalculate();
	if (AimComponent != None && AimComponent.Params != None)
		AimComponent.Recalculate();
}

simulated function OnRecoilParamsChanged()
{
	super.OnRecoilParamsChanged();
	if (bStabilizerOpen)
	{
		RcComponent.YawFactor *= 0.5;
		RcComponent.XRandFactor *= 0.6;
		RcComponent.YRandFactor *= 0.6;
	}
}

simulated function OnAimParamsChanged()
{
	super.OnAimParamsChanged();
	if (bStabilizerOpen)
	{
		AimComponent.ChaosTurnThreshold *= 0.8;
		AimComponent.ChaosDeclineTime *= 1.2;
		AimComponent.ChaosSpeedThreshold *= 0.8;
	}
}

simulated function SetStabilizerRotation()
{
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


simulated function bool SlaveCanUseMode(int Mode) {return true;}
simulated function bool MasterCanSendMode(int Mode) {return true;}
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


// =================== A42 stuff ===========================//

simulated function bool CanAlternateOld(int Mode)
{
	if (Mode != 0 && OtherGun != None && A512SkrithAcidPistol(Othergun) == None)
		return false;
	return super.CanAlternate(Mode);
}


simulated function bool MayNeedReload(byte Mode, float Load)
{
	return false;
}

function ServerStartReload (optional byte i);

simulated function string GetHUDAmmoText(int Mode)
{
	return "";
}

simulated function float AmmoStatus(optional int Mode)
{
    return float(MagAmmo) / float(default.MagAmmo);
}

simulated event Timer()
{
//	if (Clientstate == WS_PutDown)
//		class'BUtil'.static.KillEmitterEffect (GlowFX);
	super.Timer();
}


simulated event Destroyed()
{
	if (GlowFX != None)
		GlowFX.Destroy();
	super.Destroyed();
}

simulated event Tick (float DT)
{
	super.Tick(DT);

	if (NextAmmoTickTime < level.TimeSeconds)
	{
//		if (AmmoAmount(0) < MaxAmmo(0))
//			AddAmmo(5, 0);
		if (MagAmmo < 300)
			MagAmmo+=5;
		NextAmmoTickTime = level.TimeSeconds + 1.0;
	}
}

simulated function TickFireCounter (float DT)
{
	if (CurrentWeaponMode == 1)
	{
		if (!IsFiring() && FireCount > 0 && FireMode[0].NextFireTime - level.TimeSeconds < -0.5)
			FireCount = 0;
	}
	else
		super.TickFireCounter(DT);
}

simulated event WeaponTick(float DT)
{
	local float f;
	super.WeaponTick(DT);

	if (CurrentWeaponMode != OldWeaponMode)
	{
		if (CurrentWeaponMode == 1)
			FireMode[0].FireRate = 0.08;
		else
			FireMode[0].FireRate = FireMode[0].default.FireRate;
		OldWeaponMode = CurrentWeaponMode;
	}


	if (FireMode[1].IsFiring())
	{
		f = 56 + 32 * (FMin(FireMode[1].HoldTime, 2) / 2);
		SoundPitch = f;
	}
}
defaultproperties
{
	StabilizerOpenAnim="StockIn"
	StabilizerCloseAnim="StockIn"
	HandgunGroup=2
	PlayerSpeedFactor=1.100000
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny')
	AIReloadTime=1.000000
	BigIconMaterial=Texture'BWBP_SkrithWar_Tex.Main.BigIcon_A512'
	bWT_Machinegun=True
	SpecialInfo(0)=(Info="120.0;10.0;0.8;40.0;0.0;0.4;-999.0")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.XK2.XK2-Pullout')
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.XK2.XK2-Putaway')
	MagAmmo=300
	bNonCocking=True
	WeaponModes(1)=(ModeName="Burst")
	SightPivot=(Pitch=900,Roll=-800)
	SightOffset=(X=-24.000000,Y=-1.000000,Z=15.500000)
	SightDisplayFOV=40.000000
	FireModeClass(0)=Class'BWBP_SWC_Pro.A512PrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.A512secondaryFire'
	PutDownTime=0.400000
	BringUpTime=0.500000
	SelectForce="SwitchToAssaultRifle"
	Description="A512 'Cobra' Skrith Acid Launcher||Manufacturer: Unknown Skrith Engineers|Primary: Acid Shot|Secondary: Melee Slash|Special: Stable Mode||The A512 is a recent innovation that blends the light weight of the A42 Skrith pistol, the blades of the A73 Skrith rifle, and a corrosive chemical compound similar to that used by the A500 acid gun. The weapon itself is the product of a mistake; while experimenting with possibilities for replacing the A42, Skrith engineers found that under the right conditions, the small battery pack will create acid that easily eats through armor. It wasn't long before the kinks were ironed out, giving the Skrith a terrifyingly effective (and rechargeable) weapon in their ongoing quest to purge humanity from the depths of space."
	Priority=226
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=2
	GroupOffset=3
	PickupClass=Class'BWBP_SWC_Pro.A512Pickup'
	PlayerViewOffset=(X=14.000000,Y=8.000000,Z=-10.000000)
	BobDamping=1.700000
	AttachmentClass=Class'BWBP_SWC_Pro.A512Attachment'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.SmallIcon_A512'
	IconCoords=(X2=127,Y2=31)
	ItemName="A512 Skrith Acid Pistol"
	LightType=LT_Pulse
	LightEffect=LE_NonIncidence
	LightHue=54
	LightSaturation=100
	LightBrightness=150.000000
	LightRadius=12.000000
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.A512SkrithAcidPistol'
	DrawScale=0.110000
	ParamsClasses(0)=Class'A512SkrithAcidPistolWeaponParamsClassic'
	ParamsClasses(1)=Class'A512SkrithAcidPistolWeaponParamsClassic'
	ParamsClasses(2)=Class'A512SkrithAcidPistolWeaponParamsClassic'
	ParamsClasses(3)=Class'A512SkrithAcidPistolWeaponParamsClassic'
}
