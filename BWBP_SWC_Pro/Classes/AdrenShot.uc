// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=d8bf1fdc6de2
//=============================================================================
// A51Grenade
// Skrith Acid Grenade
//=============================================================================
class AdrenShot extends BallisticMeleeWeapon;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=PickupSounds.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
//BallisticWeapon;


var() float AdrenalineAmount;
var() Sound HealSound;
var int ComboNum;
var() globalconfig bool bAllowPintSizedCombo;
var() globalconfig bool bAllowCamoCombo;


replication
{
	reliable if (Role == ROLE_Authority)
		ComboNum, ClientAdjustComboProperties, bAllowPintSizedCombo, bAllowCamoCombo;

	reliable if (Role < ROLE_Authority)
		AdjustComboProperties;
}

//simulated function bool HasAmmo()	{	return true;	}

// Animation notify for when the clip is stuck in
simulated function Notify_ClipIn()
{
	Super.Notify_ClipIn();
	IdleAnim = 'Idle';
}

/*simulated */function AdjustComboProperties(bool bPint, bool bCamo)
{
	if (bPint)
		WeaponModes[4].bUnavailable = false;
	if (bCamo)
		WeaponModes[5].bUnavailable = false;
}

simulated function ClientAdjustComboProperties(bool bPint, bool bCamo)
{
 	if (Level.NetMode == NM_Client)
		AdjustComboProperties(bPint, bCamo);
}


simulated function Notify_StabSelf()
{
	PlaySound(HealSound, SLOT_Interact );
	//Instigator.Controller.AwardAdrenaline(AdrenalineAmount);
		
	if (ComboNum == 0 && xPawn(Owner).Controller.Adrenaline > 0 && xPawn(Owner).CurrentCombo == None)
		xPawn(Owner).DoCombo(class'BWComboSpeed');
	else if (ComboNum == 1 && xPawn(Owner).Controller.Adrenaline > 0 && xPawn(Owner).CurrentCombo == None)
		xPawn(Owner).DoCombo(class'ComboDefensive' );
	else if (ComboNum == 2 && xPawn(Owner).Controller.Adrenaline > 0 && xPawn(Owner).CurrentCombo == None)
		xPawn(Owner).DoCombo(class'ComboInvis' );
	else if (ComboNum == 3 && xPawn(Owner).Controller.Adrenaline > 0 && xPawn(Owner).CurrentCombo == None)
		xPawn(Owner).DoCombo(class'ComboBerserk' );//Controller.AwardAdrenaline(AdrenalineAmount);
	else if (ComboNum == 4 && xPawn(Owner).Controller.Adrenaline > 0 && xPawn(Owner).CurrentCombo == None)
		xPawn(Owner).DoCombo(class'BonusPack.ComboMiniMe' );//Controller.AwardAdrenaline(AdrenalineAmount);
	else if (ComboNum == 5 && xPawn(Owner).Controller.Adrenaline > 0 && xPawn(Owner).CurrentCombo == None)
		xPawn(Owner).DoCombo(class'BonusPack.ComboCrate' );//Controller.AwardAdrenaline(AdrenalineAmount);
	//Ammo[0].UseAmmo (1, True); //before 8/26/16
	//ConsumeAmmo(0,1);
	if (MagAmmo >= 1)
		ConsumeMagAmmo(1,1);
}

simulated function Notify_StabOther()
{
	//log("In AdrenOther");
	//PlaySound(HealSound, SLOT_Interact );
	if (Role == ROLE_Authority)
	{
		AdrenShotPrimaryFire(BFireMode[0]).NotifiedDoFireEffect();
		//log("Notify_StabOther - shouldn't see twice");
	}
	//Ammo[0].UseAmmo (1, True);//orig
}

// Weapon special releases clip
//simulated function DoWeaponSpecial(optional byte i)
exec simulated function WeaponSpecial(optional byte i)
{
}
//simulated function DoWeaponSpecialRelease(optional byte i)
exec simulated function WeaponSpecialRelease(optional byte i)
{
}

simulated event AnimEnd (int Channel)
{
    local name Anim;
    local float Frame, Rate;

    GetAnimParams(0, Anim, Frame, Rate);

    AnimEnded(Channel, anim, frame, rate);

	if (Anim == FireMode[0].FireAnim || Anim == FireMode[1].FireAnim)
	{
		//CheckNoGrenades();
		if (MagAmmo >= 1) //Ammo[0]!= None && Ammo[0].AmmoAmount >= 1)
		{
			//log("tween idle");
			TweenAnim('Idle',0.5);
			//if (IdleAnim != Default.IdleAnim)
			//	IdleAnim = 'Idle';
		}
		else if (MagAmmo <= 0) //Ammo[0]!= None && Ammo[0].AmmoAmount == 0)
		{
			//log("tween idle empty");
			TweenAnim('IdleEmpty',0.5);
			//if (IdleAnim != 'IdleEmpty')
			//	IdleAnim = 'IdleEmpty';
		}
	}
	else if (Anim == SelectAnim )
	{
		//log("animend - playidle");
		if (MagAmmo >= 1) //Ammo[0]!= None && Ammo[0].AmmoAmount >= 1)
		{
			//log("tween idle");
			TweenAnim('Idle',0.5);
			//if (IdleAnim != Default.IdleAnim)
			//	IdleAnim = 'Idle';
		}
		else if (MagAmmo <= 0) //Ammo[0]!= None && Ammo[0].AmmoAmount == 0)
		{
			//log("tween idle empty");
			TweenAnim('IdleEmpty',0.5);
			//if (IdleAnim != 'IdleEmpty')
			//	IdleAnim = 'IdleEmpty';
		}
		PlayIdle();
	}
	else
		Super.AnimEnd(Channel);
}



