//=============================================================================
// BallisticPlayer.
//
// Custom PlayerController to add some cool extra BW features...
// Include:
// -Weapon selection UI
// -Expanded access to "Reloaded" cheat
// -Select best weapon selects second best if best already out
//
// The weapon selection UI works as follows:
// -Can be disabled and skipped with bNoWeaponUI option
// -Local-side only. Chooses weapon based on local info
// -When an weapon group key is pressed, the UI appears and lists all weapons in all inv groups
// -Weapon group keys can be sued to select weapons in other group or repressed to move to anotehr weapon in the same group
// -Next and Prev cycles through the whole list
// -Fire button is used to close the UI and switch to the selected weapon
// -AltFire closes the UI without changing weapon
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class BallisticPlayer extends xPlayer config(User);

var() globalconfig bool					bUseWeaponUI;	// Option to use the weap selection UI
struct UIWeaps { var array<Inventory> 	Items; };//List of items in a group
var 	bool							bIsInWeaponUI;		// Weapon selector UI is active
var 	UIWeaps							WeaponGroups[11];	// A list of all inventory groups and the items in them
var 	int								WGroup, WItem;		// Current inventory group and item highlited in UI
var 	String							GroupNames[11];		// key binding text displayed next to each group
var	Sound								WeapUIEnter;		// Sound when UI opens
var	Sound								WeapUIExit;			// Sound when UI is closed with alt fire
var	Sound								WeapUIFail;			// Sound when unable to change to selected weapon
var	Sound								WeapUIUse;			// Sound when switching to new weapon and leaving UI
var	Sound								WeapUICycle;		// Sound when moving selection to another weapon
var	Sound								WeapUIChange;		// Sound when moving selection to another group
var 	int								InventoryLength;	// Number of items last in the inventory chain. Use to see if inventory changes

var	globalconfig	float				ZoomTimeMod;		//A modifier on how fast zoom changes.
var 	globalconfig 	bool			bOldBehindView;		// Behind view is UT's own: straight behind, aims the way the body faces

var globalconfig		float			SavedBehindDistFactor;
var float								BehindDistFactor;

// Third person camera on foot (CalcThirdPersonView). Its settings are in BC_ThirdPersonSettings
var	float								ThirdPersonFocus;				// The camera turns in to meet the line of aim this far ahead
var	vector								TPAnchor;						// The eyes, as the camera follows them
var	float								TPSide, TPDist, TPLastTime;		// Shoulder offset and free distance as they are now, eased
var	bool								bTPValid;						// The above are under way (false: start afresh)
var	bool								bTPRefused;						// The server does not allow behind view: asked again only after the key
var	bool								bTPShown;						// The player was last seen alive on foot through this camera
var	bool								bTPDeathView;					// Dead: the camera stays over the shoulder of the body (TPDeathView)
var	vector								TPDeathEye;						// The body's eyes as last seen, for when the body is gone
var	rotator								TPDeathRotation;				// The view as last seen alive in this camera: a death keeps it
var	float								TPBlendStart, TPFromDistance, TPFromHeight;	// A move to another camera place eases in (TPEase)
var	bool								bTPLeftShoulder;				// The shoulder in use, for a camera straight behind (side 0)
var	bool								bTPBodyHidden;					// The camera was inside the body last frame (HideTPBody)
var	array<Actor>						TPHiddenActors;					// What HideTPBody hid for the frame being drawn
const TP_BLEND = 0.15;														// Seconds a move to another camera place takes
var() localized string					ThirdPersonRefusedText;
var() localized string					WeapUIHelp[4];

var 	float							IconPulsePhase;		// Stuff for pulsing selected icon
var 	float							LastUIDrawTime;

var class<Weapon>						LastLoadoutClasses[7];
var class<Weapon>						LastStreaks[2];

var float                               DesiredFlashScale;
var Vector                              DesiredFlashFog;
var bool								bOverrideDmgFlash;

// Screen flash, see PublishFlash
const FLASH_FADE_Z = 0.3;	// FlashFog.Z runs down by 0.6 a second: a flash fades out over its last half second
var vector								HiddenFlashScale, HiddenFlashFog;	// The flash as ViewFlash keeps it, while FlashScale and FlashFog hold what the engine gets
var vector								ShownFlashScale, ShownFlashFog;		// The flash as it is shown
var Pawn								HiddenFlashPawn;					// The pawn it was put away for
var bool								bFlashHidden;
var bool								bOwnFlash;							// DrawScreenFlash draws it, not the engine
var bool								bFlashDrawn;						// DrawScreenFlash has run this frame
var bool								bScreenFlashesChecked, bScreenFlashesOff;
var vector								FlashColor;							// Colour a ClientFlash started with
var float								FlashGoalZ;							// Where FlashFog.Z is heading (the view volume's fog)
var bool								bFlashFades;						// This ClientFlash runs long enough to hold its colour and fade out
var bool								bDarkFlash;							// This ClientFlash is shown in black (Dark Screen Flashes, see ClientFlash)

// Fractional Parts of Pitch/Yaw Input
var transient float InputPitchFraction, InputYawFraction;

var array<Actor> PendingScreenBlood;

var() float FlySpeedMulti;
var bool bWantsSprint;
var Pawn FlyBoostPawn;		// The pawn whose AirSpeed the sprint key has raised (fly cheat only)
var float CheatOldAccelRate;	// Its AccelRate from before the fly cheat's own
var bool bBestWeaponAsked;		// SwitchToBestWeapon runs for ClientSwitchToBestWeapon, not for the key

replication
{
	reliable if (Role == ROLE_Authority)
		LastLoadoutClasses;
	reliable if (Role < ROLE_Authority)
		ServerCamDist, ServerReloaded, ServerSetSprint, ServerSetBehindView;
	reliable if (Role == ROLE_Authority)
		ClientBehindViewRefused;
    unreliable if( Role==ROLE_Authority )
        ClientDmgFlash;
}

simulated event PostBeginPlay()
{
    local int c;

    Super(UnrealPlayer).PostBeginPlay();


    for (c = 0; c < ArrayCount(ComboList); c++)
    {
        if ( ComboNameList[c] != "" )
        {
        	if (ComboNameList[c] ~= "XGame.ComboInvis")
        		ComboList[c] = class'XGame.Combo';
        	else ComboList[c] = class<Combo>(DynamicLoadObject(ComboNameList[c],class'Class'));
			if ( ComboList[c] == None )
				break;
			MinAdrenalineCost = FMin(MinAdrenalineCost,ComboList[c].Default.AdrenalineCost);
		}
    }
    FillCameraList();
    LastKillTime = -5.0;
}

// Clear lingering screen effects (flash, fog) on respawn (#134)
function ClientRestart(Pawn NewPawn)
{
	FlashScale = default.FlashScale;
	FlashFog = vect(0,0,0);
	DesiredFlashScale = 0;
	DesiredFlashFog = vect(0,0,0);
	bOverrideDmgFlash = false;

	// A view shake still going (a blast beside the body just before the respawn) is stopped by the engine (Dead.EndState
	// calls StopViewShaking) by zeroing how fast it moves, which leaves the camera where the shake had got to: turned and
	// moved off the gun, which is drawn at the view rotation without the shake. It stayed so through every life until the
	// next shake of the view, the sights off the middle of the screen and the shots off the crosshair (#486)
	StopViewShaking();
	ShakeRot = rot(0,0,0);
	ShakeOffset = vect(0,0,0);

	// The weapon selector does not outlive the pawn it was opened for: it came back with the respawn and took the first shot
	bIsInWeaponUI = false;

	// the third person camera starts afresh behind the new body
	bTPValid = false;
	bTPDeathView = false;
	ShowTPBody();

	// ChangeCamDist saves the distance, but nothing put it to use again on the next map
	if (SavedBehindDistFactor > 0 && BehindDistFactor != SavedBehindDistFactor)
	{
		BehindDistFactor = SavedBehindDistFactor;
		if (Role < ROLE_Authority)
			ServerCamDist(SavedBehindDistFactor);
	}

	Super.ClientRestart(NewPawn);
}

exec simulated function ChangeCamDist(float F)
{
	SavedBehindDistFactor = F;
	
	SaveConfig();

	BehindDistFactor = F;
	if (Role < ROLE_Authority)
		ServerCamDist(SavedBehindDistFactor);
}

function ServerCamDist(float F)
{
	BehindDistFactor = F;
}

//===========================================================================
// Third person on foot
//
// Behind view on foot follows the player's choice (BC_ThirdPersonSettings),
// and first person while the sights are up if they like. Each change is
// made here and told to the server, which has to know: BW's aim and recoil
// work differently in behind view (AimComponent, RecoilComponent).
//===========================================================================

// The view the player wants on foot now
simulated function bool WantsThirdPerson()
{
	local BallisticWeapon BW;

	if (!class'BC_ThirdPersonSettings'.default.bThirdPerson || bTPRefused)
		return false;
	BW = BallisticWeapon(Pawn.Weapon);
	return !class'BC_ThirdPersonSettings'.default.bSightsFirstPerson || BW == None || (!BW.bScopeView && BW.SightingState == SS_None);
}

event PlayerTick(float DeltaTime)
{
	// a body hidden for the frame just drawn is seen again by the game before anything else happens (see HideTPBody)
	ShowTPBody();

	Super.PlayerTick(DeltaTime);

	// The end of a match or round has a camera of its own: everyone gets behind view, and the winner's view target
	// is their own pawn
	if (!bOldBehindView && IsLocalViewer() && Pawn != None && ViewTarget == Pawn && Vehicle(Pawn) == None && Pawn.Health > 0
		&& !IsInState('GameEnded') && !IsInState('RoundEnded') && bBehindView != WantsThirdPerson())
		SetFootBehindView(!bBehindView);
}

simulated function SetFootBehindView(bool B)
{
	bBehindView = B;
	bTPValid = false;
	ViewTarget.POVChanged(self, true);
	if (Role < ROLE_Authority)
		ServerSetBehindView(B);
	else if (B && !BehindViewAllowed())
		ClientBehindViewRefused();
}

function ServerSetBehindView(bool B)
{
	if (B && !BehindViewAllowed())
	{
		bBehindView = false;
		ClientBehindViewRefused();
		return;
	}
	bBehindView = B;
}

// The same as the engine's own behind view commands ask
function bool BehindViewAllowed()
{
	return Level.NetMode == NM_Standalone || bDemoOwner || Level.Game.bAllowBehindView || PlayerReplicationInfo.bAdmin || IsA('Admin');
}

function ClientBehindViewRefused()
{
	bTPRefused = true;
	if (bBehindView && Pawn != None && ViewTarget == Pawn)
	{
		bBehindView = false;
		ViewTarget.POVChanged(self, true);
	}
	ClientMessage(ThirdPersonRefusedText, 'CriticalEvent');
}

// The behind view key (ToggleBehindView) switches the camera on foot for good, kept with the settings, also while waiting
// to respawn (when it moves the camera round the body as well). In a vehicle, for a spectator and when looking through
// something else (a guided rocket) it works as it did
exec function ToggleBehindView()
{
	if (bOldBehindView || Vehicle(Pawn) != None || (Pawn != None && ViewTarget != Pawn) || PlayerReplicationInfo == None
		|| PlayerReplicationInfo.bOnlySpectator)
	{
		Super.ToggleBehindView();
		return;
	}
	class'BC_ThirdPersonSettings'.default.bThirdPerson = !class'BC_ThirdPersonSettings'.default.bThirdPerson;
	class'BC_ThirdPersonSettings'.static.StaticSaveConfig();
	bTPRefused = false;
	if (Pawn == None)
		Super.ToggleBehindView();
}

exec function SwapShoulder()
{
	// straight behind there is no shoulder to swap: the next camera place goes on the other one
	if (class'BC_ThirdPersonSettings'.default.Side == 0)
		bTPLeftShoulder = !bTPLeftShoulder;
	class'BC_ThirdPersonSettings'.default.Side = -class'BC_ThirdPersonSettings'.default.Side;
	class'BC_ThirdPersonSettings'.static.StaticSaveConfig();
}

