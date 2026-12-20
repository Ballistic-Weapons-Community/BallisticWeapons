// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=fdac5adbd71c
//=============================================================================
// SARAssaultRifle.
//
// Highly compact, but innacurate assault rifle with switchable stock,
// lasersight, large mag, quick reloading and red-dot sights.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class CSARAssaultRifle extends SARAssaultRifle;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
// SPECIAL VIEW STUFF 
var() ScriptedTexture CamTex;	
var() float		CamUpdateRate;
var   GunScreenView	ScreenView;		// Draws the view on renderers that need help with it
var() Material	LCDCamOnTex;	

var() BUtil.FullSound	ThermalOnSound;	// Sound when activating thermal mode
var() BUtil.FullSound	ThermalOffSound;// Sound when deactivating thermal mode
var   Array<Pawn>		PawnList;		// A list of all the potential pawns to view in thermal mode
var() material			WallVisionSkin;	// Texture to assign to players when theyare viewed with Thermal mode
var   bool				bThermal;		// Is thermal mode active?
var   bool				bUpdatePawns;	// Should viewable pawn list be updated
var   Pawn				UpdatedPawns[16];// List of pawns to view in thermal scope
var() material			Flaretex;		// Texture to use to obscure vision when viewing enemies directly through the thermal scope
var() float				ThermalRange;	// Maximum range at which it is possible to see enemies through walls
var   ColorModifier		ColorMod;

var   Array<Pickup>		PickupList;		// A list of all the potential pickups to view in thermal mode
var   bool				bUpdatePickups;	// Should viewable pickup list be updated
var   Pickup				UpdatedPickups[16];// List of pickups to view in thermal scope
var   ColorModifier		ColorModPickups;

var   Array<xWeaponAttachment>		AttachmentList;		// A list of all the potential pickups to view in thermal mode
var   bool				bUpdateAttachments;	// Should viewable pickup list be updated
var   xWeaponAttachment				UpdatedAttachments[16];// List of pickups to view in thermal scope
var   ColorModifier		ColorModAttachments;

var   Array<Projectile>		ProjectileList;		// A list of all the potential Projectiles to view in thermal mode
var   bool				bUpdateProjectiles;	// Should viewable Projectile list be updated
var   Projectile				UpdatedProjectiles[16];// List of Projectiles to view in thermal scope
var   ColorModifier		ColorModProjectiles;

var   byte			ModeBefore;
var   bool			bLaserWasOn;
var() bool			bZoomOn;

replication
{
	// Things the client should send to the server.
	reliable if(Role<ROLE_Authority)
		ServerAdjustThermal, ServerSwitchLaserNew;
	reliable if (Role == ROLE_Authority)
		bLaserWasOn, bZoomOn, ClientCamStart;
}

// With the scope zoom on, full auto is not available in sights (burst instead); it comes back out of sights
simulated function SetScopeBehaviorNew()
{
	bLaserWasOn = bLaserOn;
	if (bScopeView && bZoomOn)
	{
		WeaponModes[2].bUnavailable=true;
		ModeBefore = CurrentWeaponMode;
		if (ModeBefore == 2)
			CurrentWeaponMode=1;
	}
	else
	{
		WeaponModes[2].bUnavailable=false;
		if (ModeBefore == 2)
			CurrentWeaponMode = ModeBefore;
	}
}

static function class<Pickup> RecommendAmmoPickup(int Mode)
{
	return class'AP_SARClip';
}



function ServerSwitchStock(bool bNewValue)
{

}
//simulated function DoWeaponSpecial(optional byte i)
exec simulated function WeaponSpecial(optional byte i)
{
	if (ReloadState != RS_None)
		return;
	if (Clientstate != WS_ReadyToFire)
		return;

	bThermal = !bThermal;
	if (bThermal)
	{
    		class'BUtil'.static.PlayFullSound(self, ThermalOnSound);
	}
	else
	{
    		class'BUtil'.static.PlayFullSound(self, ThermalOffSound);
	}
	AdjustThermalView(bThermal);

}


simulated function SwitchStock(bool bNewValue)
{

}

simulated function AdjustStockProperties ()
{
}

simulated function SetStockRotation()
{

}

//Turn the laser on and set scope view properties
// Laser on: iron sights; laser off: the zoom scope (see OnLaserSwitched)
function ServerSwitchLaserNew(bool bNewLaserOn)
{
	ServerSwitchLaser(bNewLaserOn);
}

simulated function OnLaserSwitched()
{
	super.OnLaserSwitched();
	ApplyLaserZoom();
}

simulated function OnWeaponParamsChanged()
{
	super.OnWeaponParamsChanged();
	ApplyLaserZoom();
}

simulated function ApplyLaserZoom()
{
	if (WeaponParams == None)
		return;
	if (bLaserOn)
	{
		ScopeViewTex = None;
		ZoomType = ZT_Irons;
		bZoomOn = False;
	}
	else
	{
		ScopeViewTex = WeaponParams.ScopeViewTex;
		ZoomType = WeaponParams.ZoomType;
		bZoomOn = True;
	}
}

//Set scope view properties again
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

