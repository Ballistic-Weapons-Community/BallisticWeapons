// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=607f50cf36ec
//=============================================================================
// FP9Explosive.
//
// FP9A5 Radio Detonated Plasic Explosive with Laser Motion Detonator.
// PrimaryFire Deploys a bomb on the wall or throws it if there is no wall.
// Aiming at a bomb will cause it to become the ChosenBomb.
// ChosenBomb is highlighted on the HUD and an index number is displayed.
// SecondaryFire detonates ChosenBomb or all of them if there is no ChosenBomb.
// Lasers cause Bombs to detonate if something moves through the beam.
// WeaponSpecial activates LaserMode so next bombs are deployed with laser on.
// WeaponSpecial will toggle an individual bombs laser if it is the ChosenBomb.
// Using a deployed or thrown bomb will pick it up.
// Bombs will explode when damaged
// The last bomb deployed will be set to be the SelectedBomb. A bomb can also
// be Selected by looking at it to make it the ChosenBomb, then pressing the
// SwitchWeaponMode key. Once a bomb is selected, the SwitchWeaponMode function
// can be used to aim its laser wherever you are pointing. It will then be
// deselected. If the laser could not be aimed at the new point, it will not
// move and remain selected. If anotehr bomb is chosen and the laser for the
// currently selected bomb could not be reaimed, then the chosenbomb will
// become selected instead.
//
// New feature:
// Pickup up FP9 bombs become an FP9 weapon with no detonator.
// You can still:
// - Place bomb
// - Throw bomb
// - Change a held bombs laser mine mode
// - Shoot your placed bombs...
// You can't:
// - Remote detonate any bombs
// - Remote toggle laser mode of placed/thrown bombs
// - Adjust laser aim of placed/thrown bombs
// - See any handy extra FP9 HUD elements
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class RDR178Radar extends BallisticHandGun;

#exec OBJ LOAD FILE=InterfaceContent.utx
#exec OBJ LOAD FILE=AS_FX_TX.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Sounds.uax
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var float RadarPulse,RadarScale;
var config float RadarPosX, RadarPosY;
var float LastDrawRadar;
var float MinEnemyDist;
var int Meters;
var() Sound RadarScanSound, RadarWarnSound;
var bool bRadar;
var() BUtil.FullSound	RadarOnSound;	// Sound when activating thermal mode
var() BUtil.FullSound	RadarOffSound;// Sound when deactivating thermal mode

replication
{
	reliable if (Role == ROLE_Authority)
		MinEnemyDist, Meters;

}


// Scope up anim has ended. Now view through the scope or sights
// Changed to prevent bot errors
//Stop viewing through the scope or sights and play scope down anim
//Changed to prevent bot errors
simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Material'InterfaceContent.HUD.SkinA');
	Level.AddPrecacheMaterial(Material'AS_FX_TX.AssaultRadar');
	Super.UpdatePrecacheMaterials();
}