// The camera moves to the next of the menu's camera places (Close, Shoulder, Far, then Close again), on the shoulder in
// use, easing there in TP_BLEND seconds. From a place of the player's own it goes to Shoulder. Kept with the settings
exec function NextCameraPosition()
{
	local int i;
	local float Side;

	i = class'BC_ThirdPersonSettings'.static.CurrentPlace();
	if (i < 0)
		i = 1;
	else
		i = (i + 1) % ArrayCount(class'BC_ThirdPersonSettings'.default.Places);

	if (class'BC_ThirdPersonSettings'.default.Side != 0)
		bTPLeftShoulder = class'BC_ThirdPersonSettings'.default.Side < 0;
	Side = class'BC_ThirdPersonSettings'.default.Places[i].Side;
	if (bTPLeftShoulder)
		Side = -Side;

	TPFromDistance = TPCameraDistance();
	TPFromHeight = TPCameraHeight();
	TPBlendStart = Level.TimeSeconds;

	class'BC_ThirdPersonSettings'.default.Distance = class'BC_ThirdPersonSettings'.default.Places[i].Distance;
	class'BC_ThirdPersonSettings'.default.Height = class'BC_ThirdPersonSettings'.default.Places[i].Height;
	class'BC_ThirdPersonSettings'.default.Side = Side;
	class'BC_ThirdPersonSettings'.static.StaticSaveConfig();
}

// From the place the camera was at to the place in the settings, smoothly, over TP_BLEND seconds of real time after a
// change of place (NextCameraPosition). The menu's changes are taken at once
simulated function float TPEase(float From, float To)
{
	local float A;

	A = (Level.TimeSeconds - TPBlendStart) / (TP_BLEND * Level.TimeDilation);
	if (A < 0 || A >= 1)
		return To;
	return From + (To - From) * A * A * (3 - 2 * A);
}

simulated function float TPCameraDistance()
{
	return TPEase(TPFromDistance, class'BC_ThirdPersonSettings'.default.Distance);
}

simulated function float TPCameraHeight()
{
	return TPEase(TPFromHeight, class'BC_ThirdPersonSettings'.default.Height);
}

function WeaponShakeView
(
	vector shRotMag, vector shRotRate,float shRotTime,
    vector shOffsetMag, vector shOffsetRate, float shOffsetTime
)
{
	if ( bWeaponViewShake || class'BallisticGameStyles'.static.GetReplicatedStyle().default.bForceViewShake )
		ShakeView(shRotMag * (1.0 - ZoomLevel), shRotRate, shRotTime, shOffsetMag * (1.0 - ZoomLevel), shOffsetRate, shOffsetTime);
}


simulated function bool CheckInventoryChange()
{
	local Inventory inv;
	local int i;

	for (Inv=Pawn.Inventory; Inv!=None; Inv=Inv.Inventory)
		i++;
	if (i != InventoryLength)
	{
		InventoryLength = i;
		return true;
	}
	return false;
}

simulated function RenderOverlays(Canvas C)
{
	// The pawn draws the screen flash right after the weapon. If it did not get to (a HUD or pawn that skips DrawHUD),
	// draw it here, over the HUD as well, rather than not at all.
	if (bFlashHidden && bOwnFlash && !bFlashDrawn)
		DrawScreenFlash(C);
	bFlashDrawn = false;

	super.RenderOverlays(C);
	if (bIsInWeaponUI)
		DrawWeaponUI(C);
    DrawPendingScreenBlood(C);

	// The HUD has drawn: give it its crosshair setting back, see BallisticWeapon.HideStockCrosshair
	class'BallisticWeapon'.static.RestoreStockCrosshair(MyHud);
}

//YoYoBatty:
//Draw any pending screen blood effects, essentially calls canvas drawactor, the same way inventory/weapons are drawn, so screen blood isn't in front of the weapon...
simulated function DrawPendingScreenBlood(Canvas C)
{
    local int i;

    if (PendingScreenBlood.Length == 0)
        return;

    for (i = PendingScreenBlood.Length - 1; i >= 0; i--)
    {
        if (PendingScreenBlood[i] == None || PendingScreenBlood[i].bDeleteMe)
        {
            PendingScreenBlood.Remove(i, 1);
            continue;
        }
        C.DrawActor(PendingScreenBlood[i], false, false);
    }
}
//This is called by BloodMan_Bullet when a hit is detected that should spawn screen blood
simulated function DrawCanvasScreenBlood(class<Actor> SpawnClass, optional actor SpawnOwner, optional vector SpawnLocation, optional rotator SpawnRotation)
{
    local Actor E;

    if (Level.NetMode == NM_DedicatedServer || SpawnClass == None)
        return;

    E = Spawn(SpawnClass, SpawnOwner, , SpawnLocation, SpawnRotation);
    if (E != None)
    {
        E.bHidden = false;
        PendingScreenBlood[PendingScreenBlood.Length] = E; // We add the screen blood actor to a list so we can draw it later
    }
}

// Draw Weapon selection UI
simulated function DrawWeaponUI(Canvas C)
{
    local int i, j;
    local float ScaleFactor, XS, YS, IconXSize, IconYSize, OutXSize, SmoothPulsePhase, XL,YL, YLC;
    local string ammoTxt;

    if(Pawn == none)
        return;

    if (CheckInventoryChange())
        ListItems();

    IconPulsePhase = Class'BUtil'.static.LoopFloat(IconPulsePhase, (Level.TimeSeconds-LastUIDrawTime)*2, 1, 0);
    if (IconPulsePhase > 0.5)
        SmoothPulsePhase = Smerp(IconPulsePhase*2-1, 1, 0);
    else
        SmoothPulsePhase = Smerp(IconPulsePhase*2, 0, 1);

    ScaleFactor = FMin(float(C.SizeX)/2200, float(C.SizeY)/1800) * Class'HUD'.default.HudScale;
//  ScaleFactor = float(C.SizeX) / 1600 * Class'UD'.default.HudScale;
    XS = 128*ScaleFactor; YS = 64*ScaleFactor;
    LastUIDrawTime = Level.TimeSeconds;
    if (C.Style != 5)
        C.Style = 5;

    for (i=0;i<10;i++)
    {
        // Draw list of numbers down left side of screen
        C.SetPos((4*ScaleFactor), (188 + 96*i)*ScaleFactor);
        C.SetDrawColor(255, 255, 255);
        C.Font = Class'BallisticWeapon'.static.GetFontSizeIndex(C, -3 + int(2 * Class'HUD'.default.HudScale));

        // Well, only draw the list numbers if there are any items in it
        C.DrawColor.A = Class'HUD'.default.HudOpacity;

        if(WeaponGroups[i].Items.length < 1)
            C.SetDrawColor(0, 0, 0, Class'HUD'.default.HudOpacity);

        if(WeaponGroups[i].Items.length > 0 || !Class'HUD'.default.bSmallWeaponBar)
            C.DrawText(GroupNames[i], false);

        for (j=0;j<WeaponGroups[i].Items.length;j++)
        {
            if (WeaponGroups[i].Items[j] == None)
                continue;
            // Draw background behind each icon. Color shows status of that item
            C.SetPos((96+132*j)*ScaleFactor, (160 + 96*i)*ScaleFactor);
            if (Weapon(WeaponGroups[i].Items[j]) != None && !Weapon(WeaponGroups[i].Items[j]).HasAmmo())
                C.SetDrawColor(255, 0, 0);
            else if (BallisticWeapon(WeaponGroups[i].Items[j]) != None && !BallisticWeapon(WeaponGroups[i].Items[j]).HasAmmoLoaded(255))
                C.SetDrawColor(255, 128, 0);
            else
                C.SetDrawColor(0, 0, 255);
            if (Weapon(WeaponGroups[i].Items[j]) != None && Weapon(WeaponGroups[i].Items[j]).ClientState != WS_Hidden)
                C.DrawColor.G = Min(255, C.DrawColor.G+128);
            if (i == WGroup && j == WItem)
            {
                C.DrawColor.R = Min(255, C.DrawColor.R+96);
                C.DrawColor.G = Min(255, C.DrawColor.G+96);
                C.DrawColor.B = Min(255, C.DrawColor.B+96);
            }
            C.DrawTileStretched(Texture'BW_Core_WeaponTex.UI.WeaponUIFrame', XS, YS);

            // Draw the icons. Don't draw highlighted icon now though.
            // Draw the background above the selection text, its easier to catch for the eye after all
            if (i == WGroup && j == WItem)
            {
                /*
                C.SetPos( (C.ClipX/2) - (XS/2), C.ClipY*0.8-YL*1.5-YS);
                C.DrawTileStretched(Texture'BW_Core_WeaponTex.UI.WeaponUIFrame', XS, YS);
                */
                continue;
            }
            C.SetDrawColor(255, 255, 255);
            if (BallisticWeapon(WeaponGroups[i].Items[j]) != None && BallisticWeapon(WeaponGroups[i].Items[j]).BigIconMaterial != None)
            {
                C.SetPos((96+132*j)*ScaleFactor, (160 + 96*i)*ScaleFactor);
                C.DrawTile(BallisticWeapon(WeaponGroups[i].Items[j]).BigIconMaterial,
                XS, YS, 0, 0, 512, 256);
            }
            else if (WeaponGroups[i].Items[j].IconMaterial != None)
            {
                IconXSize = WeaponGroups[i].Items[j].IconCoords.X2 - WeaponGroups[i].Items[j].IconCoords.X1;
                IconYSize = WeaponGroups[i].Items[j].IconCoords.Y2 - WeaponGroups[i].Items[j].IconCoords.Y1;
                OutXSize = YS*(IconXSize / IconYSize);
                C.SetPos((96+132*j)*ScaleFactor+XS/2-OutXSize/2, (160 + 96*i)*ScaleFactor);

                C.DrawTile(WeaponGroups[i].Items[j].IconMaterial, OutXSize, YS,
                WeaponGroups[i].Items[j].IconCoords.X1, WeaponGroups[i].Items[j].IconCoords.Y1,
                IconXSize, IconYSize);
            }
            else
            {
                C.SetPos((96+132*j)*ScaleFactor, (160 + 96*i)*ScaleFactor);
                C.DrawTile(Texture'BW_Core_WeaponTex.Icons.BigIcon_NA', XS, YS, 0,0,512,256);
            }
        }
    }
    if (WeaponGroups[WGroup].Items.length > WItem && WeaponGroups[WGroup].Items[WItem] != None)
    {
        C.Font = Class'BallisticWeapon'.static.GetFontSizeIndex(C, int(2 * Class'HUD'.default.HudScale));
        C.Strlen(WeaponGroups[WGroup].Items[WItem].ItemName,XL,YL);

        C.SetDrawColor(255, 255, 255);
        // Draw icon for highlighted item big and draw it last so it's drawn over everything else
        if (BallisticWeapon(WeaponGroups[WGroup].Items[WItem]) != None && BallisticWeapon(WeaponGroups[WGroup].Items[WItem]).BigIconMaterial != None)
        {

            XS = 192 + 128 * 0.8;
            YS = 96 + 64 * 0.8;

            C.SetPos( (C.ClipX/2) - (XS/2)*ScaleFactor, C.ClipY*0.8-YL*3.0);
            C.DrawTile(BallisticWeapon(WeaponGroups[WGroup].Items[WItem]).BigIconMaterial,XS*ScaleFactor, YS*ScaleFactor, 0, 0, 512, 256);

            XS = 192 + 128 * SmoothPulsePhase;
            YS = 96 + 64 * SmoothPulsePhase;

            C.SetPos(((160 + 132*WItem) - XS/2)*ScaleFactor, ((192 + 96*WGroup) - YS/2.5)*ScaleFactor);
            C.DrawTile(BallisticWeapon(WeaponGroups[WGroup].Items[WItem]).BigIconMaterial,XS*ScaleFactor, YS*ScaleFactor, 0, 0, 512, 256);

        }
        else if (WeaponGroups[WGroup].Items[WItem].IconMaterial != None)
        {
            IconXSize = WeaponGroups[WGroup].Items[WItem].IconCoords.X2 - WeaponGroups[WGroup].Items[WItem].IconCoords.X1;
            IconYSize = WeaponGroups[WGroup].Items[WItem].IconCoords.Y2 - WeaponGroups[WGroup].Items[WItem].IconCoords.Y1;

            YS = 96 + 64 * SmoothPulsePhase;

            OutXSize = YS*(IconXSize / IconYSize);
            C.SetPos(((160 + 132*WItem) - OutXSize/2)*ScaleFactor, ((192 + 96*WGroup) - YS/2.5)*ScaleFactor);

            C.DrawTile(WeaponGroups[WGroup].Items[WItem].IconMaterial, OutXSize*ScaleFactor, YS*ScaleFactor,
            WeaponGroups[WGroup].Items[WItem].IconCoords.X1, WeaponGroups[WGroup].Items[WItem].IconCoords.Y1, IconXSize, IconYSize);

        }
        else
        {
            XS = 192 + 128 * SmoothPulsePhase;
            YS = 96 + 64 * SmoothPulsePhase;

            C.SetPos(((160 + 132*WItem) - XS/2)*ScaleFactor, ((192 + 96*WGroup) - YS/2.5)*ScaleFactor);
            C.DrawTile(Texture'BW_Core_WeaponTex.Icons.BigIcon_NA', XS*ScaleFactor, YS*ScaleFactor, 0, 0, 512, 256);
        }

        // Draw name of highlighted item
        C.Font = Class'BallisticWeapon'.static.GetFontSizeIndex(C, int(2 * Class'HUD'.default.HudScale));
        C.SetPos( (C.ClipX/2) - (XL/2), C.ClipY*0.8-YL);
        C.DrawText(WeaponGroups[WGroup].Items[WItem].ItemName);

        if(!Class'HUD'.default.bShowWeaponInfo)
            return;

        YLC = YL;

        // Draw ammo for highlighted item
        if (BallisticWeapon(WeaponGroups[WGroup].Items[WItem]) != None && !BallisticWeapon(WeaponGroups[WGroup].Items[WItem]).bNoMag)
        {
            ammoTxt = "Mag: "$BallisticWeapon(WeaponGroups[WGroup].Items[WItem]).MagAmmo$" / Total: "$ BallisticWeapon(WeaponGroups[WGroup].Items[WItem]).AmmoAmount(0);

            C.Font = Class'BallisticWeapon'.static.GetFontSizeIndex(C, -3 + int(2 * Class'HUD'.default.HudScale));
            C.Strlen(ammoTxt,XL,YL);
            C.SetPos( (C.ClipX/2) - (XL/2), C.ClipY*0.8-YL*2.0+YLC);
            C.DrawText(ammoTxt);
        }
        else if (Weapon(WeaponGroups[WGroup].Items[WItem]) != None)
        {
            ammoTxt = "Total: "$ Weapon(WeaponGroups[WGroup].Items[WItem]).AmmoAmount(0);

            C.Font = Class'BallisticWeapon'.static.GetFontSizeIndex(C, -3 + int(2 * Class'HUD'.default.HudScale));
            C.Strlen(ammoTxt,XL,YL);
            C.SetPos( (C.ClipX/2) - (XL/2), C.ClipY*0.8-YL*2.0+YLC);
            C.DrawText(ammoTxt);
        }
    }

	/*
    //Draw name of highlighted item
    //C.Font = Class'BallisticWeapon'.static.GetFontSizeIndex(C, -4 + int(2 * Class'HUD'.default.HudScale));
    OutXSize=0;
    for (i=0;i<4;i++)
    {
        C.TextSize(WeapUIHelp[i], XS, YS);
        if (XS > OutXSize)
            OutXSize = XS;
    }
    OutXSize *= 1.1;
    C.SetDrawColor(0, 255, 0);
    C.SetPos(C.ClipX - OutXSize, 320*ScaleFactor);
    C.DrawText(WeapUIHelp[0], true);
    C.SetPos(C.ClipX - OutXSize, 352*ScaleFactor);
    C.DrawText(WeapUIHelp[1], true);
    C.SetPos(C.ClipX - OutXSize, 384*ScaleFactor);
    C.DrawText(WeapUIHelp[2], true);
    C.SetPos(C.ClipX - OutXSize, 416*ScaleFactor);
    C.DrawText(WeapUIHelp[3], true);
	*/
}