//Initializes the threat tracking system
simulated function BringUp(optional Weapon PrevWeapon)
{
	Super(BallisticWeapon).BringUp(PrevWeapon);

	if (ColorMod != None || ColorModPickups != None || ColorModAttachments != None || ColorModProjectiles != None)
		return;

	ColorMod = ColorModifier(Level.ObjectPool.AllocateObject(class'ColorModifier'));
	if ( ColorMod != None )
	{
		ColorMod.Material = FinalBlend'BW_Core_WeaponTex.M75.OrangeFinal';
		ColorMod.Color.R = 255;
		ColorMod.Color.G = 255;
		ColorMod.Color.B = 255;
		ColorMod.Color.A = 255;
		ColorMod.AlphaBlend = false;
		ColorMod.RenderTwoSided=True;
	}

	ColorModPickups = ColorModifier(Level.ObjectPool.AllocateObject(class'ColorModifier'));
	if ( ColorModPickups != None )
	{
		ColorModPickups.Material = FinalBlend'BW_Core_WeaponTex.M75.OrangeFinal';
		ColorModPickups.Color.R = 0;
		ColorModPickups.Color.G = 255;
		ColorModPickups.Color.B = 0;
		ColorModPickups.Color.A = 150;
		ColorModPickups.AlphaBlend = false;
		ColorModPickups.RenderTwoSided=True;
	}

	ColorModAttachments = ColorModifier(Level.ObjectPool.AllocateObject(class'ColorModifier'));
	if ( ColorModAttachments != None )
	{
		ColorModAttachments.Material = FinalBlend'BW_Core_WeaponTex.M75.OrangeFinal';
		ColorModAttachments.Color.R = 255;
		ColorModAttachments.Color.G = 0;
		ColorModAttachments.Color.B = 0;
		ColorModAttachments.Color.A = 255;
		ColorModAttachments.AlphaBlend = false;
		ColorModAttachments.RenderTwoSided=True;
	}

	ColorModProjectiles = ColorModifier(Level.ObjectPool.AllocateObject(class'ColorModifier'));
	if ( ColorModProjectiles != None )
	{
		ColorModProjectiles.Material = FinalBlend'BW_Core_WeaponTex.M75.OrangeFinal';
		ColorModProjectiles.Color.R = 255;
		ColorModProjectiles.Color.G = 100;
		ColorModProjectiles.Color.B = 0;
		ColorModProjectiles.Color.A = 255;
		ColorModProjectiles.AlphaBlend = false;
		ColorModProjectiles.RenderTwoSided=True;
	}

	if (Instigator != None && Laser == None && PlayerController(Instigator.Controller) != None)
		Laser = Spawn(class'BallisticProV55.LaserActor');
	if (Instigator != None && LaserDot == None && PlayerController(Instigator.Controller) != None)
		SpawnLaserDot();
	if (Instigator != None && AIController(Instigator.Controller) != None)
		ServerSwitchLaserNew(FRand() > 0.5);

	if ( ThirdPersonActor != None )
		CSARAttachment(ThirdPersonActor).bLaserOn = bLaserOn;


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
		CamTex.Revision++;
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
	{
		LaserDot = Spawn(class'BallisticProV55.M806LaserDot',,,Loc);
		if (LaserDot != None)
			class'BallisticEmitter'.static.ScaleEmitter(LaserDot, 1.5);
	}
}

simulated function bool PutDown()
{
	if (Super(BallisticWeapon).PutDown())
	{
		AdjustThermalView(false);
		KillLaserDot();
		if (ThirdPersonActor != None)
			CSARAttachment(ThirdPersonActor).bLaserOn = false;
		return true;
	}
	return false;
}

simulated function Destroyed ()
{
	default.bLaserOn = false;
	if (Laser != None)
		Laser.Destroy();
	if (LaserDot != None)
		LaserDot.Destroy();
	if (ScreenView != None)
		ScreenView.Destroy();

	if (ColorMod != None)
	{
		Level.ObjectPool.FreeObject(ColorMod);
		ColorMod = None;
	}
	AdjustThermalView(false);

	Super.Destroyed();
}

// Draw a laser beam and dot to show exact path of bullets before they're fired
simulated function DrawLaserSight ( Canvas Canvas )
{
	local Vector HitLocation, Start, End, HitNormal, Scale3D, Loc;
	local Rotator AimDir;
	local Actor Other;

	if ((ClientState == WS_Hidden) || (!bLaserOn) || Instigator == None || Instigator.Controller == None || Laser==None )
		return;

	AimDir = BallisticFire(FireMode[0]).GetFireAim(Start);
	Loc = GetBoneCoords('tip2').Origin;

	End = Start + Normal(Vector(AimDir))*5000;
	Other = FireMode[0].Trace (HitLocation, HitNormal, End, Start, true);
	if (Other == None)
		HitLocation = End;

	// Draw dot at end of beam
	if (ReloadState == RS_None && ClientState == WS_ReadyToFire && Level.TimeSeconds - FireMode[0].NextFireTime > 0.2)
		SpawnLaserDot(HitLocation);
	else
		KillLaserDot();
	if (LaserDot != None)
		LaserDot.SetLocation(HitLocation);
	Canvas.DrawActor(LaserDot, false, false, Instigator.Controller.FovAngle);

	// Draw beam from bone on gun to point on wall(This is tricky cause they are drawn with different FOVs)
	Laser.SetLocation(Loc);
	HitLocation = class'BUtil'.static.ConvertFOVs(Instigator.Location + Instigator.EyePosition(), Instigator.GetViewRotation(), End, Instigator.Controller.FovAngle, DisplayFOV, 400);

	if (ReloadState == RS_None && ClientState == WS_ReadyToFire &&
	   ((FireMode[0].IsFiring() && Level.TimeSeconds - FireMode[0].NextFireTime > -0.05) || (!FireMode[0].IsFiring() && Level.TimeSeconds - FireMode[0].NextFireTime > 0.2)))
		Laser.SetRotation(Rotator(HitLocation - Loc));
	else
	{
		AimDir = GetBoneRotation('tip2');
		Laser.SetRotation(AimDir);
	}
	Scale3D.X = VSize(HitLocation-Loc)/128;
	Scale3D.Y = 3;
	Scale3D.Z = 3;
	Laser.SetDrawScale3D(Scale3D);
	Canvas.DrawActor(Laser, false, false, DisplayFOV);
}