simulated function PlayIdle()
{
	if (IsFiring())
		return;
	if (bPendingSightUp)
		ScopeBackUp();
	else if (SightingState != SS_None)
	{
		if (SafePlayAnim(IdleAnim, 1.0))
			FreezeAnimAt(0.0);
	}
	else if (bScopeView)
	{
		if(SafePlayAnim(ZoomOutAnim, 1.0))
			FreezeAnimAt(0.0);
	}
	else if (MagAmmo >= 1)
	    SafeLoopAnim(IdleAnim, IdleAnimRate, IdleTweenTime, ,"IDLE");
	else if (MagAmmo <= 0)
	    SafeLoopAnim('IdleEmpty', IdleAnimRate, IdleTweenTime, ,"IDLE");
}


function GiveTo(Pawn Other, optional Pickup Pickup)
{
	AdjustComboProperties(bAllowPintSizedCombo, bAllowCamoCombo);
	ClientAdjustComboProperties(bAllowPintSizedCombo, bAllowCamoCombo);
	Super.GiveTo(Other,Pickup);//was above adjustcombo/clientadjustcombo
}
defaultproperties
{
	AdrenalineAmount=25.000000
	HealSound=Sound'BW_Core_WeaponSound.Health.AdrenalinPickup'
	bAllowPintSizedCombo=True
	bAllowCamoCombo=True
	PlayerSpeedFactor=1.100000
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny')
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.AdrenShot.BigIcon_AdrenShot'
	SpecialInfo(0)=(Info="0.0;5.0;-999.0;25.0;-999.0;0.0;0.5")
	MagAmmo=1
	ClipInSound=(Sound=Sound'PickupSounds.AdrenelinPickup')
	WeaponModes(0)=(ModeName="Speed Combo",bUnavailable=False)
	WeaponModes(1)=(ModeName="Booster Combo",bUnavailable=False)
	WeaponModes(2)=(ModeName="Invisible Combo",bUnavailable=False)
	WeaponModes(3)=(ModeName="Berserk Combo",ModeID="WM_FullAuto")
	WeaponModes(4)=(ModeName="Pint-sized Combo",bUnavailable=True,ModeID="WM_FullAuto")
	WeaponModes(5)=(ModeName="Camouflage Combo",bUnavailable=True,ModeID="WM_FullAuto")
	GunLength=0.000000
	bAimDisabled=True
	FireModeClass(0)=Class'BWBP_SWC_Pro.AdrenShotPrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.AdrenShotSecondaryFire'
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.400000
	CurrentRating=0.400000
	bMeleeWeapon=True
	Description="AD-420 Combat Enhancing Stimulation Delivery Package||Manufacturer: UTC Defense Tech|Primary: Stab Other|Secondary: Stab Self||While developing a more efficient adrenaline delivery system, UTC scientists discovered a concoction that allows the user to make use of stored adrenaline and perform an adrenaline combo regardless of how much adrenaline they have. The user can stab the syringe into someone else in order to give an ally a combo that they couldn't use otherwise or force an enemy to waste adrenaline on a combo that they didn't want. The user may also self-medicate in order to reap the benefits. Though the UTC has yet to find any side effects of regular use, they have have discovered that an injection to the cranium causes severe seizures and temporary blindness."
	Priority=124
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=0
	GroupOffset=2
	PickupClass=Class'BWBP_SWC_Pro.AdrenShotPickup'
	PlayerViewOffset=(X=25.500000,Y=6.000000,Z=-10.500000)
	BobDamping=1.000000
	AttachmentClass=Class'BWBP_SWC_Pro.AdrenShotAttachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.AdrenShot.SmallIcon_AdrenShot'
	IconCoords=(X2=127,Y2=31)
	ItemName="AD420 Stimpack"
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.AdrenShot'
	DrawScale=0.400000
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(1)=Shader'BWBP_SkrithInv_Tex.AdrenShot.AdrenShotShader'
	ParamsClasses(0)=Class'AdrenShotWeaponParamsClassic'
	ParamsClasses(1)=Class'AdrenShotWeaponParamsClassic'
	ParamsClasses(2)=Class'AdrenShotWeaponParamsClassic'
	ParamsClasses(3)=Class'AdrenShotWeaponParamsClassic'
}