// Weapon group key pressed
exec function SwitchWeapon(byte F)
{
	local int i;
	local byte G;

	// Azarael - allow quick melee and xloc weapon switching even when the menu is on. Should also work to allow porting to next objective in Assault gametype

	if (UnrealPawn(Pawn) == None || (!class'BallisticPlayer'.default.bUseWeaponUI && !bIsInWeaponUI) || (BallisticWeapon(Pawn.Weapon) != None && BallisticWeapon(Pawn.Weapon).bRedirectSwitchToFiremode) || F == 1 || F == 10)
	{
		super.SwitchWeapon(F);
		return;
	}

	G = F;
	
	if (F == 0)
		F = 9;
	else if (F < 10)
		F--;

	if (bIsInWeaponUI)
	{
		if (F != WGroup)
		{
			ClientPlaySound(WeapUIChange);
			WGroup = F;
			WItem = 0;
		}
		else
		{
			ClientPlaySound(WeapUICycle);
			WItem++;
			if (WItem >= WeaponGroups[WGroup].Items.length)
				WItem = 0;
		}
	}

	else
	{
		//Azarael - bypass weapon UI with direct switch if there is only one weapon in the group.
		ListItems();
		if (WeaponGroups[F].Items.length == 1)
		{
			super.SwitchWeapon(G);
			return;
		}
		ClientPlaySound(WeapUIEnter);
		LastUIDrawTime = Level.TimeSeconds;
		bIsInWeaponUI = true;
		WGroup = F;
		if (Pawn.Weapon != None && ( (Pawn.Weapon.InventoryGroup == 0 && F==9) || (Pawn.Weapon.InventoryGroup-1 == F) ))
		{
			for(i=0;i<WeaponGroups[WGroup].Items.length-1;i++)
				if (WeaponGroups[WGroup].Items[i] == Pawn.Weapon)
				{
					WItem=i+1;
					return;
				}
		}
		WItem = 0;
	}
}
// One step along the list. Past either end of a group it goes on to the next group that has weapons in it
function WeapUIStep(int Dir)
{
	local int OldGroupNum;

	WItem += Dir;
	if (WItem >= 0 && WItem < WeaponGroups[WGroup].Items.length)
		return;

	OldGroupNum = WGroup;
	WGroup = class'BUtil'.static.Loop(WGroup, Dir, 10, 0);
	while (WGroup != OldGroupNum && WeaponGroups[WGroup].Items.length < 1)
		WGroup = class'BUtil'.static.Loop(WGroup, Dir, 10, 0);
	if (Dir > 0)
		WItem = 0;
	else
		WItem = Max(0, WeaponGroups[WGroup].Items.length-1);
}
// The gun in the other hand of a pair comes along with the one in hand. It is nothing to cycle to
function bool WeapUIOnOtherGun()
{
	local BallisticHandgun HG;

	if (Pawn == None)
		return false;
	HG = BallisticHandgun(Pawn.Weapon);
	return HG != None && HG.OtherGun != None && WItem < WeaponGroups[WGroup].Items.length && WeaponGroups[WGroup].Items[WItem] == HG.OtherGun;
}
// Cycle back through list
exec function PrevWeapon()
{
	local int i;

	if (UnrealPawn(Pawn) == None || (!class'BallisticPlayer'.default.bUseWeaponUI && !bIsInWeaponUI) || (BallisticWeapon(Pawn.Weapon) != None && BallisticWeapon(Pawn.Weapon).bRedirectSwitchToFiremode))
	{
		super.PrevWeapon();
		return;
	}

    if ( Level.Pauser != None )
        return;
    if (!bIsInWeaponUI && Pawn != None && Pawn.Weapon != None && BallisticWeapon(Pawn.Weapon) != None && BallisticWeapon(Pawn.Weapon).AllowWeapPrevUI())
    {
		ClientPlaySound(WeapUIEnter);
		ListItems();
		LastUIDrawTime = Level.TimeSeconds;
		bIsInWeaponUI = true;
		WGroup = Pawn.Weapon.InventoryGroup;
		if (WGroup == 0)
			WGroup = 9;
		else if (WGroup < 10)
			WGroup--;
		WItem = 0;
		// Up to the last one: second guns of a kind are moved to the end of their group
		for(i=0;i<WeaponGroups[WGroup].Items.length;i++)
			if (WeaponGroups[WGroup].Items[i] == Pawn.Weapon)
			{
				WItem=i;
				break;
			}
    }
    if (bIsInWeaponUI)
    {
		ClientPlaySound(WeapUICycle);
		WeapUIStep(-1);
		if (WeapUIOnOtherGun())
			WeapUIStep(-1);
    }
	else
		super.PrevWeapon();
}
// Cycle forward through list
exec function NextWeapon()
{
	local int i;

	if (UnrealPawn(Pawn) == None || (!class'BallisticPlayer'.default.bUseWeaponUI && !bIsInWeaponUI) || (BallisticWeapon(Pawn.Weapon) != None && BallisticWeapon(Pawn.Weapon).bRedirectSwitchToFiremode))
	{
		super.NextWeapon();
		return;
	}

    if ( Level.Pauser != None )
        return;
    if (!bIsInWeaponUI && Pawn != None && Pawn.Weapon != None && BallisticWeapon(Pawn.Weapon) != None && BallisticWeapon(Pawn.Weapon).AllowWeapNextUI())
    {
		ClientPlaySound(WeapUIEnter);
		ListItems();
		LastUIDrawTime = Level.TimeSeconds;
		bIsInWeaponUI = true;
		WGroup = Pawn.Weapon.InventoryGroup;
		if (WGroup == 0)
			WGroup = 9;
		else if (WGroup < 10)
			WGroup--;
		WItem = 0;
		// Up to the last one: second guns of a kind are moved to the end of their group
		for(i=0;i<WeaponGroups[WGroup].Items.length;i++)
			if (WeaponGroups[WGroup].Items[i] == Pawn.Weapon)
			{
				WItem=i;
				break;
			}
    }
    if (bIsInWeaponUI)
    {
		ClientPlaySound(WeapUICycle);
		WeapUIStep(1);
		if (WeapUIOnOtherGun())
			WeapUIStep(1);
    }
	else
		super.NextWeapon();
}

exec function GetLoadoutWeapon(byte Slot)
{
	GetWeaponOrSubclass(LastLoadoutClasses[Slot]);
}

exec function GetWeaponOrSubclass(class<Weapon> NewWeaponClass )
{
    local Inventory Inv;

    if ( (Pawn == None) || (Pawn.Inventory == None) || (NewWeaponClass == None) )
        return;

    if ( (Pawn.Weapon != None) && (Pawn.Weapon.Class == NewWeaponClass) && (Pawn.PendingWeapon == None) )
    {
        Pawn.Weapon.Reselect();
        return;
    }

    if ( Pawn.PendingWeapon != None && Pawn.PendingWeapon.bForceSwitch )
        return;
		
	Inv = Pawn.FindInventoryType(NewWeaponClass);
	
	if (Inv == None)
		return;

	Pawn.PendingWeapon = Weapon(Inv);
	if ( !Pawn.PendingWeapon.HasAmmo() )
	{
		ClientMessage( Pawn.PendingWeapon.ItemName$Pawn.PendingWeapon.MessageNoAmmo );
		Pawn.PendingWeapon = None;
		return;
	}
	if (Pawn.Weapon != None)
		Pawn.Weapon.PutDown();
	else
		Pawn.ChangedWeapon();
	return;
}

exec function ToggleMainWeapons()
{
	if (Pawn == None || Pawn.Weapon == None)
		return;
	
	if (LastLoadoutClasses[2] == Pawn.Weapon.Class)
		GetWeaponOrSubclass (LastLoadoutClasses[3]);
	else GetWeaponOrSubclass(LastLoadoutClasses[2]);
}

// Switch to chosen weapon
function WeapUIFire(float F)
{
	if (WeaponGroups[WGroup].Items.length > WItem && WeaponGroups[WGroup].Items[WItem] != None)
	{
		ClientPlaySound(WeapUIUse);
		bFire = 0;
		SetWeapon(Weapon(WeaponGroups[WGroup].Items[WItem]));
	}
	else
		ClientPlaySound(WeapUIFail);
	bIsInWeaponUI = false;
}
// Close UI, don't switch weapon
function WeapUIAltFire(float F)
{
	ClientPlaySound(WeapUIExit);
	bAltFire = 0;
	bIsInWeaponUI = false;
}
// Make sorted lists of all available weapons
function ListItems()
{
	local int i, j, G;
	local inventory Inv;

	for (i=0;i<11;i++)
		WeaponGroups[i].Items.length = 0;

	// Go through inventory and assemble list of weapons
	Inv = Pawn.Inventory;
	for (Inv=Pawn.Inventory;Inv!=None;Inv=Inv.inventory)
	{
		if (Weapon(Inv) != None)
		{
			G = Weapon(Inv).InventoryGroup;
			if (G == 0)
				G = 9;
			else if (G < 10)
				G--;
			for (j=0; j < WeaponGroups[G].Items.length; j++)
				if (Weapon(Inv).Priority > Weapon(WeaponGroups[G].Items[j]).Priority)
				{
					WeaponGroups[G].Items.Insert(j, 1);
					WeaponGroups[G].Items[j] = Inv;
					break;
				}
			if (j >= WeaponGroups[G].Items.length)
				WeaponGroups[G].Items[WeaponGroups[G].Items.length] = Inv;
		}
	}
	// Put duplicates at the end
	for (i=0;i<11;i++)
	{
		for (j=1;j<WeaponGroups[i].Items.length-1;j++)
			if (WeaponGroups[i].Items[j].class == WeaponGroups[i].Items[j-1].class)
			{
				WeaponGroups[i].Items[WeaponGroups[i].Items.length] = WeaponGroups[i].Items[j];
				WeaponGroups[i].Items.Remove(j,1);
				j--;
			}
	}
	// Key text for groups
	for (i=0;i<11;i++)
	{
		if (i == 9)
			j=0;
		else if (i > 9)
			j=i;
		else
			j = i+1;
		GroupNames[i] = class'Gameinfo'.static.GetKeyBindName("switchweapon"@j, self) $ ".";
	}
}