simulated event RenderOverlays( Canvas Canvas )
{
	if (ScreenView != None)
		ScreenView.PreDraw(Canvas);
	super.RenderOverlays(Canvas);
	if (bScopeView && bThermal)
	{
		SetLocation( Instigator.Location + Instigator.CalcDrawOffset(self) );
		SetRotation( Instigator.GetViewRotation() );
		DrawThermalMode(Canvas);
	}
}

// ==================== Camera Stuff ==========================

simulated event RenderTexture(ScriptedTexture Tex)
{
	if(Owner != None)
	{
		Owner.bOwnerNoSee=true;
		class'GunScreenView'.static.DrawView(ScreenView, Tex, Owner, Instigator.Location + Instigator.EyePosition(), Instigator.GetViewRotation(), 45);
	}
}

simulated function ClientCamStart()
{
	CamStart();
}
// Starts the first person screen - taken from the M50
simulated function CamStart()
{
	if (Instigator.IsLocallyControlled())
		CamTex.Client = self;

	Skins[2] = LCDCamOnTex;
	if (Instigator.IsLocallyControlled())
		CamTex.Revision++;
	if (CamUpdateRate > 0.0 && ClientState == WS_ReadyToFire)
		SetTimer(CamUpdateRate, true);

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
	if (bUpdatePawns)
		UpdatePawnList();
	if (bUpdatePickups)
		UpdatePickupList();
	Level.TimeSeconds < FMin(LastRenderTime + CamUpdateRate, 0.05);
	if (Instigator.IsLocallyControlled() && CamUpdateRate > 0.0 /* && PlayerController(Instigator.Controller).ViewTarget == PlayerController(Instigator.Controller)*/ )
	{
		CamTex.Client = self;
		CamTex.Revision++;
	}
}

// ========================== Railgun stuff ================================


simulated function OnScopeViewChanged()
{
	super.OnScopeViewChanged();


	if (Level.NetMode != NM_Client)//new - prevents SetScopeBehaviorNew from being called twice
		SetScopeBehaviorNew();

	if (!bScopeView || bLaserOn)
		AdjustThermalView(false);
	else if (bThermal)
		AdjustThermalView(true);
}


simulated function AdjustThermalView(bool bNewValue)
{
	if (AIController(Instigator.Controller) != None)
		return;
	if (!bNewValue)
	{
		bUpdatePawns = false;
		bUpdatePickups = false;
		bUpdateAttachments = false;
		bUpdateProjectiles = false;
//		SetTimer(0.0, false);
	}
	else
	{
		bUpdatePawns = true;
		UpdatePawnList();
		bUpdatePickups = true;
		UpdatePickupList();
		bUpdateAttachments = true;
		UpdateAttachmentList();
		bUpdateProjectiles = true;
		UpdateProjectileList();
		SetTimer(CamUpdateRate, true);//1.0
	}
	ServerAdjustThermal(bNewValue);
}
function ServerAdjustThermal(bool bNewValue)
{
	local int i;
//	bThermal = bNewValue;
	if (bNewValue)
	{
		bUpdatePawns = true;
		UpdatePawnList();
		bUpdatePickups = true;
		UpdatePickupList();
		bUpdateAttachments = true;
		UpdateAttachmentList();
		bUpdateProjectiles = true;
		UpdateProjectileList();
		SetTimer(CamUpdateRate, true);//1.0
	}
	else
	{
		bUpdatePawns = false;
		bUpdatePickups = false;
		bUpdateAttachments = false;
		bUpdateProjectiles = false;
//		SetTimer(0.0, false);
		for (i=0;i<ArrayCount(UpdatedPawns);i++)
		{
			if (UpdatedPawns[i] != None)
				UpdatedPawns[i].bAlwaysRelevant = false;
		}
		for (i=0;i<ArrayCount(UpdatedPickups);i++)
		{
			if (UpdatedPickups[i] != None)
				UpdatedPickups[i].bAlwaysRelevant = false;
		}
		for (i=0;i<ArrayCount(UpdatedAttachments);i++)
		{
			if (UpdatedAttachments[i] != None)
				UpdatedAttachments[i].bAlwaysRelevant = false;
		}
		for (i=0;i<ArrayCount(UpdatedProjectiles);i++)
		{
			if (UpdatedProjectiles[i] != None)
				UpdatedProjectiles[i].bAlwaysRelevant = false;
		}
	}
}



simulated function UpdatePawnList()
{
	local Pawn P;
	local int i;
	local float Dist;

	PawnList.Length=0;
	ForEach DynamicActors( class 'Pawn', P)
	{
		PawnList[PawnList.length] = P;
		Dist = VSize(P.Location - Instigator.Location);
		if (Dist <= ThermalRange &&
			( Normal(P.Location-(Instigator.Location+Instigator.EyePosition())) Dot Vector(Instigator.GetViewRotation()) > 1-((Instigator.Controller.FovAngle*0.9)/180) ) &&
			((Instigator.LineOfSightTo(P)) || Normal(P.Location - Instigator.Location) Dot Vector(Instigator.GetViewRotation()) > 0.985 + 0.015 * (Dist/ThermalRange)))
		{
			if (!Instigator.IsLocallyControlled())
			{
				P.NetUpdateTime = Level.TimeSeconds - 1;
				P.bAlwaysRelevant = true;
			}
			UpdatedPawns[i]=P;
			i++;
		}
	}
}

