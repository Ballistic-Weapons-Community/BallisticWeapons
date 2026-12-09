// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=b2b843091222
//=============================================================================
// SSCSoundBlaster
// An experimental weapon. Primary fire disarms, secondary fire is a bowel disruptor.
//=============================================================================
class SSCSoundBlaster extends BallisticWeapon;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
var bool		bIsCharging;			// Busy charging
var() Sound		ChargingSound;
var float NextAmmoTickTime;

// In sights: steadier but slower aim (BW 2.5's SetScopeBehavior)
simulated function ApplyADSAimModifiers()
{
	super.ApplyADSAimModifiers();
	AimComponent.AimAdjustTime *= 1.5;
	AimComponent.ChaosTurnThreshold *= 0.7;
	AimComponent.ChaosDeclineTime *= 2.0;
	AimComponent.ChaosSpeedThreshold *= 0.7;
}

simulated function OnScopeViewChanged()
{
	super.OnScopeViewChanged();
	if (bScopeView)
		TweenAnim('Idle',0.5,0.5);
	else if (SSCSecondaryFire(FireMode[1]).IsFiring())
		SafeLoopAnim(IdleAnim, 2.0, IdleTweenTime, ,"IDLE");
}

simulated function float ChargeBar()
{

	return FMin(SSCSecondaryFire(FireMode[1]).ChargeTime, (SSCSecondaryFire(FireMode[1]).HoldTime/SSCSecondaryFire(FireMode[1]).ChargeTime));


}

simulated function bool MayNeedReload(byte Mode, float Load)
{
	return false;
}

exec simulated function Reload(optional byte i)
{
	if (!IsFiring())
		SafePlayAnim('StartReload', 1.0, 0.1);
}


simulated event AnimEnd (int Channel)
{
    local name anim;
    local float frame, rate;

    GetAnimParams(0, anim, frame, rate);

	if (Anim == 'StartReload')
	{
		if (level.NetMode == NM_Client)
			bIsCharging = true;
		ServerStartReload();
	}
	super.AnimEnd(Channel);
}
function ServerStartReload (optional byte i)
{
	if (!Instigator.IsLocallyControlled())
	{	Instigator.AmbientSound = ChargingSound;
		Instigator.SoundVolume = 128;	}
	bIsCharging = true;
}
simulated function PlayIdle()
{
    if (bIsCharging)
		SafeLoopAnim('ReloadLoop', 0.5, IdleTweenTime, ,"IDLE");
	else
		super.PlayIdle();
}

exec simulated  function ReloadRelease(optional byte i)
{
    local name anim;
    local float frame, rate;

	Instigator.AmbientSound = UsedAmbientSound;
	Instigator.SoundVolume = default.SoundVolume;
	if (!bIsCharging)
	{
		GetAnimParams(0, anim, frame, rate);
		if (Anim != 'StartReload')
			return;
		SafePlayAnim('EndReload', 1.0, 0.2);
		if (frame < 0.5)
			SetAnimFrame(1-frame);
	}
	else
		SafePlayAnim('EndReload', 1.0, 0.2);

	if (level.NetMode == NM_Client)
		bIsCharging = false;
	ServerReloadRelease();
}

function ServerReloadRelease(optional byte i)
{
	if (!Instigator.IsLocallyControlled())
	{	Instigator.AmbientSound = UsedAmbientSound;
		Instigator.SoundVolume = default.SoundVolume;	}
	bIsCharging = false;
}


simulated function string GetHUDAmmoText(int Mode)
{
	return "";
}

simulated function float AmmoStatus(optional int Mode)
{
    return float(MagAmmo) / float(default.MagAmmo);
}

simulated event Tick (float DT)
{

	if (NextAmmoTickTime < level.TimeSeconds && bIsCharging)
	{
		if (MagAmmo < Default.MagAmmo)
			MagAmmo+=1;
		NextAmmoTickTime = level.TimeSeconds + 0.1;//1.0;
	}
	super.Tick(DT);

}

simulated function Notify_LGArcOff()
{
	Instigator.AmbientSound = ChargingSound;
	Instigator.SoundVolume = 128;

}

simulated function Notify_LGArcOn()
{
}