// Fire pressed. We need fire input for the weapon UI
exec function Fire ( optional float F )
{
    if ( Level.Pauser == PlayerReplicationInfo  || !bIsInWeaponUI)
		Super.Fire(F);
	else
	{
		WeapUIFire (F);
		bFire=0;
	}
}
exec function AltFire ( optional float F )
{
    if ( Level.Pauser == PlayerReplicationInfo || !bIsInWeaponUI)
		Super.AltFire(F);
	else
	{
		WeapUIAltFire (F);
		bAltFire=0;
	}
}
// New weapon changeing command. GetWeapon() only changed to a weapon of a class and didn't have enough power
exec function SetWeapon(Weapon NewWeapon)
{
    if ( Pawn == None || Pawn.Inventory == None || NewWeapon == None )
        return;

    if ( Pawn.Weapon != None && Pawn.Weapon == NewWeapon && Pawn.PendingWeapon == None )
    {
        Pawn.Weapon.Reselect();
        return;
    }

    if ( Pawn.PendingWeapon != None && Pawn.PendingWeapon.bForceSwitch )
        return;

	Pawn.PendingWeapon = NewWeapon;
	if (Pawn.Weapon != None)
		Pawn.Weapon.PutDown();
	else
		Pawn.ChangedWeapon();
}

// A dual wielder throws the gun in the other hand and keeps the one in hand (BallisticHandgun.DropFrom); the engine's
// version then switched to the best weapon as if the hands were empty
function ServerThrowWeapon()
{
	local Vector TossVel;

	if (Pawn != None && BallisticHandgun(Pawn.Weapon) != None && BallisticHandgun(Pawn.Weapon).IsMaster() && Pawn.CanThrowWeapon())
	{
		TossVel = Vector(GetViewRotation());
		TossVel = TossVel * ((Pawn.Velocity Dot TossVel) + 500) + Vect(0,0,250);
		Pawn.TossWeapon(TossVel);
		return;
	}
	Super.ServerThrowWeapon();
}

// The server's "take out your best weapon" (and some weapons' own, when they are used up): only the best, never the
// key's next best. When the last grenade goes, its owner's machine has switched to the best weapon itself by the time
// the server's call arrives; taken as the key, that call put the weapon down again in the middle of its bring up, for
// the grenade that was going, and cut off the cocking of a weapon brought up uncocked
function ClientSwitchToBestWeapon()
{
	bBestWeaponAsked = true;
	SwitchToBestWeapon();
	bBestWeaponAsked = false;
}

// Subclaseed to switch to next best weapon when already holding best weapon
exec function SwitchToBestWeapon()
{
	local float rating;
	local Weapon Lowered;
	local byte OldPriority;

	if ( Pawn == None || Pawn.Inventory == None )
		return;

    if ( (Pawn.PendingWeapon == None) )
    {
    	// Give current weapon low priority (the key only)
    	if (Pawn.Weapon != None && !bBestWeaponAsked && level.TimeSeconds - Pawn.SpawnTime > 3)
		{
			Lowered = Pawn.Weapon;
			OldPriority = Lowered.default.Priority;
			Lowered.default.Priority = 0;
		}
		// Now find the best weapon...
	    Pawn.PendingWeapon = Pawn.Inventory.RecommendWeapon(rating);
    	// Restore its old priority (the class's own: a used up weapon's Priority reads 25, see BallisticWeapon.RateSelf)
    	if (Lowered != None)
			Lowered.default.Priority = OldPriority;

	    if ( Pawn.PendingWeapon == Pawn.Weapon )
		    Pawn.PendingWeapon = None;
	    if ( Pawn.PendingWeapon == None )
    		return;
    }
	StopFiring();

	if ( Pawn.Weapon == None )
		Pawn.ChangedWeapon();
	else if ( Pawn.Weapon != Pawn.PendingWeapon )
		Pawn.Weapon.PutDown();
}

// Command to access the ballistic config menu
exec simulated function Ballistic()
{
	ClientOpenMenu("BallisticProV55.ConfigMenu_Preferences");
}

// Weapon stats
exec simulated function Manual()
{
	ClientOpenMenu ("BallisticProV55.GameMenu_WeaponStats");
}

exec simulated function BWManual()
{
	Manual();
}

exec simulated function BWStats()
{
	Manual();
}

// Weapon stats
exec simulated function Stats()
{
	Manual();
}

// Cheat to get all BW weapons...

exec simulated function Reloaded()
{
	ServerReloaded(-1);
}

exec simulated function GiveWeapons(int Group)
{
	ServerReloaded(Group);
}

final function ServerReloaded(optional int Group)
{
	local class<Weapon> Weap;
	local Inventory Inv;
	local int i;
	local array<CacheManager.WeaponRecord> Recs;

	if ((Level.Netmode != NM_Standalone && !PlayerReplicationInfo.bAdmin) || Pawn == None || Vehicle(Pawn) != None)
		return;

	class'CacheManager'.static.GetWeaponList(Recs);
	for (i=0;i<Recs.Length;i++)
	{
		if (!class'BC_WeaponInfoCache'.static.AutoWeaponInfo(Recs[i].ClassName).bIsBW || (Group != -1 && class'BC_WeaponInfoCache'.static.AutoWeaponInfo(Recs[i].ClassName).InventoryGroup != Group))
			continue;
		Weap = class<Weapon>(DynamicLoadObject(Recs[i].ClassName, class'Class'));
		if (Weap != None && ClassIsChildOf(Weap, class'BallisticWeapon'))
			Pawn.GiveWeapon(Recs[i].ClassName);
	}
	class'BC_WeaponInfoCache'.static.EndSession();

	for(Inv=Pawn.Inventory; Inv!=None; Inv=Inv.Inventory)
		if (Weapon(Inv)!=None)
			Weapon(Inv).SuperMaxOutAmmo();
}

simulated event PlayerCalcView(out actor ViewActor, out vector CameraLocation, out rotator CameraRotation)
{
    local Pawn DeadTarget;

    DeadTarget = Pawn(ViewTarget);
    if (Pawn == None && DeadTarget != None && !DeadTarget.bDeleteMe && DeadTarget.Health <= 0)
        SetLocation(DeadTarget.Location);

	ShowTPBody();
	if (TPDeathView(ViewActor, CameraLocation, CameraRotation))
		return;

    Super.PlayerCalcView(ViewActor, CameraLocation, CameraRotation);

	// what the player was last seen through, alive on foot, says which camera a death keeps (TPDeathView). Not from the call
	// to CalcThirdPersonView: the engine hands back this frame's view when asked again in the same frame
	if (Pawn != None && ViewTarget == Pawn && Pawn.Health > 0)
	{
		bTPShown = UsesTPCamera();
		if (bTPShown)
			TPDeathRotation = Rotation;
		if (bTPShown && ViewActor == Pawn)
			HideTPBody(CameraLocation);
	}

	// A wall run tilts the first person view away from the wall. Only the view: aim goes by Rotation (wall running is commented out)
	//if (!bBehindView && ViewTarget == Pawn && BallisticPawn(Pawn) != None && BallisticPawn(Pawn).ViewRollAmount != 0)
		//CameraRotation.Roll += BallisticPawn(Pawn).ViewRollAmount;
}

// The third person camera on foot is what the player sees (see CalcBehindView)
simulated function bool UsesTPCamera()
{
	return bBehindView && !bOldBehindView && Pawn != None && ViewTarget == Pawn && Pawn.bProjTarget && Vehicle(Pawn) == None;
}

//===========================================================================
// The camera inside the body
//
// A wall right behind the player pulls the camera in, into the body itself,
// and the screen fills with the inside of the model. The body and what it
// carries (the gun in its hands and what is attached to that) are then hidden,
// on this machine only and only while the frame is drawn: PlayerCalcView hides
// them and PlayerTick shows them again before anything else runs. bHidden goes
// to the other players, and the game does not show a hidden player to bots
// (the engine's ShowSelf), so it must not last into the game's own time. On a
// listen server the host's body is never hidden: what the host's machine
// hides there is hidden for everyone.
//===========================================================================
simulated function HideTPBody(vector CameraLocation)
{
	local vector Offset;
	local float Margin;
	local int i, j;

	if (!IsLocalViewer() || Level.NetMode == NM_ListenServer || Pawn.bHidden)
	{
		bTPBodyHidden = false;
		return;
	}

	// within the collision cylinder and a little more, a little more again once hidden so it doesn't flicker at the edge
	Margin = 6;
	if (bTPBodyHidden)
		Margin = 14;
	Offset = CameraLocation - Pawn.Location;
	bTPBodyHidden = VSize(Offset * vect(1,1,0)) < Pawn.CollisionRadius + Margin && Abs(Offset.Z) < Pawn.CollisionHeight + Margin;
	if (!bTPBodyHidden)
		return;

	HideTPActor(Pawn);
	for (i = 0; i < Pawn.Attached.Length; i++)
	{
		if (Pawn.Attached[i] == None)
			continue;
		HideTPActor(Pawn.Attached[i]);
		for (j = 0; j < Pawn.Attached[i].Attached.Length; j++)
			HideTPActor(Pawn.Attached[i].Attached[j]);
	}
}

simulated function HideTPActor(Actor A)
{
	// another player standing on this one is attached to it too
	if (A == None || A.bHidden || A.bDeleteMe || (Pawn(A) != None && A != Pawn))
		return;
	A.bHidden = true;
	TPHiddenActors[TPHiddenActors.Length] = A;
}

simulated function ShowTPBody()
{
	local int i;

	for (i = 0; i < TPHiddenActors.Length; i++)
		if (TPHiddenActors[i] != None && !TPHiddenActors[i].bDeleteMe)
			TPHiddenActors[i].bHidden = false;
	if (TPHiddenActors.Length > 0)
		TPHiddenActors.Remove(0, TPHiddenActors.Length);
}

simulated event Destroyed()
{
	ShowTPBody();
	Super.Destroyed();
}

//===========================================================================
// The camera after a death
//
// A player who dies on foot in this camera keeps it: over the shoulder of the
// body, looking where they looked, and the mouse turns it round the body as
// before. Once the body is gone (gibbed), the camera stays where its eyes were.
// It lasts until the respawn, a change of view target (spectating) or the end
// of the match, and the behind view key gives the game's first person view of
// the body as before. A death in first person, in a vehicle or in UT's own
// behind view keeps the game's own death camera.
//===========================================================================
simulated function bool TPDeathView(out actor ViewActor, out vector CameraLocation, out rotator CameraRotation)
{
	local Pawn Body;

	if (IsInState('GameEnded') || IsInState('RoundEnded') || (Pawn != None && Pawn.Health > 0)
		|| (Pawn == None && !IsInState('Dead')))
	{
		bTPDeathView = false;
		return false;
	}
	if (!bTPDeathView)
	{
		if (!TPDeathViewWanted())
			return false;
		bTPDeathView = true;
		// the game's death camera (xPlayer.PawnDied) has turned the view to a camera of its own
		SetRotation(TPDeathRotation);
	}
	if (!bBehindView)
		return false;

	Body = Pawn(ViewTarget);
	if (Body != None && !Body.bDeleteMe && Body.Health <= 0)
	{
		ViewActor = Body;
		TPDeathEye = Body.Location + Body.default.BaseEyeHeight * vect(0,0,1);
	}
	else if (ViewTarget == None || ViewTarget.bDeleteMe || ViewTarget == self)
	{
		if (ViewTarget != self)
			SetViewTarget(self);
		ViewActor = self;
	}
	else
	{
		// looking at someone else now
		bTPDeathView = false;
		return false;
	}

	CalcThirdPersonViewFrom(TPDeathEye, CameraLocation, CameraRotation);
	CacheCalcView(ViewActor, CameraLocation, CameraRotation);
	return true;
}

// The player has just died on foot in this camera: the body is the view target and its last view was the third person
// camera
simulated function bool TPDeathViewWanted()
{
	local Pawn Body;

	Body = Pawn(ViewTarget);
	return bTPShown && bBehindView && !bOldBehindView && IsLocalViewer() && Body != None && !Body.bDeleteMe && Body.Health <= 0
		&& Vehicle(Body) == None && (Pawn == None || Pawn == Body);
}

