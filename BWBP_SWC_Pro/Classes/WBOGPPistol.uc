// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=ea63d07194c0
//=============================================================================
// BOGPPistol.
//
// Semi Automatic pistol with decent damage, 12 round clip, good accracy when
// used carefully, but mainly, its the default weapon.
// Secondary fixes to unpredictable aiming by providing a laser sight so that
// the user knows where to expect the bullets.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class WBOGPPistol extends BallisticHandgun;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var() name	GrenadeBone;
var() name	ChangeAmmoAnim;
var bool	bHideHead, bCockOtherGun;
var float	LastFlareTime, FlareSwitchTime;


// Scope up anim has ended. Now view through the scope or sights
// Changed to prevent bot errors
//Stop viewing through the scope or sights and play scope down anim
//Changed to prevent bot errors
simulated function bool SlaveCanUseMode(int Mode) {return Mode == 0;}
simulated function bool MasterCanSendMode(int Mode) {return Mode == 0;}

// Notifies for grenade loading sounds
simulated function Notify_BOGPOpen()
{
	PlaySound(ClipOutSound.Sound, SLOT_Misc, 0.5, ,64);

	if(bHideHead)
	{
		SetBoneScale(0,0.0,GrenadeBone);
		bHideHead=false;
	}
}
simulated function Notify_BOGPIn()		
{	
	local int AmmoNeeded;

	PlaySound(ClipInSound.Sound, SLOT_Misc, 0.5, ,64);		
	ReloadState = RS_PostClipIn;
	if (level.NetMode != NM_Client)
	{
		AmmoNeeded = default.MagAmmo-MagAmmo;
		if (AmmoNeeded > Ammo[0].AmmoAmount)
			MagAmmo+=Ammo[0].AmmoAmount;
		else
			MagAmmo = default.MagAmmo;
		Ammo[0].UseAmmo (AmmoNeeded, True);
	}
}
simulated function Notify_BOGPClose()	{	PlaySound(ClipHitSound.Sound, SLOT_Misc, 0.5, ,64);		}
simulated function Notify_BOGPUnhide()	{	SetBoneScale(0,1.0,GrenadeBone);		}


simulated function CommonCockGun(optional byte Type)
{
	Super.CommonCockGun(Type);//was uncommented
	//bNeedReload = false;
	//if (Role == ROLE_Authority)
	//	bServerReloading=false;
	//ReloadState = RS_None;

	if (bNeedCock)
		SafePlayAnim('Cock', 1.0, 0.2);
	bNeedCock=false;
}

simulated state PendingCocking //extends PendingDualAction
{
	simulated function HandgunLowered (BallisticHandgun Other)	{ /*global.HandgunLowered(Other);*/ if (Other == Othergun) super(BallisticWeapon).CommonCockGun();	}
	function ServerStartReload (optional byte i){}
}


// Can we do alternating style Semi-Auto firing?
simulated function bool CanAlternate(int Mode)
{
	if (Mode != 0)
		return false;

	return super.CanAlternate(Mode);
}

simulated event PostNetReceive()
{
	if (level.NetMode != NM_Client)
		return;

	Super.PostNetReceive();
}

/*simulated function bool CanReload ()
{
	if (bPreventReload || ReloadState != RS_None || IsInState('DualAction') || (OtherGun!=None && OtherGun.ReloadState != RS_None) || MagAmmo >= default.MagAmmo || Ammo[0].AmmoAmount < 1)
		return false;
	return true;
}*/

// Implement restrictions on when we can fire the weapon depending on when our partner fired.
/*simulated function Notify_CockAfterFire()
{
	bPreventReload=false;
	bNeedReload = true;
	if((OtherGun != None && BOGPPistol(OtherGun) == None) || (BOGPPistol(OtherGun) != None && (IsSlave() || !BOGPPistol(OtherGun).bNeedCock)))
		return;

	if(bNeedReload)
		ServerStartReload();
}*/

simulated function Notify_CockAfterFire()
{
	/*bPreventReload=false;*/
	//bNeedReload = true;//was uncommented
	//if((OtherGun != None && WBOGPPistol(OtherGun) == None) || (WBOGPPistol(OtherGun) != None && (IsSlave() || !WBOGPPistol(OtherGun).bNeedCock)))
	//	return;

	//if(bNeedCock)
	//	CommonCockGun(1);
}

/*simulated event WeaponTick(float DT)
{
	super.WeaponTick(DT);

	// Ensure the other weapon gets cocked when its duel pulled out along with another weapon. Because the BORT doesn't cock on pullout, it jams both the slave and master.
	if(bCockOtherGun && IsMaster() && (OtherGun.ClientState == WS_ReadyToFire || OtherGun.ClientState == WS_None) && OtherGun.bNeedCock)
	{
		OtherGun.GotoState('');
		
		OtherGun.CommonCockGun();
		if(OtherGun.ClientState == WS_ReadyToFire)
			OtherGun.PlayIdle();
		bCockOtherGun=false;
	}
//	if(IsSlave())
	else if(bCockOtherGun && IsSlave() && (OtherGun.ClientState == WS_ReadyToFire || OtherGun.ClientState == WS_None) && OtherGun.bNeedCock)
	{
		OtherGun.GotoState('Raising'); //was uncommented
/*		OtherGun.HandgunRaised(OtherGun); //was uncommented
		if (OtherGun.ClientState == WS_ReadyToFire)
			OtherGun.PlayIdle();
		OtherGun.GotoState('');

        	OtherGun.PlayIdle();
       		OtherGun.ClientState = WS_ReadyToFire;
		OtherGun.CommonCockGun();*/
		bCockOtherGun=false;//was uncommented
		//bCockOtherGun=true;
	}
}*/

