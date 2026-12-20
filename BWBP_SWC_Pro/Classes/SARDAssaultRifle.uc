// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=6ea73261b1ff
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
//=============================================================================
class SARDAssaultRifle extends BallisticWeapon;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var   SARDCamera	Camera;				//The camera on the wall
var() ScriptedTexture CamTex;		//ScriptedTex to put on gun and generated from cam view
var() Sound		CamGrabSound;		//
var() Material	LCDCamOnTex;		//
var() BUtil.FullSound CamInSound;
var() BUtil.FullSound CamOutSound;
var() name		CamUpAnim;			//Anim when going to cam view
var() name		CamDownAnim;		//Anim when leaving cam view
var() float		CamUpdateRate;		//Time interval between scripted tex screen updates
var   GunScreenView	ScreenView;		//Draws the cam view on renderers that need help with it

var   bool			bLaserOn;
var   LaserActor	Laser;
var   Emitter		LaserDot;


replication
{
	reliable if (Role == Role_Authority)
		ClientCamStart, ClientSwitchLaser, Camera, CameraView;
	reliable if (Role < Role_Authority)
		ShootCamera;//new
	//reliable if (Role == Role_Authority)
	//	Camera;
}

function ShootCamera()
{
	Camera.DoFireEffect();
}

simulated event AnimEnd (int Channel)
{
    local name anim;
    local float frame, rate;

    GetAnimParams(0, anim, frame, rate);

	IdleTweenTime=0.01;

	if (Anim == CamUpAnim && Camera != None)
		CameraView();

	Super.AnimEnd(Channel);
}




/*simulated function bool CheckWeaponMode (int Mode)
{
	if (Mode == 1)
		return FireCount < 1;
	return super.CheckWeaponMode(Mode);
}*/



// Camera System ==============================================
// First, check if we are viewing from cam. If so, then switch view, otherwise it's over to the server
//simulated function DoWeaponSpecial(optional byte i)
exec simulated function WeaponSpecial(optional byte i)
{


	if (Camera != None && PlayerController(Instigator.Controller).ViewTarget == Camera)
		SwitchView();
	else
		ServerWeaponSpecial(i);
}
// Weapon special is pressed. Try grabbing the camera, viewing from it or placing a new one...
function ServerWeaponSpecial(optional byte i)
{

	if (Camera != None)
	{
		
		//CameraView();
//		if (!GrabCamera())
			ClientWeaponSpecial(i);
	}
	else
		PlaceCamera();

}
// Server has decided that the play must view form the camera...
simulated function ClientWeaponSpecial(optional byte i)	{	SwitchView();	}

// Grab camera if we are near enough and looking right at it
function bool GrabCamera()
{
	if ( VSize(Camera.Location - Instigator.Location) < 120 && (Vector(Instigator.GetViewRotation()) dot Normal(Camera.Location - Instigator.Location) > 0.7) )
	{
		PlaySound(CamGrabSound, SLOT_Misc, 0.5,,32);
		SARDSecondaryFire(FireMode[1]).FireCam = None;
		Camera.Destroy();
		return true;
	}
	return false;
}

function TryUse(Pawn User)
{
	if (Camera != None && User.Controller == Instigator.Controller)
	{
		PlaySound(CamGrabSound, SLOT_Misc, 0.5,,32);
		Camera.Destroy();
	}
}

// Place a camera on the wall if there is one in range
function PlaceCamera()
{
	local actor T;
	local Vector HitLocation, HitNormal, Start, End;

	Start = Instigator.Location + Instigator.EyePosition();
	End = Start + vector(Instigator.GetViewRotation()) * 120;
	T = Trace(HitLocation, HitNormal, End, Start, true);
	if (T == None || (Pawn(T) != None && Vehicle(T) == None))
		return;
//	Camera = Spawn(class'SARDCamera', self,, HitLocation + HitNormal * 7, Rotator(HitNormal));
	Camera = Spawn(class'SARDCamera',,, HitLocation + HitNormal * 7, Rotator(HitNormal));
	SARDSecondaryFire(FireMode[1]).FireCam = Camera;
	Camera.Weapon = self;
	Camera.InstigatorController = Instigator.Controller;
	CamStart(Camera);
	if (Camera == None)
		return;
	Camera.CamBase = Spawn(class'SARDCameraBase', self,, HitLocation, Rotator(HitNormal));
	if (!T.bWorldGeometry)
	{
		if (Camera.CamBase != None)
			Camera.CamBase.SetBase(T);
		Camera.SetBase(T);
	}
}