// The game's death camera turns the view to look down on the body from where there is most room; this one keeps the view
state Dead
{
	function FindGoodView()
	{
		if (!bTPDeathView && !TPDeathViewWanted())
			Super.FindGoodView();
	}
}

//===========================================================================
// Third person camera
//
// Shots leave the eyes where the player looks, as in first person. The camera
// sits behind and beside the eyes and turns in to meet the line of aim
// ThirdPersonFocus ahead; the crosshair is drawn where the shot will land
// (BallisticWeapon.GetCrosshairAim).
//===========================================================================
function CalcBehindView(out vector CameraLocation, out rotator CameraRotation, float Dist)
{
	if (bOldBehindView || ViewTarget != Pawn || Pawn == None || !Pawn.bProjTarget || Vehicle(Pawn) != None)
	{
		Super.CalcBehindView(CameraLocation, CameraRotation, Dist);
		return;
	}
	CalcThirdPersonView(CameraLocation, CameraRotation);
}

simulated function CalcThirdPersonView(out vector CameraLocation, out rotator CameraRotation)
{
	// the eyes without the walk bob; the eye height eases through crouching and steps by itself
	CalcThirdPersonViewFrom(Pawn.Location + Pawn.EyeHeight * vect(0,0,1), CameraLocation, CameraRotation);
}

// The camera behind and beside these eyes (the player's, or the body's after a death: TPDeathView), looking the way the
// player looks
simulated function CalcThirdPersonViewFrom(vector Eye, out vector CameraLocation, out rotator CameraRotation)
{
	local vector WantedLoc, Dir, HitLocation, HitNormal;
	local rotator R;
	local float DT, Want, Free;

	DT = FClamp(Level.TimeSeconds - TPLastTime, 0, 0.1);
	TPLastTime = Level.TimeSeconds;

	if (!bTPValid)
	{
		TPAnchor = Eye;
		TPSide = class'BC_ThirdPersonSettings'.default.Side;
	}
	else
	{
		// smoothing: the camera follows the eyes a little late, never more than 32 units, and never through a wall
		if (class'BC_ThirdPersonSettings'.default.Smoothing > 0)
		{
			TPAnchor += (Eye - TPAnchor) * (1 - Exp(-DT / (0.12 * class'BC_ThirdPersonSettings'.default.Smoothing)));
			if (VSize(TPAnchor - Eye) > 32)
				TPAnchor = Eye + 32 * Normal(TPAnchor - Eye);
			if (Trace(HitLocation, HitNormal, TPAnchor, Eye, false, vect(10,10,10)) != None)
				TPAnchor = HitLocation;
		}
		else
			TPAnchor = Eye;
		// a change of shoulder takes a moment
		TPSide += FClamp(class'BC_ThirdPersonSettings'.default.Side - TPSide, -320 * DT, 320 * DT);
	}

	// back along the line of sight, so looking down lifts the camera; to the side and up on the level
	R.Yaw = Rotation.Yaw + 16384;
	WantedLoc = TPAnchor - TPCameraDistance() * BehindDistFactor * vector(Rotation) + TPSide * vector(R)
		+ TPCameraHeight() * vect(0,0,1);

	// a wall in the way pulls the camera in at once; it goes back out more slowly, except on its way to another place
	// (NextCameraPosition), which has its own easing
	Want = VSize(WantedLoc - TPAnchor);
	if (Want < 1)
		CameraLocation = TPAnchor;
	else
	{
		Dir = (WantedLoc - TPAnchor) / Want;
		if (Trace(HitLocation, HitNormal, WantedLoc, TPAnchor, false, vect(10,10,10)) != None)
			Free = VSize(HitLocation - TPAnchor);
		else
			Free = Want;
		if (!bTPValid || Free < TPDist || Level.TimeSeconds - TPBlendStart < TP_BLEND * Level.TimeDilation)
			TPDist = Free;
		else
			TPDist = FMin(Free, TPDist + 600 * DT);
		CameraLocation = TPAnchor + TPDist * Dir;
	}
	bTPValid = true;

	CameraRotation = rotator(Eye + ThirdPersonFocus * vector(Rotation) - CameraLocation);
}

// Behind view on foot aims where the player looks, as first person does; UT's own and a vehicle's the way the body faces
simulated function rotator GetViewRotation()
{
	if (Pawn != None && bBehindView && (bOldBehindView || Vehicle(Pawn) != None))
		return Pawn.Rotation;
	return Rotation;
}

function rotator AdjustAim(FireProperties FiredAmmunition, vector projStart, int aimerror)
{
    local vector FireDir, AimSpot, HitNormal, HitLocation, OldAim, AimOffset;
    local actor BestTarget;
    local float bestAim, bestDist, projspeed;
    local actor HitActor;
    local bool bNoZAdjust, bLeading;
    local rotator AimRot;

    FireDir = vector(GetViewRotation());
    if ( FiredAmmunition.bInstantHit )
        HitActor = Trace(HitLocation, HitNormal, projStart + 10000 * FireDir, projStart, true);
    else
        HitActor = Trace(HitLocation, HitNormal, projStart + 4000 * FireDir, projStart, true);
    if ( (HitActor != None) && HitActor.bProjTarget )
    {
        BestTarget = HitActor;
        bNoZAdjust = true;
        OldAim = HitLocation;
        BestDist = VSize(BestTarget.Location - Pawn.Location);
    }
    else
    {
        if (Level.Game == None)
            return GetViewRotation();
        // adjust aim based on FOV
        bestAim = 0.90;
        if ( (Level.NetMode == NM_Standalone) && bAimingHelp )
        {
            bestAim = 0.93;
            if ( FiredAmmunition.bInstantHit )
                bestAim = 0.97;
            if ( FOVAngle < DefaultFOV - 8 )
                bestAim = 0.99;
        }
        else if ( FiredAmmunition.bInstantHit )
                bestAim = 1.0;
        BestTarget = PickTarget(bestAim, bestDist, FireDir, projStart, FiredAmmunition.MaxRange);
        if ( BestTarget == None )
        {
            return GetViewRotation();
        }
        OldAim = projStart + FireDir * bestDist;
    }
	InstantWarnTarget(BestTarget,FiredAmmunition,FireDir);
	ShotTarget = Pawn(BestTarget);
    if ( !bAimingHelp || (Level.NetMode != NM_Standalone) )
    {
        return GetViewRotation();
    }

    // aim at target - help with leading also
    if ( !FiredAmmunition.bInstantHit )
    {
        projspeed = FiredAmmunition.ProjectileClass.default.speed;
        BestDist = vsize(BestTarget.Location + BestTarget.Velocity * FMin(1, 0.02 + BestDist/projSpeed) - projStart);
        bLeading = true;
        FireDir = BestTarget.Location + BestTarget.Velocity * FMin(1, 0.02 + BestDist/projSpeed) - projStart;
        AimSpot = projStart + bestDist * Normal(FireDir);
        // if splash damage weapon, try aiming at feet - trace down to find floor
        if ( FiredAmmunition.bTrySplash
            && ((BestTarget.Velocity != vect(0,0,0)) || (BestDist > 1500)) )
        {
            HitActor = Trace(HitLocation, HitNormal, AimSpot - BestTarget.CollisionHeight * vect(0,0,2), AimSpot, false);
            if ( (HitActor != None)
                && FastTrace(HitLocation + vect(0,0,4),projstart) )
                return rotator(HitLocation + vect(0,0,6) - projStart);
        }
    }
    else
    {
        FireDir = BestTarget.Location - projStart;
        AimSpot = projStart + bestDist * Normal(FireDir);
    }
    AimOffset = AimSpot - OldAim;

    // adjust Z of shooter if necessary
    if ( bNoZAdjust || (bLeading && (Abs(AimOffset.Z) < BestTarget.CollisionHeight)) )
        AimSpot.Z = OldAim.Z;
    else if ( AimOffset.Z < 0 )
        AimSpot.Z = BestTarget.Location.Z + 0.4 * BestTarget.CollisionHeight;
    else
        AimSpot.Z = BestTarget.Location.Z - 0.7 * BestTarget.CollisionHeight;

    if ( !bLeading )
    {
        // if not leading, add slight random error ( significant at long distances )
        if ( !bNoZAdjust )
        {
            AimRot = rotator(AimSpot - projStart);
            if ( FOVAngle < DefaultFOV - 8 )
                AimRot.Yaw = AimRot.Yaw + 200 - Rand(400);
            else
                AimRot.Yaw = AimRot.Yaw + 375 - Rand(750);
            return AimRot;
        }
    }
    else if ( !FastTrace(projStart + 0.9 * bestDist * Normal(FireDir), projStart) )
    {
        FireDir = BestTarget.Location - projStart;
        AimSpot = projStart + bestDist * Normal(FireDir);
    }

    return rotator(AimSpot - projStart);
}

//===========================================================================
// Zoom fix
//===========================================================================
function AdjustView(float DeltaTime )
{
    // teleporters affect your FOV, so adjust it back down
    if ( FOVAngle != DesiredFOV )
    {
        if ( FOVAngle > DesiredFOV )
            FOVAngle = FOVAngle - FMax(7, 0.9 * DeltaTime * (FOVAngle - DesiredFOV));
        else
            FOVAngle = FOVAngle - FMin(-7, 0.9 * DeltaTime * (FOVAngle - DesiredFOV));
        if ( Abs(FOVAngle - DesiredFOV) <= 10 )
            FOVAngle = DesiredFOV;
    }

    // adjust FOV for weapon zooming
    if ( bZooming )
    {
		if (DesiredZoomLevel < ZoomLevel)
			ZoomLevel = FMax(ZoomLevel - (DeltaTime * ZoomTimeMod), DesiredZoomLevel);
        else ZoomLevel = FMin(ZoomLevel + (DeltaTime * ZoomTimeMod), DesiredZoomLevel);
        DesiredFOV = FClamp(90.0 - (ZoomLevel * 88.0), 1, 170);
    }
}
//===========================================================================
// Stock bugs and fixes
//===========================================================================

//Disallow auto-taunt except in offline games
function bool AutoTaunt()
{
	if (Level.NetMode == NM_Standalone)
		return Super.AutoTaunt();
	return false;
}

exec function Mutate(string MutateString)
{
    if (MutateString ~= "BStartSprint")
    {
        bWantsSprint = true;
        ServerSetSprint(true);
        PredictSprint(true);
    }
    else if (MutateString ~= "BStopSprint")
    {
        bWantsSprint = false;
        ServerSetSprint(false);
        PredictSprint(false);
    }
    Super.Mutate(MutateString);
}

// Sprint on this client right away instead of when the server's answer to the Mutate gets here
function PredictSprint(bool bSprint)
{
    // SpectateSpeed is not replicated: a spectating client flies at the speed ServerSetSprint gives the server's copy
    if (Level.NetMode == NM_Client)
    {
        if (bSprint)
            SpectateSpeed = default.SpectateSpeed * FlySpeedMulti;
        else
            SpectateSpeed = default.SpectateSpeed;
    }
    if (Level.NetMode == NM_Client && BallisticPawn(Pawn) != None && BallisticPawn(Pawn).Sprinter != None)
        BallisticPawn(Pawn).Sprinter.PredictSprint(bSprint);
}

// Two of the client's moves in one call, which is how most of them arrive at high frame rates.
// The client adds its last jump or dodge move once more, as OldTimeDelta and OldAccel, in case the
// packet that carried it was lost or overtaken. ServerMove runs that move first if it never saw it.
// The engine only hands it to the second of the two moves, and by then the first has taken the
// server past the lost move's time, so the jump or dodge was dropped and the client pulled back.
function DualServerMove
(
	float TimeStamp0,
	vector InAccel0,
	byte PendingCompress,
	eDoubleClickDir DoubleClickMove0,
	int View0,
	float TimeStamp,
	vector InAccel,
	vector ClientLoc,
	eDoubleClickDir DoubleClickMove,
	byte ClientRoll,
	int View,
	optional byte OldTimeDelta,
	optional int OldAccel
)
{
	local int OldTimeDelta0;

	// OldTimeDelta counts back from the second move in steps of 2 ms. Count from the first instead
	if (OldTimeDelta != 0)
		OldTimeDelta0 = Clamp(OldTimeDelta - int((TimeStamp - TimeStamp0) * 500.0), 0, 255);

	// Not when it is the first move itself that is being sent again
	if (OldTimeDelta0 == 0)
	{
		Super.DualServerMove(TimeStamp0, InAccel0, PendingCompress, DoubleClickMove0, View0,
			TimeStamp, InAccel, ClientLoc, DoubleClickMove, ClientRoll, View, OldTimeDelta, OldAccel);
		return;
	}

	ServerMove(TimeStamp0, InAccel0, vect(0,0,0), (PendingCompress & 1) != 0, (PendingCompress & 2) != 0, (PendingCompress & 4) != 0,
		(PendingCompress & 8) != 0, DoubleClickMove0, ClientRoll, View0, OldTimeDelta0, OldAccel);
	if (ClientLoc == vect(0,0,0))
		ClientLoc = vect(0.1,0,0);
	ServerMove(TimeStamp, InAccel, ClientLoc, (PendingCompress & 16) != 0, (PendingCompress & 32) != 0, (PendingCompress & 64) != 0,
		(PendingCompress & 128) != 0, DoubleClickMove, ClientRoll, View);
}

