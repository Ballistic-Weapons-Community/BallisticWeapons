// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=3463006e9dce
//=============================================================================
// M50AssaultRifle.
//
// M50 Assault Rifle, aka the Reaper. High fire rate, good damage, good accuracy, good range, FullAuto, Burst, Semi-Auto
// Has grenade launcher secondary.
// Weapon special deploys a camera on the wall, then press to switch between play and cam view. Get camera back by
// moving near it, and pressing Use.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//
// Camo system by Azarael
//=============================================================================
class C41AssaultRifle extends BallisticWeapon;

#exec OBJ LOAD FILE=GameSounds.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var() name		GrenadeLoadAnim;	//Anim for grenade reload
var() ScriptedTexture AmmoTex;		//ScriptedTex to put on gun and generated from cam view
var() Material	StimUsedTex;		//

var() Sound		GrenOpenSound;		//Sounds for grenade reloading
var() Sound		GrenLoadSound;		//
var() Sound		GrenCloseSound;		//


var Font MyFont;
var Font MyFont2;
var Font SmallMyFont;
var Color MyFontColor;
var Color MyFontColor2;
var int OldValue;
var string MyMessage;
var FinalBlend TintBlend;		// Tints the white ammo number with MyFontColor

var() array<Material> CamoMaterials;
var(C41AssaultRifle)	int				C41CamoIndex;
var	int				PickupTextureIndex;
var() array<Material> BigIconMaterialsList;
var() array<Material> SmallIconMaterialsList;


var() globalconfig bool		bAllowCamo;		// Use the camo system
var() globalconfig bool		bAllowCamoEffects;	// Camo can change properties
var() config int		ForcedCamo;		// Force a camo

var float 	StimCharge;
var bool	bOnStim;

var   bool			bLaserOn;
var   LaserActor	Laser;
var() Sound			LaserOnSound;
var() Sound			LaserOffSound;
var   Emitter		LaserDot;

replication
{
	unreliable if (Role == Role_Authority)
		ClientGrenadePickedUp, ClientAdjustCamoProperties;
	unreliable if (Role == ROLE_Authority && bNetOwner && bNetDirty)
		StimCharge;
	reliable if (Role == ROLE_Authority)
		ClientSwitchPrimaryMode, ClientNotify_StimPack, bLaserOn;/*, EndStim, bOnStim;*/
	reliable if( Role<ROLE_Authority )
		ServerNotify_StimPack;
}


//Adjust camo props here
simulated function AdjustCamoProperties(int Index)
{
	local float f;

		f = FRand();
		if ((Index == -1 && f > 0.95) || Index == 4) // 2%
		{
			Skins[1]=CamoMaterials[4];
			BigIconMaterial=BigIconMaterialsList[4];
			IconMaterial=SmallIconMaterialsList[4];
			C41CamoIndex=4;
		}
		else if ((Index == -1 && f > 0.90) || Index == 3) // 5%
		{
			Skins[1]=CamoMaterials[3];
			BigIconMaterial=BigIconMaterialsList[3];
			IconMaterial=SmallIconMaterialsList[3];
			C41CamoIndex=3;
		}
		else if ((Index == -1 && f > 0.85) || Index == 2) //5%
		{	
			Skins[1]=CamoMaterials[2];
			BigIconMaterial=BigIconMaterialsList[2];
			IconMaterial=SmallIconMaterialsList[2];
			C41CamoIndex=2;
		}
		else if ((Index == -1 && f > 0.70) || Index == 1) //15%
		{	
			Skins[1]=CamoMaterials[1];
			BigIconMaterial=BigIconMaterialsList[1];
			IconMaterial=SmallIconMaterialsList[1];
			C41CamoIndex=1;
		}
		else
		{
			Skins[1]=CamoMaterials[0];
			BigIconMaterial=BigIconMaterialsList[0];
			IconMaterial=SmallIconMaterialsList[0];
			C41CamoIndex=0;
		}

}