simulated function UpdatePickupList()
{
	local Pickup P;
	local int i;
	local float Dist;

	PickupList.Length=0;
	ForEach DynamicActors( class 'Pickup', P)
	{
		PickupList[PickupList.length] = P;
		Dist = VSize(P.Location - Instigator.Location);
		if (Dist <= ThermalRange &&
			( Normal(P.Location-(Instigator.Location+Instigator.EyePosition())) Dot Vector(Instigator.GetViewRotation()) > 1-((Instigator.Controller.FovAngle*0.9)/180) ) &&
			((Instigator.LineOfSightTo(P)) || Normal(P.Location - Instigator.Location) Dot Vector(Instigator.GetViewRotation()) > 0.985 + 0.015 * (Dist/ThermalRange)))
		{
			if (!Instigator.IsLocallyControlled())
			{
				P.NetUpdateTime = Level.TimeSeconds - 1;
				P.bAlwaysRelevant = true;
			}
			UpdatedPickups[i]=P;
			//log("Pickup: "$P);
			i++;
		}
	}
}


simulated function UpdateAttachmentList()
{
	local xWeaponAttachment P;
	local int i;
	local float Dist;

	AttachmentList.Length=0;
	ForEach DynamicActors( class'xWeaponAttachment', P)
	{
		AttachmentList[AttachmentList.length] = P;
		Dist = VSize(P.Location - Instigator.Location);
		if (Dist <= ThermalRange &&
			( Normal(P.Location-(Instigator.Location+Instigator.EyePosition())) Dot Vector(Instigator.GetViewRotation()) > 1-((Instigator.Controller.FovAngle*0.9)/180) ) &&
			((Instigator.LineOfSightTo(P)) || Normal(P.Location - Instigator.Location) Dot Vector(Instigator.GetViewRotation()) > 0.985 + 0.015 * (Dist/ThermalRange)))
		{
			if (!Instigator.IsLocallyControlled())
			{
				P.NetUpdateTime = Level.TimeSeconds - 1;
				P.bAlwaysRelevant = true;
			}
			UpdatedAttachments[i]=P;
			//log("Pickup: "$P);
			i++;
		}
	}
}

simulated function UpdateProjectileList()
{
	local Projectile P;
	local int i;
	local float Dist;

	ProjectileList.Length=0;
	ForEach DynamicActors( class 'Projectile', P)
	{
		ProjectileList[ProjectileList.length] = P;
		Dist = VSize(P.Location - Instigator.Location);
		if (Dist <= ThermalRange &&
			( Normal(P.Location-(Instigator.Location+Instigator.EyePosition())) Dot Vector(Instigator.GetViewRotation()) > 1-((Instigator.Controller.FovAngle*0.9)/180) ) &&
			((Instigator.LineOfSightTo(P)) || Normal(P.Location - Instigator.Location) Dot Vector(Instigator.GetViewRotation()) > 0.985 + 0.015 * (Dist/ThermalRange)))
		{
			if (!Instigator.IsLocallyControlled())
			{
				P.NetUpdateTime = Level.TimeSeconds - 1;
				P.bAlwaysRelevant = true;
			}
			UpdatedProjectiles[i]=P;
			//log("Projectile: "$P);
			i++;
		}
	}
}