// The sprint key makes a spectator fly faster, and somebody who flies on the cheat. Not a player in a match:
// the Nova Staff's flight is PlayerFlying too and has a speed of its own, which this used to set to three times
// the pawn's on the key and back to the pawn's, without the staff's share, when the key was let go.
function ServerSetSprint(bool bSprint)
{
    bWantsSprint = bSprint;
    if (bSprint)
    {
        if (Pawn != None && bCheatFlying && FlyBoostPawn != Pawn)
        {
            Pawn.AirSpeed *= FlySpeedMulti;
            FlyBoostPawn = Pawn;
        }
        SetSpectateSpeed(default.SpectateSpeed * FlySpeedMulti);
    }
    else
    {
        if (FlyBoostPawn != None && FlyBoostPawn == Pawn)
            Pawn.AirSpeed /= FlySpeedMulti;
        FlyBoostPawn = None;
        SetSpectateSpeed(default.SpectateSpeed);
    }
}

//Prevent rolling view bug caused by taking massive damage.
function DamageShake(int damage)
{
    Super.DamageShake(Min(damage, 0));
}

//AskForPawn label fix
function AskForPawn()
{
	if ( IsInState('GameEnded') )
		ClientGotoState('GameEnded', 'Begin');
	else if ( IsInState('RoundEnded') )
		ClientGotoState('RoundEnded', 'Begin');
	else if (IsInState('Spectating'))
		ClientGotoState('Spectating', '');
	else if ( Pawn != None )
		GivePawn(Pawn);
	else
	{
		bFrozen = false;
		ServerRestartPlayer();
	}
}

// The engine's ReplicateMove with one fix (OldUnreal UT2004-testing #258). When frames come faster than moves are sent,
// the client holds a move back and next frame puts the pawn back at that move's start to run both frames as one. The
// physics then set OldZ there, several frames back, and the eye height smoothing (Pawn.UpdateEyeHeight) took that
// whole climb off again: on slopes at high frame rates the view jittered and sat two to three times too low going up.
// After a combined move OldZ gets the height of the last frame back
function ReplicateMove
(
    float DeltaTime,
    vector NewAccel,
    eDoubleClickDir DoubleClickMove,
    rotator DeltaRot
)
{
    local SavedMove NewMove, OldMove, AlmostLastMove, LastMove;
    local byte ClientRoll;
    local float OldTimeDelta, NetMoveDelta;
    local int OldAccel;
    local vector BuildAccel, AccelNorm, MoveLoc, CompareAccel;
	local bool bPendingJumpStatus, bCombinedMove;
	local float LastFrameZ;

	MaxResponseTime = Default.MaxResponseTime * Level.TimeDilation;
	DeltaTime = FMin(DeltaTime, MaxResponseTime);

	// find the most recent move, and the most recent interesting move
    if ( SavedMoves != None )
    {
        LastMove = SavedMoves;
        AlmostLastMove = LastMove;
        AccelNorm = Normal(NewAccel);
        while ( LastMove.NextMove != None )
        {
            // find most recent interesting move to send redundantly
            if ( LastMove.IsJumpMove() )
			{
                OldMove = LastMove;
            }
            else if ( (Pawn != None) && ((OldMove == None) || !OldMove.IsJumpMove()) )
            {
				// see if acceleration direction changed
				if ( OldMove != None )
					CompareAccel = Normal(OldMove.Acceleration);
				else
					CompareAccel = AccelNorm;

				if ( (LastMove.Acceleration != CompareAccel) && ((normal(LastMove.Acceleration) Dot CompareAccel) < 0.95) )
					OldMove = LastMove;
			}

            AlmostLastMove = LastMove;
            LastMove = LastMove.NextMove;
        }
        if ( LastMove.IsJumpMove() )
		{
            OldMove = LastMove;
        }
        else if ( (Pawn != None) && ((OldMove == None) || !OldMove.IsJumpMove()) )
        {
			// see if acceleration direction changed
			if ( OldMove != None )
				CompareAccel = Normal(OldMove.Acceleration);
			else
				CompareAccel = AccelNorm;

			if ( (LastMove.Acceleration != CompareAccel) && ((normal(LastMove.Acceleration) Dot CompareAccel) < 0.95) )
				OldMove = LastMove;
		}
    }

    // Get a SavedMove actor to store the movement in.
	NewMove = GetFreeMove();
	if ( NewMove == None )
		return;
	NewMove.SetMoveFor(self, DeltaTime, NewAccel, DoubleClickMove);

    // Simulate the movement locally.
    bDoubleJump = false;
    ProcessMove(NewMove.Delta, NewMove.Acceleration, NewMove.DoubleClickMove, DeltaRot);

	// see if the two moves could be combined
	if ( (PendingMove != None) && (Pawn != None) && (Pawn.Physics == PHYS_Walking)
		&& (NewMove.Delta + PendingMove.Delta < MaxResponseTime)
		&& (NewAccel != vect(0,0,0))
		&& (PendingMove.SavedPhysics == PHYS_Walking)
		&& !PendingMove.bPressedJump && !NewMove.bPressedJump
		&& (PendingMove.bRun == NewMove.bRun)
		&& (PendingMove.bDuck == NewMove.bDuck)
		&& (PendingMove.bDoubleJump == NewMove.bDoubleJump)
		&& (PendingMove.DoubleClickMove == DCLICK_None)
		&& (NewMove.DoubleClickMove == DCLICK_None)
		&& ((Normal(PendingMove.Acceleration) Dot Normal(NewAccel)) > 0.99)
		&& (Level.TimeDilation >= 0.9) )
	{
		// the pawn goes back to where the pending move started, keep where it was last frame
		bCombinedMove = true;
		LastFrameZ = Pawn.Location.Z;
		Pawn.SetLocation(PendingMove.GetStartLocation());
		Pawn.Velocity = PendingMove.StartVelocity;
		if ( PendingMove.StartBase != Pawn.Base);
			Pawn.SetBase(PendingMove.StartBase);
		Pawn.Floor = PendingMove.StartFloor;
		NewMove.Delta += PendingMove.Delta;
		NewMove.SetInitialPosition(Pawn);

		// remove pending move from move list
		if ( LastMove == PendingMove )
		{
			if ( SavedMoves == PendingMove )
			{
				SavedMoves.NextMove = FreeMoves;
				FreeMoves = SavedMoves;
				SavedMoves = None;
			}
			else
			{
				PendingMove.NextMove = FreeMoves;
				FreeMoves = PendingMove;
				if ( AlmostLastMove != None )
				{
					AlmostLastMove.NextMove = None;
					LastMove = AlmostLastMove;
				}
			}
			FreeMoves.Clear();
		}
		PendingMove = None;
	}

    if ( Pawn != None )
    {
        Pawn.AutonomousPhysics(NewMove.Delta);
        // physics set OldZ at the start of the combined move, eyeheight smoothing wants the Z of the last frame
        if ( bCombinedMove )
            Pawn.OldZ = LastFrameZ;
    }
    else
        AutonomousPhysics(DeltaTime);
    NewMove.PostUpdate(self);

	if ( SavedMoves == None )
		SavedMoves = NewMove;
	else
		LastMove.NextMove = NewMove;

	if ( PendingMove == None )
	{
		// Decide whether to hold off on move
		if ( (Player.CurrentNetSpeed > 10000) && (GameReplicationInfo != None) && (GameReplicationInfo.PRIArray.Length <= 10) )
			NetMoveDelta = 0.011;
		else
			NetMoveDelta = FMax(0.0222,2 * Level.MoveRepSize/Player.CurrentNetSpeed);

		if ( (Level.TimeSeconds - ClientUpdateTime) * Level.TimeDilation * 0.91 < NetMoveDelta )
		{
			PendingMove = NewMove;
			return;
		}
	}

    ClientUpdateTime = Level.TimeSeconds;

    // check if need to redundantly send previous move
    if ( OldMove != None )
    {
        // old move important to replicate redundantly
        OldTimeDelta = FMin(255, (Level.TimeSeconds - OldMove.TimeStamp) * 500);
        BuildAccel = 0.05 * OldMove.Acceleration + vect(0.5, 0.5, 0.5);
        OldAccel = (CompressAccel(BuildAccel.X) << 23)
                    + (CompressAccel(BuildAccel.Y) << 15)
                    + (CompressAccel(BuildAccel.Z) << 7);
        if ( OldMove.bRun )
            OldAccel += 64;
        if ( OldMove.bDoubleJump )
            OldAccel += 32;
        if ( OldMove.bPressedJump )
            OldAccel += 16;
        OldAccel += OldMove.DoubleClickMove;
    }

    // Send to the server
	ClientRoll = (Rotation.Roll >> 8) & 255;
    if ( PendingMove != None )
    {
		if ( PendingMove.bPressedJump )
			bJumpStatus = !bJumpStatus;
		bPendingJumpStatus = bJumpStatus;
	}
    if ( NewMove.bPressedJump )
         bJumpStatus = !bJumpStatus;

    if ( Pawn == None )
        MoveLoc = Location;
    else
        MoveLoc = Pawn.Location;

    CallServerMove
    (
        NewMove.TimeStamp,
        NewMove.Acceleration * 10,
        MoveLoc,
        NewMove.bRun,
        NewMove.bDuck,
        bPendingJumpStatus,
        bJumpStatus,
        NewMove.bDoubleJump,
        NewMove.DoubleClickMove,
        ClientRoll,
        (32767 & (Rotation.Pitch/2)) * 32768 + (32767 & (Rotation.Yaw/2)),
        OldTimeDelta,
        OldAccel
    );
	PendingMove = None;
}

//Ignoring ServerSpectate in movement state code
state PlayerWalking
{
	ignores SeePlayer, HearNoise, Bump, ServerSpectate;
	function ProcessMove(float DeltaTime, vector NewAccel, eDoubleClickDir DoubleClickMove, rotator DeltaRot)
    {
        local vector OldAccel;
        local bool OldCrouch;
		
		if ( Pawn == None )
			return;
		if ( (DoubleClickMove == DCLICK_Active) && (Pawn.Physics == PHYS_Falling) )
			DoubleClickDir = DCLICK_Active;
		else if ( (DoubleClickMove != DCLICK_None) && (DoubleClickMove < DCLICK_Active) )
		{
			if ( UnrealPawn(Pawn).Dodge(DoubleClickMove) )
				DoubleClickDir = DCLICK_Active;
		}
        OldAccel = Pawn.Acceleration;
        if ( Pawn.Acceleration != NewAccel )
			Pawn.Acceleration = NewAccel;
		// In the air the engine scales Acceleration down for the move, to nothing beside a wall. A wall run needs the keys (commented out with it)
		//if (BallisticPawn(Pawn) != None)
			//BallisticPawn(Pawn).MoveInput = NewAccel;
		if ( bDoubleJump && (bUpdating || Pawn.CanDoubleJump()) )
			Pawn.DoDoubleJump(bUpdating);
        else if ( bPressedJump )
			Pawn.DoJump(bUpdating);

		Pawn.SetViewPitch(Rotation.Pitch);

        if ( Pawn.Physics != PHYS_Falling )
        {
            OldCrouch = Pawn.bWantsToCrouch;
            if (bDuck == 0)
                Pawn.ShouldCrouch(false);
            else if ( Pawn.bCanCrouch )
                Pawn.ShouldCrouch(true);
        }
    }
}

state PlayerClimbing
{
	ignores SeePlayer, HearNoise, Bump, ServerSpectate;
}

state PlayerDriving
{
	ignores SeePlayer, HearNoise, Bump, ServerSpectate;
}

state PlayerSwimming
{
	ignores SeePlayer, HearNoise, Bump, ServerSpectate;
}

state PlayerSpaceFlying
{
	ignores SeePlayer, HearNoise, Bump, ServerSpectate;
}