simulated event Timer()
{
	if (ClientState == WS_BringUp && CamUpdateRate > 0.0)
		SetTimer(CamUpdateRate, true);
	if (ClientState != WS_ReadyToFire)
	{
		super.Timer();
		return;
	}

	Level.TimeSeconds < FMin(LastRenderTime + CamUpdateRate, 0.05);
	if (Instigator.IsLocallyControlled() && Camera != None && CamUpdateRate > 0.0 && !Camera.bBusted && PlayerController(Instigator.Controller).ViewTarget == Instigator)
	{
		if (SARDSecondaryFire(FireMode[1]).FireCam == None)
			SARDSecondaryFire(FireMode[1]).FireCam = Camera;
		CamTex.Client = self;
		if (Camera != None)
			CamTex.Revision++;
	}
}

simulated function ClientCamStart(SARDCamera Cam)
{
	CamStart(Cam);
}
// Called on clients from camera when it gets to postnetbegin
simulated function CamStart(SARDCamera Cam)
{
	if (Instigator.IsLocallyControlled())
		CamTex.Client = self;
	Camera = Cam;
	Camera.OnCameraDie = CamDie;
	if (Role == ROLE_Authority)
	{
		if (Camera.MyUseTrigger == None)
			Camera.MyUseTrigger = Spawn(class'SARDCamTrigger',self ,, Camera.Location);
		else
			Camera.MyUseTrigger.SetOwner(self);
	}
	if (!Camera.bBusted)
	{
		Skins[2] = LCDCamOnTex;
		if (Instigator.IsLocallyControlled())
			CamTex.Revision++;
		if (CamUpdateRate > 0.0 && ClientState == WS_ReadyToFire)
			SetTimer(CamUpdateRate, true);
	}
}

// Cam has been destroyed or damaged. Show noise on the little screen...
simulated function CamDie()
{
	Skins[2] = default.Skins[2];
}

// Switch between cam and player views
simulated function SwitchView()
{
	if (PlayerController(Instigator.Controller).ViewTarget == Camera)
		PlayerView();
	else if (ReloadState == RS_None)
	{
		if (bScopeView)
			CameraView();
		else
			PlayAnim(CamUpAnim, 1.0, 0.1);
	}
}
// Back to player
simulated function PlayerView()
{
	PlayerController(Instigator.Controller).SetViewTarget( Instigator );
	CamTex.Client = self;
	CamTex.Revision++;
	Camera.bOwnerNoSee=false;
	Camera.LastFOV = PlayerController(Instigator.Controller).DesiredFOV ;
	PlayerController(Instigator.Controller).DesiredFOV = PlayerController(Instigator.Controller).DefaultFOV;
	if (ReloadState == RS_None && !bScopeView)
		PlayAnim(CamDownAnim, 1.0, , 0);
}
// View from camera
simulated function CameraView()
{
	//local PlayerController Possessor;

	Camera.OldRotation = Camera.Rotation;
	Camera.NetRotation = Camera.Rotation;
	Camera.SwitchViewRot = PlayerController(Instigator.Controller).Rotation;
	PlayerController(Instigator.Controller).SetViewTarget(Camera);
	PlayerController(Instigator.Controller).DesiredFOV = Camera.LastFOV;
	Camera.bOwnerNoSee=true;

	/*Possessor = PlayerController(Instigator.Controller);
	if ( Possessor != None )
	{
		if ( Instigator.InCurrentCombo() )
			Possessor.Adrenaline = 0;
		Possessor.UnPossess();
		Instigator.SetOwner(Possessor);
		Instigator.PlayerReplicationInfo = Possessor.PlayerReplicationInfo;
		Possessor.Possess(Camera);
	}*/
}
// Draw cam view stuff if in cam view...
simulated event RenderOverlays( Canvas Canvas )
{
	local Rotator R, VR, OR;

	if (ScreenView != None)
		ScreenView.PreDraw(Canvas);

	// Do stuff for camera view
	if ( Camera != None && PlayerController(Instigator.Controller).ViewTarget == Camera )
    {
		// Aim camera
		OR=Camera.Rotation;
		VR = Normalize((Camera.OldRotation - Camera.StartRotation) + PlayerController(Instigator.Controller).Rotation - Camera.SwitchViewRot);
		VR.Yaw = Clamp(VR.Yaw, -12288, 12288);
		VR.Pitch = Clamp(VR.Pitch, -12288, 12288);
		R = Camera.StartRotation + VR;
		Camera.SetRotation(R);
		if (Camera.Rotation != OR)
			Camera.PlayTracking();

		// Noise
		Canvas.SetDrawColor(255,255,255,255);
		Canvas.Style = ERenderStyle.STY_Alpha;
		Canvas.SetPos(0,0);
		if (Camera.bBusted)
			Canvas.DrawTile( Material'BW_Core_WeaponTex.M50.NoiseComb', Canvas.SizeX, Canvas.SizeY, 0.0, 0.0, 256, 256 ); // !! hardcoded size
		else
		{
			Canvas.DrawColor.A = 48;
			Canvas.DrawTile( Material'BW_Core_WeaponTex.M50.Noise1', Canvas.SizeX, Canvas.SizeY, 0.0, 0.0, 256, 256 ); // !! hardcoded size
		}
		// Tunnel vision
		Canvas.DrawColor.A = 255;
		Canvas.SetPos(0,0);
		Canvas.DrawTile( Material'BW_Core_WeaponTex.M50.M50CamView', Canvas.SizeX, Canvas.SizeY, 0.0, 0.0, 1024, 1024 ); // !! hardcoded size
	}
    else
        Super.RenderOverlays(Canvas);
}