simulated event WeaponTick(float DT)
{
	//local vector End;

	super.WeaponTick(DT);

	if (AIController(Instigator.Controller) != None)
	{

			if (  BotShouldReload() && !Instigator.Controller.LineOfSightTo(AIController(Instigator.Controller).Enemy) )
				BotReload();
		
		
			ReloadRelease();
	}


	if (!Instigator.IsLocallyControlled())
		return;


}


simulated function RenderSightFX(Canvas Canvas)
{
}

// Scales Emitter flashes and inits DGVEmitter flashes
static function InitEmitterFlash (Emitter F, float FlashScale)
{
}
defaultproperties
{
	ChargingSound=Sound'BW_Core_WeaponSound.LightningGun.LG-Coolant'
	PlayerSpeedFactor=0.900000
	PlayerJumpFactor=0.900000
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny')
	UsedAmbientSound=Sound'BW_Core_WeaponSound.LightningGun.LG-Ambient'
	AIReloadTime=0.200000
	BigIconMaterial=Texture'BWBP_SkrithWar_Tex.Main.BigIcon_SoundCannon'
	bWT_Hazardous=True
	bWT_Energy=True
	bWT_Super=True
	SpecialInfo(0)=(Info="360.0;40.0;1.0;90.0;0.0;0.5;1.0")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.LightningGun.LG-Pullout',Volume=0.750000)
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.LightningGun.LG-Putaway',Volume=0.600000)
	MagAmmo=200
	WeaponModes(0)=(ModeName="Full Auto",ModeID="WM_FullAuto")
	WeaponModes(1)=(bUnavailable=True,Value=4.000000)
	WeaponModes(2)=(bUnavailable=True)
	CurrentWeaponMode=0
	SightPivot=(Pitch=768)
	SightOffset=(X=-12.000000,Z=16.299999)
	SightDisplayFOV=40.000000
	FireModeClass(0)=Class'BWBP_SWC_Pro.SSCPrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.SSCSecondaryFire'
	PutDownTime=0.500000
	BringUpTime=1.000000
	AIRating=0.750000
	CurrentRating=0.600000
	bShowChargingBar=True
	Description="SSC Sound Blaster Mk1||Manufacturer: Nexron Defence|Primary: Disarming Shockwave|Secondary: Bowel Disruptor||With the increase in right-wing terrorist organizations seizing public land and government buildings, a small but wealthy city on Mars contracted Nexron Defence to create a non-lethal armament to prevent such uprisings, and once rumors of a Skrith super weapon began to surface, the weapon's development was co-funded by the UTC. Thanks to its light battery, the Sound Blaster may be manually charged, allowing for the extensive use of its two firing modes. Primary fire triggers a shockwave that knocks the target back, forcing them to drop their weapon. This does little damage, though when fired at a person's head, it can cause severe headaches, concussions, and cranial bleeding. The secondary fire produces a sound that causes the target to painfully evacuate their bowels, which, more often than not, is as dangerous as it is humiliating. Incidentally, the scientist who first discovered this feature has made a full recovery. "
	Priority=76
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=0
	GroupOffset=6
	PickupClass=Class'BWBP_SWC_Pro.SSCPickup'
	PlayerViewOffset=(X=-4.000000,Y=10.000000,Z=-10.000000)
	BobDamping=1.600000
	AttachmentClass=Class'BWBP_SWC_Pro.SSCAttachment'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.SmallIcon_SoundCannon'
	IconCoords=(X2=127,Y2=31)
	ItemName="SSC Sound Blaster Mk1"
	LightType=LT_Pulse
	LightEffect=LE_NonIncidence
	LightHue=180
	LightSaturation=100
	LightBrightness=192.000000
	LightRadius=12.000000
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.SoundCannon'
	DrawScale=0.250000
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	bFullVolume=True
	SoundVolume=64
	SoundRadius=128.000000
	ParamsClasses(0)=Class'SSCSoundBlasterWeaponParamsClassic'
	ParamsClasses(1)=Class'SSCSoundBlasterWeaponParamsClassic'
	ParamsClasses(2)=Class'SSCSoundBlasterWeaponParamsClassic'
	ParamsClasses(3)=Class'SSCSoundBlasterWeaponParamsClassic'
}