simulated function ClientAdjustCamoProperties(int Index)
{
 	if (Level.NetMode == NM_Client)
		AdjustCamoProperties(Index);
}


function DropFrom(vector StartLocation)
{
	local int m;
		local Pickup Pickup;

	if (!bCanThrow)
        	return;

	if (AmbientSound != None)
		AmbientSound = None;

    	ClientWeaponThrown();

    	for (m = 0; m < NUM_FIRE_MODES; m++)
    	{
        	if (FireMode[m] != None && FireMode[m].bIsFiring)
           		StopFire(m);
    	}

	if ( Instigator != None )
		DetachFromPawn(Instigator);

	Pickup = Spawn(PickupClass,self,, StartLocation);
	if ( Pickup != None )
	{
        	if (Instigator.Health > 0)
        	    WeaponPickup(Pickup).bThrown = true;
    		Pickup.InitDroppedPickupFor(self);
		Pickup.Velocity = Velocity;
		C41Pickup(Pickup).C41CamoIndex = C41CamoIndex;
  		C41Pickup(Pickup).Skins[PickupTextureIndex] = CamoMaterials[C41CamoIndex];
    	}
    Destroy();
}

function GiveTo(Pawn Other, optional Pickup Pickup)
{
	Super.GiveTo(Other,Pickup);
	if (!bAllowCamo)
		C41CamoIndex = 0;
	else if (C41Pickup(Pickup) != None && C41Pickup(Pickup).C41CamoIndex != -1)
		C41CamoIndex = C41Pickup(Pickup).C41CamoIndex;
		

	AdjustCamoProperties(C41CamoIndex);
	ClientAdjustCamoProperties(C41CamoIndex);
}





// Notifys for greande loading sounds
simulated function Notify_M50GrenadeSlideUp()	{	PlaySound(GrenOpenSound, SLOT_Misc, 0.5, ,64);	}
simulated function Notify_M50GrenadeIn()		{	PlaySound(GrenLoadSound, SLOT_Misc, 0.5, ,64);	C41SecondaryFire(FireMode[1]).bLoaded = true;	}
simulated function Notify_M50GrenadeSlideDown()	{	PlaySound(GrenCloseSound, SLOT_Misc, 0.5, ,64);	}

// A grenade has just been picked up. Loads one in if we're empty
function GrenadePickedUp ()
{
	if (Ammo[1].AmmoAmount < Ammo[1].MaxAmmo)
	{
		if (Instigator.Weapon == self)
			LoadGrenade();
		else
			C41SecondaryFire(FireMode[1]).bLoaded=true;
	}
	if (!Instigator.IsLocallyControlled())
		ClientGrenadePickedUp();
}

simulated function ClientGrenadePickedUp()
{
	if (Ammo[1].AmmoAmount < Ammo[1].MaxAmmo)
	{
		if (ClientState == WS_ReadyToFire)
			LoadGrenade();
		else
			C41SecondaryFire(FireMode[1]).bLoaded=true;
	}
}
simulated function bool IsGrenadeLoaded()
{
	return C41SecondaryFire(FireMode[1]).bLoaded;
}

// Tell our ammo that this is the M50 it must notify about grenade pickups
function GiveAmmo(int m, WeaponPickup WP, bool bJustSpawned)
{
	Super.GiveAmmo(m, WP, bJustSpawned);
	if (Ammo[1] != None && Ammo_M900Grenades(Ammo[1]) != None)
		Ammo_M920Grenades(Ammo[1]).DaC41 = self;
}

simulated event AnimEnd (int Channel)
{
    local name anim;
    local float frame, rate;

    GetAnimParams(0, anim, frame, rate);
	if (anim == GrenadeLoadAnim)
	{
		IdleTweenTime=0.0;
		PlayIdle();
	}
	else
		IdleTweenTime=default.IdleTweenTime;

	if (Anim == FireMode[1].FireAnim && !C41SecondaryFire(FireMode[1]).bLoaded)
		LoadGrenade();
	else
		Super.AnimEnd(Channel);
}