auto state PlayerWaiting
{
	ignores SeePlayer, HearNoise, NotifyBump, TakeDamage, PhysicsVolumeChange, NextWeapon, PrevWeapon, SwitchToBestWeapon, ServerSpectate;
}

state WaitingForPawn
{
	ignores SeePlayer, HearNoise, KilledBy, SwitchWeapon, ServerSpectate;
}

//This command is useful
exec function ViewSelf()
{
	ServerViewSelf();
}

function AwardAdrenaline(float amount)
{
	if (bGodMode)
		return;
	if ( bAdrenalineEnabled )
	{
		if ( (Adrenaline < AdrenalineMax) && (Adrenaline+amount >= AdrenalineMax) && ((Pawn == None) || !Pawn.InCurrentCombo()) )
			ClientDelayedAnnouncementNamed('Adrenalin',15);
		Super.AwardAdrenaline(Amount);
	}
}

//===========================================================================
//Titan RPG's fixes
//===========================================================================
//Allowing jump/crouch for up/down flying control!
state PlayerFlying
{
ignores SeePlayer, HearNoise, Bump, ServerSpectate;

	//copied from PlayerSwimming, updated
    function PlayerMove(float DeltaTime)
    {
        local rotator oldRotation;
        local vector X,Y,Z, NewAccel;

        GetAxes(Rotation, X, Y, Z);

        NewAccel = aForward * X + aStrafe * Y + aUp*vect(0,0,1);
		
        if ( VSize(NewAccel) < 1.0 )
            NewAccel = vect(0,0,0);
		if ( bCheatFlying && (Pawn.Acceleration == vect(0,0,0)) )
            Pawn.Velocity = vect(0,0,0);
		// The quick starts and stops are for the fly cheat. On the Nova Staff's wings this doubled the pawn's
		// acceleration too, only on the machine that flies, and left it doubled on foot afterwards.
		if (bCheatFlying && Pawn.AccelRate != 4096.0)
		{
			CheatOldAccelRate = Pawn.AccelRate;
			Pawn.AccelRate = 4096.0;
		}

        // Update rotation.
        oldRotation = Rotation;
        UpdateRotation(DeltaTime, 2);

        if ( Role < ROLE_Authority ) // then save this move and replicate it
            ReplicateMove(DeltaTime, NewAccel, DCLICK_None, OldRotation - Rotation);
        else
            ProcessMove(DeltaTime, NewAccel, DCLICK_None, OldRotation - Rotation);
    }

	function EndState()
	{
		if (CheatOldAccelRate > 0 && Pawn != None)
			Pawn.AccelRate = CheatOldAccelRate;
		CheatOldAccelRate = 0;
	}
}

//Allows fast moving in sprint
state Spectating
{
	ignores SwitchWeapon, RestartLevel, ClientRestart, Suicide,
	ThrowWeapon, NotifyPhysicsVolumeChange, NotifyHeadVolumeChange;

    function PlayerMove(float DeltaTime)
    {
        local vector X,Y,Z, NewAccel;

		if ( (Pawn(ViewTarget) != None) && (Level.NetMode == NM_Client) )
		{
			if ( Pawn(ViewTarget).bSimulateGravity )
				TargetViewRotation.Roll = 0;
			BlendedTargetViewRotation.Pitch = BlendRot(DeltaTime, BlendedTargetViewRotation.Pitch, TargetViewRotation.Pitch & 65535);
			BlendedTargetViewRotation.Yaw = BlendRot(DeltaTime, BlendedTargetViewRotation.Yaw, TargetViewRotation.Yaw & 65535);
			BlendedTargetViewRotation.Roll = BlendRot(DeltaTime, BlendedTargetViewRotation.Roll, TargetViewRotation.Roll & 65535);
		}
        GetAxes(Rotation,X,Y,Z);

        NewAccel = aForward*X + aStrafe*Y + aUp*vect(0,0,1);
		
        if ( VSize(NewAccel) < 1.0 )
            NewAccel = vect(0,0,0); 

        UpdateRotation(DeltaTime, 1);

        if ( Role < ROLE_Authority ) // then save this move and replicate it
            ReplicateMove(DeltaTime, NewAccel, DCLICK_None, rot(0,0,0));
        else
            ProcessMove(DeltaTime, NewAccel, DCLICK_None, rot(0,0,0));
    }
}

// === FIXING SLOW MOUSE MOVEMENT WHILE USING MAGNET ===
// Player movement.
// Player walking on walls
state PlayerSpidering
{
ignores SeePlayer, HearNoise, Bump, ServerSpectate;

    // if spider mode, update rotation based on floor
    function UpdateRotation(float DeltaTime, float maxPitch)
    {
        local rotator ViewRotation;
        local vector MyFloor, CrossDir, FwdDir, OldFwdDir, OldX, RealFloor;

        if ( bInterpolating || Pawn.bInterpolating )
        {
            ViewShake(deltaTime);
            return;
        }

        TurnTarget = None;
        bRotateToDesired = false;
        bSetTurnRot = false;

        if ( (Pawn.Base == None) || (Pawn.Floor == vect(0,0,0)) )
            MyFloor = vect(0,0,1);
        else
            MyFloor = Pawn.Floor;

        if ( MyFloor != OldFloor )
        {
            // smoothly change floor
            RealFloor = MyFloor;
            MyFloor = Normal(6*DeltaTime * MyFloor + (1 - 6*DeltaTime) * OldFloor);
            if ( (RealFloor Dot MyFloor) > 0.999 )
                MyFloor = RealFloor;
			else
			{
				// translate view direction
				CrossDir = Normal(RealFloor Cross OldFloor);
				FwdDir = CrossDir Cross MyFloor;
				OldFwdDir = CrossDir Cross OldFloor;
				ViewX = MyFloor * (OldFloor Dot ViewX)
							+ CrossDir * (CrossDir Dot ViewX)
							+ FwdDir * (OldFwdDir Dot ViewX);
				ViewX = Normal(ViewX);

				ViewZ = MyFloor * (OldFloor Dot ViewZ)
							+ CrossDir * (CrossDir Dot ViewZ)
							+ FwdDir * (OldFwdDir Dot ViewZ);
				ViewZ = Normal(ViewZ);
				OldFloor = MyFloor;
				ViewY = Normal(MyFloor Cross ViewX);
			}
        }

		//aTurn - Mouse X Axis difference
		//aLookUp - Mouse Y Axis difference
		
        if ( (aTurn != 0) || (aLookUp != 0) )
        {
            // adjust Yaw based on aTurn
            if ( aTurn != 0 )
            	//corrects the mouse speed -pd
                ViewX = Normal(ViewX + 5 * ViewY * Sin(0.0005*DeltaTime*aTurn));

            // adjust Pitch based on aLookUp
            if ( aLookUp != 0 )
            {
                OldX = ViewX;
                //corrects the mouse speed -pd
                ViewX = Normal(ViewX + 5 * ViewZ * Sin(0.0005*DeltaTime*aLookUp));
                ViewZ = Normal(ViewX Cross ViewY);

                // bound max pitch
                if ( (ViewZ Dot MyFloor) < 0.707   )
                {
                    OldX = Normal(OldX - MyFloor * (MyFloor Dot OldX));
                    if ( (ViewX Dot MyFloor) > 0)
                        ViewX = Normal(OldX + MyFloor);
                    else
                        ViewX = Normal(OldX - MyFloor);

                    ViewZ = Normal(ViewX Cross ViewY);
                }
            }

            // calculate new Y axis
            ViewY = Normal(MyFloor Cross ViewX);
        }
		
        ViewRotation =  OrthoRotation(ViewX,ViewY,ViewZ);
        SetRotation(ViewRotation);
        ViewShake(deltaTime);
        ViewFlash(deltaTime);
        Pawn.FaceRotation(ViewRotation, deltaTime );
    }
}

// end Titan RPG handling

/*

function ViewFlash(float DeltaTime)
{
    local vector goalFog;
    local float goalscale, delta, Step;
    local PhysicsVolume ViewVolume;

    delta = FMin(0.1, DeltaTime);
    goalScale = 1; // + ConstantGlowScale;
    goalFog = vect(0,0,0); // ConstantGlowFog;

    if ( Pawn != None )
    {
		if ( bBehindView )
			ViewVolume = Level.GetPhysicsVolume(CalcViewLocation);
		else
			ViewVolume = Pawn.HeadVolume;

		goalScale += ViewVolume.ViewFlash.X;
		goalFog += ViewVolume.ViewFog;
	}
		
	Step = 0.6 * delta;
	FlashScale.X = UpdateFlashComponent(FlashScale.X,step,goalScale);
    FlashScale = FlashScale.X * vect(1,1,1);

	FlashFog.X = UpdateFlashComponent(FlashFog.X,step,goalFog.X);
	FlashFog.Y = UpdateFlashComponent(FlashFog.Y,step,goalFog.Y);
	FlashFog.Z = UpdateFlashComponent(FlashFog.Z,step,goalFog.Z);
}

*/

function ClientDmgFlash( float scale, vector fog )
{
    if (bGodMode)
		return;

	DesiredFlashScale = scale;
	DesiredFlashFog = 0.001 * fog;
}

// disallow scaling flash
//
// Dark Screen Flashes (BallisticDamageType.bLessDisruptiveFlash) shows every flash that comes through here in black, as
// solid and for as long as in its colour. It is the player's own setting, so it is looked at here, on the player's
// machine: the damage types that send most flashes run on the server, which used to read the server's setting. The blue part of the
// fog is also the flash's clock (ViewFlash runs it down and ends the flash with it), so it is kept and GetFlashDisplay
// leaves it out. The red flash of a hit (ClientDmgFlash) does not come through here and keeps its colour.
function ClientFlash( float scale, vector fog )
{
    if (bGodMode)
		return;

	UnhideFlash();
    FlashScale = scale * vect(1,1,1);
    flashfog = 0.001 * fog;
	bOverrideDmgFlash = true;

	bDarkFlash = class'BallisticDamageType'.default.bLessDisruptiveFlash;
	if (bDarkFlash)
	{
		FlashFog.X = 0;
		FlashFog.Y = 0;
	}

	// see GetFlashDisplay
	FlashColor.X = FClamp(FlashFog.X, 0, 1);
	FlashColor.Y = FClamp(FlashFog.Y, 0, 1);
	FlashColor.Z = FClamp(FlashFog.Z, 0, 1);
	if (bDarkFlash)
		FlashColor.Z = 0;
	bFlashFades = FlashFog.Z - FlashGoalZ >= FLASH_FADE_Z;

	PublishFlash();
}

//===========================================================================
// How the screen flash gets on screen
//
// ViewFlash and ClientFlash work on FlashScale and FlashFog as before. When they are done PublishFlash puts that state
// away and leaves in FlashScale and FlashFog what the engine is to draw; UnhideFlash brings the state back before the
// next change. Two things are done in between.
//
// 1. Over the first person weapon. The engine draws the flash over the world and only then has the HUD draw the first
//    person weapon, so the weapon and its scope stayed in plain view through a flashbang. While the player looks through
//    the eyes of his own BallisticPawn the engine gets "no flash" and DrawScreenFlash draws it instead, called by the
//    pawn from DrawHUD: after the weapon, before the HUD. In any other view the engine draws it.
//
// 2. Fading out. See GetFlashDisplay.
//===========================================================================
final function bool IsLocalViewer()
{
	return Level.NetMode != NM_DedicatedServer && Viewport(Player) != None;
}

final function bool ShouldDrawOwnFlash()
{
	if (MyHud == None || bBehindView || Pawn == None || ViewTarget != Pawn || BallisticPawn(Pawn) == None || !Pawn.bSpecialHUD)
		return false;
	// Whoever has the engine's screen flashes switched off does not get them from here either
	if (!bScreenFlashesChecked)
	{
		bScreenFlashesChecked = true;
		bScreenFlashesOff = ConsoleCommand("get ini:Engine.Engine.ViewportManager ScreenFlashes") ~= "False";
	}
	return !bScreenFlashesOff;
}

// What is shown for the current state.
// The engine shows FlashFog as the colour and 1 - FlashScale as how solid it is. A flash from ClientFlash lasts until
// FlashFog.Z has run down, and a strong one (the flashbang: scale -5, fog 2.5) is fully solid all that time while its
// colour runs down with it: it went white, then grey, then black, and then was gone at once. Such a flash now keeps the
// colour it started with and fades out over its last half second instead.
final function GetFlashDisplay(out vector Scale, out vector Fog)
{
	local float Alpha;

	Scale = FlashScale;
	Fog = FlashFog;
	if (bOverrideDmgFlash && bFlashFades)
	{
		Alpha = (1.0 - FClamp(FlashScale.X, 0, 1)) * FClamp((FlashFog.Z - FlashGoalZ) / FLASH_FADE_Z, 0, 1);
		Scale = (1.0 - Alpha) * vect(1,1,1);
		Fog = FlashColor;
	}
	// A short dark flash: its blue is only the clock (see ClientFlash), the view volume's is shown
	else if (bOverrideDmgFlash && bDarkFlash)
		Fog.Z = FMin(FlashFog.Z, FlashGoalZ);
}

