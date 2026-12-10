// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=6df44095516d
//=============================================================================
// M290Shotgun.
//
// Big double barreled shotgun. Primary fires both barrels at once, secondary
// fires them seperately. Slower than M763 with less range and uses up ammo
// quicker, but has tons of damage at close range.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class MagniCannon extends BallisticWeapon;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var bool bLeftLoaded;
var bool bRightLoaded;

/*
simulated function PlayShovelEnd()
{
	PlayAnim(EndShovelAnim, EndShovelAnimRate, 0.0);
}
*/
simulated function Notify_CockAfterFire()
{
	bPreventReload=false;
	if ((!bRightLoaded || (bRightLoaded && bLeftLoaded)) && bNeedCock && MagAmmo > 0)
		CommonCockGun();
}

simulated function CommonCockGun(optional byte Type)
{
	super.CommonCockGun(Type);
	if (MagAmmo > 1)
		bLeftLoaded=true;
	bRightLoaded=true;
}


// Initialize and reset a lot of thing on bringup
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

	Dir = Instigator.Location - B.Enemy.Location;
	Dist = VSize(Dir);

	if (Dist > 700)
		return 1;
	else if (Dist < 300)
		return 0;
	return Rand(2);
}

function float GetAIRating()
{
	local Bot B;
	local float Result, Dist;
	local vector Dir;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return Super.GetAIRating();

	Dir = B.Enemy.Location - Instigator.Location;
	Dist = VSize(Dir);

	Result = Super.GetAIRating();
	// Enemy too far away
	if (Dist > 2000)
		Result = 0.1;
	else if (Dist < 500)
		Result += 0.06 * B.Skill;
	else if (Dist > 700)
		Result -= (Dist-700) / 1400;
	// If the enemy has a knife, this gun is handy
	if (B.Enemy.Weapon != None && B.Enemy.Weapon.bMeleeWeapon)
		Result += 0.1 * B.Skill;
	// Sniper bad, very bad
	else if (B.Enemy.Weapon != None && B.Enemy.Weapon.bSniping && Dist > 500)
		Result -= 0.4;

	return Result;
}

// tells bot whether to charge or back off while using this weapon
function float SuggestAttackStyle()
{
	if (AIController(Instigator.Controller) == None)
		return 0.5;
	return AIController(Instigator.Controller).Skill / 7;
}

// tells bot whether to charge or back off while defending against this weapon
function float SuggestDefenseStyle()
{
	local Bot B;
	local float Result, Dist;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return -0.5;

	Dist = VSize(B.Enemy.Location - Instigator.Location);

	Result = -1 * (B.Skill / 6);
	Result *= (1 - (Dist/4000));
    return FClamp(Result, -1.0, -0.3);
}
// End AI Stuff =====
defaultproperties
{
	PlayerSpeedFactor=0.750000
	PlayerJumpFactor=0.750000
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny',SkinNum=3)
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.MiniThor.BigIcon_MiniThor'
	bWT_Shotgun=True
	bWT_Hazardous=True
	bWT_Splash=True
	bWT_Projectile=True
	bWT_Super=True
	SpecialInfo(0)=(Info="240.0;20.0;0.5;80.0;0.0;1.0;0.0")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.M290.M290Pullout')
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.M290.M290Putaway')
	MagAmmo=8
	CockAnimPostReload="Cock"
	CockSound=(Sound=Sound'BW_Core_WeaponSound.M290.M290Cock')
	ClipInSound=(Sound=Sound'BW_Core_WeaponSound.M290.M290LoadShell')
	bCockOnEmpty=True
	bNeedCock=True
	bAltTriggerReload=True
	StartShovelAnim="PrepReload"
	EndShovelAnim="FinishReload"
	WeaponModes(0)=(ModeName="Single Fire")
	WeaponModes(1)=(bUnavailable=True)
	WeaponModes(2)=(bUnavailable=True)
	CurrentWeaponMode=0
	ScopeViewTex=Texture'BWBP_SkrithInv_Tex.MiniThor.MiniThorScopeView'
	ZoomInSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78ZoomIn',Volume=0.500000,Pitch=1.000000)
	ZoomOutSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78ZoomOut',Volume=0.500000,Pitch=1.000000)
	FullZoomFOV=10.000000
	bNoCrosshairInScope=True
	SightPivot=(Pitch=512)
	SightOffset=(X=-50.000000,Z=17.000000)
	FireModeClass(0)=Class'BWBP_SWC_Pro.MagniPrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.MagniSecondaryFire'
	AIRating=0.600000
	CurrentRating=0.600000
	bSniping=True
	Description="M590 Magni - Miniaturized Thor Cannon||Manufacturer: UTC Defense Tech in collaboration with Black & Wood and Enravion Combat Solutions|Primary: Dual Barrel Shot|Secondary: Single Barrel Shot||The creation of the Magni Cannon was a massive collaboration between various factions that sought to bring the firepower of the Thor tank to individual ground troops. With the base shotgun design by Black & Wood, the electromagnetic charging system used to power each shot by Enravion Combat Solutions, and funding and testing by UTC Defense Tech, the Magni truly is the son of Thor."
	DisplayFOV=55.000000
	Priority=39
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=7
	GroupOffset=3
	PickupClass=Class'BWBP_SWC_Pro.MagniPickup'
	PlayerViewOffset=(X=20.000000,Y=10.000000,Z=-13.000000)
	BobDamping=1.700000
	AttachmentClass=Class'BWBP_SWC_Pro.MagniAttachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.MiniThor.SmallIcon_MiniThor'
	IconCoords=(X2=127,Y2=31)
	ItemName="M590M Magni Cannon"
	LightType=LT_Pulse
	LightEffect=LE_NonIncidence
	LightHue=25
	LightSaturation=150
	LightBrightness=180.000000
	LightRadius=5.000000
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.MiniThor'
	DrawScale=0.280000
	Skins(0)=Texture'BWBP_SkrithInv_Tex.MiniThor.MiniThorSkin'
	Skins(1)=Texture'BWBP_SkrithInv_Tex.MiniThor.MiniThorScopeSkin'
	Skins(2)=Texture'BWBP_SkrithInv_Tex.MiniThor.MiniThorClipSkin'
	Skins(3)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	ParamsClasses(0)=Class'MagniCannonWeaponParamsClassic'
	ParamsClasses(1)=Class'MagniCannonWeaponParamsClassic'
	ParamsClasses(2)=Class'MagniCannonWeaponParamsClassic'
	ParamsClasses(3)=Class'MagniCannonWeaponParamsClassic'
}
