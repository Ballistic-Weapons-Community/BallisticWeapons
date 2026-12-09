// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=2f288cbe345f
//=============================================================================
// A52EGrenade.
//
// Skrith gas grenade
//=============================================================================
class A52EGrenade extends BallisticHandGrenade;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=2K4MenuSounds.uax
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
simulated function DoExplosionEffects()
{
//	HandExplodeTime = Level.TimeSeconds;
//	ClipReleaseTime = level.TimeSeconds - 3;
	if (FireMode[1].bIsFiring)
	{
//		FireMode[1].HoldTime = 0;
//		FireMode[1].ModeDoFire();
//		FireMode[1].bIsFiring = false;
	}
	else
	{
//		FireMode[0].HoldTime = 0;
//		FireMode[0].ModeDoFire();
//		FireMode[0].bIsFiring = false;
	}
//	ClipReleaseTime = 666;
}

simulated function DoExplosion()
{
	if (Role == ROLE_Authority)
	{
		CheckNoGrenades();
	}
}

simulated function ExplodeInHand()
{
	ClipReleaseTime=666;
	KillSmoke();
	SetBoneScale (2, 1.0, ClipBone);
//	HandExplodeTime = Level.TimeSeconds + 1.0;

	HandExplodeTime = Level.TimeSeconds;
//	ClipReleaseTime = level.TimeSeconds - 3;
	if (IsFiring())
	{
		FireMode[0].HoldTime = 0;
		FireMode[0].bIsFiring=false;
		FireMode[1].HoldTime = 0;
		FireMode[1].bIsFiring=false;
	}
	else
	{
		FireMode[0].HoldTime = 0;
		FireMode[0].ModeDoFire();
		FireMode[0].bIsFiring = false;
	}
	if (Role == Role_Authority)
	{
		DoExplosionEffects();
		MakeNoise(1.0);
//		ConsumeAmmo(0, 1);
	}
	SetTimer(0.1, false);

//	ClipReleaseTime = 0.0;
}

simulated function ClientStartReload(optional byte i)
{
	ClipReleaseTime = Level.TimeSeconds+0.2;
	SetTimer(FuseDelay + 0.2, false);

	SpawnSmoke();
	BFireMode[0].EjectBrass();
	class'BUtil'.static.PlayFullSound(self, ClipReleaseSound);

	if(!IsFiring())
		PlayAnim(ClipReleaseAnim, 1.0, 0.1);
}
defaultproperties
{
	FuseDelay=3.000000
	ClipReleaseSound=(Sound=Sound'BW_Core_WeaponSound.M806.M806LSight',Volume=1.500000,Radius=48.000000,Pitch=1.000000,bAtten=True)
	PinPullSound=(Sound=Sound'2K4MenuSounds.Generic.msfxDrag',Volume=5.000000)
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny')
	BigIconMaterial=Texture'BWBP_SkrithWar_Tex.Main.BigIcon_SkrithGasGrenade'
	bWT_Hazardous=True
	bWT_Splash=True
	bWT_Grenade=True
	SpecialInfo(0)=(Info="0.0;0.0;0.0;-1.0;0.0;0.0;0.0")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.NRP57.NRP57-Pullout')
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.NRP57.NRP57-Putaway')
	FireModeClass(0)=Class'BWBP_SWC_Pro.A52EPrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.A52ESecondaryFire'
	SelectAnimRate=1.000000
	BringUpTime=2.500000
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.400000
	CurrentRating=0.400000
	Description="A52E Skrith Toxic Grenade||Manuacturer: Unknown Skrith Engineers|Primary: Throw Grenade|Secondary: Roll Grenade|Special: Timed Detonation||The A52E, like its cousin (the A51 acid grenade), is based on the same technology that fuels a gun. While the A51 is based off of the A500 'Reptile', the A52E is based off of the A500E 'Dragon'. The same chemicals the Dragon uses to practically burn anything in its user's path are also extremely deadly when inhaled, making the A52E the bane of many unsuspecting terrans."
	Priority=213
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=0
	GroupOffset=6
	PickupClass=Class'BWBP_SWC_Pro.A52EPickup'
	PlayerViewOffset=(X=8.000000,Y=10.000000,Z=-12.000000)
	PlayerViewPivot=(Pitch=1024,Yaw=-1024)
	BobDamping=1.000000
	AttachmentClass=Class'BWBP_SWC_Pro.A52EAttachment'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.SmallIcon_SkrithGasGrenade'
	IconCoords=(X2=127,Y2=31)
	ItemName="A52E Toxic Grenade"
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.SkrithGrenade'
	DrawScale=0.400000
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(1)=Texture'BWBP_SkrithWar_Tex.Main.Dragon_Main'
	ParamsClasses(0)=Class'A52EGrenadeWeaponParamsClassic'
	ParamsClasses(1)=Class'A52EGrenadeWeaponParamsClassic'
	ParamsClasses(2)=Class'A52EGrenadeWeaponParamsClassic'
	ParamsClasses(3)=Class'A52EGrenadeWeaponParamsClassic'
}