simulated function PlayIdle()
{

	super.PlayIdle();
	
	if (!bLaserOn || bPendingSightUp || SightingState != SS_None || bScopeView || !CanPlayAnim(IdleAnim, ,"IDLE"))
		return;
	FreezeAnimAt(0.0);
}

// Load in a grenade
simulated function LoadGrenade()
{
	if (Ammo[1].AmmoAmount < 1 || C41SecondaryFire(FireMode[1]).bLoaded)
		return;
//	C41SecondaryFire(FireMode[1]).bLoaded = true;
	if (ReloadState == RS_None)
		PlayAnim(GrenadeLoadAnim, 1.1, , 0);
}

function ServerStartReload (optional byte i)
{
	local int channel;
	local name seq;
	local float frame, rate;

	if (bPreventReload)
		return;
	if (ReloadState != RS_None)
		return;

	GetAnimParams(channel, seq, frame, rate);
	if (seq == GrenadeLoadAnim)
		return;

	if (MagAmmo >= default.MagAmmo || Ammo[0].AmmoAmount < 1)
	{
		if (AmmoAmount(1) > 0 && !IsReloadingGrenade())
		{
			LoadGrenade();
			ClientStartReload(1);
		}
		return;
	}
	super.ServerStartReload();
}

simulated function ClientStartReload(optional byte i)
{
	if (Level.NetMode == NM_Client)
	{
		if (i == 1/*MagAmmo >= default.MagAmmo || Ammo[0].AmmoAmount < 1*/)
		{
			if (AmmoAmount(1) > 0 && !IsReloadingGrenade())
				LoadGrenade();
		}
		else
			CommonStartReload(i);
	}
}

simulated function bool CheckWeaponMode (int Mode)
{
	if (Mode == 1)
		return FireCount < 1;
	return super.CheckWeaponMode(Mode);
}