// Draws players through walls and all the other Thermal Mode stuff
simulated event DrawThermalMode (Canvas C)
{
	local Pawn P;
        local Pickup Pi;
	local Projectile Pr;
        local xWeaponAttachment A;
	local int i, j;
	local float Dist, DotP, ImageScaleRatio;//, OtherRatio;
	local Array<Material>	OldSkins;
	local int OldSkinCount;
	local bool bLOS, bFocused;
	local vector Start;
	local Array<Material>	AttOldSkins0;
	local Array<Material>	AttOldSkins1;
	local Array<Material>	AttOldSkins0Pickup;
	local Array<Material>	AttOldSkins1Pickup;
	local Array<Material>	AttOldSkins0Projectile;
	local Array<Material>	AttOldSkins1Projectile;

	ImageScaleRatio = 1.3333333;

	if (!bZoomOn || bLaserOn)
		return;

	C.Style = ERenderStyle.STY_Modulated;
	// Draw Spinning Sweeper thing
//	C.SetPos(C.OrgX + C.SizeX / 8, C.OrgY);1.328125
//	OtherRatio = 2.3242187;
//	OtherRatio = ((float(1024)/C.SizeX)*OtherRatio);
//	C.SetPos(((C.SizeX - (C.SizeY*ImageScaleRatio))/2)*OtherRatio, C.OrgY);
	C.SetPos((C.SizeX - C.SizeY)/2, C.OrgY);
	C.SetDrawColor(255,255,255,255);

//	C.DrawTile(FinalBlend'BW_Core_WeaponTex.M75.M75SeekerFinal', (C.SizeY*ImageScaleRatio) * 0.75, C.SizeY, 0, 0, 1024, 1024);
	// Draw Expanding Circle thing
//	C.SetPos(C.OrgX + C.SizeX / 8, C.OrgY);
//	C.SetPos(((C.SizeX - (C.SizeY*ImageScaleRatio))/2)*OtherRatio, C.OrgY);
	C.SetPos((C.SizeX - C.SizeY)/2, C.OrgY);

//	C.DrawTile(FinalBlend'BW_Core_WeaponTex.M75.M75RadarFinal', (C.SizeY*ImageScaleRatio) * 0.75, C.SizeY, 0, 0, 1024, 1024);


	if (ColorMod == None || ColorModPickups == None || ColorModAttachments == None || ColorMOdProjectiles == None)
		return;
	// Draw the players with an orange effect
	C.Style = ERenderStyle.STY_Alpha;
//	C.Style = ERenderStyle.STY_Additive;
	Start = Instigator.Location + Instigator.EyePosition();
	for (j=0;j<PawnList.length;j++)
	{
		if (PawnList[j] != None && PawnList[j] != Level.GetLocalPlayerController().Pawn)
		{
			P = PawnList[j];
			bFocused=false;
			bLos=false;
			ThermalRange = default.ThermalRange + 2000 * FMin(1, VSize(P.Velocity) / 450);
			Dist = VSize(P.Location - Instigator.Location);
			if (Dist > ThermalRange)
				continue;
			DotP = Normal(P.Location - Start) Dot Vector(Instigator.GetViewRotation());
			if ( DotP < Cos((Instigator.Controller.FovAngle/1.7) * 0.017453) )
				continue;
//			if ( DotP < 1-((Instigator.Controller.FovAngle)/180) )
//				continue;
			// If we have a clear LOS then they can be drawn
			if (Instigator.LineOfSightTo(P))
				bLOS=true;
			// Players not normally visible must be aimed at. The further a player, the closer to the crosshair they must be
			else if (DotP > 0.984 + 0.016 * (Dist/ThermalRange))
				bFocused=true;
			if (bFocused || bLOS)
			{
				if (bLOS)
					DotP = (DotP-0.6) / 0.4;
				else
					DotP = (DotP-(0.984+(Dist/ThermalRange)*0.016)) / 0.016;

				DotP = FMax(DotP, 0);

				if (Dist < 500)
					ColorMod.Color.R = DotP * 255.0;
				else
					ColorMod.Color.R = DotP * ( 255 - FClamp((Dist-500)/((ThermalRange-500)*0.8), 0, 1) * 255 );
				ColorMod.Color.G = DotP * ( 128.0 - (Dist/ThermalRange)*96.0 );

				// Remember old skins, set new skins, turn on unlit...
				OldSkinCount = P.Skins.length;
				for (i=0;i<Max(2, OldSkinCount);i++)
				{	if (OldSkinCount > i) OldSkins[i] = P.Skins[i]; else OldSkins[i]=None;	P.Skins[i] = ColorMod;	}
				P.bUnlit=true;

				for (i=0;i<P.Attached.length;i++)
					if (P.Attached[i] != None)
					{
						if (Pawn(P.Attached[i]) != None || ONSWeapon(P.Attached[i]) != None/* || InventoryAttachment(P.Attached[i])!= None*/)
						{
							if (P.Attached[i].Skins.length > 0)
							{	AttOldSkins0[i] = P.Attached[i].Skins[0];	P.Attached[i].Skins[0] = ColorMod;	}
							else
							{	AttOldSkins0[i] = None;	P.Attached[i].Skins[0] = ColorMod;	}
							if (P.Attached[i].Skins.length > 1)
							{	AttOldSkins1[i] = P.Attached[i].Skins[1];	P.Attached[i].Skins[1] = ColorMod;	}
							if (P.Attached[i].Skins.length > 1)
							{	AttOldSkins1[i] = None;	P.Attached[i].Skins[1] = ColorMod;	}
						}
						else
							P.Attached[i].SetDrawType(DT_None);
					}

				C.DrawActor(P, false, true);

				// Set old skins back, Unlit off
				P.Skins.length = OldSkinCount;
				for (i=0;i<P.Skins.length;i++)
					P.Skins[i] = OldSkins[i];
				P.bUnlit=false;

				for (i=0;i<P.Attached.length;i++)
					if (P.Attached[i] != None)
					{
						if (Pawn(P.Attached[i]) != None || ONSWeapon(P.Attached[i]) != None/* || InventoryAttachment(P.Attached[i])!= None*/)
						{
							if (AttOldSkins1[i] == None)
							{
								if (AttOldSkins0[i] == None)
									P.Attached[i].Skins.length = 0;
								else
								{
									P.Attached[i].Skins.length = 1;
									P.Attached[i].Skins[0] = AttOldSkins0[i];
								}
							}
							else
							{
								P.Attached[i].Skins[0] = AttOldSkins0[i];
								P.Attached[i].Skins[1] = AttOldSkins1[i];
							}
						}
						else
							P.Attached[i].SetDrawType(P.Attached[i].default.DrawType);
					}
				AttOldSkins0.length = 0;
				AttOldSkins1.length = 0;
			}
			else
				continue;
		}
	}

	for (j=0;j<PickupList.length;j++)
	{
		if (PickupList[j] != None && PickupList[j] != Level.GetLocalPlayerController().Pawn)
		{
			Pi = PickupList[j];
			bFocused=false;
			bLos=false;
			ThermalRange = default.ThermalRange + 2000 * FMin(1, VSize(Pi.Velocity) / 450);
			Dist = VSize(Pi.Location - Instigator.Location);
			if (Dist > ThermalRange)
				continue;
			DotP = Normal(Pi.Location - Start) Dot Vector(Instigator.GetViewRotation());
			if ( DotP < Cos((Instigator.Controller.FovAngle/1.7) * 0.017453) )
				continue;
//			if ( DotP < 1-((Instigator.Controller.FovAngle)/180) )
//				continue;
			// If we have a clear LOS then they can be drawn
			if (Instigator.LineOfSightTo(P))
				bLOS=true;
			// Players not normally visible must be aimed at. The further a player, the closer to the crosshair they must be
			else if (DotP > 0.984 + 0.016 * (Dist/ThermalRange))
				bFocused=true;
			if (bFocused || bLOS)
			{
				if (bLOS)
					DotP = (DotP-0.6) / 0.4;
				else
					DotP = (DotP-(0.984+(Dist/ThermalRange)*0.016)) / 0.016;

				DotP = FMax(DotP, 0);

				if (Dist < 500)
					ColorModPickups.Color.G = DotP * 255.0;
				else
					ColorModPickups.Color.G = DotP * ( 255 - FClamp((Dist-500)/((ThermalRange-500)*0.8), 0, 1) * 255 );
				ColorModPickups.Color.G = DotP * ( 128.0 - (Dist/ThermalRange)*96.0 );

				// Remember old skins, set new skins, turn on unlit...
				OldSkinCount = Pi.Skins.length;
				for (i=0;i<Max(2, OldSkinCount);i++)
				{	if (OldSkinCount > i) OldSkins[i] = Pi.Skins[i]; else OldSkins[i]=None;	Pi.Skins[i] = ColorModPickups;	}
				Pi.bUnlit=true;

				for (i=0;i<Pi.Attached.length;i++)
					if (Pi.Attached[i] != None)
					{
						if (Pawn(Pi.Attached[i]) != None || ONSWeapon(Pi.Attached[i]) != None/* || InventoryAttachment(Pi.Attached[i])!= None*/)
						{
							if (Pi.Attached[i].Skins.length > 0)
							{	AttOldSkins0Pickup[i] = Pi.Attached[i].Skins[0];	Pi.Attached[i].Skins[0] = ColorModPickups;	}
							else
							{	AttOldSkins0Pickup[i] = None;	Pi.Attached[i].Skins[0] = ColorModPickups;	}
							if (Pi.Attached[i].Skins.length > 1)
							{	AttOldSkins1Pickup[i] = Pi.Attached[i].Skins[1];	Pi.Attached[i].Skins[1] = ColorModPickups;	}
							if (Pi.Attached[i].Skins.length > 1)
							{	AttOldSkins1Pickup[i] = None;	Pi.Attached[i].Skins[1] = ColorModPickups;	}
						}
						else
							Pi.Attached[i].SetDrawType(DT_None);
					}

				C.DrawActor(Pi, false, true);

				// Set old skins back, Unlit off
				Pi.Skins.length = OldSkinCount;
				for (i=0;i<Pi.Skins.length;i++)
					Pi.Skins[i] = OldSkins[i];
				Pi.bUnlit=false;

				for (i=0;i<Pi.Attached.length;i++)
					if (Pi.Attached[i] != None)
					{
						if (Pawn(Pi.Attached[i]) != None || ONSWeapon(Pi.Attached[i]) != None/* || InventoryAttachment(Pi.Attached[i])!= None*/)
						{
							if (AttOldSkins1[i] == None)
							{
								if (AttOldSkins0[i] == None)
									Pi.Attached[i].Skins.length = 0;
								else
								{
									Pi.Attached[i].Skins.length = 1;
									Pi.Attached[i].Skins[0] = AttOldSkins0Pickup[i];
								}
							}
							else
							{
								Pi.Attached[i].Skins[0] = AttOldSkins0Pickup[i];
								Pi.Attached[i].Skins[1] = AttOldSkins1Pickup[i];
							}
						}
						else
							Pi.Attached[i].SetDrawType(Pi.Attached[i].default.DrawType);
					}
				AttOldSkins0.length = 0;
				AttOldSkins1.length = 0;
			}
			else
				continue;
		}
	}

	for (j=0;j<ProjectileList.length;j++)
	{
		if (ProjectileList[j] != None && ProjectileList[j] != Level.GetLocalPlayerController().Pawn)
		{
			Pr = ProjectileList[j];
			//log("Pr is: "$Pr);
			bFocused=false;
			bLos=false;
			ThermalRange = default.ThermalRange + 2000 * FMin(1, VSize(Pr.Velocity) / 450);
			Dist = VSize(Pr.Location - Instigator.Location);
			if (Dist > ThermalRange)
				continue;
			DotP = Normal(Pr.Location - Start) Dot Vector(Instigator.GetViewRotation());
			if ( DotP < Cos((Instigator.Controller.FovAngle/1.7) * 0.017453) )
				continue;
//			if ( DotP < 1-((Instigator.Controller.FovAngle)/180) )
//				continue;
			// If we have a clear LOS then they can be drawn
			if (Instigator.LineOfSightTo(P))
				bLOS=true;
			// Players not normally visible must be aimed at. The further a player, the closer to the crosshair they must be
			else if (DotP > 0.984 + 0.016 * (Dist/ThermalRange))
				bFocused=true;
			if (bFocused || bLOS)
			{
				if (bLOS)
					DotP = (DotP-0.6) / 0.4;
				else
					DotP = (DotP-(0.984+(Dist/ThermalRange)*0.016)) / 0.016;

				DotP = FMax(DotP, 0);

				if (Dist < 500)
					ColorModProjectiles.Color.G = DotP * 255.0;
				else
					ColorModProjectiles.Color.G = DotP * ( 255 - FClamp((Dist-500)/((ThermalRange-500)*0.8), 0, 1) * 255 );
				ColorModProjectiles.Color.G = DotP * ( 128.0 - (Dist/ThermalRange)*96.0 );

				// Remember old skins, set new skins, turn on unlit...
				OldSkinCount = Pr.Skins.length;
				for (i=0;i<Max(2, OldSkinCount);i++)
				{	if (OldSkinCount > i) OldSkins[i] = Pr.Skins[i]; else OldSkins[i]=None;	Pr.Skins[i] = ColorModProjectiles;	}
				Pr.bUnlit=true;

				for (i=0;i<Pr.Attached.length;i++)
					if (Pr.Attached[i] != None)
					{
						if (Pawn(Pr.Attached[i]) != None || ONSWeapon(Pr.Attached[i]) != None/* || InventoryAttachment(Pr.Attached[i])!= None*/)
						{
							if (Pr.Attached[i].Skins.length > 0)
							{	AttOldSkins0Projectile[i] = Pr.Attached[i].Skins[0];	Pr.Attached[i].Skins[0] = ColorModProjectiles;	}
							else
							{	AttOldSkins0Projectile[i] = None;	Pr.Attached[i].Skins[0] = ColorModProjectiles;	}
							if (Pr.Attached[i].Skins.length > 1)
							{	AttOldSkins1Projectile[i] = Pr.Attached[i].Skins[1];	Pr.Attached[i].Skins[1] = ColorModProjectiles;	}
							if (Pr.Attached[i].Skins.length > 1)
							{	AttOldSkins1Projectile[i] = None;	Pr.Attached[i].Skins[1] = ColorModProjectiles;	}
						}
						else
							Pr.Attached[i].SetDrawType(DT_None);
					}

				C.DrawActor(Pr, false, true);

				// Set old skins back, Unlit off
				Pr.Skins.length = OldSkinCount;
				for (i=0;i<Pr.Skins.length;i++)
					Pr.Skins[i] = OldSkins[i];
				Pr.bUnlit=false;

				for (i=0;i<Pr.Attached.length;i++)
					if (Pr.Attached[i] != None)
					{
						if (Pawn(Pr.Attached[i]) != None || ONSWeapon(Pr.Attached[i]) != None/* || InventoryAttachment(Pr.Attached[i])!= None*/)
						{
							if (AttOldSkins1[i] == None)
							{
								if (AttOldSkins0[i] == None)
									Pr.Attached[i].Skins.length = 0;
								else
								{
									Pr.Attached[i].Skins.length = 1;
									Pr.Attached[i].Skins[0] = AttOldSkins0Projectile[i];
								}
							}
							else
							{
								Pr.Attached[i].Skins[0] = AttOldSkins0Projectile[i];
								Pr.Attached[i].Skins[1] = AttOldSkins1Projectile[i];
							}
						}
						else
							Pr.Attached[i].SetDrawType(Pr.Attached[i].default.DrawType);
					}
				AttOldSkins0.length = 0;
				AttOldSkins1.length = 0;
			}
			else
				continue;
		}
	}

	for (j=0;j<AttachmentList.length;j++)
	{
		if (AttachmentList[j] != None && AttachmentList[j] != Level.GetLocalPlayerController().Pawn)
		{
			A = AttachmentList[j];
			bFocused=false;
			bLos=false;
			ThermalRange = default.ThermalRange + 2000 * FMin(1, VSize(A.Velocity) / 450);
			Dist = VSize(A.Location - Instigator.Location);
			if (Dist > ThermalRange)
				continue;
			DotP = Normal(A.Location - Start) Dot Vector(Instigator.GetViewRotation());
			if ( DotP < Cos((Instigator.Controller.FovAngle/1.7) * 0.017453) )
				continue;
//			if ( DotP < 1-((Instigator.Controller.FovAngle)/180) )
//				continue;
			// If we have a clear LOS then they can be drawn
			if (Instigator.LineOfSightTo(P))
				bLOS=true;
			// Players not normally visible must be aimed at. The further a player, the closer to the crosshair they must be
			else if (DotP > 0.984 + 0.016 * (Dist/ThermalRange))
				bFocused=true;
			if (bFocused || bLOS)
			{
				if (bLOS)
					DotP = (DotP-0.6) / 0.4;
				else
					DotP = (DotP-(0.984+(Dist/ThermalRange)*0.016)) / 0.016;

				DotP = FMax(DotP, 0);

				if (Dist < 500)
					ColorModAttachments.Color.G = DotP * 255.0;
				else
					ColorModAttachments.Color.G = DotP * ( 255 - FClamp((Dist-500)/((ThermalRange-500)*0.8), 0, 1) * 255 );
				ColorModAttachments.Color.G = DotP * ( 128.0 - (Dist/ThermalRange)*96.0 );

				// Remember old skins, set new skins, turn on unlit...
				OldSkinCount = A.Skins.length;
				for (i=0;i<Max(2, OldSkinCount);i++)
				{	if (OldSkinCount > i) OldSkins[i] = A.Skins[i]; else OldSkins[i]=None;	A.Skins[i] = ColorModAttachments;	}
				A.bUnlit=true;

				for (i=0;i<A.Attached.length;i++)
					if (A.Attached[i] != None)
					{
						if (Pawn(A.Attached[i]) != None || ONSWeapon(A.Attached[i]) != None/* || InventoryAttachment(A.Attached[i])!= None*/)
						{
							if (A.Attached[i].Skins.length > 0)
							{	AttOldSkins0[i] = A.Attached[i].Skins[0];	A.Attached[i].Skins[0] = ColorModAttachments;	}
							else
							{	AttOldSkins0[i] = None;	A.Attached[i].Skins[0] = ColorModAttachments;	}
							if (A.Attached[i].Skins.length > 1)
							{	AttOldSkins1[i] = A.Attached[i].Skins[1];	A.Attached[i].Skins[1] = ColorModAttachments;	}
							if (A.Attached[i].Skins.length > 1)
							{	AttOldSkins1[i] = None;	A.Attached[i].Skins[1] = ColorModAttachments;	}
						}
						else
							A.Attached[i].SetDrawType(DT_None);
					}

				C.DrawActor(A, false, true);

				// Set old skins back, Unlit off
				A.Skins.length = OldSkinCount;
				for (i=0;i<A.Skins.length;i++)
					A.Skins[i] = OldSkins[i];
				A.bUnlit=false;

				for (i=0;i<A.Attached.length;i++)
					if (A.Attached[i] != None)
					{
						if (Pawn(A.Attached[i]) != None || ONSWeapon(A.Attached[i]) != None/* || InventoryAttachment(A.Attached[i])!= None*/)
						{
							if (AttOldSkins1[i] == None)
							{
								if (AttOldSkins0[i] == None)
									A.Attached[i].Skins.length = 0;
								else
								{
									A.Attached[i].Skins.length = 1;
									A.Attached[i].Skins[0] = AttOldSkins0[i];
								}
							}
							else
							{
								A.Attached[i].Skins[0] = AttOldSkins0[i];
								A.Attached[i].Skins[1] = AttOldSkins1[i];
							}
						}
						else
							A.Attached[i].SetDrawType(A.Attached[i].default.DrawType);
					}
				AttOldSkins0.length = 0;
				AttOldSkins1.length = 0;
			}
			else
				continue;
		}
	}
}