simulated event RenderTexture(ScriptedTexture Tex)
{
	if(Camera != None)
	{
		Camera.bOwnerNoSee=true;
		class'GunScreenView'.static.DrawView(ScreenView, Tex, Camera, Camera.Location, Camera.Rotation, Camera.LastFOV);
		Camera.bOwnerNoSee=false;
	}
}
// Tell the texture who is da boss and update it if there is a cam up
simulated function BringUp(optional Weapon PrevWeapon)
{
	local SARDCamera C;

	Super.BringUp(PrevWeapon);

	switch (class'Mut_Ballistic'.default.CamUpdateRate)
	{
		case "1": CamUpdateRate = 0.5; break;
		case "2": CamUpdateRate = 0.2; break;
		case "3": CamUpdateRate = 0.1; break;
		case "4": CamUpdateRate = 0.0666; break;
		default:  CamUpdateRate = 0.0; break;
	}

	if (Instigator.IsLocallyControlled())
	{
		if (ScreenView == None)
			ScreenView = class'GunScreenView'.static.GetFor(self);
		CamTex.Client = self;
		if (Camera != None)
			CamTex.Revision++;
	}
	if (Camera == None && Role == ROLE_Authority)
	{
		foreach DynamicActors (class'SARDCamera', C)
		{
			if (C.InstigatorController == Instigator.Controller)
			{
				C.Weapon = self;
				CamStart(C);
				if (!Instigator.IsLocallyControlled())
					ClientCamStart(C);
				SARDSecondaryFire(FireMode[1]).FireCam = Camera;
				return;
			}
		}
	}
}
// Leave cam...
simulated function bool PutDown()
{
	if (Super.PutDown())
	{

		if ( Camera != None && PlayerController(Instigator.Controller).ViewTarget == Camera )
			PlayerView();
		return true;
	}
	return false;
}

simulated event Destroyed()
{
	CamTex.Client=None;
	if (ScreenView != None)
		ScreenView.Destroy();
	Super.Destroyed();
}

simulated function bool AllowWeapPrevUI()
{
	if (Camera != None && PlayerController(Instigator.Controller).ViewTarget == Camera)
		return false;
	return super.AllowWeapPrevUI();
}
simulated function bool AllowWeapNextUI()
{
	if (Camera != None && PlayerController(Instigator.Controller).ViewTarget == Camera)
		return false;
	return super.AllowWeapNextUI();
}

// Cam zoom out
simulated function Weapon PrevWeapon(Weapon CurrentChoice, Weapon CurrentWeapon)
{
	if (CurrentWeapon == self && Camera != None && PlayerController(Instigator.Controller).ViewTarget == Camera)
	{
		ChangeZoom(0.2);
	    class'BUtil'.static.PlayFullSound(self, CamOutSound);
		return None;
	}
	else
        return Super.PrevWeapon(CurrentChoice,CurrentWeapon);
}
// Cam zoom in
simulated function Weapon NextWeapon(Weapon CurrentChoice, Weapon CurrentWeapon)
{
	if (CurrentWeapon == self && Camera != None && PlayerController(Instigator.Controller).ViewTarget == Camera)
	{
		ChangeZoom(-0.2);
	    class'BUtil'.static.PlayFullSound(self, CamInSound);
		return None;
	}
	else
        return Super.NextWeapon(CurrentChoice,CurrentWeapon);
}
// Basic zooming for camera
simulated function ChangeZoom (float Value)
{
	local PlayerController PC;

	if (Camera == None || PlayerController(Instigator.Controller).ViewTarget != Camera)
	{
		super.ChangeZoom(Value);
		return;
	}
	PC = PlayerController(Instigator.Controller);
	if (PC == None)
		return;
	PC.ZoomLevel += Value;
	PC.ZoomLevel = FClamp(PC.ZoomLevel, 0.0, 0.9);
	PC.DesiredFOV = FClamp(90.0 - (PC.ZoomLevel * 88.0), 1, 170);
}
// End Cam System =============================================