//Radar stuff taken from invasion
simulated function ShowTeamScorePassA(Canvas C)
{
	local float RadarWidth, PulseWidth, PulseBrightness;

	RadarScale = Default.RadarScale * class'HUD'.default.HUDScale;
	RadarWidth = 0.5 * RadarScale * C.ClipX;
	PulseWidth = RadarScale * C.ClipX;
	C.DrawColor = class'HUD'.default.BlueColor;//RedColor;
	C.Style = ERenderStyle.STY_Translucent;

	PulseBrightness = FMax(0,(1 - 2*RadarPulse) * 255.0);
	C.DrawColor.B = PulseBrightness; //.R
	C.SetPos(RadarPosX*C.ClipX - 0.5*PulseWidth,RadarPosY*C.ClipY+RadarWidth-0.5*PulseWidth);
	C.DrawTile( Material'InterfaceContent.SkinA', PulseWidth, PulseWidth, 0, 880, 142, 142);

	PulseWidth = RadarPulse * RadarScale * C.ClipX;
	C.DrawColor = class'HUD'.default.BlueColor;//RedColor;
	C.SetPos(RadarPosX*C.ClipX - 0.5*PulseWidth,RadarPosY*C.ClipY+RadarWidth-0.5*PulseWidth);
	C.DrawTile( Material'InterfaceContent.SkinA', PulseWidth, PulseWidth, 0, 880, 142, 142);

	C.Style = ERenderStyle.STY_Alpha;
	//C.DrawColor = class'HUD'.default.BlueColor;//GetTeamColor( Pawn(Owner).GetTeamNum() );
	C.DrawColor.R = 167;
	C.DrawColor.G = 218;
	C.DrawColor.B = 232;


	C.SetPos(RadarPosX*C.ClipX - RadarWidth,RadarPosY*C.ClipY+RadarWidth);
	C.DrawTile( Material'AS_FX_TX.AssaultRadar', RadarWidth, RadarWidth, 0, 512, 512, -512);
	C.SetPos(RadarPosX*C.ClipX,RadarPosY*C.ClipY+RadarWidth);
	C.DrawTile( Material'AS_FX_TX.AssaultRadar', RadarWidth, RadarWidth, 512, 512, -512, -512);
	C.SetPos(RadarPosX*C.ClipX - RadarWidth,RadarPosY*C.ClipY);
	C.DrawTile( Material'AS_FX_TX.AssaultRadar', RadarWidth, RadarWidth, 0, 0, 512, 512);
	C.SetPos(RadarPosX*C.ClipX,RadarPosY*C.ClipY);
	C.DrawTile( Material'AS_FX_TX.AssaultRadar', RadarWidth, RadarWidth, 512, 0, -512, 512);
}

//Radar stuff taken from invasion
simulated function ShowTeamScorePassC(Canvas C)
{
	local Pawn P;
	local float Dist, MaxDist, RadarWidth, PulseBrightness,Angle,DotSize,OffsetY,OffsetScale;
	local rotator Dir;
	local vector Start;
	

	Start = Pawn(Owner).Location;
	
	LastDrawRadar = Level.TimeSeconds;
	RadarWidth = 0.5 * /*Pawn(Owner).*/RadarScale * C.ClipX;
	DotSize = 24*C.ClipX * ((class'HUD'.default.HUDScale)/1600);

	MaxDist = 3000 * RadarPulse;//3000
	C.Style = ERenderStyle.STY_Translucent;
	OffsetY = RadarPosY + RadarWidth/C.ClipY;
	MinEnemyDist = 3000;//4000;
	ForEach DynamicActors(class'Pawn',P)
		if ( P.Health > 0 )
		{
			Dist = VSize(Start - P.Location);
			if ( Dist < 3000 )//3000
			{
				if ( Dist < MaxDist )
					PulseBrightness = 255 - 255*Abs(Dist*0.00033 - RadarPulse);
				else
					PulseBrightness = 255 - 255*Abs(Dist*0.00033 - RadarPulse - 1);
				if ( xPawn(P) != None && P != Owner ) 
				{
					
					MinEnemyDist = FMin(MinEnemyDist, Dist);
					C.DrawColor.R = PulseBrightness;
					C.DrawColor.G = PulseBrightness;
					C.DrawColor.B = PulseBrightness;//0;

					Dir = rotator(P.Location - Start);
					OffsetScale = RadarScale*Dist*0.000167;
			
					Angle = ((Dir.Yaw - Pawn(Owner).Rotation.Yaw) & 65535) * 6.2832/65536;
					//C.SetPos(RadarPosX * C.ClipX + OffsetScale * C.ClipX * sin(Angle) - 0.5*DotSize,OffsetY * C.ClipY - OffsetScale * C.ClipX * cos(Angle) - 0.5*DotSize/1.5);
					C.SetPos(RadarPosX * C.ClipX + OffsetScale * C.ClipX * sin(Angle) - 0.5*DotSize,OffsetY * C.ClipY - OffsetScale * C.ClipX * cos(Angle) - 0.5*DotSize);
					C.DrawTile(Material'InterfaceContent.HUD.SkinA',DotSize,DotSize,838,238,144,144);
					
				}
				else if ( xPawn(P) != None && P == Owner ) 
				{
					//Draw a separate dot for the player without messing with distance
					C.DrawColor.R = 128;
					C.DrawColor.G = 128;
					C.DrawColor.B = 255;
					Dir = rotator(P.Location - Start);
					OffsetScale = RadarScale*Dist*0.000167;
					
					Angle = ((Dir.Yaw - Pawn(Owner).Rotation.Yaw) & 65535) * 6.2832/65536;
					C.SetPos(RadarPosX * C.ClipX + OffsetScale * C.ClipX * sin(Angle) - 0.5*DotSize,
						OffsetY * C.ClipY - OffsetScale * C.ClipX * cos(Angle) - 0.5*DotSize);
					C.DrawTile(Material'InterfaceContent.HUD.SkinA',DotSize,DotSize,838,238,144,144);
				}
				else
				{
					C.DrawColor.R = 0;
					C.DrawColor.G = 0;
					C.DrawColor.B = PulseBrightness;
				}

			}
		}			
}