// Scope up anim has ended. Now view through the scope or sights
// Changed to prevent bot errors
//Stop viewing through the scope or sights and play scope down anim
//Changed to prevent bot errors
function ServerSwitchLaser(bool bNewLaserOn)
{
	if (bLaserOn == bNewLaserOn)
		return;
	bLaserOn = bNewLaserOn;
	if (CSARAttachment(ThirdPersonActor) != None)
		CSARAttachment(ThirdPersonActor).bLaserOn = bLaserOn;
	OnLaserSwitched();
	if (Instigator.IsLocallyControlled())
		ClientSwitchLaser();
}

defaultproperties
{
	CamTex=ScriptedTexture'BWBP_SkrithWar_Tex.Main.CSARScreen'
	ThermalOnSound=(Sound=Sound'BW_Core_WeaponSound.M75.M75ThermalOn',Volume=0.500000,Pitch=1.000000)
	ThermalOffSound=(Sound=Sound'BW_Core_WeaponSound.M75.M75ThermalOff',Volume=0.500000,Pitch=1.000000)
	WallVisionSkin=FinalBlend'BW_Core_WeaponTex.M75.OrangeFinal'
	Flaretex=FinalBlend'BW_Core_WeaponTex.M75.OrangeFlareFinal'
	ThermalRange=3000.000000
	bZoomOn=True
	BigIconMaterial=Texture'BWBP_SkrithWar_Tex.Main.BigIcon_CSAR74'
	ScopeViewTex=Texture'BWBP_SkrithWar_Tex.Main.Terg500_RedSquareScope'
	ZoomInSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78ZoomIn',Volume=0.500000,Pitch=1.000000)
	ZoomOutSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78ZoomOut',Volume=0.500000,Pitch=1.000000)
	FullZoomFOV=20.000000
	FireModeClass(0)=Class'BWBP_SWC_Pro.CSARPrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.CSARSecondaryFire'
	bSniping=True
	Description="CSAR-74 Assault Weapon||Manufacturer: UTC Defense Tech|Primary: Select Fire 5.56mm|Secondary: Laser Sight|Scope Special: Threat Tracker||A UTC outpost on the Katrin colony found that it was unable to deal with both its criminal element and Skrith footsoldiers that had taken to raiding the heavily populated settlements. UTC techs were eventually able to build upon their S-AR 12s by adding an advanced camera and highly sensitive tracking system that allowed law enforcement officers to defend from the Skrith who would attack at night and the criminals who would lurk in the shadows. The 'Caesar', as it would soon be known, helped bring peace to the colonies, and was soon deployed in other regions of space to combat the Skrith threat. Note that the threat tracking system, scope zoom, and fully automatic firing are disabled when the laser sight is active so as to prevent interference."
	Priority=237
	PickupClass=Class'BWBP_SWC_Pro.CSARPickup'
	AttachmentClass=Class'BWBP_SWC_Pro.CSARAttachment'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.SmallIcon_CSAR74'
	ItemName="CS-AR 74"
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.CSAR74'
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(1)=Shader'BWBP_SkrithWar_Tex.Main.CSAR-Shiny'
	Skins(2)=Shader'BWBP_SkrithWar_Tex.Main.CSARLCDTex_SD'
	ParamsClasses(0)=Class'CSARAssaultRifleWeaponParamsClassic'
	ParamsClasses(1)=Class'CSARAssaultRifleWeaponParamsClassic'
	ParamsClasses(2)=Class'CSARAssaultRifleWeaponParamsClassic'
	ParamsClasses(3)=Class'CSARAssaultRifleWeaponParamsClassic'
}