simulated function HandgunRaised (BallisticHandgun Other)
{
	if(Other == self && IsMaster())
	{
		if (bNeedCock)
			CommonCockGun();
	}
	else if(OtherGun != None && Other != self && IsSlave())
	{
		if (!OtherGun.bNeedReload && OtherGun.bNeedCock)
			OtherGun.CommonCockGun();
	}
}

simulated function BringUp(optional Weapon PrevWeapon)
{
	super.BringUp(PrevWeapon);

	if(OtherGun != None && OtherGun.ClientState == WS_BringUp && OtherGun.bNeedCock)
		bCockOtherGun=true;
}

simulated function bool PutDown()
{
	local bool bSuccess;

	bSuccess = Super.PutDown();

	if(bSuccess)
		FlareSwitchTime=Level.TimeSeconds+2.0;
	return bSuccess;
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

/*simulated function SetScopeBehavior()
{
	super.SetScopeBehavior();
	log("bUseNetAim is: "$bUseNetAim);
	if (bScopeView)
	{
		ViewRecoilFactor = 0.3;
		ViewAimFactor = 1.0;
	}
	else
	{
		ViewRecoilFactor = default.ViewRecoilFactor;
		ViewAimFactor = default.ViewAimFactor;
	}
}*/

simulated function OnScopeViewChanged()
{
	super.OnScopeViewChanged();

	if (Level.NetMode == NM_Client)
	{
	}
}

// AI Interface =====
// choose between regular or alt-fire
function byte BestMode()
{
	return 0;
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
defaultproperties
{
	GrenadeBone="GrenadePistolGrenade"
	ChangeAmmoAnim="Reload"
	PlayerSpeedFactor=1.100000
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny',SkinNum=1)
	AIReloadTime=1.500000
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.WBOGP.BigIcon_WhiteBOGP'
	bWT_Splash=True
	bWT_Projectile=True
	SpecialInfo(0)=(Info="120.0;20.0;0.8;40.0;0.0;0.0;0.6")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.M806.M806Pullout')
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.M806.M806Putaway')
	MagAmmo=1
	CockSound=(Sound=Sound'BW_Core_WeaponSound.M806.M806-Cock')
	ClipHitSound=(Sound=Sound'BW_Core_WeaponSound.BOGP.BOGP_Close',Volume=1.000000)
	ClipOutSound=(Sound=Sound'BW_Core_WeaponSound.BOGP.BOGP_Open',Volume=1.000000)
	ClipInSound=(Sound=Sound'BW_Core_WeaponSound.BOGP.BOGP_GrenLoad',Volume=1.000000)
	ClipInFrame=0.650000
	bCockAfterReload=True
	WeaponModes(0)=(ModeName="Neo-Rubber Slug")
	WeaponModes(1)=(ModeName="Flare",bUnavailable=True,ModeID="WM_SemiAuto",Value=1.000000)
	WeaponModes(2)=(bUnavailable=True)
	CurrentWeaponMode=0
	ScopeViewTex=Texture'BW_Core_WeaponTex.SRS900.SRS900ScopeView'
	ZoomInSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78ZoomIn',Volume=0.500000,Pitch=1.000000)
	ZoomOutSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78ZoomOut',Volume=0.500000,Pitch=1.000000)
	FullZoomFOV=55.000000
	SightPivot=(Pitch=1024,Roll=-1024)
	SightOffset=(X=-8.000000,Y=-0.650000,Z=10.500000)
	SightDisplayFOV=40.000000
	FireModeClass(0)=Class'BWBP_SWC_Pro.WBOGPPrimaryFire'
	FireModeClass(1)=Class'BCoreProV55.BallisticScopeFire'
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.400000
	CurrentRating=0.400000
	Description="WBORT-99 Break Open Slug Launcher||Manufacturer: NDTR Industries|Primary: Launch Slug|Secondary: Scope||Skrith prisoners make for poor target practice when they are still capable of killing the average human with their bare hands. To remedy this, scientists at NDTR Industries took their existing BORT design, attached a scope, and made it capable of launching neo-rubber slugs. Though they are generally non-lethal, the WBORT's projectiles stick to biological targets and then grow, slowing and injuring their victims with their weight. UTC Defense Tech is currently considering legal action against NDTR Industries for the alleged theft of the neo-rubber bullet technology employed by the B14R7 pistol. NDTR has declined to comment."
	Priority=17
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=2
	GroupOffset=2
	PickupClass=Class'BWBP_SWC_Pro.WBOGPPickup'
	PlayerViewOffset=(X=5.000000,Y=6.000000,Z=-7.000000)
	BobDamping=1.200000
	AttachmentClass=Class'BWBP_SWC_Pro.WBOGPAttachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.WBOGP.SmallIcon_WhiteBOGP'
	IconCoords=(X2=127,Y2=31)
	ItemName="WBORT-99 Pistol"
	LightType=LT_Pulse
	LightEffect=LE_NonIncidence
	LightHue=30
	LightSaturation=150
	LightBrightness=150.000000
	LightRadius=4.000000
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.WBOGP'
	DrawScale=0.300000
	Skins(0)=Texture'BWBP_SkrithInv_Tex.WBOGP.whiteBOGP_Main'
	Skins(1)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(2)=Texture'BWBP_SkrithInv_Tex.WBOGP.whiteBOGP_Scope'
	ParamsClasses(0)=Class'WBOGPPistolWeaponParamsClassic'
	ParamsClasses(1)=Class'WBOGPPistolWeaponParamsClassic'
	ParamsClasses(2)=Class'WBOGPPistolWeaponParamsClassic'
	ParamsClasses(3)=Class'WBOGPPistolWeaponParamsClassic'
}