simulated event RenderOverlays (Canvas C)
{

	
	Super.RenderOverlays(C);
	if (!bRadar) return;

	ShowTeamScorePassA(C);
	ShowTeamScorePassC(C);

}


simulated event WeaponTick(float DT)
{
	super.WeaponTick(DT);



	if (bRadar) 
	{
		RadarPulse = RadarPulse + 0.75 * DT;//0.5 * DT;
		if ( RadarPulse >= 1 )
		{
			if ( MinEnemyDist < 3000 )
			{
				Meters = int(MinEnemyDist / 25.0);
				//if (Level.TimeSeconds - LastDrawRadar < 0.2) 
      				Pawn(Owner).PlaySound(RadarWarnSound,,FMin(2.0,1200.0 / MinEnemyDist),,,FClamp(2000.0 / MinEnemyDist,0.81,2.0));
				//log("In weapontick - playwarnsound");
			}
			else 
			{
      				Meters = -1;
      				Pawn(Owner).PlaySound(RadarScanSound,,1.0);
				//log("In weapontick - playscansound");
    			}
			RadarPulse = RadarPulse - 1;
		}


		
	}
}


exec simulated function WeaponSpecial(optional byte i)
{
	bRadar = !bRadar;
	if (bRadar)
	{
    		class'BUtil'.static.PlayFullSound(self, RadarOnSound);
		Skins[2]=Shader'BWBP_SkrithInv_Tex.RadarGun.RadarGunShader';
		RDR178Attachment(ThirdPersonActor).Skins[1]=Shader'BWBP_SkrithInv_Tex.RadarGun.RadarGunShader';
	}
	else
	{
    		class'BUtil'.static.PlayFullSound(self, RadarOffSound);
		Skins[2]=Default.Skins[2];
		RDR178Attachment(ThirdPersonActor).Skins[1]=RDR178Attachment(ThirdPersonActor).Default.Skins[1];
	}

	
}

exec simulated function WeaponSpecialRelease(optional byte i)
{}

simulated function bool HasAmmo()	{	return true;	}
simulated function bool ConsumeAmmo(int Mode, float Load, optional bool bAmountNeededIsMax) {	return false;	}