exec simulated function WeaponSpecial(optional byte i)
{	

	if (i == 2)
		Super.WeaponSpecial(i);
	else
	{
		if (StimCharge >= 20)
			PlayAnim('StimPack');
		//Super.WeaponSpecial(i);
	}
}
// Weapon special is pressed. Try grabbing the camera, viewing from it or placing a new one...
function ServerWeaponSpecial(optional byte i)
{
	//if (StimCharge >= 20)
	//	PlayAnim('StimPack'); 

	if (i == 2)
	{
		ServerSwitchlaser(!bLaserOn);	
	}
	else
	{
		if (bOnStim)
			return;
		bOnStim= true;

		WeaponModes[2].ModeName="Full Auto";
		WeaponModes[1].bUnavailable = true;
		WeaponModes[2].bUnavailable = false;
		CurrentWeaponMode = 2;
		C41PrimaryFire(FireMode[0]).SwitchFireMode(CurrentWeaponMode);
		Instigator.GroundSpeed *= 1.5;
	}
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


function ServerSwitchLaser(bool bNewLaserOn)
{
	bLaserOn = bNewLaserOn;
	if (ThirdPersonActor!=None)
		C41Attachment(ThirdPersonActor).bLaserOn = bLaserOn;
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
// Server has decided that the play must view form the camera...
simulated function ClientWeaponSpecial(optional byte i)	
{	
	/*if (i > 0)
		Notify_StimPack();
	else
		EndStim();*/
	//if (i <= 0)
	//	EndStim();
	Super.ClientWeaponSpecial(i);
}

function ServerNotify_StimPack()
{
	if (bOnStim)
		return;
	bOnStim= true;

	//log("In ServerNotify_StimPack");

	CommonNotify_StimPack();
	ClientNotify_StimPack();

	WeaponModes[1].bUnavailable = true;
	WeaponModes[2].bUnavailable = false;
	CurrentWeaponMode = 2;


	PlaySound(Sound'GameSounds.Combo.ComboActivated', SLOT_Interact );
	C41PrimaryFire(FireMode[0]).SwitchFireMode(CurrentWeaponMode);
	Instigator.GroundSpeed *= 1.5;
}

simulated function ClientNotify_StimPack()
{
	//log("In ClientNotify_StimPack");
	PlaySound(Sound'GameSounds.Combo.ComboActivated', SLOT_Interact );


	CommonNotify_StimPack();
}

simulated function CommonNotify_StimPack()
{
	log("In CommonNotify_StimPack");
	/*if (bOnStim)
		return;
	bOnStim= true;

	WeaponModes[1].bUnavailable = true;
	WeaponModes[2].bUnavailable = false;
	CurrentWeaponMode = 2;*/

	
	PlaySound(Sound'GameSounds.Combo.ComboActivated', SLOT_Interact );
	/*C41PrimaryFire(FireMode[0]).SwitchFireMode(CurrentWeaponMode);
	Instigator.GroundSpeed *= 1.5;*/
}

simulated function EndStim()
{
	if (!bOnStim)
		return;
	bOnStim = false;

	//if (Instigator!=None && Role==Role_Authority)
	//	PlayerController(Instigator.Controller).Restart(); //what was this stuff doing here?

	WeaponModes[1].bUnavailable = false;
	WeaponModes[2].bUnavailable = true;
	CurrentWeaponMode = 1;

	Instigator.GroundSpeed /= 1.5;


//	if (!Instigator.IsLocallyControlled())
		C41PrimaryFire(FireMode[0]).SwitchFireMode(CurrentWeaponMode);
}

simulated function ClientSwitchPrimaryMode (byte newMode)
{
	C41PrimaryFire(FireMode[0]).SwitchFireMode(newMode);
}


simulated event Timer()
{
	/*if (bOnStim)
	{
		StimCharge -= 1.0;
	}
	else
	{
		StimCharge += 0.5;
	}*/
	//if (!bOnStim)
	//	StimCharge += 0.5;

	if (ClientState != WS_ReadyToFire)
	{
		super.Timer();
		return;
	}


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
	Loc = GetBoneCoords('Laser').Origin;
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
	// original //HitLocation = ConvertFOVs(End, Instigator.Controller.FovAngle, DisplayFOV, 400);
	
	HitLocation = class'BUtil'.static.ConvertFOVs(Instigator.Location + Instigator.EyePosition(), Instigator.GetViewRotation(), End, Instigator.Controller.FovAngle, DisplayFOV, 400);
	if (ReloadState == RS_None && ClientState == WS_ReadyToFire && Level.TimeSeconds - FireMode[0].NextFireTime > -0.05)
		Laser.SetRotation(Rotator(HitLocation - Loc));
	else
	{
		AimDir = GetBoneRotation('Laser');
		Laser.SetRotation(AimDir);
	}
	Scale3D.X = VSize(HitLocation-Loc)/128;
	Scale3D.Y = 0.5;
	Scale3D.Z = 0.5;
	Laser.SetDrawScale3D(Scale3D);
	Canvas.DrawActor(Laser, false, false, DisplayFOV);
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

//draw ammo
simulated event RenderOverlays( Canvas C )
{
  	local float fHeight;
  	local float fWidth;
  	local float fwidth2;
  	local float fheight2;
  	local float fx;
  	local float fY;
  	local float fy2;
  	local float fx2;

	//if (!IsInState('Lowered'))
		DrawLaserSight(C);

	if (Instigator.IsLocallyControlled())
	{
		AmmoTex.Revision++;
	}

	fx = C.ClipX * 0.7252;
	fY = C.ClipY * 0.94;
	fx2 = C.ClipX * 0.7252;
	fy2 = C.ClipY * 0.935;
	fWidth = C.ClipX * 0.05;
	fHeight = C.ClipY * 0.035;
	fwidth2 = C.ClipX * 0.05;
	fheight2 = C.ClipY * 0.0475;
	C.SetPos(fx2,fy2);

	MyMessage = string(MagAmmo);
	//log(MyMessage);
	//log(Ammo[0].AmmoAmount);
	//log(MagAmmo);
	AmmoTex.Client = self;
	Super.RenderOverlays(C);
	AmmoTex.Client = None;
	return;
	
	Super.RenderOverlays(C);
}

// OpenGL renderers swap red and blue in text drawn on a texture. Tiles come out right on every renderer.
// The number is drawn white and a tile in MyFontColor tints it.
simulated function RenderTexture (ScriptedTexture Tex)
{
  local int W;
  local int H;
  local Color White;

  if (TintBlend == None)
  {
    TintBlend = FinalBlend(Level.ObjectPool.AllocateObject(class'FinalBlend'));
    TintBlend.Material = Texture'Engine.WhiteSquareTexture';
    TintBlend.FrameBufferBlending = FB_Modulate;
    TintBlend.ZWrite = false;
    TintBlend.ZTest = false;
  }
  White.R = 255;
  White.G = 255;
  White.B = 255;
  White.A = 255;

  Tex.TextSize(MyMessage,MyFont2,W,H);
  Tex.DrawText(int(Tex.USize / 2 - W / 2.25),int(Tex.VSize / 2 - H / 2.0),MyMessage,MyFont,White);
  Tex.DrawTile(0,0,Tex.USize,Tex.VSize,0,0,1,1,TintBlend,MyFontColor);
}



final simulated function SetTextColor (byte R, byte G, byte B)
{
  MyFontColor.R = 255;
  MyFontColor.G = G;
  MyFontColor.B = B;
  MyFontColor.A = 255;
}

final simulated function SetTextColor2 (byte R, byte G, byte B)
{
  MyFontColor2.R = R;
  MyFontColor2.G = G;
  MyFontColor2.B = B;
  MyFontColor2.A = 255;
}

simulated function UpdateAmmo()
{

	if (Instigator != None && AIController(Instigator.Controller) != None) 
		return;

	if (Instigator.IsLocallyControlled())
		AmmoTex.Revision++;
}
	
// Consume ammo from one of the possible sources depending on various factors
simulated function bool ConsumeMagAmmo(int Mode, float Load, optional bool bAmountNeededIsMax)
{
	if (bNoMag || (BFireMode[Mode] != None && BFireMode[Mode].bUseWeaponMag == false))
		ConsumeAmmo(Mode, Load, bAmountNeededIsMax);
	else
	{
		if (MagAmmo < Load)
			MagAmmo = 0;
		else
			MagAmmo -= Load;
	}
	UpdateAmmo();
	return true;
}




// Tell the texture who is da boss and update it if there is a cam up
simulated function BringUp(optional Weapon PrevWeapon)
{
	//local M50Camera C;

	Super.BringUp(PrevWeapon);

	if (Instigator != None && Laser == None && PlayerController(Instigator.Controller) != None)
		Laser = Spawn(class'BallisticProV55.LaserActor');
	if (Instigator != None && LaserDot == None && PlayerController(Instigator.Controller) != None)
		SpawnLaserDot();
	if (Instigator != None && AIController(Instigator.Controller) != None)
		ServerSwitchLaser(FRand() > 0.5);

	if ( ThirdPersonActor != None )
		C41Attachment(ThirdPersonActor).bLaserOn = bLaserOn;

	if (Instigator.IsLocallyControlled())
	{
		AmmoTex.Client = self;
		AmmoTex.Revision++;
	}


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

// Leave cam...
simulated function bool PutDown()
{
	if (Instigator.IsLocallyControlled())
	{
			AmmoTex.Client = self;
		AmmoTex.Revision++;
	}
	if (Super.PutDown())
	{
		KillLaserDot();
		if (ThirdPersonActor != None)
			C41Attachment(ThirdPersonActor).bLaserOn = false;
		return true;
	}
	return false;
}

simulated event Destroyed()
{
	if (TintBlend != None)
	{
		TintBlend.Material = None;
		TintBlend.FrameBufferBlending = FB_Overwrite;
		TintBlend.ZWrite = true;
		TintBlend.ZTest = true;
		Level.ObjectPool.FreeObject(TintBlend);
		TintBlend = None;
	}
	Super.Destroyed();
}

simulated function bool AllowWeapPrevUI()
{
	default.bLaserOn = false;
	if (Laser != None)
		Laser.Destroy();
	if (LaserDot != None)
		LaserDot.Destroy();
	return super.AllowWeapPrevUI();
}
simulated function bool AllowWeapNextUI()
{

	return super.AllowWeapNextUI();
}

// Cam zoom out
simulated function Weapon PrevWeapon(Weapon CurrentChoice, Weapon CurrentWeapon)
{
	
        return Super.PrevWeapon(CurrentChoice,CurrentWeapon);
}
// Cam zoom in
simulated function Weapon NextWeapon(Weapon CurrentChoice, Weapon CurrentWeapon)
{
	
        return Super.NextWeapon(CurrentChoice,CurrentWeapon);
}
function bool BotShouldReloadGrenade ()
{
	if ( (Level.TimeSeconds - Instigator.LastPainTime > 1.0) )
		return true;
	return false;
}

simulated event WeaponTick(float DT)
{
	super.WeaponTick(DT);

	if (AIController(Instigator.Controller) != None && !IsGrenadeLoaded()&& AmmoAmount(1) > 0 && BotShouldReloadGrenade() && !IsReloadingGrenade())
		LoadGrenade();
	//moved to tick for now
	if (bOnStim)
	{
		//log("In weapontick - bOnStim");
		if (StimCharge <= 0)
			EndStim();
	}
	/*else
		StimCharge += DT/8;*/

	
}

simulated event Tick(float DT)
{
	super.Tick(DT);

	if (bOnStim)
	{
		//log("In tick - bOnStim");
		StimCharge -= DT*1.75;///2;//4
		if (StimCharge <= 0)
			EndStim();
	}
	else
		StimCharge += DT/8;
}


simulated function float RateSelf()
{
	if (!HasAmmo())
		CurrentRating = 0;
	else if (Ammo[0].AmmoAmount < 1 && MagAmmo < 1)
		CurrentRating = Instigator.Controller.RateWeapon(self)*0.3;
	else
		return Super.RateSelf();
	return CurrentRating;
}



simulated function float ChargeBar()
{
	return StimCharge/20;
}

// AI Interface =====
// choose between regular or alt-fire
function byte BestMode()
{
	local Bot B;
	local float Result, Height, Dist, VDot;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return 0;

	if (AmmoAmount(1) < 1 || !IsGrenadeLoaded())
		return 0;
	else if (MagAmmo < 1)
		return 1;

	Dist = VSize(B.Enemy.Location - Instigator.Location);
	Height = B.Enemy.Location.Z - Instigator.Location.Z;
	VDot = Normal(B.Enemy.Velocity) Dot Normal(Instigator.Location - B.Enemy.Location);

	Result = FRand()-0.3;
	// Too far for grenade
	if (Dist > 800)
		Result -= (Dist-800) / 2000;
	// Too close for grenade
	if (Dist < 500 &&  VDot > 0.3)
		result -= (500-Dist) / 1000;
	if (VSize(B.Enemy.Velocity) > 50)
	{
		// Straight lines
		if (Abs(VDot) > 0.8)
			Result += 0.1;
		// Enemy running away
		if (VDot < 0)
			Result -= 0.2;
		else
			Result += 0.2;
	}
	// Higher than enemy
//	if (Height < 0)
//		Result += 0.1;
	// Improve grenade acording to height, but temper using horizontal distance (bots really like grenades when right above you)
	Dist = VSize(B.Enemy.Location*vect(1,1,0) - Instigator.Location*vect(1,1,0));
	if (Height < -100)
		Result += Abs((Height/2) / Dist);

	if (Result > 0.5)
		return 1;
	return 0;
}

simulated function bool IsReloadingGrenade()
{
    local name anim;
    local float frame, rate;
    GetAnimParams(0, anim, frame, rate);
	if (Anim == GrenadeLoadAnim)
 		return true;
	return false;
}

function bool CanAttack(Actor Other)
{
	if (!IsGrenadeLoaded())
	{
		if (IsReloadingGrenade())
		{
			if ((Level.TimeSeconds - Instigator.LastPainTime > 1.0))
				return false;
		}
		else if (AmmoAmount(1) > 0 && BotShouldReloadGrenade())
		{
			LoadGrenade();
			return false;
		}
	}
	return super.CanAttack(Other);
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
	if (Dist > 700)
		Result += 0.3;
	else if (B.Enemy.Weapon != None && B.Enemy.Weapon.bMeleeWeapon)
		Result -= 0.05 * B.Skill;
	if (Dist > 3000)
		Result -= (Dist-3000) / 4000;

	return Result;
}
// tells bot whether to charge or back off while using this weapon
function float SuggestAttackStyle()	{	return 0.1;	}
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
	GrenadeLoadAnim="GrenadeReload"
	AmmoTex=ScriptedTexture'BWBP_SkrithInv_Tex.C41.C41Screen'
	GrenOpenSound=Sound'BW_Core_WeaponSound.M50.M50GrenOpen'
	GrenLoadSound=Sound'BW_Core_WeaponSound.M50.M50GrenLoad'
	GrenCloseSound=Sound'BW_Core_WeaponSound.M50.M50GrenClose'
	MyFont=Font'BWBP_SkrithInv_Tex.digital-7'
	MyFont2=Font'BWBP_SkrithInv_Tex.digital-7'
	SmallMyFont=Font'BWBP_SkrithInv_Tex.digital-7'
	MyFontColor=(R=255,A=255)
	MyFontColor2=(R=255,A=255)
	CamoMaterials(0)=Shader'BWBP_SkrithInv_Tex.C41.C14_V5_Shader'
	CamoMaterials(1)=Shader'BWBP_SkrithInv_Tex.C41.C14_Main_Shader'
	CamoMaterials(2)=Shader'BWBP_SkrithInv_Tex.C41.C14_v2_Shader'
	CamoMaterials(3)=Shader'BWBP_SkrithInv_Tex.C41.C14_v3_Shader'
	CamoMaterials(4)=Shader'BWBP_SkrithInv_Tex.C41.C14_V4_Shader'
	C41CamoIndex=-1
	BigIconMaterialsList(0)=Texture'BWBP_SkrithInv_Tex.C41.BigIcon_C41_v5'
	BigIconMaterialsList(1)=Texture'BWBP_SkrithInv_Tex.C41.BigIcon_C41_main'
	BigIconMaterialsList(2)=Texture'BWBP_SkrithInv_Tex.C41.BigIcon_C41_v2'
	BigIconMaterialsList(3)=Texture'BWBP_SkrithInv_Tex.C41.BigIcon_C41_v3'
	BigIconMaterialsList(4)=Texture'BWBP_SkrithInv_Tex.C41.BigIcon_C41_v4'
	SmallIconMaterialsList(0)=Texture'BWBP_SkrithInv_Tex.C41.SmallIcon_C41_v5'
	SmallIconMaterialsList(1)=Texture'BWBP_SkrithInv_Tex.C41.SmallIcon_C41_Main'
	SmallIconMaterialsList(2)=Texture'BWBP_SkrithInv_Tex.C41.SmallIcon_C41_v2'
	SmallIconMaterialsList(3)=Texture'BWBP_SkrithInv_Tex.C41.SmallIcon_C41_v3'
	SmallIconMaterialsList(4)=Texture'BWBP_SkrithInv_Tex.C41.SmallIcon_C41_v4'
	bAllowCamo=True
	bAllowCamoEffects=True
	ForcedCamo=-1
	StimCharge=20.000000
	LaserOnSound=Sound'BW_Core_WeaponSound.M806.M806LSight'
	LaserOffSound=Sound'BW_Core_WeaponSound.M806.M806LSight'
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny')
	AIReloadTime=1.000000
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.C41.BigIcon_C41_v5'
	bWT_Bullet=True
	bWT_Splash=True
	bWT_Machinegun=True
	bWT_Projectile=True
	SpecialInfo(0)=(Info="240.0;25.0;0.9;80.0;0.7;0.7;0.4")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50Pullout')
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50Putaway')
	MagAmmo=100
	CockAnimPostReload="Cock"
	CockSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50Cock')
	ClipHitSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50ClipHit')
	ClipOutSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50ClipOut')
	ClipInSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50ClipIn')
	ClipInFrame=63.000000
	bNeedCock=True
	WeaponModes(0)=(bUnavailable=True)
	WeaponModes(1)=(Value=5.000000)
	WeaponModes(2)=(bUnavailable=True)
	CurrentWeaponMode=1
	SightPivot=(Pitch=1200)
	SightOffset=(Y=7.750000,Z=22.799999)
	SightDisplayFOV=40.000000
	FireModeClass(0)=Class'BWBP_SWC_Pro.C41PrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.C41SecondaryFire'
	PutDownTime=0.700000
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.600000
	CurrentRating=0.600000
	bShowChargingBar=True
	Description="C41 Assault Rifle||Manufacturer: Wot Ya Packin' Gun Corp|Primary: Burst Rifle Fire|Secondary: Grenade Launch|Special 1: Stimpack|Special 2: Laser Sight||Although Wot Ya Packin' regularly enjoys high sales from civilians, it struggled for years to break into the military sector. The company finally caught a big break with the rediscovery of scrapped plans for the C41 assault rifle, a powerful and reliable weapon with a simplistic design that allows for mass production and ease of use. Primary fire shoots a burst of five bullets, and secondary fire launches a frag grenade. The crown jewel of this gun is its supply of stimulation delivery packages, one of which allows the user to shoot the C41 automatically and run faster. To prevent unwanted side effects, the C41 has a timed lock mechanism that prevents its user from taking multiple stimpacks within a certain amount of time."
	Priority=65
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=4
	PickupClass=Class'BWBP_SWC_Pro.C41Pickup'
	PlayerViewOffset=(X=-2.000000,Y=5.000000,Z=-14.000000)
	BobDamping=2.000000
	AttachmentClass=Class'BWBP_SWC_Pro.C41Attachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.C41.SmallIcon_C41_v5'
	IconCoords=(X2=127,Y2=31)
	ItemName="C41 Assault Rifle"
	LightType=LT_Pulse
	LightEffect=LE_NonIncidence
	LightHue=30
	LightSaturation=150
	LightBrightness=150.000000
	LightRadius=4.000000
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.C41AR'
	DrawScale=0.300000
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(1)=Shader'BWBP_SkrithInv_Tex.C41.C14_V5_Shader'
	Skins(2)=Combiner'BWBP_SkrithInv_Tex.C41.C41ScreenComb'
	Skins(3)=Shader'BWBP_SkrithInv_Tex.C41.SyringeShader'
	Skins(4)=Texture'BW_Core_WeaponTex.M50.M900Grenade'
	Skins(5)=Texture'BW_Core_WeaponTex.M50.M50Gren'
	ParamsClasses(0)=Class'C41AssaultRifleWeaponParamsClassic'
	ParamsClasses(1)=Class'C41AssaultRifleWeaponParamsClassic'
	ParamsClasses(2)=Class'C41AssaultRifleWeaponParamsClassic'
	ParamsClasses(3)=Class'C41AssaultRifleWeaponParamsClassic'
}