simulated event WeaponTick(float DT)
{
	super.WeaponTick(DT);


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
// AI Interface =====
// choose between regular or alt-fire
function byte BestMode()
{
	local Bot B;
	local float Result, Height, Dist, VDot;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return 0;

	if (MagAmmo < 1)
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

simulated function ClientSwitchLaser(bool bNewLaserOn)
{
	if (Camera.bLaserOn == bNewLaserOn || Role == ROLE_Authority)
		return;

	Camera.bLaserOn = bNewLaserOn;
	//bUseNetAim = bLaserOn;

	if (!Camera.bLaserOn)
		Camera.KillLaserDot();
}

simulated function SwitchLaser(bool bNewLaserOn)
{
	if (bLaserOn == bNewLaserOn)
		return;

	Camera.bLaserOn = bNewLaserOn;
	//bUseNetAim = bLaserOn;
	ClientSwitchLaser(bLaserOn);

	if (Role == ROLE_Authority && Camera != None)
		Camera.bLaserOn = bLaserOn;

	if (!Camera.bLaserOn)
		Camera.KillLaserDot();
}


function bool CanAttack(Actor Other)
{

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
defaultproperties
{
	CamTex=ScriptedTexture'BWBP_SkrithInv_Tex.SARD.SARDScreen'
	CamGrabSound=Sound'BW_Core_WeaponSound.M50.M50CamPlace'
	LCDCamOnTex=Shader'BWBP_SkrithInv_Tex.SARD.SARDLCDTex_SD'
	CamInSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78ZoomIn',Volume=0.500000,Pitch=1.000000)
	CamOutSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78ZoomOut',Volume=0.500000,Pitch=1.000000)
	CamUpAnim="CamUp"
	CamDownAnim="CamDown"
	CamUpdateRate=0.500000
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny')
	AIReloadTime=1.000000
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.SARD.BigIcon_SARD'
	SightFXClass=Class'BallisticProV55.M50SightLEDs'
	bWT_Bullet=True
	bWT_Machinegun=True
	bWT_Projectile=True
	SpecialInfo(0)=(Info="240.0;25.0;0.9;80.0;0.7;0.7;0.4")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50Pullout')
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50Putaway')
	MagAmmo=40
	CockAnimPostReload="ReloadEndCock"
	CockSound=(Sound=Sound'BW_Core_WeaponSound.SAR.SAR-Cock')
	ClipOutSound=(Sound=Sound'BW_Core_WeaponSound.SAR.SAR-ClipOut')
	ClipInSound=(Sound=Sound'BW_Core_WeaponSound.SAR.SAR-ClipIn')
	ClipInFrame=0.650000
	bNeedCock=True
	SightPivot=(Pitch=600)
	SightOffset=(Z=15.600000)
	SightDisplayFOV=40.000000
	GunLength=16.000000
	LongGunPivot=(Pitch=2000,Yaw=-1024)
	LongGunOffset=(X=-20.000000,Y=0.000000,Z=-15.000000)
	FireModeClass(0)=Class'BWBP_SWC_Pro.SARDPrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.SARDSecondaryFire'
	PutDownTime=0.700000
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.600000
	CurrentRating=0.600000
	Description="[B] SAR-D Assault Rifle||Manufacturer: Enravion Combat Solutions and UTC Defense Tech|Primary: Automatic Rifle Fire|Secondary: Fire Deployed Camera|Special: TX420-TVE Defensive Camera||While the SAR-12 and M50 assault rifles have proven to be very popular weapons, they both fell short among various UTC tactical squads that were tasked with defending cramped choke points from the Skrith invaders. In order to better equip such squads, the UTC commissioned the creation of the SAR-D. It comes with a combat camera that shoots a volley of energy projectiles, which is perfect for springing traps on unsuspecting foes."
	Priority=65
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=4
	PickupClass=Class'BWBP_SWC_Pro.SARDPickup'
	PlayerViewOffset=(X=1.000000,Y=7.000000,Z=-8.000000)
	BobDamping=2.000000
	AttachmentClass=Class'BWBP_SWC_Pro.SARDAttachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.SARD.SmallIcon_SARD'
	IconCoords=(X2=127,Y2=31)
	ItemName="[B] SAR-D Assault Rifle"
	LightType=LT_Pulse
	LightEffect=LE_NonIncidence
	LightHue=30
	LightSaturation=150
	LightBrightness=150.000000
	LightRadius=4.000000
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.DSAR'
	DrawScale=0.300000
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(1)=Shader'BWBP_SkrithInv_Tex.SARD.SARD-Shiny'
	Skins(2)=Combiner'BW_Core_WeaponTex.M50.NoiseComb'
	ParamsClasses(0)=Class'SARDAssaultRifleWeaponParamsClassic'
	ParamsClasses(1)=Class'SARDAssaultRifleWeaponParamsClassic'
	ParamsClasses(2)=Class'SARDAssaultRifleWeaponParamsClassic'
	ParamsClasses(3)=Class'SARDAssaultRifleWeaponParamsClassic'
}