simulated function AdjustRDRProperties (bool bDualMode)
{

//	AimAdjustTime		= default.AimAdjustTime;

//	RecoilMax			= default.RecoilMax;
     	WeaponModes[0].ModeName=default.WeaponModes[0].ModeName;
     	WeaponModes[1].ModeName=default.WeaponModes[1].ModeName;
     	WeaponModes[2].ModeName=default.WeaponModes[2].ModeName;

	if (bDualMode)
	{
		if (Instigator.IsLocallyControlled() && SightingState == SS_Active)
			StopScopeView();
		SetBoneScale(8, 0.0, SupportHandBone);
		if (AIController(Instigator.Controller) == None)
			bUseSpecialAim = true;
//		AimAdjustTime		*= 1.0;
//		RecoilMax			*= 1.0;
		//IdleAnim = 'IdleDual';
	}
	else
	{
		SetBoneScale(8, 1.0, SupportHandBone);
		bUseSpecialAim = false;
		//IdleAnim = Default.IdleAnim;
	}


}
defaultproperties
{
	RadarScale=0.200000
	RadarPosX=0.900000
	RadarPosY=0.250000
	RadarScanSound=Sound'BWBP_SkrithInv_Sounds.RDR.RDRScan'
	RadarWarnSound=Sound'BWBP_SkrithInv_Sounds.RDR.RDRWarn'
	RadarOnSound=(Sound=Sound'BW_Core_WeaponSound.M75.M75ThermalOn',Volume=0.500000,Pitch=2.000000)
	RadarOffSound=(Sound=Sound'BW_Core_WeaponSound.M75.M75ThermalOff',Volume=0.500000,Pitch=2.000000)
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny')
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.RadarGun.BigIcon_RadarGun'
	SpecialInfo(0)=(Info="180.0;10.0;0.4;-1.0;0.0;0.0;0.5")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.FP9A5.FP9-Pullout')
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.FP9A5.FP9-Putaway')
	bNoMag=True
	CockAnim="Still"
	CockAnimPostReload="Still"
	WeaponModes(0)=(ModeName=,ModeID="WM_None")
	WeaponModes(1)=(bUnavailable=True)
	WeaponModes(2)=(bUnavailable=True)
	CurrentWeaponMode=0
	SightPivot=(Pitch=1024,Roll=-1024)
	SightOffset=(X=-10.000000,Y=-0.725000,Z=10.300000)
	SightDisplayFOV=40.000000
	GunLength=0.000000
	FireModeClass(0)=Class'BWBP_SWC_Pro.RDRScopeFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.RDRScopeFire'
	IdleAnim="IdleDual"
	PutDownTime=0.700000
	BringUpTime=0.500000
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.200000
	CurrentRating=0.200000
	bShowChargingBar=True
	AmmoClass(0)=Class'BallisticProV55.Ammo_Knife'
	AmmoClass(1)=Class'BallisticProV55.Ammo_Knife'
	Description="RDR178 Handheld Radar ''Gun''||Manufacturer: Black & Wood|Primary: Sights|Secondary: Sights|Special: Activate Motion Tracker||Black & Wood's BR1-NK assault rifle proved to be a very popular weapon, largely in thanks to its advanced motion tracking system. Tests found that the BR1-NK was often too cumbersome to use exclusively for scouting purposes, so the company opted to create a gun that couldn't fire bullets and couldn't be used to hit things, a move that was completely unheard of in a society that takes great pride in packing heat. The gambit paid off, and the radar gun was instantly popular among UTC soldiers and private citizens alike."
	Priority=210
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=2
	GroupOffset=18
	PickupClass=Class'BWBP_SWC_Pro.RDR178Pickup'
	PlayerViewOffset=(X=5.000000,Y=6.000000,Z=-6.000000)
	BobDamping=1.000000
	AttachmentClass=Class'BWBP_SWC_Pro.RDR178Attachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.RadarGun.SmallIcon_RadarGun'
	IconCoords=(X2=127,Y2=31)
	ItemName="RDR178 Radar Gun"
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.RadarGun'
	DrawScale=0.200000
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(1)=Texture'BWBP_SkrithInv_Tex.RadarGun.RadarGunSkin'
	Skins(2)=Combiner'BW_Core_WeaponTex.M50.NoiseComb'
	ParamsClasses(0)=Class'RDR178RadarWeaponParamsClassic'
	ParamsClasses(1)=Class'RDR178RadarWeaponParamsClassic'
	ParamsClasses(2)=Class'RDR178RadarWeaponParamsClassic'
	ParamsClasses(3)=Class'RDR178RadarWeaponParamsClassic'
}