final function PublishFlash()
{
	if (bFlashHidden || !IsLocalViewer())
		return;
	HiddenFlashScale = FlashScale;
	HiddenFlashFog = FlashFog;
	HiddenFlashPawn = Pawn;
	GetFlashDisplay(ShownFlashScale, ShownFlashFog);
	bOwnFlash = ShouldDrawOwnFlash();
	if (bOwnFlash)
	{
		FlashScale = vect(1,1,1);
		FlashFog = vect(0,0,0);
	}
	else
	{
		FlashScale = ShownFlashScale;
		FlashFog = ShownFlashFog;
	}
	bFlashHidden = true;
}

final function UnhideFlash()
{
	if (!bFlashHidden)
		return;
	bFlashHidden = false;
	// A new pawn: ClientRestart has cleared the flash, and what was put away belongs to the old one
	if (Pawn != None && Pawn != HiddenFlashPawn)
		return;
	FlashScale = HiddenFlashScale;
	FlashFog = HiddenFlashFog;
}

// Draws the flash the way the engine does: the fog as the colour, 1 - scale as how solid it is
final function DrawScreenFlash(Canvas C)
{
	local float Alpha, OldOrgX, OldOrgY, OldClipX, OldClipY;
	local plane OldModulate;
	local color OldColor;
	local byte OldStyle, A;

	bFlashDrawn = true;
	if (!bFlashHidden || !bOwnFlash)
		return;
	Alpha = 1.0 - FClamp(ShownFlashScale.X, 0, 1);
	// Nothing to draw below 1/255. SetDrawColor takes an alpha of 0 for "none given" and draws solid: the last frame of
	// a fade, where the alpha had run down to a fraction of 1/255, flashed the whole screen white (or black) at once.
	A = 255 * Alpha;
	if (A == 0)
		return;

	OldModulate = C.ColorModulate;
	OldColor = C.DrawColor;
	OldStyle = C.Style;
	OldOrgX = C.OrgX;
	OldOrgY = C.OrgY;
	OldClipX = C.ClipX;
	OldClipY = C.ClipY;

	// the HUD's opacity setting is in ColorModulate at this point
	C.ColorModulate.X = 1;
	C.ColorModulate.Y = 1;
	C.ColorModulate.Z = 1;
	C.ColorModulate.W = 1;
	C.SetOrigin(0, 0);
	C.SetClip(C.SizeX, C.SizeY);
	C.Style = ERenderStyle.STY_Alpha;
	C.SetDrawColor(255 * FClamp(ShownFlashFog.X, 0, 1), 255 * FClamp(ShownFlashFog.Y, 0, 1), 255 * FClamp(ShownFlashFog.Z, 0, 1), A);
	C.SetPos(0, 0);
	C.DrawTile(Texture'Engine.WhiteTexture', C.SizeX, C.SizeY, 0, 0, 1, 1);

	C.SetOrigin(OldOrgX, OldOrgY);
	C.SetClip(OldClipX, OldClipY);
	C.ColorModulate = OldModulate;
	C.DrawColor = OldColor;
	C.Style = OldStyle;
}

function ViewFlash(float DeltaTime)
{
	local vector goalFog;
	local float goalScale, delta, Step;
    local PhysicsVolume ViewVolume;

	UnhideFlash();

    if ( Pawn != None )
    {
        if ( bBehindView )
            ViewVolume = Level.GetPhysicsVolume(CalcViewLocation);
        else
            ViewVolume = Pawn.HeadVolume;
    }

	if (bOverrideDmgFlash) //UT2k4 Style
	{
		delta = FMin(0.1, DeltaTime);
		goalScale = 1; // + ConstantGlowScale;
		goalFog = vect(0,0,0); // ConstantGlowFog;

		if ( ViewVolume != None )
		{
    		goalScale += ViewVolume.ViewFlash.X;
			goalFog += ViewVolume.ViewFog;
		}
		FlashGoalZ = goalFog.Z;

		Step = 0.6 * delta;
		FlashScale.X = UpdateFlashComponent(FlashScale.X,step,goalScale);
		FlashScale = FlashScale.X * vect(1,1,1);

		FlashFog.X = UpdateFlashComponent(FlashFog.X,step,goalFog.X);
		FlashFog.Y = UpdateFlashComponent(FlashFog.Y,step,goalFog.Y);
		FlashFog.Z = UpdateFlashComponent(FlashFog.Z,step,goalFog.Z);

		// The damage flash below does not run while this one does. Let it run down all the same, or the red of the hit
		// that came with a flashbang shows up when the flashbang is over.
		DesiredFlashScale -= DesiredFlashScale * 2 * delta;
		DesiredFlashFog -= DesiredFlashFog * 2 * delta;

		// done when the fog is back at what the view volume asks for (in fogged water that is not 0)
		if ( FlashFog.Z - goalFog.Z < 0.003 )
		{
			FlashFog.Z = goalFog.Z;
			bOverrideDmgFlash=false;
			// It has faded out by now. Left at a scale below 0 it showed as a black blink until the code below had caught up.
			if (bFlashFades)
			{
				FlashScale = goalScale * vect(1,1,1);
				FlashFog = goalFog;
			}
		}
	}
	else //UT99 Style
	{
		delta = FMin(0.1, DeltaTime);
		goalScale = 1 + DesiredFlashScale + ConstantGlowScale;
		goalFog = DesiredFlashFog + ConstantGlowFog;

		if (ViewVolume != None )
		{
			goalScale += ViewVolume.ViewFlash.X;
			goalFog += ViewVolume.ViewFog;
			FlashGoalZ = ViewVolume.ViewFog.Z;
		}
		else
			FlashGoalZ = 0;

		DesiredFlashScale -= DesiredFlashScale * 2 * delta;
		DesiredFlashFog -= DesiredFlashFog * 2 * delta;
		FlashScale.X += (goalScale - FlashScale.X) * 10 * delta;
		FlashFog += (goalFog - FlashFog) * 10 * delta;

		if ( FlashScale.X > 0.981 )
			FlashScale.X = 1;
		FlashScale = FlashScale.X * vect(1,1,1);

		if ( FlashFog.X < 0.003 )
			FlashFog.X = 0;
		if ( FlashFog.Y < 0.003 )
			FlashFog.Y = 0;
		if ( FlashFog.Z < 0.003 )
			FlashFog.Z = 0;
	}

	PublishFlash();
}

simulated function DisplayDebug(Canvas Canvas, out float YL, out float YPos)
{
	Super.DisplayDebug(Canvas, YL, YPos);

    if(Pawn == None)
        return;
	Canvas.SetDrawColor(255, 255, 255);
	Canvas.DrawText("Rotation:"@Rotation@"Pawn Rotation:"@Pawn.Rotation@"Smooth View Yaw:"@Pawn.SmoothViewYaw);
	YPos += YL;
	Canvas.SetPos(4, YPos);
}

// Corrected Mouse Movement

function int FractionCorrection(float in, out float fraction) {
    local int result;
    local float tmp;

    tmp = in + fraction;
    result = int(tmp);
    fraction = tmp - result;

    return result;
}

function UpdateRotation(float DeltaTime, float maxPitch)
{
    local rotator newRotation, ViewRotation;

    if ( bInterpolating || ((Pawn != None) && Pawn.bInterpolating) )
    {
        ViewShake(deltaTime);
        return;
    }

    // Added FreeCam control for better view control
    if (bFreeCam == True)
    {
        if (bFreeCamZoom == True)
        {
            CameraDeltaRad += FractionCorrection(DeltaTime * 0.25 * aLookUp, InputPitchFraction);
        }
        else if (bFreeCamSwivel == True)
        {
            CameraSwivel.Yaw += FractionCorrection(16.0 * DeltaTime * aTurn, InputYawFraction);
            CameraSwivel.Pitch += FractionCorrection(16.0 * DeltaTime * aLookUp, InputPitchFraction);
        }
        else
        {
            CameraDeltaRotation.Yaw += FractionCorrection(32.0 * DeltaTime * aTurn, InputYawFraction);
            CameraDeltaRotation.Pitch += FractionCorrection(32.0 * DeltaTime * aLookUp, InputPitchFraction);
        }
    }
    else
    {
        ViewRotation = Rotation;

        if(Pawn != None && Pawn.Physics != PHYS_Flying) // mmmmm
        {
            // Ensure we are not setting the pawn to a rotation beyond its desired
            if( Pawn.DesiredRotation.Roll < 65535 &&
                (ViewRotation.Roll < Pawn.DesiredRotation.Roll || ViewRotation.Roll > 0))
                ViewRotation.Roll = 0;
            else if( Pawn.DesiredRotation.Roll > 0 &&
                (ViewRotation.Roll > Pawn.DesiredRotation.Roll || ViewRotation.Roll < 65535))
                ViewRotation.Roll = 0;
        }

        DesiredRotation = ViewRotation; //save old rotation

        if ( bTurnToNearest != 0 )
            TurnTowardNearestEnemy();
        else if ( bTurn180 != 0 )
            TurnAround();
        else
        {
            TurnTarget = None;
            bRotateToDesired = false;
            bSetTurnRot = false;
            ViewRotation.Yaw += FractionCorrection(32.0 * DeltaTime * aTurn, InputYawFraction);
            ViewRotation.Pitch += FractionCorrection(32.0 * DeltaTime * aLookUp, InputPitchFraction);
        }
        if (Pawn != None)
            ViewRotation.Pitch = Pawn.LimitPitch(ViewRotation.Pitch);

        SetRotation(ViewRotation);

        ViewShake(deltaTime);
        ViewFlash(deltaTime);

        NewRotation = ViewRotation;
        //NewRotation.Roll = Rotation.Roll;

        if ( !bRotateToDesired && (Pawn != None) && (!bFreeCamera || !bBehindView) )
            Pawn.FaceRotation(NewRotation, deltatime);
    }
}

// Azarael notes:
//
// compatibility 
// the original function was written by someone who thought that the best place 
// for the vote menu class string was a CONFIG variable of the fucking GUIController,
// which is a class that can't be changed or changed easily
//
// this despite the fact that the desired voting menu is a concern / property of the VOTING SYSTEM, 
// and its replication info is REQUIRED in order to open the menu in the first place??????
//
// some menus call SaveConfig on the GUIController, preventing temporary overrides
// (client may crash or otherwise exit uncleanly, preventing us from resetting the value and saving, 
// and potentially breaking the client's mapvote elsewhere)
// 
// can't intercept this with an Interaction either because PlayerController's exec function runs first in native code
//
// so we check the VoteReplicationInfo in use to see if it has an override, and fall back to the inbred behaviour otherwise
exec function ShowVoteMenu()
{
	local string s;

	if( Level.NetMode == NM_StandAlone ||  VoteReplicationInfo == None || !VoteReplicationInfo.MapVoteEnabled() )
		return;

	s = VoteReplicationInfo.GetPropertyText("MapVotingMenu");

	if (s == "")
		s = Player.GUIController.GetPropertyText("MapVotingMenu");

	Player.GUIController.OpenMenu(s);
}

defaultproperties
{
    WeapUIEnter=Sound'MenuSounds.selectDshort'
    WeapUIExit=Sound'MenuSounds.selectK'
    WeapUIFail=Sound'MenuSounds.denied1'
    WeapUIUse=Sound'MenuSounds.selectJ'
    WeapUICycle=Sound'MenuSounds.MS_ListChangeDown'
    WeapUIChange=Sound'MenuSounds.MS_ListChangeUp'
    ZoomTimeMod=1.500000
    SavedBehindDistFactor=1.000000
    BehindDistFactor=1.000000
    ThirdPersonFocus=1200
    ThirdPersonRefusedText="This server does not allow third person."
    WeapUIHelp(0)="Fire to confirm selection."
    WeapUIHelp(1)="Altfire to exit UI."
    WeapUIHelp(2)="Next and Previous Weapon to cycle."
    WeapUIHelp(3)="Weapon Numbers to skip to group."
    ComboNameList(3)="BallisticProV55.Ballistic_ComboMiniMe"
    AnnouncerLevel=1
    PawnClass=Class'BallisticProV55.BallisticPawn'
    FlySpeedMulti=3.000000
}
