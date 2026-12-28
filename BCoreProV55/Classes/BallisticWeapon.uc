//=============================================================================
// BallisticWeapon.
//
// A special sub-class of Engine.Weapon, this is to add support for new Ballistic
// weapon features. These features include:
//
// An improved ammo system allowing the use of magazines, reloading, etc.
//
// Various fire modes including Semi-Auto, Burst, Full Auto and more that alter
// how many bullets and how quickly a weapon can refire.
//
// A crosshair system allowing the crosshair to change as the weapon is fired.
//
// A comprehensive aiming system which alteres accuracy and weapon stability
// according to player movements and many other factors. Aim is also
// predictable so that a laser sight could show the exact aim of the weapon.
// Firing recoil is also included and used interpolation curves and randomness
// to rotate the aim.
//
// Sights or Scopes which can be used to aim precisely. Scopes also have a
// variable zoom level which can be controlled in several ways.
//
// Red and Blue team variants for the weapon skins.
//
// by Nolan "Dark Carnivour" Richert
// upgraded/fixed by Azarael
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
// Azarael notes:
// The future aim for this class is for it to serve primarily as the graphical 
// and input components of the weapon as well as the replication channel.
// Sub objects should handle reloading, aim and recoil systems.
//=============================================================================
class BallisticWeapon extends Weapon
	abstract
 	config(BallisticPreferences)
	DependsOn(BUtil)
    DependsOn(WeaponParams)
	HideDropDown
	CacheExempt;

// These settings below may look intimidating, but just remember, many of them are
// internal things that you don't need to worry about and for many others, the defaults
// will be ok. There are lots of settings just available in case you need to change
// some behavior.
//=============================================================================
// ENUMS
//=============================================================================
enum EReloadState
{
   	RS_None,				//Not reloading or cocking. Used as default as well as after reload finishes
    RS_PreClipOut,		//Reload just started. Magazine still in gun
   	RS_PreClipIn,			//Magazine pulled. New magazine coming up
 	RS_PostClipIn,			//New magazine in. From here it either goes to ready or cocking
	RS_StartShovel,		//Pre shovel loop
	RS_Shovel,				//Busy shovelling shells. Either pushing shell toward gun or retracting hand to get another one
	RS_PostShellIn,		//Shell just gone in. Decide to either go for another one or stop reloading and go to EndShovel
	RS_EndShovel,		//Shovel loop finished. Hand moving back to handle or whatever
	RS_Cocking,			//Gun being cocked. Ready after this.
	RS_GearSwitch   		//Adjusting some kind of gear like a suppressor or a GL
};

enum EMeleeState
{
	MS_None, 				//Default.
	MS_Pending, 			//Gun couldn't fire yet, but melee is being held.
	MS_Held,				//Gun is in melee position, charging the attack.
	MS_Strike,				//Gun is attacking.
	MS_StrikePending 		//Gun is in the middle of its own strike, but wants to prepare another at the end of this one.
};

enum ESightingState
{
   	SS_None,			//Not viewing through sights or moving gun into sight postions
   	SS_Lowering,		//Finished sight view, lowering un
    SS_Raising,			//Lifting gun and getting to sight view
 	SS_Active			//Looking through sights
};

enum ModeSaveType
{
	MR_None,				//Don't remember any weapon modes.
	MR_Last,				//Remember the last mode used.
	MR_SavedDefault			//Remember the mode saved manually using the SaveMode command.
};

enum EScopeHandling
{
    SH_Default,     // Hold to ADS up. Weapon locks into ADS mode. Press once to release.
    SH_Hold,        // Hold to ADS. Release to drop gun.
    SH_Toggle,      // Press to ADS. Press again to drop gun.
};

enum ECrosshairMode
{
	CHM_Simple,
	CHM_Graphical,
	CHM_Unreal
};

const CROSSHAIR_NEAR = 150.0;			// Distances at which a crosshair has its largest and its smallest size
const CROSSHAIR_FAR = 4000.0;
const CROSSHAIR_NEAR_SIZE = 1.3;
const CROSSHAIR_FAR_SIZE = 0.55;

enum ECrosshairAim
{
	CHA_Off,			// Read as CHA_ThirdPerson: third person always follows the aim (the menu no longer offers it)
	CHA_ThirdPerson,	// The crosshair goes where a shot would land in third person, and stays in the middle in first person
	CHA_Always			// It goes there in first person as well, following sway, recoil and the sprint offset (Pro and Classic only)
};

//=============================================================================
// STRUCTS
//=============================================================================
struct XYRange
{
	var() config Range X;
	var() config Range Y;
};

struct WeaponModeType							// All the settings for a weapon firing mode
{
	var() localized string 	ModeName;			// Display name for this mode
	var() bool 				bUnavailable;		// Is it disabled and hidden(not in use)
	var() string 			ModeID;				// A non localized ID to easily identify this mode. Format: WM_????????, e.g. WM_FullAuto or WM_Burst
	var() float 			Value;				// Just a useful extra numerical value. Could be max count for burst mode or whatever...
	var() int 				RecoilParamsIndex;	// Index of the recoil parameters to use for this mode
	var() int				AimParamsIndex;		// Index of the aim parameters to use for this mode
};

struct SpecialInfoEntry
{
	var() name		ID;
	var() string	Info;
};

struct NonDefCrosshairCfg
{
    var() Material    Pic1, Pic2;                // Crosshair Materials
    var() int         USize1, VSize1;            // Sizes of crosshair materials
    var() int         USize2, VSize2;            // Sizes of crosshair materials
    var() Color        Color1, Color2;            // Color of each crosshair part
    var() int        StartSize1, StartSize2;    // Minimum / Starting size of crosshairs
};

struct NonDefCrosshairInfo
{
    var()      FloatBox     SpreadRatios;    // How much CurrentScale is applied to crosshairs in each dimension
    var()      FloatBox    SizeFactors;    // X and Y Size factors for the crosshairs
    var()      float        MaxScale;        // Maximum Scale
    var      float        CurrentScale;    // Current Scale (changes to show chaos and recoil)
};

//=============================================================================
// GLOBALLY CONFIGURABLE SETTINGS
//=============================================================================
var() globalconfig 	ModeSaveType 	ModeHandling;
var() globalconfig  bool			bInvertScope;			// Inverts Prev/Next weap relation to Zoom In/Out
var() globalconfig 	EScopeHandling  ScopeHandling;			// Should iron sights continue when the key is released, once activated?
var() globalconfig 	float			AimKnockScale;			// Scale the weapon displacement caused by taking damage
var() globalconfig 	ECrosshairMode	CrosshairMode; 			// Draw descriptive crosshairs?
var() globalconfig	bool			bUseBigIcon;			// For HUDFix huds - makes the Icon the BigIcon
var() globalconfig	byte			MaxInventoryCapacity;   // total InventorySize player can carry
//=============================================================================
// END GLOBALLY CONFIGURABLE SETTINGS
//=============================================================================

var	float						CrosshairAimTime;				// When CrosshairAimEnd was last worked out
var	vector						CrosshairAimEnd;				// Where a shot fired now would land (see GetCrosshairHit)
var	float						CrosshairSize;					// What the crosshair's size is now for how far off that is
var	float						CrosshairSizeTime;				// When CrosshairSize was last worked out

//=============================================================================
// CONFIGURABLE SETTINGS
//=============================================================================
var() config byte					LastWeaponMode;			//The last known used weapon mode
var() config byte					SavedWeaponMode;		//A manually set or saved initial weapon mode
var() config float					WeaponPrice;			// Cash cost to buy the weapon
var() config float					PrimaryAmmoPrice;		// Cost to fill primary fm ammo
var() config float					SecondaryAmmoPrice;		// Cost to fill secondary fm ammo
var() config array<SpecialInfoEntry> SpecialInfo; 			// A list of special info strings and their IDs
//=============================================================================
// END CONFIGURABLE SETTINGS
//=============================================================================

//=============================================================================
// STATIC DEFINITIONS
//=============================================================================
//=============================================================================
// END STATIC DEFINITIONS
//=============================================================================
var     RewindCollisionManager      RwColMgr;                       // Used for rewind-based instant fire tracing
var     bool                        RewindActive;                   // True if currently in rewind mode (for cleanup)
const   REWIND_TRIM                 = 0.025;                        // Game seconds the connection's round trip runs longer than a shot's view of the past (see GetRewindLatency)
var     float                       RewindLatency, RewindLatencyTime; // GetRewindLatency's last answer and when it was worked out

struct FireRotSample
{
	var float	Time;
	var Rotator	Rot;		// aim
	var Rotator	Esc;		// the part of the recoil not bound to the view
};
var     array<FireRotSample>        FireRotHistory;                 // Server: the weapon's offset over the last second, while a remote player holds it (see GetFireDir)

struct ShotViewReport
{
	var int		Count;		// the owner's number for the shot (RecoilComponent's shot count)
	var int		View;		// the view it was fired with, packed as ServerMove packs it
	var float	Time;		// when the report came
};
var     ShotViewReport              ShotViews[4];                   // Server: the views the owner's machine fired its last predicted shots with (see ServerShotView)
var     int                         NextShotView;                   // Server: where in ShotViews the next report goes

//=============================================================================
// WEAPON STATE VARIABLES
//=============================================================================
var()	editinline WeaponParams		WeaponParams;
var		WeaponCamo					WeaponCamo;
var		bool						bPendingBringupTimer;
var     int                         NetInventoryGroup;
var     bool                        bDeferInitialSwitch, bServerDeferInitialSwitch;
var     float                       NetHurryEnd;            // Server: until then this new weapon and its ammunition go ahead of other traffic (StartNetHurry)
var     bool                        bServerScopeChange;     // Client: ClientDisplaceAim is running (SetScopeView)
var     bool                        bScopeViewUnsent;       // Client: the server is told of the scope view in the next tick (ClientDisplaceAim)
//-----------------------------------------------------------------------------
// AI
//-----------------------------------------------------------------------------
var() 	float						AIReloadTime;					// How long it's likely to take to reload. Used by bots to tell if they should reload
var		float						BotTryReloadTime;				// Time when bot should try reload again
var		Vehicle						OwnerLastVehicle;				// Vehicle being driven last tick...
var		Controller					InstigatorController;			// Controller of the instigator
var   	bool						bNoaltfire;						// Dissalow a bot to use alt-fire (use this when the alt-fire makes the gun ADS but the gun has multiple layout alt-fires that we want to keep)
//-----------------------------------------------------------------------------
// Fire Modes
//-----------------------------------------------------------------------------
var		BallisticFire   			BFireMode[NUM_FIRE_MODES];		// BallisticFire FireModes. So you don't have to write: BallisticFire(FireMode[m])
var		byte 						PendingMode;
var		int							FireCount;						// How many shots have been fired since trigger was pulled
var     float						LastFireTime;					// Time of last fire
var     float						LastTurretDeployTime;			// Time when weapon was given back from turret undeploy
//-----------------------------------------------------------------------------
// Sights
//-----------------------------------------------------------------------------
var  	float						OldZoomFOV;						// FOV saved for temporary scope down
var  	float						SightingPhase;					// Current level of progress moving weapon into place for sight view
var   	bool						bPendingSightUp;				// Currently out of sight view for something. Will go back when done
var   	bool						bScopeView;						// Currently viewing through scope or sights
var     bool                        bScopeDesired;                  // Weapon wishes to transition to scope
var  	bool						bScopeHeld;						// Scope key has not been released
var   	float						NextCheckScopeTime;				// Used to prevent CheckScope() from exiting scope view for a period of time (eg. Prevent RG recoil from cutting scope view)
var  	float						LogZoomLevel;					// Separate from PC.ZoomLevel because of bZooming code for Anti TCC
var   	ESightingState				SightingState;					// State of non anim, sight related gun movement
var		bool						bStandardCrosshairOff;			// True if ScopeView has hidden the UT2004 crosshair.
// The two below are only ever used as class'BallisticWeapon'.default.X: one state for the local player, whatever the weapon
var		bool						bStockCrosshairHidden;			// The UT2004 crosshair is not to be drawn with the weapon that is up
var		bool						bStockCrosshairApplied;			// HUD.bCrosshairShow is switched off for the frame being drawn

// HACK. Used to deal with sight fire animations with incorrect amplitude by blending them with the Idle.
// Please don't rely on this - if you see it defined in the default properties, the weapon needs looking at.
var		float						SightAnimScale;		
//-----------------------------------------------------------------------------
// Movement speed
//-----------------------------------------------------------------------------
var	  bool							PlayerSpeedUp;					// Player speed has been altered by this weapon
// Azarael - fixed the sprint draw problem.
// this class should now be made sprint-agnostic where possible
// broadcasting owner event on weapon change should do it
var   BCSprintControl				SprintControl;					// A low, poor sort of hack to draw Sprint info on the HUD
var   byte							SprintQueuedFire[NUM_FIRE_MODES];	// Local player: fire was pressed while the gun was coming back from a sprint, and let go before it was there. It goes off when it is
var   bool							bNoSprintHold;					// Fire is being stopped by something other than the trigger: the gun coming back from a sprint is not waited for
//-----------------------------------------------------------------------------
// Melee
//-----------------------------------------------------------------------------
var EMeleeState						MeleeState;
var float							MeleeInterval, MeleeHoldTime;
var protected BallisticMeleeFire 	MeleeFireMode;
var	float							MeleeFatigue;
//-----------------------------------------------------------------------------
// Ammo/Reload
//-----------------------------------------------------------------------------
var   bool							bNeedReload;					// Gun needs to be reloaded. When on, pressing fire will start a reload
var   bool							bNeedCock;						// Gun needs to be cocked. Will be cocked when reload ends
var   bool							bReloadCocking;					// The cocking under way ends a reload, and goes at the reload's speed
var   bool							bFireCocking;					// The cocking under way follows a shot (pump, bolt), and goes at the fire rate's
var   bool							bPreventReload;					// Reload will not start. Used to prevent reloading while fire anim plays
var   EReloadState					ReloadState;					// State of the gun during reloading or cocking. Set seperately on client and server
var   bool							bServerReloading;				// Used to let clients know that server side is still reloading
var   bool     						bMagPlusOne;              		// A true value means weapon can store an extra round in chamber.
var   float							NextEmptyReloadTime;			// Fire on an empty magazine asks for a reload no sooner than this. See RequestEmptyReload
//-----------------------------------------------------------------------------
// Recoil
//-----------------------------------------------------------------------------
var() editinline RecoilComponent	RcComponent;					// Object which handles recoil
var int							RecoilSeed;						// Picked by the server: with a shot's number it gives that shot's random recoil, the same on the owner's machine (see RecoilComponent)
//-----------------------------------------------------------------------------
// Aim
//-----------------------------------------------------------------------------
var() editinline AimComponent		AimComponent;					// Object which handles aim/sway
//=============================================================================
// END WEAPON STATE VARIABLES
//=============================================================================

//=============================================================================
// GENERAL WEAPON VARIABLES
//
// These variables are consistent for every instance of a weapon and are 
// user-defined but generally not modified within the game. 
// Contains things like display offsets, icon coords etc
//=============================================================================
var() array< class<BallisticWeaponParams> >	ParamsClasses;
//-----------------------------------------------------------------------------
// Display
//-----------------------------------------------------------------------------
struct WeaponSkin
{
	var() Material	RedTex;		// Texture to use when red
	var() Material	BlueTex;	// Texture to use when blue
	var() int		SkinNum;	// Index in Skins array
};

var() array<WeaponSkin>		TeamSkins;					// A list of which skins change to show team colors

struct ShinySkin
{
	var() int		Index;									// The Skins slot
	var() Material	Skin;									// What the mesh has there, a script can't look that up
	var() Material	Shine;									// How much each part reflects, in the alpha
};

var() array<ShinySkin>		ShinySkins;					// Skins that reflect the room with Live Gun Reflections on
var   GunReflections		Reflections;
var() Material				BigIconMaterial;			// A big icon for this weapon. Used in outfitting screens
var() IntBox				BigIconCoords;				// Coords for drawing the BigIcon in the weapon bar (HUDFix)
var	bool					bSkipDrawWeaponInfo;		// Skips the Ballistic versions of NewDrawWeaponInfo
var	bool					bAllowWeaponInfoOverride;	// If true, prevents upgraded HUDs from overriding the weapon info display
var() float					IdleTweenTime;				// Just a general tween time used by anims like idle
var() array<BallisticGunAugment>	GunAugments;				// Actor to spawn if the layout has an additional optic/suppressor/bayonet

// Cached canvas variables for FOV calc (to correct for vert-)
var private int				CachedCanvasX;
var private int				CachedCanvasY;
// The engine's own widescreen correction (UT2004 3374, see BUtil.GetHorizPlusScale) the FOVs were worked out for
var private float			CachedHorizPlus;
var private float			NextHorizPlusCheck;

// The default is changed when using vert- correction
var() float					BaseDisplayFOV;
//-----------------------------------------------------------------------------
// Sound
//-----------------------------------------------------------------------------
var() BUtil.FullSound		BringUpSound;				// Sound to play when weapon is brought out
var() BUtil.FullSound		PutDownSound;				// Sound to play when weapon is put away
//-----------------------------------------------------------------------------
// Fire Modes
//-----------------------------------------------------------------------------
var() array<WeaponModeType> WeaponModes;				//A list of the available weapon firing modes and their info for this weapon

var() travel byte			CurrentWeaponMode;			// The index of the firing mode currently active
var	bool					bRedirectSwitchToFiremode;  // Compatibility for Ballistic UI - implemented in later weapons
//-----------------------------------------------------------------------------
// Brass
//-----------------------------------------------------------------------------
var   array<BallisticBrass>	GunBrass;				// First person brass that is in this gun's picture (see SpawnBrass)
var() float					GunBrassTime;			// For how long at most. 0: brass is the world's from the start
var   float					GunBrassDrawn;			// When this gun and its brass were last drawn
//-----------------------------------------------------------------------------
// Sighting
//-----------------------------------------------------------------------------
var   Actor					SightFX;				// SightFX actor
var() class<Actor>			SightFXClass;			// Effect to attach as an iron sight effect or could be used for anything
var() name					SightFXBone;			// Bone to attach SightFX to
var() bool					bUseSights;				// This weapon has sights or a scope that can be used
var() bool					bNoTweenToScope;		// Don't tween to the first idle frame to fix the animation jump (M75 fix) FIXME the M75 uses animations to scope
var() float 				ScopeXScale;			// Corrects for legacy scopes made for full-screen 4:3 view
var() float					ScopeScale;				// General scaler for scope texture draw
var() name					ZoomInAnim;				// Anim to play for raising weapon to view through Scope or sights
var() name					ZoomOutAnim;			// Anim to play when lowering weapon after viewing through scope or sights
var() BUtil.FullSound		ZoomInSound;			// Sound when zooming in
var() BUtil.FullSound		ZoomOutSound;			// Sound when zooming out
var() float					SightDisplayFOV;		// DisplayFOV for drawing gun in scope/sight view. Default property setting is now ignored.

var float 					MinFixedZoomLevel; 		// Minimum zoom level for ZT_Minimum.
var float					MinZoom, MaxZoom;		// Min and max magnification levels for ZT_Logarithmic.
var int						ZoomStages;				// Number of zoom stages
var() float					SightZoomFactor; 		// ZT_Irons only. Base FOV multiplied by this to give sight aim factor
var() float					FullZoomFOV;			// The FOV that can be reached when fully zoomed in
var() Material				ScopeViewTex;			// Texture displayed in Scope View. Fills the screen
var() bool					bNoCrosshairInScope;	// Crosshair will be hidden when in scope or sights
var() name					SightBone;				// Bone at which camera should be to view through sights. Uses origin if none
var Vector					SMuzzleFlashOffset;		// Offset for muzzle flash in scope
var() float					SightBobScale;			// Scale for bobbing when in ADS
//-----------------------------------------------------------------------------
// Ammo/Reload
//-----------------------------------------------------------------------------
var() int					AmmoIndex;					// Current ammunition type index (indexes into FireParams for firemodes)
var() bool					bNoMag;						// Does not use reloading. Takes ammo straight from inventory
var() Name					CockAnim;					// Animation to use for cocking
var() Name					CockAnimPostReload;			// Anim to use for cocking at end of reload
var() Name					CockSelectAnim;				// Anim used when bringing up a weapon which needs cocking
var() BUtil.FullSound		CockSound;					// Sound to play for cocking
var() BUtil.FullSound		CockSelectSound;			// Sound to play for cocking during pullout (If a different sound is required)
var() bool					bCockAfterReload;			// Always cock the gun after reload
var() bool					bCockOnEmpty;				// Gun will cock when reload ends if mag was empty before reload
var() bool					bNonCocking;				// Gun doesn't, can't or shouldn't get cocked...
var() Name					ReloadAnim;					// Anim to use for Reloading. Also anim to use for shovel loop
var() Name					ReloadEmptyAnim;			// Anim played when reloading an empty weapon
var() BUtil.FullSound		ClipHitSound;				// Sound to play when magazine gets hit
var() BUtil.FullSound		ClipOutSound;				// Sound to play when magazine is pulled out
var() BUtil.FullSound		ClipInSound;				// Sound to play when magazine is put in
var() float					ClipInFrame;				// RED! Frame at which magazine is put in. Also frame of shovel loop when shell is placed in
var() bool					bCanSkipReload;				// Can press fire to exit reloading from shovel loop or PreClipIn
var() bool					bAltTriggerReload;			// Pressing alt fire triggers reload/skip/cock just like primary.
var() bool					bShovelLoad;				// Ammo is loaded into gun repeatedly, e.g. the loading of a winchester or pump-action shotgun
var() Name					StartShovelAnim;			// Played before shoveling loop starts
var() Name					EndShovelAnim;				// Anim to play after shovel loop ends
var() Name					EndShovelEmptyAnim;			// Played if the weapon needs cocking at the end of the shovel loop
var() int					ShovelIncrement;			// Amount of ammo to stick in gun each time
var   bool					bPlayThirdPersonReload; 	// Play an anim on the Pawn for reloading.
var	  float					FireAnimCutThreshold;   	// Cuts the fire anim if the SightingPhase is higher than this.
//-----------------------------------------------------------------------------
// Crosshair Info
//-----------------------------------------------------------------------------
var() globalconfig bool		bDrawCrosshairDot;			// Add a dot to the center of the dynamic crosshair
var() config NonDefCrosshairCfg NDCrosshairCfg;			// Configurable crosshair settings
var() config NonDefCrosshairInfo NDCrosshairInfo;		// Weapon specific Crosshair settings
var() float					NDCrosshairChaosFactor;		//How much crosshair size is affected by chaos. 0=none, 1=full chaos is max crosshairsize
var() globalconfig float   	NDCrosshairScaleFactor;		// Adjusts how much crosshair is scaled up by recoil and chaos
//-----------------------------------------------------------------------------
// Aim
//-----------------------------------------------------------------------------
var() rotator				LongGunPivot;				// How to rotate aim and gun at full LongGunFactor
var() vector				LongGunOffset;				// How much to offset weapon position at full LongGunFactor
//-----------------------------------------------------------------------------
// Melee
//-----------------------------------------------------------------------------
var class<BallisticMeleeFire>	MeleeFireClass;
//-----------------------------------------------------------------------------
// Flags 
// These describe a weapon or its capabilities. 
// Use for mutators, AI, anything that needs to try just types of weapons
//-----------------------------------------------------------------------------
var() bool		bWT_Bullet;							
var() bool		bWT_Shotgun;						
var() bool		bWT_Hazardous;						// It is dangerous to the user (if not used carefully)
var() bool		bWT_Splash;							// Has large radius damage attacks
var() bool		bWT_Sidearm;							
var() bool		bWT_Machinegun;						// A fairly automatic non-proj pistol, smg, ar, mg, minigun, etc
var() bool		bWT_RapidProj;						// A fairly automatic projectile weapon
var() bool		bWT_Projectile;						// Has non-instant non-rapid projectile attack
var() bool		bWT_Grenade;						// Has non-instant bouncing grenade type projectiles
var() bool		bWT_Energy;							// Energy attack
var() bool		bWT_Super;							// Is considered a 'super weapon' or more powerful than normal weapons. 
													// Gameplay relevant. Pickups for guns with this set will never stay. Ballistic Freon won't resupply weapons with this set.
var() bool		bWT_Trap;							// Some kind of weird or deployable weapon. eg. mine, bomb, beartrap
var() bool		bWT_Heal;							// Has the ability to heal in some fashion.
var() bool		bWT_Spam;							// Is unusually powerful relative to other weapons in the hands of bad players who refuse to use the Aimed key.
													// Loadout will refuse to give spammers this weapon.
var() localized array<String>	ManualLines;		// String array containing usage information.
var() localized string			AltFireHint;		// What alt fire does on this gun, in a few words, for the key hints. Empty: no line
var() localized string			SpecialHint;		// What Weapon Special does on this gun, in a few words. Empty: it does nothing
struct AltStateHint									// Key hints: alt fire in this state does something else
{
	var() name		State;									// state of FireMode[1], e.g. one a fire mode switches it to
	var() string	Hint;
};
var() array<AltStateHint>		AltStateHints;		// Checked before the layout's and the gun's AltFireHint
var() globalconfig bool			bShowKeyHints;		// The player's choice: show what the keys do for a gun for a few seconds when it is drawn
var float						KeyHintStart;		// Level.TimeSeconds when the key hints started showing; 0 when they are not
var string						KeyHintLines[3];
var string						KeyHintAlt;			// The alt fire text the hints were made with	// The lines, with the player's keys in them, made when the gun is drawn
var	Object.Color	HeaderColor, TextColor;
//=============================================================================
// END GENERAL WEAPON VARIABLES
//=============================================================================

//=============================================================================
// GAMEPLAY VARIABLES
//
// These variables are user-defined, and may additionally be modified either 
// by the game ruleset or by weapon modes and attachments.
//=============================================================================
//-----------------------------------------------------------------------------
// Layout
//-----------------------------------------------------------------------------
var() byte                      GameStyleIndex;         // Game style parameters to use for this weapon
var() byte                      LayoutIndex;            // Index of layout parameters to use for this weapon instance
var() bool						bLayoutSet;				// Do we have our layout chosen already
var() byte                      CamoIndex;            	// Index of camo sets to use for this weapon
var() bool						bCamoSet;				// Do we have our camo chosen already
var bool						bPlainCamo;				// Server: no random camo, the layout's plain one (game types that give no camos, GunGame). Set before GiveTo
//-----------------------------------------------------------------------------
// Move speed
//-----------------------------------------------------------------------------
var() float					    PlayerSpeedFactor;		// Instigator movement speed is multiplied by this when this weapon is in use
var() float					    PlayerJumpFactor;		// Player JumpZ multiplied by this when holding this weapon
//-----------------------------------------------------------------------------
// Effects
//-----------------------------------------------------------------------------
var() Sound					    UsedAmbientSound;		// Use this instead of AmbientSound to have gun hum when in use
//-----------------------------------------------------------------------------
// Sights
//-----------------------------------------------------------------------------
var() WeaponParams.EZoomType    ZoomType;				// Type of zoom used for ADS
var() float					    SightingTime;			// Time it takes to move weapon to and from sight view
var() Rotator				    SightPivot;				// Rotate the weapon by this when in sight view
var() Vector				    SightOffset;			// Offset of actual sight view position from SightBone or mesh origin.
var() bool         				bAdjustHands;      		//Adjust hand position when sighting?
var() rotator      				WristAdjust;       		//Amount to move wrist bone when using iron sights.
var() rotator      				RootAdjust;        		//Amount to move arm bone when using iron sights.
//-----------------------------------------------------------------------------
// Ammo/Reloading
//-----------------------------------------------------------------------------
var() travel int			    MagAmmo;				//Ammo currently in magazine for Primary and Secondary. Max is whatever the default is.

var() float					    CockAnimRate;			//Rate to play cock anim at
var() float					    CockSelectAnimRate; 	//Rate for this anim
var() float					    CockingBringUpTime;		//Time in code before weapon is ready
var() float					    ReloadAnimRate;			//Rate to play Reload Anim at
var() float					    StartShovelAnimRate;	//Rate for start anim
var() float					    EndShovelAnimRate;		//Rate for end anim
//-----------------------------------------------------------------------------
// Aim
//-----------------------------------------------------------------------------
var(Aim) bool				    bAimDisabled;		// Disables the entire aiming system. Bullets go exactly where crosshair is aimed.
var(Aim) bool				    bUseSpecialAim;		// Firemodes will use GetPlayerAim instead of normal AdjustAim. Used for autotracking and other special aiming functions
var() float					    GunLength;			// How far weapon extends from player. Used by long-gun check
var() bool						bHasPenetrated;		// Has this weapon recently penetrated? Used in announcing wallbang death messages
//=============================================================================
// END GAMEPLAY VARIABLES
//=============================================================================

var private bool				bSetNearClip;

replication
{
	// Things the server should send to the owning client
	reliable if (bNetOwner && Role == ROLE_Authority)
		MagAmmo, bServerReloading, NetInventoryGroup, GameStyleIndex, LayoutIndex, CamoIndex, bServerDeferInitialSwitch, RecoilSeed;

	// functions on server, called by client
   	reliable if (Role < ROLE_Authority)
		ServerReloadRelease, ServerStartReload, ServerSkipReload, ServerCockGun, ServerStopReload, ServerReloaded, // reload system
		ServerZeroAim, ServerReaim, // aim system
		ServerWeaponSpecial, ServerWeaponSpecialRelease, // weapon special ability
		ServerSwitchWeaponMode, // weapon mode
		ServerMeleeHold, ServerMeleeRelease, // melee integration
		ServerSetScopeView, // ADS
		ServerShotView; // recoil system


	// functions on client, called by server
   	reliable if (Role == ROLE_Authority)
		ClientSetMagAmmo,
		ClientReloadRelease, ClientStartReload, ClientCockGun, ClientWeaponReloaded, // reload system
		ReceiveNetAim, ClientDisplaceAim, // aim system
		ReceiveNetRecoil, // recoil system
		ClientWeaponSpecial, ClientWeaponSpecialRelease, // weapon special ability
		ClientSwitchWeaponMode, // weapon mode
		ClientJumped, ClientDodged, ClientPlayerDamaged, // client events
		ClientScopeDown, ClientJamMode,ClientInitWeaponFromTurret,
		ClientApplyBlockFatigue; // gameplay events
}

//The Core -------------------------------------------------------------------------------------------------------------

// These functions can be used to safely play anims and avoid disrupting anims that are essential to timing or reload state
// A sequence the mesh doesn't have is skipped (turret meshes have no Idle, for example), instead of logging a warning every time
simulated final function bool SafePlayAnim (name Sequence, optional float Rate, optional float TweenTime, optional int Channel, optional string AnimID)
{ if (!HasAnim(Sequence) || !CanPlayAnim(Sequence, Channel, AnimID)) return false; return PlayAnim (Sequence, Rate, TweenTime, Channel); }
simulated final function bool SafeLoopAnim (name Sequence, optional float Rate, optional float TweenTime, optional int Channel, optional string AnimID)
{ if (!HasAnim(Sequence) || !CanPlayAnim(Sequence, Channel, AnimID)) return false; return LoopAnim (Sequence, Rate, TweenTime, Channel); }
simulated final function bool SafeTweenAnim (name Sequence, float Time, optional int Channel, optional string AnimID)
{ if (!HasAnim(Sequence) || !CanPlayAnim(Sequence, Channel, AnimID)) return false; return TweenAnim (Sequence, Time, Channel); }

// This should be expanded in subclasses if needed
simulated function bool CanPlayAnim (name Sequence, optional int Channel, optional string AnimID)
{
	if (ReloadState != RS_None && AnimID != "RELOAD")
	{
		if (MeleeState > MS_Pending && AnimID == "FIRE")
			return true;
		return false;
	}
	return true;
}

// Quick shortcut...
simulated final function vector ViewAlignedOffset (vector Offset) { return class'BUtil'.static.ViewAlignedOffset(self, Offset); }

simulated final function LinkSprintControl()
{
    local Inventory Inv;

	if (Instigator == None)
		return;

    if (SprintControl == None)	
    {
		for (Inv = Instigator.Inventory; Inv != None; Inv = Inv.Inventory)
        {	
            if (BCSprintControl(Inv) != None)	
            {
				SprintControl = BCSprintControl(Inv);		
                break;	
            }
        }
	}
}

// Set a few things...
simulated function PostBeginPlay()
{
    local int m;

    if (Role == ROLE_Authority)
    {
        if (int(class'BallisticReplicationInfo'.default.GameStyle) < ParamsClasses.Length && ParamsClasses[int(class'BallisticReplicationInfo'.default.GameStyle)] != None)
            GameStyleIndex = int(class'BallisticReplicationInfo'.default.GameStyle);

        RecoilSeed = Rand(65536);
    }

	// this is used to deal with weapons clipping into the view
	// because of the overly aggressive default near clipping plane
	if (!default.bSetNearClip && Level.GetLocalPlayerController() != None)
	{
		Level.GetLocalPlayerController().ConsoleCommand("nearclip 3");
		default.bSetNearClip=True;
	}

	Super.PostBeginPlay();

    for (m = 0; m < NUM_FIRE_MODES; m++)
    	if (FireMode[m] != None && BallisticFire(FireMode[m]) != None)
			BFireMode[m] = BallisticFire(FireMode[m]);

	CreateRecoilComponent();
	CreateAimComponent();

	OnMeshChanged();
	


	if (bUseBigIcon)
	{
		IconMaterial 	= BigIconMaterial;
		IconCoords 		= BigIconCoords;
	}		

	//Abuse the existing fire mode class for its ModeDoFire.
	if (MeleeFireClass != None)
	{
		MeleeFireMode =  BallisticMeleeFire(Level.ObjectPool.AllocateObject(MeleeFireClass)); //new(XLevel) MeleeFireClass;
		
		if (MeleeFireMode != None)
		{
			MeleeFireMode.ThisModeNum = 2;
			MeleeFireMode.Weapon = self;
			MeleeFireMode.BW = self;
			MeleeFireMode.Instigator = Instigator; // this will always fail
			MeleeFireMode.Level = Level;
			MeleeFireMode.Owner = self;
			MeleeFireMode.PreBeginPlay();
			MeleeFireMode.BeginPlay();
			MeleeFireMode.PostBeginPlay();
			MeleeFireMode.PostNetBeginPlay();
		}
	}
}

simulated function OnMeshChanged()
{
	//Set up channels 1 and 2 for sight fire blending.
	AnimBlendParams(1,0);
	AnimBlendParams(2,0);

	// Channel 2 is used to dampen sight fire animations that haven't been dealt with correctly.
	// We freeze the first idle frame, which is the basic ADS view, and blend it in with the standard animation.
	SafePlayAnim(IdleAnim, 1.0, 0, 2);
	FreezeAnimAt(0, 2);
}

simulated function CalcDisplayFOVs(int CanvasSizeX, int CanvasSizeY)
{
	local float ResScaleX, ResScaleY;
	local float AspectRatio, WantedFOV;

	CachedCanvasX = CanvasSizeX;
	CachedCanvasY = CanvasSizeY;

	ResScaleX = CachedCanvasX / 4f;
	ResScaleY = CachedCanvasY / 3f;

	AspectRatio = FClamp(ResScaleX/ResScaleY, 1f, 3f);

	// basic FOV is set for 4:3. Adjust FOVs for 16:9 if we have it
	// (a whole number, as it was while BaseDisplayFOV was an int)
	WantedFOV = int(class'BUtil'.static.CalcZoomFOV(default.DisplayFOV, 1/AspectRatio));

	// UT2004 3374 with its Horizontal+ option on widens what it is handed once more. Hand it that much less, so
	// that the gun is drawn with the same angle on every version and with the option on or off
	if (Instigator != None)
		CachedHorizPlus = class'BUtil'.static.GetHorizPlusScale(PlayerController(Instigator.Controller));
	BaseDisplayFOV = class'BUtil'.static.UndoHorizPlus(WantedFOV, ResScaleX/ResScaleY, CachedHorizPlus);
	DisplayFOV = BaseDisplayFOV;

	// adjust sight display FOV automatically
	//if (class'BallisticReplicationInfo'.static.IsTactical())
		SightDisplayFOV = class'BUtil'.static.UndoHorizPlus(class'BUtil'.static.CalcZoomFOV(WantedFOV, SightZoomFactor), ResScaleX/ResScaleY, CachedHorizPlus);
	//else 
	//	SightDisplayFOV = class'BUtil'.static.CalcZoomFOV(default.SightDisplayFOV, 1/AspectRatio);
}

simulated function SetLayoutIndex(byte NewLayoutIndex)
{
	LayoutIndex = NewLayoutIndex;
	bLayoutSet = True;
}

simulated function SetCamoIndex(byte NewCamoIndex)
{
	CamoIndex = NewCamoIndex;
	bCamoSet = True;
}

//===========================================================================
// PostNetBeginPlay
//
// Scales accuracy, sets up burst mode and sets the initial fire mode.
//===========================================================================
simulated function PostNetBeginPlay()
{
	Super.PostNetBeginPlay();

	// Link up with sprint control
    LinkSprintControl();

    // assert(ParamsClasses[GameStyleIndex] != None);

	if (ParamsClasses[GameStyleIndex] == None)
	{
		if (PlayerController(Instigator.Controller) != None)
			PlayerController(Instigator.Controller).ClientMessage("NO PARAMS FOR "$Name);
	
		return;
	}
	
    // Forced to delay initialization because of the need to wait for GameStyleIndex and LayoutIndex to be replicated
	if (Level.NetMode == NM_Client)
		ParamsClasses[GameStyleIndex].static.Initialize(self);

	if (class'BallisticReplicationInfo'.default.bNoReloading)
		bNoMag = true;

    if (NetInventoryGroup != 255)
        InventoryGroup = NetInventoryGroup;

    bDeferInitialSwitch = bServerDeferInitialSwitch;

	SightBobScale *= class'BallisticGameStyles'.static.GetReplicatedStyle().default.SightBobScale;

}

simulated function CheckSetBurstMode()
{
	// Azarael - This assumes that all firemodes implementing burst modify the primary fire alone.
	// To my knowledge, this is the case.
	if (WeaponModes[CurrentWeaponMode].ModeID ~= "WM_Burst" || WeaponModes[CurrentWeaponMode].ModeID ~= "WM_BigBurst")
	{
		BFireMode[0].bBurstMode = True;
		BFireMode[0].MaxBurst = WeaponModes[CurrentWeaponMode].Value;
	}
}

//Take a layout from a pickup or mutator via GiveTo. If default (255), generate a random layout if applicable
simulated function GenerateLayout(byte Index)
{
	local byte i;
	local float f;
	local int WeightSum, CurrentWeight;
	local array<WeaponParams> Layouts;
	
	Layouts = ParamsClasses[GameStyleIndex].default.Layouts;
	
	//We have a layout set, use it
	if (Index < Layouts.length && Index >= 0)
	{
		SetLayoutIndex(Index);
		return;
	}
	
	if (!bLayoutSet)
	{
		//Build a weighted list of random layouts and return a random layout index
		if (Layouts.length > 0 && !class'BallisticReplicationInfo'.default.bNoRandomCamo)
		{
					
			//Build the weighted list
			for (i=0; i<Layouts.length; i++)
			{
				WeightSum += Layouts[i].Weight;
			}
			f = FRand()*WeightSum;
			
			for (i=0; i<Layouts.length; i++)
			{
				if ( f >= CurrentWeight && f < CurrentWeight+Layouts[i].Weight)
				{
					SetLayoutIndex(i);
					break;
				}
				CurrentWeight += Layouts[i].Weight;
			}
		}
		else
		{
			SetLayoutIndex(0);
		}
	}
}

//Take a camo from a pickup or mutator via GiveTo. 
//If default (255), generate a random camo if applicable. If a default fails to generate, pass 255 to abort load
//Builds a sublist of acceptable camos based on our layout
simulated function GenerateCamo(byte Index)
{
	local byte i;
	local float f;
	
	local int WeightSum, CurrentWeight;
	local array<WeaponCamo> Camos;
	local array<WeaponCamo> CamoSublist;
	local array<int> AllowedCamos;
	local int Plain;

	Camos = ParamsClasses[GameStyleIndex].default.Camos;
	AllowedCamos = ParamsClasses[GameStyleIndex].default.Layouts[LayoutIndex].AllowedCamos;
	
	//No camos, disable load
	if (Camos.length == 0)
	{
		//log("set index to -1, camos length is 0");
		SetCamoIndex(255); //A passed 255 aborts load
		return;
	}
	
	//We have a layout set, use it
	if (Index < Camos.length && Index >= 0)
	{
		//log("set index to " $Index$ ", camos length is " $Camos.length);
		SetCamoIndex(Index);
		return;
	}
	
	//Build an allowed list of camos based on layout, then randomize
	if (!bCamoSet)
	{
		//The plain camo is the first one the layout allows
		if (bPlainCamo)
		{
			if (AllowedCamos.length > 0)
				Plain = AllowedCamos[0];
			if (Plain >= 0 && Plain < Camos.length && Camos[Plain] != None)
				SetCamoIndex(Camos[Plain].Index);
			else
				SetCamoIndex(255);
			return;
		}

		//Create a sublist of allowed camos
		if (AllowedCamos.length == 0) //default, all are allowed
		{
			CamoSublist = Camos;
		}
		else
		{
			for (i=0;i<AllowedCamos.length;i++)
			{
				CamoSublist.Insert(0,1); //add a blank
				CamoSublist[0] = Camos[AllowedCamos[i]]; //set it
			}
		}
		//Build a weighted list of random camos and return a random layout index
		if (CamoSublist.length > 0 && !class'BallisticReplicationInfo'.default.bNoRandomCamo)
		{
			//Build the weighted list
			for (i=0; i<CamoSublist.length; i++)
			{
				WeightSum += CamoSublist[i].Weight;
			}
			f = FRand()*WeightSum;
			
			for (i=0; i<CamoSublist.length; i++)
			{
				if ( f >= CurrentWeight && f < CurrentWeight+CamoSublist[i].Weight)
				{
					//log("set index to " $CamoSublist[i].Index$ ", camos sublist length is " $CamoSublist.length);
					SetCamoIndex(CamoSublist[i].Index);
					break;
				}
				CurrentWeight += CamoSublist[i].Weight;
			}
		}
		else if (CamoSublist.length == 0) //No camos allowed, abort load
		{
			//log("set index to -1, our sublist length is 0");
			SetCamoIndex(255);
		}
		else if (AllowedCamos.length > 0)
		{
			//Randomizer disabled: the first camo this layout allows (spot 0 may belong to another layout's look)
			SetCamoIndex(Camos[AllowedCamos[0]].Index);
		}
		else
		{
			//log("set index to 0, the randomizer is off");
			SetCamoIndex(0); //Randomizer disabled, load spot 0
		}
	}
}

// What this weapon's magazine holds under the server's Magazine Scale
simulated final function int GetMagCapacity()
{
	return class'BallisticReplicationInfo'.static.ScaleMagAmmo(WeaponParams.MagAmmo);
}

simulated function OnWeaponParamsChanged()
{
    local int i;
	local Material M;
	
    assert(WeaponParams != None);

	// How fast sights go up is the server's rule (Aim Speed Scale). It was each player's own setting, and a
	// server takes a client's word for when its sights are up
	SightingTime 				= class'BallisticReplicationInfo'.static.ScaleTime(WeaponParams.SightingTime, class'BallisticReplicationInfo'.default.AimSpeedScale);
	default.SightingTime 		= SightingTime;

    // Only the SERVER initializes live MagAmmo.
    // Clients use the replicated value coming from the server via ClientSetMagAmmo.
    // Without this guard, client PostNetBeginPlay.Initialize resets MagAmmo to full,
    // overwriting the replicated value from a dropped weapon pickup.
	if (Role == ROLE_Authority)
		MagAmmo = GetMagCapacity();
	//log("OnWeaponParamsChanged MagAmmo set to " $MagAmmo$ " for "$GetHumanReadableName());
	default.MagAmmo				= GetMagCapacity();
	
	bMagPlusOne					= WeaponParams.bMagPlusOne;
	default.bMagPlusOne			= WeaponParams.bMagPlusOne;

	PlayerSpeedFactor 			= class'BallisticReplicationInfo'.static.GetMovementFactor(WeaponParams.PlayerSpeedFactor);
	default.PlayerSpeedFactor	= PlayerSpeedFactor;

	PlayerJumpFactor 			= class'BallisticReplicationInfo'.static.GetMovementFactor(WeaponParams.PlayerJumpFactor);
	//default.PlayerJumpFactor	= WeaponParams.PlayerJumpFactor;
	
	ReloadAnimRate 					= WeaponParams.ReloadAnimRate;
	default.ReloadAnimRate				= WeaponParams.ReloadAnimRate;
	ReloadAnimRate *= class'BallisticReplicationInfo'.default.ReloadScale;
	default.ReloadAnimRate *= class'BallisticReplicationInfo'.default.ReloadScale;

	StartShovelAnimRate *= class'BallisticReplicationInfo'.default.ReloadScale;
	EndShovelAnimRate *= class'BallisticReplicationInfo'.default.ReloadScale;

	CockAnimRate = WeaponParams.CockAnimRate;
	default.CockAnimRate = WeaponParams.CockAnimRate;

	default.MaxInventoryCapacity = class'BallisticReplicationInfo'.default.MaxInventoryCapacity;

	if (Level.GRI != None && Level.GRI.bFastWeaponSwitching)
	{
		BringUpTime = 0.1;
		default.BringUpTime = 0.1;
		PutDownTime = 0.1;
		default.PutDownTime = 0.1;
		CockSelectAnimRate = 3.0; 
		CockingBringUpTime = 0.1;
	}
	//if (PlayerController(InstigatorController) != None) //This somehow breaks it?
		bNeedCock = WeaponParams.bNeedCock;

    ZoomType = WeaponParams.ZoomType;

	ScopeScale = FMin(1f, WeaponParams.ScopeScale);

	bNoaltfire = WeaponParams.bNoaltfire;

	if (WeaponParams.ScopeViewTex != None)
		ScopeViewTex = WeaponParams.ScopeViewTex;
			
	if (WeaponParams.MaxZoom > 0)
		MaxZoom = WeaponParams.MaxZoom;

	if (WeaponParams.MinZoom > 0 && WeaponParams.ZoomStages > 0)
	{
		MinZoom = WeaponParams.MinZoom;
		ZoomStages = WeaponParams.ZoomStages;
	}

	bAdjustHands				= WeaponParams.bAdjustHands;
	
	if (WeaponParams.WristAdjust != rot(0,0,0))
    {
		WristAdjust = WeaponParams.WristAdjust;
	}
	if (WeaponParams.RootAdjust != rot(0,0,0))
    {
		RootAdjust = WeaponParams.RootAdjust;
	}
	
	if (WeaponParams.WeaponName != "")
    {
        ItemName=WeaponParams.WeaponName;
        default.ItemName = WeaponParams.WeaponName;
    }
	
    if (WeaponParams.SightOffset != vect(0,0,0))
    {
        SightOffset = WeaponParams.SightOffset;
    }
	
	SightPivot = WeaponParams.SightPivot;

	//PlayerViewOffset is down in DrawFPWeapon
    if (WeaponParams.ViewPivot != rot(0,0,0))
    {
        PlayerViewPivot = WeaponParams.ViewPivot;
    }
	
	//Visuals
    for (i = 0; i < WeaponParams.WeaponMaterialSwaps.Length; ++i)
	{
		if (WeaponParams.WeaponMaterialSwaps[i].Material != None)
			Skins[WeaponParams.WeaponMaterialSwaps[i].Index] = WeaponParams.WeaponMaterialSwaps[i].Material;
		if (WeaponParams.WeaponMaterialSwaps[i].MaterialName != "")
		{
			M = Material(DynamicLoadObject(WeaponParams.WeaponMaterialSwaps[i].MaterialName, class'Material'));
			if (M != None)
				Skins[WeaponParams.WeaponMaterialSwaps[i].Index] = M;
		}
	}
	
	//Camos
	if (WeaponCamo != None)
	{
		for (i = 0; i < WeaponCamo.WeaponMaterialSwaps.Length; ++i)
		{
			if (WeaponCamo.WeaponMaterialSwaps[i].Index != -1)
			{
				if (WeaponCamo.WeaponMaterialSwaps[i].Material != None)
					Skins[WeaponCamo.WeaponMaterialSwaps[i].Index] = WeaponCamo.WeaponMaterialSwaps[i].Material;
				if (WeaponCamo.WeaponMaterialSwaps[i].MaterialName != "")
				{
					M = Material(DynamicLoadObject(WeaponCamo.WeaponMaterialSwaps[i].MaterialName, class'Material'));
					if (M != None)
						Skins[WeaponCamo.WeaponMaterialSwaps[i].Index] = M;
				}
			}
		}
	}
	
	//Change mesh if layout dictates it
	if (WeaponParams.LayoutMesh != None)
	{
		LinkMesh(WeaponParams.LayoutMesh);
		OnMeshChanged();
	}

    for (i = 0; i < WeaponParams.WeaponBoneScales.Length; ++i)
        SetBoneScale(WeaponParams.WeaponBoneScales[i].Slot, WeaponParams.WeaponBoneScales[i].Scale, WeaponParams.WeaponBoneScales[i].BoneName);
	
	//Spawn a weapon attachment if required by the layout
    for (i = 0; i < WeaponParams.GunAugments.Length; ++i)
	{
		GunAugments[i] = Spawn(WeaponParams.GunAugments[i].GunAugmentClass);
		GunAugments[i].SetDrawScale(WeaponParams.GunAugments[i].Scale);
		AttachToBone(GunAugments[i], WeaponParams.GunAugments[i].BoneName);
		if (WeaponParams.GunAugments[i].AugmentOffset != vect(0,0,0))
			GunAugments[i].SetRelativeLocation(WeaponParams.GunAugments[i].AugmentOffset);
		if (WeaponParams.GunAugments[i].AugmentRot != rot(0,0,0))
			GunAugments[i].SetRelativeRotation(WeaponParams.GunAugments[i].AugmentRot);
	}
	
	//log("Camo Index is "$CamoIndex);
	//log("Weapon Camo is "$WeaponCamo);
	
	//Weapon Modes
	if (WeaponParams.WeaponModes.Length != 0)
	{
		for (i = 0; i < WeaponModes.Length; ++i)
		{
			WeaponModes[i].bUnavailable = true; //Lock down old modes in case old list length is longer
		}
		for (i = 0; i < WeaponParams.WeaponModes.Length; ++i)
		{
			WeaponModes[i].ModeName = WeaponParams.WeaponModes[i].ModeName;
			WeaponModes[i].bUnavailable = WeaponParams.WeaponModes[i].bUnavailable;
			WeaponModes[i].ModeID = WeaponParams.WeaponModes[i].ModeID;
			WeaponModes[i].Value = WeaponParams.WeaponModes[i].Value;
			WeaponModes[i].RecoilParamsIndex = WeaponParams.WeaponModes[i].RecoilParamsIndex;
			WeaponModes[i].AimParamsIndex = WeaponParams.WeaponModes[i].AimParamsIndex;
		}
		CurrentWeaponMode = WeaponParams.InitialWeaponMode;
	}

	CheckSetBurstMode();
}

simulated final function CreateRecoilComponent()
{
	RcComponent = RecoilComponent(Level.ObjectPool.AllocateObject(class'RecoilComponent'));

	RcComponent.BW = self;
	RcComponent.Level = Level;
}

simulated final function CreateAimComponent()
{
	AimComponent = AimComponent(Level.ObjectPool.AllocateObject(class'AimComponent'));

	AimComponent.BW = self;
	AimComponent.Level = Level;
	AimComponent.GunLength = GunLength;
	AimComponent.LongGunPivot = LongGunPivot;
	AimComponent.LongGunOffset = LongGunOffset;
}

exec function OffsetX1(int x1)
{
	IconCoords.X1 = x1;
}

exec function OffsetX2(int x2)
{
	IconCoords.X2 = x2;
}
exec function OffsetY1(int y1)
{
	IconCoords.Y1 = y1;
}
exec function OffsetY2(int y2)
{
	IconCoords.Y2 = y2;
}

exec function LogIconCoords()
{
	log(self @ "BigIconCoords=(X1="$IconCoords.X1$",X2="$IconCoords.X2$",Y1="$IconCoords.Y1$",Y2="$IconCoords.Y2$")");
	PlayerController(InstigatorController).ClientMessage("Logged IconCoords for" @ self);
}

static final operator(34) Range *= (out Range A, float B)
{
	A.Min *= B;
	A.Max *= B;
	return A;
}
static final operator(34) XYRange *= (out XYRange A, float B)
{
	A.X *= B;
	A.Y *= B;
	return A;
}
static final operator(34) Range /= (out Range A, float B)
{
	A.Min /= B;
	A.Max /= B;
	return A;
}
static final operator(34) XYRange /= (out XYRange A, float B)
{
	A.X /= B;
	A.Y /= B;
	return A;
}

// Params for the current game style. Falls back to the first params class when the weapon has none for this style,
// matching the weapon itself (GameStyleIndex is left at 0 in PostBeginPlay).
static simulated final function class<BallisticWeaponParams> GetParams()
{
	local int i;

	i = int(class'BallisticReplicationInfo'.default.GameStyle);

	if (i < default.ParamsClasses.Length && default.ParamsClasses[i] != None)
		return default.ParamsClasses[i];
	return default.ParamsClasses[0];
}
//===========================================================================
// BlendFire
//
// Configures the animation blending for sight fire transitions.
// Both FireAnim and AimedFireAnim play during this time.
//===========================================================================
simulated final function bool BlendFire()
{
	switch(SightingState)
	{
		case SS_None: 
			return false;
		case SS_Raising: 
			AnimBlendToAlpha(1, 1, (1-SightingPhase) * SightingTime); 
			AnimBlendToAlpha(2, 1 - SightAnimScale, (1-SightingPhase) * SightingTime); 
			return true;
		case SS_Lowering: 
			AnimBlendToAlpha(1, 0, SightingPhase * SightingTime); 
			AnimBlendToAlpha(2, 0, SightingPhase * SightingTime); 
			return true;
		case SS_Active: 
			AnimBlendParams(1,1); 
			AnimBlendParams(2, 1 - SightAnimScale);
			return true;
		default:
			return false;
	}
}

simulated function AnimEnded (int Channel, name anim, float frame, float rate)
{
	if (Anim == ZoomInAnim)
	{
		SightingState = SS_Active;
		ScopeUpAnimEnd();
		return;
	}
	else if (Anim == ZoomOutAnim)
	{
		SightingState = SS_None;
		ScopeDownAnimEnd();
		return;
	}

	if (anim == 'Deploy')
	{
		if (Role == ROLE_Authority)
			Notify_Deploy();
		PlayIdle();
		return;
	}

	if (anim == FireMode[0].FireAnim || (FireMode[1] != None && anim == FireMode[1].FireAnim) )
		bPreventReload=false;
		
	if (MeleeFireMode != None && anim == MeleeFireMode.FireAnim)
	{
		if (MeleeState == MS_StrikePending)
			MeleeState = MS_Pending;
		else MeleeState = MS_None;
		ReloadState = RS_None;
		if (Role == ROLE_Authority)
			bServerReloading=False;
		bPreventReload=false;
	}
		
	//Phase out channels 1 and 2 if a sight fire animation has just ended.
	if (anim == BFireMode[0].AimedFireAnim || anim == BFireMode[1].AimedFireAnim)
	{
		AnimBlendParams(1, 0);
		AnimBlendParams(2, 0);
		//Cut the basic fire anim if it's too long.
		if (SightingPhase > FireAnimCutThreshold && SafePlayAnim(IdleAnim, 1.0))
			FreezeAnimAt(0.0);
		bPreventReload=False;
	}

	// Modified stuff from Engine.Weapon
	if ((ClientState == WS_ReadyToFire || (ClientState == WS_None && Instigator != None && Instigator.Weapon == self)) && ReloadState == RS_None)
    {
        if (anim == FireMode[0].FireAnim && HasAnim(FireMode[0].FireEndAnim)) // rocket hack
			SafePlayAnim(FireMode[0].FireEndAnim, FireMode[0].FireEndAnimRate, 0.0);
        else if (FireMode[1]!=None && anim== FireMode[1].FireAnim && HasAnim(FireMode[1].FireEndAnim))
            SafePlayAnim(FireMode[1].FireEndAnim, FireMode[1].FireEndAnimRate, 0.0);
        else if (MeleeState < MS_Held)
			bPreventReload=false;
		if (Channel == 0 && (bNeedReload || ((FireMode[0] == None || !FireMode[0].bIsFiring) && (FireMode[1] == None || !FireMode[1].bIsFiring))) && MeleeState < MS_Held)
			PlayIdle();
    }
	// End stuff from Engine.Weapon

	// animations not played on channel 0 are used for sight fires and blending, and are not permitted to drive the weapon's functions
	if (Channel > 0)
		return;

	// Start Shovel ended, move on to Shovel loop
	if (ReloadState == RS_StartShovel)
	{
		ReloadState = RS_Shovel;
		PlayShovelLoop();
		return;
	}
	// Shovel loop ended, start it again
	if (ReloadState == RS_PostShellIn)
	{
		if (MagAmmo - (int(!bNeedCock) * int(!bNonCocking) * int(bMagPlusOne))  >= GetMagCapacity() || Ammo[0].AmmoAmount < 1 )
		{
			PlayShovelEnd();
			ReloadState = RS_EndShovel;
			return;
		}
		ReloadState = RS_Shovel;
		PlayShovelLoop();
		return;
	}
	// End of reloading, either cock the gun or go to idle
	if (ReloadState == RS_PostClipIn || ReloadState == RS_EndShovel)
	{
		// A gun that does not cock (bNonCocking) finishes here: CommonCockGun does nothing for it, and the reload waited
		// forever, e.g. a CoachGun picked up empty in Pro, whose layouts draw it with bNeedCock
		if (bNeedCock && MagAmmo > 0 && !bNonCocking)
			CommonCockGun();
		else
		{
			bNeedCock=false;
			ReloadState = RS_None;
			ReloadFinished();
			PlayIdle();
			AimComponent.ReAim(0.05);
		}
		return;
	}
	//Cock anim ended, goto idle
	if (ReloadState == RS_Cocking)
	{
		bNeedCock=false;
		ReloadState = RS_None;
		ReloadFinished();
		PlayIdle();
		AimComponent.ReAim(0.05);
	}
	
	if (ReloadState == RS_GearSwitch)
	{
		if (Role == ROLE_Authority)
			bServerReloading=false;
		ReloadState = RS_None;
		PlayIdle();
	}
}
// On the server, this adjusts anims, ammo and such. On clients it only adjusts anims.
simulated event AnimEnd (int Channel)
{
    local name anim;
    local float frame, rate;

    GetAnimParams(Channel, anim, frame, rate);
    AnimEnded(Channel, anim, frame, rate);
}

simulated function float GetModifiedJumpZ(Pawn P)
{
	//log("GetModifiedJumpZ: " $ P.JumpZ * PlayerJumpFactor);
	return P.JumpZ * PlayerJumpFactor;
}

simulated function StartBerserk()
{
	if ( (Level.GRI != None) && Level.GRI.WeaponBerserk > 1.0 )
		return;
		
	bBerserk = true;
	UpdateBerserkRecoil();

	ReloadAnimRate = default.ReloadAnimRate / 0.75;
    CockAnimRate = default.CockAnimRate / 0.75;
    
    if (FireMode[0] != None)
        FireMode[0].StartBerserk();
    if (FireMode[1] != None)
        FireMode[1].StartBerserk();
}

simulated function StopBerserk()
{
	bBerserk = false;
	UpdateBerserkRecoil();

	ReloadAnimRate = default.ReloadAnimRate;
    CockAnimRate = default.CockAnimRate;
    
    if ( (Level.GRI != None) && Level.GRI.WeaponBerserk > 1.0 )
		return;

    if (FireMode[0] != None)
        FireMode[0].StopBerserk();
    if (FireMode[1] != None)
        FireMode[1].StopBerserk();
}

// Recoil settles a quarter faster while berserk. Worked out from the weapon's own times on every call: this
// used to multiply what it found, and the calls do not come in pairs. StartBerserk comes again with every
// change to the weapon during one combo, and StopBerserk comes once for every weapon carried when the combo
// ends, whether it was in the hands during it or not
simulated function UpdateBerserkRecoil()
{
	if (RcComponent == None || RcComponent.Params == None)
		return;

	RcComponent.DeclineTime = RcComponent.Params.DeclineTime;
	RcComponent.DeclineDelay = RcComponent.Params.DeclineDelay;

	if (bBerserk)
	{
		RcComponent.DeclineTime *= 0.75f;
		RcComponent.DeclineDelay *= 0.75f;
	}
}

//==================================================================
// VEHICLE ENTRY/EXIT
//==================================================================
simulated function PlayerEnteredVehicle(Vehicle V)
{
	if (Role == ROLE_Authority)
		bServerReloading=false;
	ReloadState = RS_None;
	PlayIdle();

	if (class'BallisticWeapon'.default.CrosshairMode == CHM_Unreal)
		return;
	if (PlayerController(InstigatorController)!=None && PlayerController(InstigatorController).MyHud != None)
		HideStockCrosshair(false);
}
simulated function PlayerLeftVehicle(Vehicle V)
{
	if (class'BallisticWeapon'.default.CrosshairMode == CHM_Unreal)
		return;
	if (PlayerController(InstigatorController)!=None && PlayerController(InstigatorController).MyHud != None/* && (CrosshairPic1 != None || CrosshairPic2 != None)*/)
		HideStockCrosshair(true);
}

simulated event Tick(float DT)
{
	super.Tick(DT);

	if (NetHurryEnd > 0 && Role == ROLE_Authority)
		TickNetHurry();

	if (bScopeViewUnsent)
	{
		bScopeViewUnsent = false;
		ServerSetScopeView(bScopeView);
	}

	if (Instigator != None && Instigator.Weapon == self && OwnerLastVehicle != Instigator.DrivenVehicle )
	{
		if (Instigator.DrivenVehicle != None)
			PlayerEnteredVehicle(Instigator.DrivenVehicle);
		else
			PlayerLeftVehicle(OwnerLastVehicle);
		OwnerLastVehicle = Instigator.DrivenVehicle;
	}
}

// Check a few things and run the aiming tick
simulated event WeaponTick(float DT)
{
	Super.WeaponTick(DT);

	AimComponent.UpdateAim(DT);
	RcComponent.UpdateRecoil(DT);

	ApplyAimRotation();
	AimComponent.SetLastLookDir(GetPlayerAim());

	AimComponent.UpdateDisplacements(DT);

	if (Role == ROLE_Authority)
		SaveFireRot();

	if(AIController(Instigator.Controller) == None)
		TickSighting(DT);
	TickFireCounter(DT);
	TickSprintFire();

	// Ensure SprintControl is linked
    if (SprintControl == None)
	{
        LinkSprintControl();
		// Online it can show up after the sprint started
		if (SprintControl != None && SprintControl.bSprinting)
			PlayerSprint(true);
	}
	
	//FIXME. This shouldn't be necessary at all.
	if (bPreventReload && !IsFiring())
		bPreventReload = false;
		//if(CheckFireAnim()) -- removing due to penalization to guns with longer, decorative fire anims

	if (!bNoMag && level.TimeSeconds > BotTryReloadTime && AIController(InstigatorController) != None && (!InstigatorController.LineOfSightTo(AIController(InstigatorController).Enemy)) && BotShouldReload() )
	{
		BotTryReloadTime = level.TimeSeconds + 1.0;
		BotReload();
	}
}

simulated final function bool CheckFireAnim()
{
	local int i, channel;
	local Name anim;
	local float rate, frame;
	
	for (i = 0; i < NUM_FIRE_MODES; i ++)
	{
		if(!HasAnim(FireMode[i].FireAnim) || FireMode[i].FireAnim == IdleAnim)
			return true;
	}
	
	GetAnimParams(channel, anim, frame, rate);
	if (Anim == FireMode[0].FireAnim || Anim == FireMode[1].FireAnim)
		return false;
	if (Anim == FireMode[0].FireEndAnim || Anim == FireMode[1].FireEndAnim)
		return false;
	return true;
}

simulated function TickFireCounter (float DT)
{
	// Bots sometimes let go and pull again right away. Keep counting so that doesn't skip the wait after a burst
	if (BFireMode[0] != None && BFireMode[0].BotBurstPause())
		return;

	if (((!FireMode[1].bModeExclusive && !FireMode[0].bIsFiring) || !IsFiring()) && FireCount > 0) //afaik no alts use burst, this fixes hold to zoom scopes + semi weapons
		FireCount = 0;
}

//================================================================================
// NETCODE
//
// Rewind functions
//================================================================================

event ServerStartFire(byte Mode)
{
	if ( (Instigator != None) && (Instigator.Weapon != self) )
	{
		if ( Instigator.Weapon == None )
			Instigator.ServerChangedWeapon(None, self);
		else
			Instigator.Weapon.SynchronizeWeapon(self);
		return;
	}

	if (!FireMode[Mode].bIsFiring)
		FireCount = 0;

	if ( (FireMode[Mode].NextFireTime <= Level.TimeSeconds + FireMode[Mode].PreFireTime)
		&& StartFire(Mode) )
	{
		FireMode[Mode].ServerStartFireTime = Level.TimeSeconds;
		FireMode[Mode].bServerDelayStartFire = false;
	}
	else if ( FireMode[Mode].AllowFire() || OnlyWaitsForAim(Mode) )
	{
		FireMode[Mode].bServerDelayStartFire = true;
	}
	else
		ClientForceAmmoUpdate(Mode, AmmoAmount(Mode));
}

// With a low ping the owner can press fire again just before the tick that ends the aim displacement here. The shot waits
// for that tick, because the owner only asks once and would keep firing blanks until they let go.
final function bool OnlyWaitsForAim(byte Mode)
{
	local bool bCanFire;

	if (!bServerReloading || ReloadState != RS_None || !AimComponent.DisplacementEndsWithin(0.1))
		return false;

	bServerReloading = false;
	bCanFire = FireMode[Mode].AllowFire();
	bServerReloading = true;
	return bCanFire;
}

final function RewindCollisions()
{
    local PlayerController PC;
    local float Latency;

    if (RwColMgr == None)
    {
        //Log("BallisticWeapon::RewindCollisions: No Manager");
        return;
    }

    PC = PlayerController(InstigatorController);

    if (PC == None)
    {
        //Log("BallisticWeapon::RewindCollisions: Weapon not owned by PlayerController");
        return;
    }

    Latency = GetRewindLatency(PC);

    // a listen server's own player sees everyone where they are
    if (Latency <= 0)
        return;

    //Log("BallisticWeapon::RewindCollisions: Rewinding: Latency:" $ Latency);

    RewindActive = True;

    RwColMgr.RewindCollisions(Instigator, Latency);
}

//================================================================================
// GetRewindLatency
//
// How far back in game time the holder's machine showed the other players, when
// it fired the shot the server is tracing now.
//
// This is the round trip of the holder's connection, which the engine measures
// from packet acknowledgements. It used to be PlayerReplicationInfo.Ping, which
// doesn't fit:
// - the client sends that value itself (ServerUpdatePing), so a modified client
//   could have every shot rewound by a whole second
// - it starts out at the hitch of loading the map and only comes down by 1% per
//   position update, so for the first minute or so after joining shots were
//   rewound too far, up to twice the real ping
// - once settled it reads 80% of the round trip on purpose (the engine's
//   "placebo effect"), so from then on shots were rewound too little
//
// The round trip comes in real milliseconds and the rewind works in game time.
// Measured against what clients drew when they fired, it runs REWIND_TRIM long
// (servers at 30 and 60 Hz, clients at 60 to 250 fps, pings up to 300 ms).
//================================================================================
final function float GetRewindLatency(PlayerController PC)
{
    // a listen server's own player has no connection
    if (PC == None || Viewport(PC.Player) != None)
        return 0;

    // once per tick is plenty
    if (RewindLatencyTime != Level.TimeSeconds)
    {
        RewindLatencyTime = Level.TimeSeconds;
        RewindLatency = FMax(0, float(PC.ConsoleCommand("GETPING")) * 0.001f * Level.TimeDilation - REWIND_TRIM);
    }
    return RewindLatency;
}

//================================================================================
// SaveFireRot, GetPastFireRot
//
// The server decides the weapon's aim sway and recoil and sends them to its
// owner, whose screen shows them a round trip after the server had them. A
// shot from a remote player is aimed with the offset that player saw, so the
// server keeps the offset of the last second and looks it up as far back as
// collisions are rewound. With the current offset, shots went where the gun
// pointed a ping later: with quickly resetting recoil, tens of units off at
// range even at a standing target.
//
// Recoil of a shot the owner's machine predicted is on its screen when the
// shot is fired there, as it is on the server when the shot arrives here, so
// that part is taken as it is now (see RecoilComponent).
//================================================================================
final function SaveFireRot()
{
	local int i;

	if (Instigator == None || Instigator.IsLocallyControlled() || PlayerController(Instigator.Controller) == None)
	{
		FireRotHistory.Length = 0;
		return;
	}

	// a gap means the weapon wasn't held in between: start again
	if (FireRotHistory.Length > 0 && Level.TimeSeconds - FireRotHistory[FireRotHistory.Length - 1].Time > 0.25)
		FireRotHistory.Length = 0;

	// keep one sample from before the furthest a shot looks back
	while (FireRotHistory.Length > 1 && FireRotHistory[1].Time < Level.TimeSeconds - class'UnlaggedPawnCollision'.default.MaxUnlagTime)
		FireRotHistory.Remove(0, 1);

	i = FireRotHistory.Length;
	if (i > 0 && FireRotHistory[i - 1].Time == Level.TimeSeconds)
		i--;
	FireRotHistory.Length = i + 1;
	FireRotHistory[i].Time = Level.TimeSeconds;
	FireRotHistory[i].Rot = GetAimPivot();
	FireRotHistory[i].Esc = RcComponent.GetEscapePivot();
}

final function Rotator GetPastFireRot()
{
	local float T, Latency, Alpha;
	local int i;
	local Rotator A, B, AEsc, BEsc;

	Latency = GetRewindLatency(PlayerController(InstigatorController));
	if (Latency <= 0 || FireRotHistory.Length == 0)
		return GetFireRot();

	T = Level.TimeSeconds - Latency;

	// newest sample at or before that time
	for (i = FireRotHistory.Length - 1; i > 0 && FireRotHistory[i].Time > T; i--);

	A = FireRotHistory[i].Rot;
	AEsc = FireRotHistory[i].Esc;
	if (i < FireRotHistory.Length - 1 && FireRotHistory[i].Time < T)
	{
		B = FireRotHistory[i + 1].Rot;
		BEsc = FireRotHistory[i + 1].Esc;
		Alpha = (T - FireRotHistory[i].Time) / (FireRotHistory[i + 1].Time - FireRotHistory[i].Time);
		// small offsets from the view, nothing wraps
		A.Pitch += int((B.Pitch - A.Pitch) * Alpha);
		A.Yaw += int((B.Yaw - A.Yaw) * Alpha);
		AEsc.Pitch += int((BEsc.Pitch - AEsc.Pitch) * Alpha);
		AEsc.Yaw += int((BEsc.Yaw - AEsc.Yaw) * Alpha);
	}

	if (RcComponent.OwnerPredicts())
		return A + RcComponent.GetEscapePivot();
	return A + AEsc;
}

final function RestoreCollisions()
{
    if (RwColMgr == None || !RewindActive)
        return;

    //Log("BallisticWeapon::RestoreCollisions: Restoring");

    RwColMgr.RestoreCollisions();

    RewindActive = false;
}

//================================================================================
// NOTIFY FUNCTIONS
//
// Used to time reloading
//================================================================================

// Animation notify for when a shell is loaded in
simulated function Notify_ShellIn()
{
	local float BotSafety;
	local int AmmoNeeded;

	if (ReloadState == RS_Shovel)
	{
		ReloadState = RS_PostShellIn;
		if (Role == ROLE_Authority)
		{
			AmmoNeeded = Min(ShovelIncrement, GetMagCapacity() - MagAmmo + (int(!bNeedCock) * int(bMagPlusOne) * int(!bNonCocking) * int(MagAmmo > 0)));

			if (AmmoNeeded > Ammo[0].AmmoAmount)
				MagAmmo+=Ammo[0].AmmoAmount;
			else
				MagAmmo+=AmmoNeeded;
				Ammo[0].UseAmmo (AmmoNeeded, True);
		}
		class'BUtil'.static.PlayFullSound(self, ClipInSound, true);
		// A bot will stop reloading if they feel unsafe. Dumb ones will do this less
		if (AIController(InstigatorController) != None && MagAmmo > 0 && AIController(InstigatorController).Enemy != None)
		{
			BotSafety = FMin( Level.TimeSeconds - Instigator.LastPainTime, VSize(Instigator.Location - AIController(InstigatorController).Enemy.Location)/200 );
			if (AIController(InstigatorController).Skill + FRand()*2 > BotSafety)
				SkipReload();
		}
	}
}

// Animation notify for when the magazine is stuck in
simulated function Notify_ClipIn()
{
	local int AmmoNeeded;

	if (ReloadState == RS_None)
		return;
	ReloadState = RS_PostClipIn;
	class'BUtil'.static.PlayFullSound(self, ClipInSound, true);
	if (level.NetMode != NM_Client)
	{
		AmmoNeeded = GetMagCapacity() - MagAmmo + (int(!bNeedCock) * int(bMagPlusOne) * int(!bNonCocking) * int(MagAmmo > 0));
		if (AmmoNeeded > Ammo[0].AmmoAmount)
			MagAmmo+=Ammo[0].AmmoAmount;
		else
			MagAmmo += AmmoNeeded;
		Ammo[0].UseAmmo (AmmoNeeded, True);
	}
}

// Animation notify for when the magazine is pulled out
simulated function Notify_ClipOut()
{
	if (ReloadState == RS_None)
		return;
	ReloadState = RS_PreClipIn;
	class'BUtil'.static.PlayFullSound(self, ClipOutSound, true);
}

// Animation notify for when cocking action starts. Used to time sounds
simulated function Notify_CockStart()
{
	if (ReloadState == RS_None && !bNeedCock)	return;
	PlayPawnCockingInReload();
	ReloadState = RS_Cocking;
	class'BUtil'.static.PlayFullSound(self, CockSound, true);
}

// Animation notify for when cocking action starts for pullout fancy animations that use a different sound to Notify_CockStart. Used to time sounds
simulated function Notify_CockPullout()
{
	if (ReloadState == RS_None && !bNeedCock)	return;
	ReloadState = RS_Cocking;
	class'BUtil'.static.PlayFullSound(self, CockSelectSound, true);
}

// Animation notify for ejecting a cartridge
simulated function Notify_BrassOut()
{
	BFireMode[0].EjectBrass();
}

// Animation notify to make gun cock after fired
simulated function Notify_CockAfterFire()
{
	bPreventReload=false;
	if (bNeedCock && ReloadState == RS_None && MagAmmo > 0)
		CommonCockGun(1);
}

// Animation notify to make gun cock after reload
simulated function Notify_CockAfterReload()
{
	if (bNeedCock && ReloadState == RS_None && MagAmmo > 0)
		CommonCockGun(2);
}

// Animation notify for when the magazine is hit
simulated function Notify_ClipHit()
{
	class'BUtil'.static.PlayFullSound(self, ClipHitSound, true);
}

//================================================================================
// END NOTIFIES
//================================================================================

//================================================================================
// ANIM PLAY FUNCTIONS
//
// These are called to play anims and can be overridden in subclasses.
//================================================================================

simulated function PlayIdle()
{
	if (MeleeState == MS_Pending)
	{
		MeleeState = MS_Held;
		MeleeFireMode.PlayPreFire();
		if (SprintControl != None && SprintControl.bSprinting)
			PlayerSprint(false);
		ServerMeleeHold();
		return;
	}
	
	/*
	if (IsFiring())
		return;
	*/
	
	if (SightingState != SS_None)
	{
		if (SafePlayAnim(IdleAnim, 1.0))
			FreezeAnimAt(0.0);
	}
	
	else if (bScopeView)
	{
		if(HasAnim(ZoomOutAnim) && SafePlayAnim(ZoomOutAnim, 1.0))
			FreezeAnimAt(0.0);
	}
	
	else
	    SafeLoopAnim(IdleAnim, IdleAnimRate, IdleTweenTime, ,"IDLE");
}

simulated function PlayReload()
{
	if (bShovelLoad)
		SafePlayAnim(StartShovelAnim, StartShovelAnimRate, , 0, "RELOAD");
	else
	{
	    if (MagAmmo < 1 && HasAnim(ReloadEmptyAnim))
			SafePlayAnim(ReloadEmptyAnim, ReloadAnimRate, , 0, "RELOAD");
		else	SafePlayAnim(ReloadAnim, ReloadAnimRate, , 0, "RELOAD");
	}
}

simulated function PlayShovelEnd()
{
	if (bNeedCock && HasAnim(EndShovelEmptyAnim))
		SafePlayAnim(EndShovelEmptyAnim, EndShovelAnimRate, 0.1, ,"RELOAD");
	else SafePlayAnim(EndShovelAnim, EndShovelAnimRate, 0.1, ,"RELOAD");
}

simulated function PlayShovelLoop()
{
	SafePlayAnim(ReloadAnim, ReloadAnimRate, 0.0, , "RELOAD");
	// The server's, which goes to everybody: the player's own call here was the only one ever seen
	if (Role == ROLE_Authority && BallisticAttachment(ThirdPersonActor) != None && BallisticAttachment(ThirdPersonActor).ReloadAnim != '')
		if (Instigator.IsA('BallisticPawn'))
			Instigator.SetAnimAction('Shovel');
}

// The rate of the cocking animation. Cocking that ends a reload follows the server's Reload Scale like the rest
// of the reload, cocking after each shot (pump, bolt) is part of how fast the gun fires and follows the Fire
// Rate scale; any other cocking goes at the weapon's own rate
simulated final function float GetCockAnimRate()
{
	if (bReloadCocking)
		return CockAnimRate * class'BallisticReplicationInfo'.default.ReloadScale;
	if (bFireCocking)
		return CockAnimRate * FMax(class'BallisticReplicationInfo'.default.FireRateScale, 0.1);
	return CockAnimRate;
}

// The blend into the cocking animation: a fifth of a second, shortened or stretched with the animation where a
// scale changes its rate (at a rate three times as high the fixed blend was a third of the whole cocking)
simulated final function float GetCockTweenTime()
{
	if (CockAnimRate <= 0 || GetCockAnimRate() <= 0)
		return 0.2;
	return 0.2 * CockAnimRate / GetCockAnimRate();
}

simulated function PlayCocking(optional byte Type)
{
    local float AdjustedCockAnimRate;

    AdjustedCockAnimRate = GetCockAnimRate();

    if (Type == 2 && HasAnim(CockAnimPostReload))
        SafePlayAnim(CockAnimPostReload, AdjustedCockAnimRate, GetCockTweenTime(), , "RELOAD");
    else
        SafePlayAnim(CockAnim, AdjustedCockAnimRate, GetCockTweenTime(), , "RELOAD");

    if (SightingState != SS_None)
        TemporaryScopeDown(default.SightingTime);
}

//================================================================================
// END ANIM PLAY FUNCTIONS
//================================================================================

simulated function ClientJamMode(byte Mode)
{
	if (level.NetMode == NM_Client)
		BFireMode[Mode].DoJam();
}

// Called when reloading sequence ends. (sequence includes cocking)
simulated function ReloadFinished()
{
	if (Role == ROLE_Authority)
		bServerReloading=false;
	if (BFireMode[0] != None)
		BFireMode[0].WeaponReloaded();
	if (BFireMode[1] != None)
		BFireMode[1].WeaponReloaded();
}

// Returns true if gun will need reloading after a certain amount of ammo is consumed. Subclass for special stuff
simulated function bool MayNeedReload(byte Mode, float Load)
{
	if (!bNoMag && BFireMode[Mode]!= None && BFireMode[Mode].bUseWeaponMag && (/*MagAmmo < 1 || */MagAmmo - Load < 1))
		return true;
	return bNeedReload;
}

simulated function EmptyFire (byte Mode)
{
	if (/*bNeedReload && */ClientState == WS_ReadyToFire && FireCount < 1 && Instigator.IsLocallyControlled())
		RequestEmptyReload(Mode);
}

// The engine asks the held fire mode to start every tick while it can't, and each of those asks lands in EmptyFire.
// ServerStartReload is reliable, so one request is enough: it is sent again only after a while, for when the server
// turned it down (still busy, or a gun that never reloads). A client sent one each frame until the server's reload
// came back, and for as long as the button was held when it never did
simulated final function RequestEmptyReload(byte Mode)
{
	if (Level.TimeSeconds < NextEmptyReloadTime)
		return;
	NextEmptyReloadTime = Level.TimeSeconds + 0.25;
	ServerStartReload(Mode);
}

// Fire pressed. Change weapon if out of ammo, reload if empty mag or skip reloading if possible
simulated function FirePressed(float F)
{
	if (!HasAmmo())
		OutOfAmmo();
	else if (bNeedReload && ClientState == WS_ReadyToFire)
	{
		//Do nothing!
	}
	else if (bCanSkipReload && ((ReloadState == RS_Shovel) || (ReloadState == RS_PostShellIn) || (ReloadState == RS_PreClipOut)))
	{
		ServerSkipReload();
		if (Level.NetMode == NM_Client)
			SkipReload();
	}
	//mod
	else if (ReloadState == RS_None && bNeedCock && !bPreventReload && MagAmmo > 0 && !IsFiring() && level.TimeSeconds > FireMode[0].NextfireTime)
	{
		CommonCockGun();
		if (Level.NetMode == NM_Client)
			ServerCockGun();
	}
}

//Weapons should only drop if they're not doing something else
simulated function OutOfAmmo()
{
    if ( Instigator == None || !Instigator.IsLocallyControlled() || HasAmmo() || bPreventReload)
        return;
		
    DoAutoSwitch();
}

simulated function Fire(float F)	{	FirePressed(0);	}
simulated function AltFire(float F)	{	if (bAltTriggerReload)FirePressed(1);	}

//Skip reloading if fire is pressed in time
simulated function SkipReload()
{
	if (ReloadState == RS_Shovel || ReloadState == RS_PostShellIn)
	{//Leave shovel loop and go to EndShovel
		PlayShovelEnd();
		ReloadState = RS_EndShovel;
	}
	else if (ReloadState == RS_PreClipOut)
	{//skip reload if magazine has not yet been pulled out
		ReloadState = RS_PostClipIn;
		SetAnimFrame(ClipInFrame);
	}
}
final function ServerSkipReload()	{	SkipReload();	}

final function ServerStopReload()	{	ReloadState = RS_None;	}

//================================================================================
// ADS HANDLING
//
// Azarael notes:
// 
// In netplay, a lot of the ADS management is client side.
// The client is responsible for managing:
// - whether the player wishes to scope; 
// - the point that the scope request is at; 
// - notifying the server that a scope attempt is in progress so that aim can be stabilized;
// - notifying the server that the weapon should change to using scoped parameters.
// 
// This is exploitable and it should be fixed.
//--------------------------------------------------------------------------------
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// CanUseSights
//
// Returns true if the player may enter iron sights
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
simulated function bool CanUseSights()
{
	if 
	( 
		(SprintControl != None && SprintControl.bSprinting) || 
		ClientState == WS_BringUp || 
		ClientState == WS_PutDown || 
		ReloadState != RS_None || 
		MeleeState != MS_None
	) 
		return false;

	return true;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// ScopeView
//
// If not in ADS, zeroes aim on the server and flags that sight interpolation
// should begin.
//
// If in ADS, ends ADS mode on client and server.
//
// Toggle mode: should 
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
exec simulated function ScopeView()
{
	bScopeHeld      = true;
	bPendingSightUp = false;

    // abort any scope view in progress
	if (bScopeView)
	{
        bScopeDesired = false;
		StopScopeView();
		return;
	}
	
	// weapon does not have iron sights
	if (!bUseSights)
		return;

	// can't use ADS right now. A sprint alone is not in the way: the sight key ends it, as a shot does
	if (!SightsEndSprint())
		return;

    switch (ScopeHandling)
    {
        case SH_Default:
        case SH_Hold:
            bScopeDesired = true;
            break;
        case SH_Toggle:
            bScopeDesired = !bScopeDesired;
            break;
    }

    if (bScopeDesired)
	{	
        ZeroAim(SightingTime); //Level out sights over aim adjust time to stop the "shunt" effect
	
		// need to go to the first frame of idle for things to look natural
		// as we'll freeze that frame once the weapon goes to the top
        if (!IsFiring() && !bNoTweenToScope)
            SafeTweenAnim(IdleAnim, SightingTime);

        if (AimComponent.AllowADS())
            PlayScopeUp();
    }

	else
    {
        ServerReaim(0.1);

        if( InstigatorController.IsA( 'PlayerController' ) && ZoomType == ZT_Smooth)
            PlayerController(InstigatorController).StopZoom();
    }
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// ScopeViewRelease
//
// Notifies the weapon that the player no longer wishes to scope.
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
exec simulated function ScopeViewRelease()
{
	bScopeHeld = false;

	if (!bUseSights)
		return;

    switch (ScopeHandling)
    { 
        case SH_Hold:       // abandon ADS on key release
            if (bScopeView)
                StopScopeView();
            bScopeDesired = false;
            break;
        case SH_Default:    // abandon ADS attempt on key release
            bScopeDesired = false;
        case SH_Toggle:     // do nothing on key release
            break;
    }

    if (!bScopeView)
		ServerReaim(0.1);

	if( InstigatorController.IsA( 'PlayerController' ) && ZoomType == ZT_Smooth)
		PlayerController(InstigatorController).StopZoom();
}

simulated final function bool CanContinueScope()
{
	if (AimComponent.IsDisplaced())
		return false;

	if (ReloadState != RS_None && ReloadState != RS_Cocking)
		return false;

	if (Instigator.Controller.bRun == 0 && Instigator.Physics == PHYS_Walking)
		return false;
	
	if (SprintControl != None && SprintControl.bSprinting)
		return false;

	if (class'BallisticReplicationInfo'.static.IsRealism() && Instigator.Physics == PHYS_Falling)
		return false;

	return true;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// CheckScope
//
// Called at intervals to ensure the player can still maintain ADS view.
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
simulated function bool CheckScope()
{
	if (level.TimeSeconds < NextCheckScopeTime)
		return true;

	NextCheckScopeTime = level.TimeSeconds + 0.25;
		
	if (!CanContinueScope())
	{
		StopScopeView();
		return false;
	}

	return true;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// StartScopeView
//
// Called when entering full ADS mode, which is either when the weapon has 
// interpolated to its final ADS position, or a scope up animation has ended.
//
// Enters ADS mode, switches parameters, applies any necessary zoom and 
// modifies the crosshairs.
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
simulated final function StartScopeView()
{
	if (ZoomType != ZT_Irons)
		StartScopeZoom();
	
	SetScopeView(true);
	ScopeModifyCrosshair();
		
	if (bPendingSightUp)
		bPendingSightUp=false;

	if (!bNeedCock)
		PlayIdle();
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// ServerSetScopeView
//
// Called on clients when transitioning to or from full ADS mode to notify 
// the server of the change.
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final function ServerSetScopeView(bool bNewValue)
{	
	SetScopeView(bNewValue);	
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// SetScopeView
//
// Called on client and server when transitioning to or from full ADS mode.
// On the client, this is called from StartScopeView and StopScopeView.
// On the server, this is called from the client's SetScopeView.
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
simulated final function SetScopeView(bool bNewValue)
{
	if (bScopeView == bNewValue)
		return;

	// A change made while this machine handles ClientDisplaceAim is sent from the next tick (see there)
	if (Level.NetMode == NM_Client)
	{
		if (bServerScopeChange)
			bScopeViewUnsent = true;
		else
			ServerSetScopeView(bNewValue);
	}

	if (Role == ROLE_Authority && ThirdPersonActor != None)
		BallisticAttachment(ThirdPersonActor).SetAimed(bNewValue);
		
	bScopeView = bNewValue;

	if (Role == ROLE_Authority)
	{
		if (!Instigator.IsLocallyControlled())
		{
			BindScopeViewFactors();
			// Whether the aim is bound to the view is this player's own doing, and was so on its machine before word
			// of it got here. A shot that comes in now is not aimed with where the gun pointed before that
			FireRotHistory.Length = 0;
		}
	}

	OnScopeViewChanged();
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// StopScopeView
//
// Called on client when leaving full ADS mode.
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
simulated final function StopScopeView(optional bool bNoAnim)
{
	SetScopeView(false);
	
	if (ZoomType != ZT_Irons)
	{
		if (BFireMode[0] != None && BFireMode[0].MuzzleFlash != None)
			AttachToBone(BFireMode[0].MuzzleFlash, 'tip');
		if (BFireMode[1] != None && BFireMode[1].MuzzleFlash != None)
			AttachToBone(BFireMode[1].MuzzleFlash, 'tip');
	}
	
	PlayScopeDown(bNoAnim);
	
	bScopeDesired = False;

	if (ZoomType != ZT_Irons)
		EndScopeZoom();
		
	ScopeRestoreCrosshair();
}

//------------------------------------------------------------------------
// Animations (general)
//
// Also used to invoke various events
//------------------------------------------------------------------------
// Play the scope down anim or start the 'sighting' repositioning of gun
simulated function PlayScopeDown(optional bool bNoAnim)
{
	if (!bNoAnim && HasAnim(ZoomOutAnim))
	    SafePlayAnim(ZoomOutAnim, class'BallisticReplicationInfo'.default.AimSpeedScale);
	else if (SightingState == SS_Active || SightingState == SS_Raising)
		SightingState = SS_Lowering;

    BlendFire();

	InstigatorController.bRun = 0;
}

// Play the scope up anim or start the 'sighting' repositioning of gun
// Azarael - Anti TCC compatible zoom
simulated function PlayScopeUp()
{
	if (HasAnim(ZoomInAnim))
	    SafePlayAnim(ZoomInAnim, class'BallisticReplicationInfo'.default.AimSpeedScale);
	else
		SightingState = SS_Raising;

	if (InstigatorController == None)
		return;

	if(ZoomType == ZT_Irons && PlayerController(InstigatorController) != None)
		PlayerController(InstigatorController).bZooming = True;

	InstigatorController.bRun = 1;
}

//------------------------------------------------------------------------
// Animations (specific)
// 
// This code is invoked only when the weapon uses actual animations to scope
// The only weapon that does is the M75-TIC
//------------------------------------------------------------------------
// Scope up anim just ended. Either go into scope view or move the scope back down again
simulated function ScopeUpAnimEnd()
{
	if (!bUseSights || (SprintControl != None && SprintControl.bSprinting))
	{
		PlayScopeDown();
		return;
	}

	if (bPendingSightUp)
	{
		StartScopeView();
		bPendingSightUp=false;
	}

	else if (bScopeDesired)
	{
		StartScopeView();
        bScopeDesired = false;
	}
	else
		PlayScopeDown();
}

// Scope down anim has just ended. Play idle anims if the anim was frozen.
simulated function ScopeDownAnimEnd()
{
	local int Channel;
	local name Anim;
	local float Frame, Rate;
	
	GetAnimParams(Channel, Anim, Frame, Rate);
	if (!bPendingSightUp && Frame == 0.0f) //Frozen idle anim
		PlayIdle();
	PlayerController(InstigatorController).bZooming = False;
}

//------------------------------------------------------------------------
//	Events
//------------------------------------------------------------------------
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// OnScopeViewChanged
//
// Called whenever bScopeView is modified.
// 
// Mod authors should override this and call the super version in order 
// to implement any handling which depends on being scoped or not.
//
// This function SHOULD NOT be overridden to apply aim or recoil modifiers
// directly!
//
// You should instead call another function from here (such as 
// ApplySuppressorAimModifiers() for example) and that function should also
// be linked in with OnAimParamsChanged() below, to ensure the recoil and 
// aim behaviour is consistent when the underlying parameters are changed 
// or a recalculation is otherwise forced.
//
// The handling of ApplyADSAimModifiers() below demonstrates how this 
// should look.
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
simulated function OnScopeViewChanged()
{
	if (bScopeView)
	{
		AimComponent.ApplyADSModifiers(); 
		ApplyADSAimModifiers();
	}
	else 
		AimComponent.Recalculate();
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// OnAimParamsChanged
//
// Called whenever the AimComponent is asked to recalculate, either 
// explicitly or when its basic parameters are changed.
//
// If this function has been called, any modifications applied on top of 
// the aim component's basic parameters (such as scope view, suppressor, 
// berserk etc) have been removed. 
//
// Mod authors should override this function and check which of their 
// modifications still apply, then reapply them from here, as is done 
// for ADS and core accuracy scaling below.
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
simulated function OnAimParamsChanged()
{
	if (bScopeView)
	{
		AimComponent.ApplyADSModifiers(); 
		ApplyADSAimModifiers();
	}

	if (class'BallisticReplicationInfo'.default.AccuracyScale != 1)
	{
		AimComponent.AimSpread.Min *= class'BallisticReplicationInfo'.default.AccuracyScale;
		AimComponent.AimSpread.Max *= class'BallisticReplicationInfo'.default.AccuracyScale;
	}
}

//------------------------------------------------------------------------
// Aim parameter modification
//------------------------------------------------------------------------

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// BindScopeViewFactors
//
// Called to change the view binding level of the Aim and Recoil components.
// When in ADS mode, all aim and recoil movement is bound 100% to the view,
// and the weapon's point of aim is always equal to the player's view rotation.
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
simulated final function BindScopeViewFactors()
{	
	if (bScopeView)
	{
		AimComponent.OnADSViewStart();
		RcComponent.OnADSViewStart();
	}
	else
	{
		AimComponent.OnADSViewEnd();
		RcComponent.OnADSViewEnd();
	}
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// ApplyADSAimModifiers
//
// This function should be overridden to apply any aim system changes 
// which a particular weapon might want for ADS mode.
// 
// This function should ONLY be used to apply aim system modifiers -
// those which affect the AimComponent - as it will be called whenever 
// the AimComponent recalculates!
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
simulated function ApplyADSAimModifiers()
{	
    AimComponent.ChaosDeclineTime *= 2.0;
    AimComponent.ChaosSpeedThreshold *= 0.7;
}

//------------------------------------------------------------------------
// FOV changing
//------------------------------------------------------------------------
simulated function StartScopeZoom()
{
	local PlayerController PC;

	PC = PlayerController(InstigatorController);

	if (ZoomInSound.Sound != None)	
		class'BUtil'.static.PlayFullSound(self, ZoomInSound);

	if (PC == None || !CanUseSights())
		return;

    PlayerZoom(PC);
}

simulated final function PlayerZoom(PlayerController PC)
{
    switch(ZoomType)
	{
		case ZT_Smooth:
			PC.StartZoomWithMax((90-FullZoomFOV)/88); //PC.DefaultFOV
			break;
		case ZT_Minimum:
			PC.bZooming=True;
			PC.SetFOV(FClamp(90.0 - ((90-FullZoomFOV)/88 * MinFixedZoomLevel) * 88.0, 1, 170));
			PC.ZoomLevel = MinFixedZoomLevel;
			PC.DesiredZoomLevel = MinFixedZoomLevel;
			break;
		case ZT_Fixed:
			PC.bZooming=True;
			PC.SetFOV(class'BUtil'.static.CalcZoomFOV(PC.DefaultFOV, MaxZoom)); 
			PC.ZoomLevel = (90 - PC.FOVAngle) / 88;
			PC.DesiredZoomLevel = PC.ZoomLevel;
			break;
		case ZT_Logarithmic:
			PC.bZooming=True;
			LogZoomLevel = loge(MinZoom)/loge(MaxZoom);
			PC.SetFOV(class'BUtil'.static.CalcZoomFOV(PC.DefaultFOV,  2 ** ((loge(MaxZoom)/loge(2)) * LogZoomLevel))); 
			PC.ZoomLevel = (90 - PC.FOVAngle) / 88;
			PC.DesiredZoomLevel = PC.ZoomLevel;
			//2 to the power of what two must be raised to to get maxzoom.
			//therefore when zoom level is 0, the power is 0 = 2**0 = 1.
			//when zoom level is 1, the power is 2 ** log2(maxzoom) == maxzoom.
			//fix this!
			break;
	}
}

simulated final function EndScopeZoom()
{	
	local PlayerController PC;
	local float RestoreFOV;

	PC = PlayerController(InstigatorController);

	if (ZoomOutSound.Sound != None)	
		class'BUtil'.static.PlayFullSound(self, ZoomOutSound);
	
	// Only a player's view zooms (a bot has no PlayerController)
	if (PC == None)
		return;

	OldZoomFOV = PC.FovAngle;

	// On turrets, restore to TurretFOV instead of DefaultFOV
	if (BallisticTurret(Instigator) != None && BallisticTurret(Instigator).TurretFOV > 0)
		RestoreFOV = BallisticTurret(Instigator).TurretFOV;
	else
		RestoreFOV = PC.DefaultFOV;

	PC.SetFOV(RestoreFOV);
	PC.bZooming = False;
}

simulated function ChangeZoom (float Value)
{
	local PlayerController PC;
	local float OldZoomLevel;
	local float NewZoomLevel;
	local int SoughtFOV;
	
	PC = PlayerController(InstigatorController);
	if (PC == None /*|| PC.DesiredZoomLevel != PC.ZoomLevel*/)
		return;
		
	if (bInvertScope)
		Value*=-1;

	OldZoomLevel = PC.ZoomLevel;

	switch(ZoomType)
	{
		case ZT_Smooth:
			NewZoomLevel = FClamp(PC.ZoomLevel+Value, 0.05, (90-FullZoomFOV)/88);
			break;
		case ZT_Minimum:
			NewZoomLevel = FClamp(PC.ZoomLevel + Value * (  (90-FullZoomFOV)/88 - ((90-FullZoomFOV)/88 * MinFixedZoomLevel)   ), MinFixedZoomLevel, (90-FullZoomFOV)/88);
			break;
		case ZT_Logarithmic:
			Value *= 1f - (loge(MinZoom)/loge(MaxZoom));
			LogZoomLevel = FClamp(LogZoomLevel + Value, loge(MinZoom)/loge(MaxZoom), 1);
			SoughtFOV = class'BUtil'.static.CalcZoomFOV(PC.DefaultFOV, 2 **((loge(MaxZoom)/loge(2)) * LogZoomLevel)); 
			NewZoomLevel = (90 - SoughtFOV) / 88;
	}
	if (NewZoomLevel > OldZoomLevel)
	{
		if (ZoomInSound.Sound != None)	class'BUtil'.static.PlayFullSound(self, ZoomInSound);
	}
	else if (NewZoomLevel < OldZoomLevel)
	{
		if (ZoomOutSound.Sound != None)	class'BUtil'.static.PlayFullSound(self, ZoomOutSound);
	}
	
	PC.bZooming = true;
	
	if (NewZoomLevel == OldZoomLevel)
		return; //our zoom was max or min
		
	if (ZoomType == ZT_Logarithmic)
	{
		PC.SetFOV(SoughtFOV);
		PC.ZoomLevel = NewZoomLevel;
	}
	PC.DesiredZoomLevel = NewZoomLevel;
}

//------------------------------------------------------------------------
// Crosshair
//------------------------------------------------------------------------
simulated final function ScopeModifyCrosshair()
{
	local PlayerController PC;

	PC = PlayerController(InstigatorController);

	// In third person the sights leave the view as it is, and a Ballistic crosshair stays up (see DrawCrosshairs)
	if (PC.bBehindView && class'BallisticWeapon'.default.CrosshairMode != CHM_Unreal)
		return;

	if ( PC.bBehindView )
		bNoCrosshairInScope = False;
	else
		bNoCrosshairInScope = default.bNoCrosshairInScope;
		
	//Take down normal crosshairs if the weapon has none in scope view
	if (bNoCrosshairInScope)
	{
		if (class'BallisticWeapon'.default.CrosshairMode == CHM_Unreal && !StockCrosshairHidden())
		{
			bStandardCrosshairOff = True;
			HideStockCrosshair(true);
		}
	}

	// Show standard UT2004 crosshairs for any weapon without one in scope view
	else if (StockCrosshairHidden())
		HideStockCrosshair(false);
}

// Hiding the UT2004 crosshair.
// HUD.bCrosshairShow is the player's saved setting. It used to be left switched off for as long as a Ballistic weapon
// with its own crosshair was up, and anything that saved the HUD in that time (the HUD size keys, the HUD settings
// page) wrote it to User.ini as off. Now the wish is kept here and the HUD flag is only off while a frame is drawn:
// ApplyStockCrosshair before the HUD draws, RestoreStockCrosshair (from BallisticInteraction) after it.
simulated final function HideStockCrosshair(bool bHide)
{
	// only the local player's weapon has a say
	if (Instigator == None || !Instigator.IsLocallyControlled() || PlayerController(Instigator.Controller) == None)
		return;
	class'BallisticWeapon'.default.bStockCrosshairHidden = bHide;
	if (!bHide)
		RestoreStockCrosshair(PlayerController(Instigator.Controller).MyHud);
}

simulated final function bool StockCrosshairHidden()
{
	return class'BallisticWeapon'.default.bStockCrosshairHidden;
}

simulated final function ApplyStockCrosshair()
{
	local PlayerController PC;

	if (!class'BallisticWeapon'.default.bStockCrosshairHidden || Instigator == None)
		return;
	PC = PlayerController(Instigator.Controller);
	if (PC == None || PC.MyHud == None || !PC.MyHud.bCrosshairShow || PC.MyHud.PawnOwner != Instigator)
		return;
	PC.MyHud.bCrosshairShow = false;
	class'BallisticWeapon'.default.bStockCrosshairApplied = true;
}

static final function RestoreStockCrosshair(HUD H)
{
	if (!default.bStockCrosshairApplied)
		return;
	class'BallisticWeapon'.default.bStockCrosshairApplied = false;
	if (H != None)
		H.bCrosshairShow = true;
}

simulated final function ScopeRestoreCrosshair()
{
	if (bStandardCrosshairOff)
	{
		if (class'BallisticWeapon'.default.CrosshairMode == CHM_Unreal)
		{
			bStandardCrosshairOff = False;
			if (PlayerController(InstigatorController) != None && PlayerController(InstigatorController).myHud != None)
				HideStockCrosshair(false);
		}
	}
	// Ballistic crosshair users: Hide crosshair if weapon has crosshair in scope
	else if (class'BallisticWeapon'.default.CrosshairMode != CHM_Unreal)
	{
		if (PlayerController(InstigatorController) != None && PlayerController(InstigatorController).myHud != None)
			HideStockCrosshair(true);
	}
}

//------------------------------------------------------------------------
// Temporary scope drop (in response to long gun, etc)
//------------------------------------------------------------------------
// Tell the weapon lower and wait until anims are over to go back to scope/sight view
simulated function TemporaryScopeDown(optional float NewSightingTime, optional float StartPhase)
{
	if (!bScopeView && SightingState == SS_None)
		return;

    bScopeDesired = false;

	StopScopeView();
	if (StartPhase != 0.0)
		SightingPhase = StartPhase;
}

// anim has ended and we're still pending sight up so tell it to go back up
// This isn't used in Pro - it's counterintuitive
simulated function ScopeBackUp(optional float NewSightingTime, optional float StartPhase)
{
	if (StartPhase != 0.0)
		SightingPhase = StartPhase;
	PlayScopeUp();
}

//------------------------------------------------------------------------
// Rendering
//------------------------------------------------------------------------
simulated function RenderSightFX(Canvas Canvas)
{
	local coords C;

	if (SightFX != None)
	{
		C = GetBoneCoords(SightFXBone);
		SightFX.SetLocation(C.Origin);
		if (RenderedHand < 0)
			SightFX.SetRotation( OrthoRotation(C.XAxis, -C.YAxis, C.ZAxis) );
		else
			SightFX.SetRotation( OrthoRotation(C.XAxis, C.YAxis, C.ZAxis) );
		Canvas.DrawActor(SightFX, false, false, DisplayFOV);
	}
}

// The engine turns an actor on a bone by reading a rotation off the bone's axes. On the mirrored left hand mesh those
// axes are mirrored too, and what it reads is rolled the wrong way round. Roll each augment by as much as that is off.
simulated function MirrorGunAugments()
{
	local int i;
	local coords C;
	local vector X, Y, Z;
	local rotator R;

	for (i = 0; i < GunAugments.Length && i < WeaponParams.GunAugments.Length; i++)
	{
		if (GunAugments[i] == None)
			continue;
		R = WeaponParams.GunAugments[i].AugmentRot;
		C = GetBoneCoords(WeaponParams.GunAugments[i].BoneName);
		GetAxes(R, X, Y, Z);
		// the roll the engine reads for the augment as its layout turns it
		R.Roll += 32768 - 2 * OrthoRotation(C.XAxis * X.X + C.YAxis * X.Y + C.ZAxis * X.Z,
			C.XAxis * Y.X + C.YAxis * Y.Y + C.ZAxis * Y.Z, C.XAxis * Z.X + C.YAxis * Z.Y + C.ZAxis * Z.Z).Roll;
		GunAugments[i].SetRelativeRotation(R);
	}
}

simulated function DrawFPWeapon( Canvas Canvas )
{
    local int m;
	local vector NewScale3D;
	local rotator CenteredRotation;
	local name AnimSeq;
	local float frame,rate;
	local bool bDressed;

    if (Instigator == None)
        return;

	if ( InstigatorController != None )
		Hand = Clamp(InstigatorController.Handedness, -1, 1);

	// update display FOVs if changed resolution, or if the engine's own widescreen correction was switched
	if (Level.TimeSeconds >= NextHorizPlusCheck)
	{
		NextHorizPlusCheck = Level.TimeSeconds + 0.5;
		if (class'BUtil'.static.GetHorizPlusScale(PlayerController(Instigator.Controller)) != CachedHorizPlus)
			CachedCanvasX = 0;
	}
	if (Canvas.SizeX != CachedCanvasX || Canvas.SizeY != CachedCanvasY)
		CalcDisplayFOVs(Canvas.SizeX, Canvas.SizeY);

    // draw muzzleflashes/smoke for all fire modes so idle state won't
    // cause emitters to just disappear
    for (m = 0; m < NUM_FIRE_MODES; m++)
    {
        if (FireMode[m] != None)
        {
            FireMode[m].DrawMuzzleFlash(Canvas);
        }
    }

	if ( (OldMesh != None) && (bUseOldWeaponMesh != (OldMesh == Mesh)) )
	{
		GetAnimParams(0,AnimSeq,frame,rate);
		bInitOldMesh = true;
		if ( bUseOldWeaponMesh )
			LinkMesh(OldMesh);
		else
			LinkMesh(Default.Mesh);
		PlayAnim(AnimSeq,rate,0.0);
	}

    if ( (Hand != RenderedHand) || bInitOldMesh )
    {
		newScale3D = Default.DrawScale3D;
		if ( Hand != 0 )
			newScale3D.Y *= Hand;
		SetDrawScale3D(newScale3D);
		for (m = 0; m < GunAugments.Length; m++)
		{
			if (GunAugments[m] != None)
			{
				NewScale3D = GunAugments[m].Default.DrawScale3D;
				if (Hand < 0)
					NewScale3D.Y *= -1;
				else if (m < WeaponParams.GunAugments.Length)
					GunAugments[m].SetRelativeRotation(WeaponParams.GunAugments[m].AugmentRot);
				GunAugments[m].SetDrawScale3D(NewScale3D);
			}
		}
		SetDrawScale(Default.DrawScale);
		CenteredRoll = Default.CenteredRoll;
		CenteredYaw = Default.CenteredYaw;
		CenteredOffsetY = Default.CenteredOffsetY;
		PlayerViewPivot = Default.PlayerViewPivot;
		SmallViewOffset = Default.SmallViewOffset;
		if ( SmallViewOffset == vect(0,0,0) )
			SmallViewOffset = Default.PlayerviewOffset;
		bInitOldMesh = false;
		if ( Default.SmallEffectOffset == vect(0,0,0) )
			SmallEffectOffset = EffectOffset + Default.PlayerViewOffset - SmallViewOffset;
		else
			SmallEffectOffset = Default.SmallEffectOffset;
		if ( Mesh == OldMesh )
		{
			SmallEffectOffset = EffectOffset + OldPlayerViewOffset - OldSmallViewOffset;
			PlayerViewPivot = OldPlayerViewPivot;
			SmallViewOffset = OldSmallViewOffset;
			if ( Hand != 0 )
			{
				PlayerViewPivot.Roll *= Hand;
				PlayerViewPivot.Yaw *= Hand;
			}
			CenteredRoll = OldCenteredRoll;
			CenteredYaw = OldCenteredYaw;
			CenteredOffsetY = OldCenteredOffsetY;
			SetDrawScale(OldDrawScale);
		}
		else if ( Hand == 0 )
		{
			PlayerViewPivot.Roll = Default.PlayerViewPivot.Roll;
			PlayerViewPivot.Yaw = Default.PlayerViewPivot.Yaw;
		}
		else
		{
			PlayerViewPivot.Roll = Default.PlayerViewPivot.Roll * Hand;
			PlayerViewPivot.Yaw = Default.PlayerViewPivot.Yaw * Hand;
		}
		RenderedHand = Hand;
	}
	if (WeaponParams != None && WeaponParams.ViewOffset != vect(0,0,0))
		PlayerViewOffset = WeaponParams.ViewOffset;
	else if ( class'PlayerController'.Default.bSmallWeapons )
		PlayerViewOffset = SmallViewOffset;
	else if ( Mesh == OldMesh )
		PlayerViewOffset = OldPlayerViewOffset;
	else
		PlayerViewOffset = Default.PlayerViewOffset;
	
	if ( Hand == 0 )
		PlayerViewOffset.Y = CenteredOffsetY;
	else
		PlayerViewOffset.Y *= Hand;

    SetLocation( Instigator.Location + Instigator.CalcDrawOffset(self) );
    if ( Hand == 0 )
    {
		CenteredRotation = Instigator.GetViewRotation();
		CenteredRotation.Yaw += CenteredYaw;
		CenteredRotation.Roll = CenteredRoll;
	    SetRotation(CenteredRotation);
    }
    else
	    SetRotation( Instigator.GetViewRotation() );

	PreDrawFPWeapon();	// Laurent -- Hook to override things before render (like rotation if using a staticmesh)

    bDrawingFirstPerson = true;
	if (RenderedHand < 0)
		MirrorGunAugments();
	if (class'BallisticMod'.default.bLiveReflections)
	{
		if (Reflections == None)
			Reflections = class'GunReflections'.static.GetFor(self);
		bDressed = Reflections != None && Reflections.Dress(self, Canvas);
	}
    Canvas.DrawActor(self, false, false, DisplayFOV);
	if (bDressed)
		Reflections.Undress(self);
    bDrawingFirstPerson = false;
	DrawGunBrass(Canvas);
	if ( Hand == 0 )
		PlayerViewOffset.Y = 0;

	if (SightFX != None)
		RenderSightFX(Canvas);
}

// Draw the scope view
simulated event RenderOverlays (Canvas C)
{
	if ( (Instigator == None) || (Instigator.Controller == None))
		return;

	ApplyStockCrosshair();

	if (!bScopeView || ZoomType == ZT_Irons)
		DrawFPWeapon(C);
	else
	{
		SetLocation(Instigator.Location + Instigator.CalcDrawOffset(self));
		SetRotation(Instigator.GetViewRotation());

		DrawScopeMuzzleFlash(C);
		DrawScopeOverlays(C);
	}

	// The crosshairs are drawn with the weapon info (NewDrawWeaponInfo). With that switched off, or the whole HUD,
	// nothing drew them, and the UT2004 one is hidden: no crosshair at all.
	if (PlayerController(Instigator.Controller) != None && PlayerController(Instigator.Controller).MyHud != None
		&& (PlayerController(Instigator.Controller).MyHud.bHideHud || !PlayerController(Instigator.Controller).MyHud.bShowWeaponInfo))
		DrawCrosshairs(C);
}

simulated function DrawScopeMuzzleFlash(Canvas C)
{
	local Vector X, Y, Z;

	GetViewAxes(X, Y, Z);

	if (BFireMode[0].MuzzleFlash != None)
	{
		BFireMode[0].MuzzleFlash.SetLocation(Instigator.Location + Instigator.EyePosition() + X * SMuzzleFlashOffset.X + Z * SMuzzleFlashOffset.Z);
		BFireMode[0].MuzzleFlash.SetRotation(Instigator.GetViewRotation());
		C.DrawActor(BFireMode[0].MuzzleFlash, false, false, DisplayFOV);
	}

	if (BFireMode[1].MuzzleFlash != None)
	{
		BFireMode[1].MuzzleFlash.SetLocation(Instigator.Location + Instigator.EyePosition() + X * SMuzzleFlashOffset.X + Z * SMuzzleFlashOffset.Z);
		BFireMode[1].MuzzleFlash.SetRotation(Instigator.GetViewRotation());
		C.DrawActor(BFireMode[1].MuzzleFlash, false, false, DisplayFOV);
	}
}

// override to draw before the scope is drawn
simulated function PreDrawScope(Canvas C, int OffsetX, int OffsetY, int SizeX, int SizeY)
{

}

simulated function DrawScopeOverlays(Canvas C)
{
	local int ScopeSizeX, ScopeSizeY;

	local int ScopeOffsetX, ScopeOffsetY;

	if (ScopeViewTex == None)
		return;

	C.SetDrawColor(255,255,255,255);
	C.Style = ERenderStyle.STY_Alpha;
	C.ColorModulate.W = 1;

	ScopeSizeY = C.SizeY * ScopeScale;
	ScopeSizeX = ScopeSizeY * ScopeXScale;
	
	ScopeOffsetX = (C.SizeX - ScopeSizeX) / 2;
	ScopeOffsetY = (C.SizeY - ScopeSizeY) / 2;

	C.SetPos(ScopeOffsetX, ScopeOffsetY);
	PreDrawScope(C, ScopeOffsetX, ScopeOffsetY, ScopeSizeX, ScopeSizeY);

	// draw bars where the scope image does not reach
	if (ScopeOffsetY > 0)
	{
		// top bar
		C.SetPos(C.OrgX, C.OrgY);
		C.DrawTile(ScopeViewTex, C.SizeX, ScopeOffsetY, 8, 8, 1, 1);

		// bottom bar
		C.SetPos(C.OrgX, C.SizeY - ScopeOffsetY);
		C.DrawTile(ScopeViewTex, C.SizeX, ScopeOffsetY, 8, 8, 1, 1);
	}

	// left bar
	C.SetPos(C.OrgX, ScopeOffsetY);
	C.DrawTile(ScopeViewTex, ScopeOffsetX, ScopeSizeY, 8, 8, 1, 1);

	// right bar
	// exaggerate because of an issue when drawing scopes that have an X scaler applied
	// (aspect-correct scopes are fine)
	C.SetPos(C.SizeX - ScopeOffsetX - 4, ScopeOffsetY);
	C.DrawTile(ScopeViewTex, ScopeOffsetX + 4, ScopeSizeY, 8, 8, 1, 1);

	// actual scope
	C.SetPos(ScopeOffsetX, ScopeOffsetY);
	C.DrawTile(ScopeViewTex, ScopeSizeX, ScopeSizeY, 0, 0, 1024, 1024);
}

// Cut in before the gun is rendered and move it around if we're trying to use sight view...
simulated function PreDrawFPWeapon()
{
	if (SightingState != SS_None)
		PositionSights();

	AimComponent.OnPreDrawFPWeapon();
}

// Relocate the weapon according to sight view.
// Improved ironsights.
// SightZoomFactor used instead of FullZoomFOV.
simulated function PositionSights()
{
	local Vector SightPos, Offset, NewLoc, OldLoc;//, X,Y,Z;
	local PlayerController PC;
	local float BaseFOV;

	//bots can't use sights
	PC=PlayerController(InstigatorController);

	if (PC == None)
		return;

	// On turrets, use TurretFOV as the base instead of DefaultFOV
	if (BallisticTurret(Instigator) != None && BallisticTurret(Instigator).TurretFOV > 0)
		BaseFOV = BallisticTurret(Instigator).TurretFOV;
	else
		BaseFOV = PC.DefaultFOV;

	if (SightBone != '')
		SightPos = GetBoneCoords(SightBone).Origin - Location;

	OldLoc = Instigator.Location + Instigator.CalcDrawOffset(self);
	Offset = SightOffset; 
	
	Offset.X += float(Normalize(Instigator.GetViewRotation()).Pitch) / 8192;
	
	NewLoc = (PC.CalcViewLocation-(Instigator.WalkBob * (1 - (SightingPhase * (1 - SightBobScale))))) - (SightPos + ViewAlignedOffset(Offset));

	if (SightingPhase >= 1.0)
	{	// Weapon locked in sight view
		SetLocation(NewLoc);
		SetRotation(Instigator.GetViewRotation() + SightPivot);
		DisplayFOV = SightDisplayFOV;

		if (SightingState == SS_Raising)
		{
			AimComponent.OnADSViewStart();
			RcComponent.OnADSViewStart();
		}

		if (ZoomType == ZT_Irons)
			PC.DesiredFOV = class'BUtil'.static.CalcZoomFOV(BaseFOV, SightZoomFactor); // FIXME: don't want to do tan/arctan on every tick
	}
	
	else if (SightingPhase <= 0.0)
	{	// Weapon completely lowered
		SetLocation(OldLoc);
		SetRotation(Instigator.GetViewRotation());
		DisplayFOV = BaseDisplayFOV;
		PlayerController(InstigatorController).bZooming = False;

		if (SightingState == SS_Lowering)
		{
			AimComponent.OnADSViewEnd();
			RcComponent.OnADSViewEnd();
		}

		if(ZoomType == ZT_Irons)
		{
	        PC.DesiredFOV = BaseFOV;
			PC.SetFOV(BaseFOV);
			PC.bZooming = False;
		}
	}
	else
	{	// Gun is on the move...
		SetLocation(class'BUtil'.static.VSmerp(SightingPhase, OldLoc, NewLoc));
		SetRotation(Instigator.GetViewRotation() + SightPivot * SightingPhase);
		DisplayFOV = Smerp(SightingPhase, BaseDisplayFOV, SightDisplayFOV);

		AimComponent.UpdateADSTransition(SightingPhase);
		RcComponent.UpdateADSTransition(SightingPhase);

		if (ZoomType == ZT_Irons)
	        PC.DesiredFOV = class'BUtil'.static.CalcZoomFOV(BaseFOV, Lerp(SightingPhase, 1, SightZoomFactor));
	}
}

//------------------------------------------------------------------------
// Update
//------------------------------------------------------------------------
// Interpolate our generated 'sighting anims' (the gun's movement to and from the sight view position)
simulated function TickSighting (float DT)
{
	// The owner's machine decides when the sights have to come down and tells the server (SetScopeView).
	// The server used to check for network clients as well and could leave the sights without the client knowing,
	// e.g. a hit lifting the player off the ground for a moment in Realism. It then stayed out until the client lowered them
	if (bScopeView && Instigator.IsLocallyControlled())
		CheckScope();

	if (!Instigator.IsFirstPerson() && SightingState != SS_None)
		PositionSights();
	
	switch (SightingState)
	{
	case SS_None:
	case SS_Active:
		return;
	case SS_Raising:
		// Raising gun to sight position
		if (SightingPhase < 1.0)
		{
			if ((bScopeDesired || bPendingSightUp) && CanUseSights())
				SightingPhase += DT/SightingTime;
			else
			{
				SightingState = SS_Lowering;
				InstigatorController.bRun = 0;
			}
		}
		else
		{	// Got all the way up. Now go to scope/sight view
			SightingPhase = 1.0;
			SightingState = SS_Active;
			ScopeUpAnimEnd();
		}
		break;
	case SS_Lowering:
		// Lowering gun from sight pos
		if (SightingPhase > 0.0)
		{
			if (bScopeDesired && CanUseSights())
				SightingState = SS_Raising;
			else
				SightingPhase -= DT/SightingTime;
		}
		else
		{	// Got all the way down. Tell the system our anim has ended...
			SightingPhase = 0.0;
			SightingState = SS_None;

			ScopeDownAnimEnd();
			DisplayFOV = BaseDisplayFOV;
		}
		break;
	}
}

// Tell the client to exit scope view
simulated final function ClientScopeDown()	{	if (level.NetMode != NM_Client)	return;		StopScopeView();	}

simulated function bool WeaponCentered()
{
	return ( bSpectated || bScopeView || (Hand > 1) );
}

// Swap sighted offset and pivot for left handers
simulated function SetHand(float InHand)
{
	super.SetHand(InHand);
	if (WeaponParams == None)
		return;
	if (Hand < 0)
	{
		SightOffset.Y = WeaponParams.SightOffset.Y * -1;
		SightPivot.Roll = WeaponParams.SightPivot.Roll * -1;
		SightPivot.Yaw = WeaponParams.SightPivot.Yaw * -1;
	}
	else
	{
		SightOffset.Y = WeaponParams.SightOffset.Y;
		SightPivot.Roll = WeaponParams.SightPivot.Roll;
		SightPivot.Yaw = WeaponParams.SightPivot.Yaw;
	}
}
//---------------------------------------------------------------------------
// END ADS HANDLING
//===========================================================================


//================================================================================
// KEY EVENTS
//
// This is the standard form of a key event pipeline. There are 8 functions covering all events and behavior related to
// a key on both client and server side.
// First the exec function is called on local machine. It would normally be used to call the server function. It could
// be used in subclasses to implement client side only features that need not interact with the server. The server
// function runs only on the server and should be used to do server side only stuff. The client function can be called
// from the server and is a handy way to get back to the client after the server has done its stuff. The Common function
// is not replcated and is useful for stuff that is common to both client and server. The Release functions mirror
// normal four, but should be used when a key is released.
// E.g. for reloading functions:
// Exec called when key pressed and calls Server. Server verifys that reloading is ok and runs some server reload stuff,
// the Client function and the Common function. Client function does some client reload stuff and calls Common function.
// Common function does commons stuff like set up timing, etc...
//================================================================================

//================================================================================
// WEAPON SPECIAL
//
// Weapon Special key event. Client side before server has any say. 
// Override for client only WS functions. Calls ServerWeaponSpecial.
//---------------------------------------------------------------------------
exec simulated function WeaponSpecial(optional byte i)
{ 
	WeaponSpecialImpl(i);
}

simulated function WeaponSpecialImpl(byte i)
{
	if(!Instigator.bNoWeaponFiring)	
		ServerWeaponSpecial(i);	
}

// Server side WS event. Override for server side WS funcs. ClientWeaponSpecial can be called from here.
function ServerWeaponSpecial(optional byte i);

// Client WS. This is the call back from server. Not called by default...
simulated function ClientWeaponSpecial(optional byte i);

// Actual implementation of WeaponSpecial. Stuff common to client and server here. Should be called from any of these. Not Called by default.
simulated function CommonWeaponSpecial(optional byte i);

// WeaponSpecial Key Released Event... Works the same as the press stuff...
exec simulated function WeaponSpecialRelease(optional byte i){ if(!Instigator.bNoWeaponFiring) ServerWeaponSpecialRelease(i); }
function ServerWeaponSpecialRelease(optional byte i);
simulated function ClientWeaponSpecialRelease(optional byte i);
simulated function CommonWeaponSpecialRelease(optional byte i);
//---------------------------------------------------------------------------
// END WEAPON SPECIAL
//===========================================================================


//===========================================================================
// WEAPON COCKING
//---------------------------------------------------------------------------
exec simulated function CockGun(optional byte Type)		{if (bNonCocking || ReloadState != RS_None || ClientState == WS_BringUp || bPreventReload) return; ServerCockGun(Type); }
simulated function ClientCockGun (optional byte Type)	{ CommonCockGun(Type);							}
function ServerCockGun(optional byte Type)
{	
	if (bNonCocking || ReloadState != RS_None || bPreventReload) 
		return;
	bServerReloading=True; 
	ClientCockGun(Type); 
	CommonCockGun(Type);				
}

//This is run by AnimEnd() when reload or fire sequence finishes
//or by Timer() when BringUp time is finished
simulated function CommonCockGun(optional byte Type)
{
	local int m;

	if (bNonCocking || ReloadState == RS_Cocking || bPreventReload) //Azarael - G5 fix
		return;
	if (Role == ROLE_Authority)
		bServerReloading=true;
	PlayPawnCocking();
	// Asked here, before the state says nothing but "cocking": PlayCocking looked at the state for this and
	// so never found a reload
	bReloadCocking = (Type == 2 || ReloadState != RS_None);
	bFireCocking = (Type == 1 && !bReloadCocking);
	ReloadState = RS_Cocking;
	PlayCocking(Type);
	for (m=0; m < NUM_FIRE_MODES; m++)
		if (BFireMode[m] != None)
			BFireMode[m].CockingGun(Type);
}

// The cocking in third person. The server tells the pawn, whose AnimAction goes to everybody, the gun's own player
// included
simulated final function PlayPawnCocking()
{
	if (Role == ROLE_Authority && Instigator != None && Instigator.IsA('BallisticPawn')
		&& BallisticAttachment(ThirdPersonActor) != None && BallisticAttachment(ThirdPersonActor).CockingAnim != '')
		Instigator.SetAnimAction('CockGun');
}

// A reload animation that works the action itself (most ReloadEmpty animations, a shovel end with the pump) cocks
// the gun at its Notify_CockStart, without CommonCockGun: third person showed the reload and never the cocking.
// Called by the notify before the state turns to cocking. Not for a cocking already under way, nor for a pullout
// or a fire animation with the cocking in it (the pullout plays only on the player's own machine, the fire
// animations have third person fire animations of their own)
simulated final function PlayPawnCockingInReload()
{
	if (ReloadState != RS_None && ReloadState != RS_Cocking && ReloadState != RS_GearSwitch)
		PlayPawnCocking();
}

// Whether this bring up plays the pullout with the cocking in it (CockSelectAnim), which cocks the gun. Asked by
// BringUp, and by the pawn on the server when it plays the third person weapon switch: that pullout plays only on
// the player's own machine, so its cocking notify never tells the pawn
simulated function bool CocksInBringUp()
{
	return bNeedCock && MagAmmo > 0 && HasAnim(CockSelectAnim);
}
//---------------------------------------------------------------------------
// END WEAPON COCKING
//===========================================================================

//===========================================================================
// MELEE ATTACKS
//---------------------------------------------------------------------------
final simulated function SetMeleeGunLength()
{
	// A weapon without a gun length stays without one. Giving it one for the hold switched the wall check on,
	// and the offset the check found then stayed when the length went back to 0 and the check stopped
	AimComponent.GunLength = FMin(1, default.GunLength);
}

final simulated function SetDefaultGunLength()
{
	AimComponent.GunLength = default.GunLength;
}

exec simulated function MeleeHold()
{
	MeleeHoldImpl();
}

simulated function MeleeHoldImpl()
{
	if (MeleeFireMode == None || !HasAnim(MeleeFireMode.FireAnim) || (ClientState != WS_ReadyToFire && ClientState != WS_Bringup) || (MeleeState != MS_None && MeleeState != MS_Strike))
		return;
		
	if (MeleeState == MS_Strike)
		MeleeState = MS_StrikePending;
	//Gun is firing. Set pending flag, AnimEnd will handle the rest.
	else if (IsFiring() || ClientState == WS_Bringup)
		MeleeState = MS_Pending;
	else
	{
		MeleeState = MS_Held;
		ReloadState = RS_None;
		MeleeFireMode.PlayPreFire();

		SetMeleeGunLength();
		
		if (SprintControl != None && SprintControl.bSprinting)
			PlayerSprint(false);
		ServerMeleeHold();
	}
}

function AddSpeedModification(float value)
{
	if (value > 1f && SprintControl != None && SprintControl.bSprinting)
		PlayerSprint(false);

	PlayerSpeedFactor = FMin(PlayerSpeedFactor * value, value);

	UpdateSpeed();
}

function RemoveSpeedModification(float value)
{
	if (value > 1f && SprintControl != None && SprintControl.bSprinting)
		PlayerSprint(true);

	PlayerSpeedFactor = default.PlayerSpeedFactor;

	UpdateSpeed();
}

function UpdateSpeed()
{
	local float NewSpeed;

	// delegate where possible
	if (SprintControl != None)
	{
		SprintControl.UpdateSpeed();
		return;
	}

	// Turret weapons have no Instigator when deployed
	if (Instigator == None)
		return;

	// fallback if sprint control isn't in use
	NewSpeed = class'BallisticReplicationInfo'.default.PlayerGroundSpeed * PlayerSpeedFactor;
    //log("BW UpdateSpeed: "$class'BallisticReplicationInfo'.default.PlayerGroundSpeed$" * "$PlayerSpeedFactor);

	if (xPawn(Instigator) != None && ComboSpeed(xPawn(Instigator).CurrentCombo) != None)
    {
        //log("BW UpdateSpeed: "$NewSpeed$" * 1.4");
		NewSpeed *= 1.4;
    }

	if (Instigator.GroundSpeed != NewSpeed)
		Instigator.GroundSpeed = NewSpeed;

    //log("BW UpdateSpeed: "$NewSpeed);
}

function ServerMeleeHold()
{
	local name Anim;
	local float Frame, Rate;

	if (MeleeFireMode == None || !HasAnim(MeleeFireMode.FireAnim))
		return;
	if (Instigator == None || Instigator.Weapon != self)
		return;
	// The client holds again once its own strike has ended: refuse a hold while this strike has barely started,
	// or a modified client could strike as fast as it sends hold and release
	if (MeleeState == MS_Strike)
	{
		GetAnimParams(0, Anim, Frame, Rate);
		if (Anim == MeleeFireMode.FireAnim && Frame < 0.5)
			return;
	}
	//PlayerController(InstigatorController).ClientMessage("ServerMeleeHold");
	MeleeState = MS_Held;
	ReloadState = RS_None;
	bServerReloading=True; //lock the gun to prevent desynchronisation
	MeleeFireMode.HoldStartTime = Level.TimeSeconds;
	MeleeFireMode.PlayPreFire();
	SetMeleeGunLength();
	bPreventReload = True;
}

exec simulated function MeleeRelease()
{
	MeleeReleaseImpl();
}

simulated function MeleeReleaseImpl()
{
	if (MeleeFireMode == None || ClientState != WS_ReadyToFire || MeleeState == MS_None)
		return;
	switch(MeleeState)
	{
		case MS_Pending: 
			MeleeState = MS_None; 
			break;
		case MS_StrikePending: 
			MeleeState = MS_Strike; 
			break;
		case MS_Held:
			if (Role < Role_Authority)
			{
				MeleeState = MS_Strike;
				MeleeFireMode.PlayFiring();
				if (SprintControl != None && SprintControl.bSprinting)
					PlayerSprint(true);
			}
			ServerMeleeRelease();
			SetDefaultGunLength();
			break;
	}
}

final function ServerMeleeRelease()
{
	// A strike only follows a hold the server accepted
	if (MeleeFireMode == None || MeleeState != MS_Held)
		return;
	//PlayerController(InstigatorController).ClientMessage("ServerMeleeRelease");
	MeleeState = MS_Strike;
	if (Instigator.IsLocallyControlled())
		MeleeFireMode.PlayFiring();
	else MeleeFireMode.ServerPlayFiring();
	MeleeFireMode.DoFireEffect();
	SetDefaultGunLength();
	//Trace, damage code
	//Fire delay
}

final function ApplyAttackFatigue()
{
	local float Penalty;
	
	// a gun's own melee strike (MeleeFireClass): neither fire mode is a melee one
	if (MeleeFireMode != None && MeleeState > MS_Pending)
		Penalty = MeleeFireMode.FatiguePerStrike * 2.5;
	else if (BallisticMeleeFire(FireMode[1]) != None && (FireMode[1].IsFiring() || BallisticMeleeFire(FireMode[0]) == None))
		Penalty = BallisticMeleeFire(BFireMode[1]).FatiguePerStrike * 2.5;
	else if (BallisticMeleeFire(BFireMode[0]) != None)
		Penalty = BallisticMeleeFire(BFireMode[0]).FatiguePerStrike * 2.5;
	else if (MeleeFireMode != None)
		Penalty = MeleeFireMode.FatiguePerStrike * 2.5;
	
	ApplyBlockFatigue(Penalty);
}

final function ApplyBlockFatigue(float value)
{
	MeleeFatigue = FMin(1, MeleeFatigue + value);
	
	ClientApplyBlockFatigue(value);
}

simulated final function ClientApplyBlockFatigue(float value)
{
	if (Level.NetMode != NM_Client)
		return;
	MeleeFatigue = FMin(1, MeleeFatigue + value);
}

simulated final function bool IsHoldingMelee()
{
	if (BallisticMeleeFire(BFireMode[1]) != None && BFireMode[1].IsFiring())
		return true;
	
	if (MeleeState > MS_Pending)
		return true;

	return false;
}
//---------------------------------------------------------------------------
// END MELEE ATTACKS
//===========================================================================

simulated final function bool SprintActive()
{
	return class'BallisticReplicationInfo'.default.bWeaponJumpOffsetting && SprintControl != None && SprintControl.bSprinting;
}

//===========================================================================
// SPRINT AND FIRE
//
// A sprint turns the gun away, and a gun that is turned away is not fired. Pressing fire ends the sprint, the gun
// comes back quickly and then shoots. The sight key ends it too, and the sights rise meanwhile (ScopeView).
//
// The machine of the player holding the gun decides all of it. It holds the press back until its gun is there, so
// what the server hears of is a sprint that ended and, a moment later, fire that starts. The server's own part is
// to see that the two never run together.
//
// Both are rules of the game style, bFireEndsSprint and bSightsEndSprint, and off unless a server switches them on:
// then a gun fires from where a sprint holds it and the sight key waits for the sprint to be over, as they used to.
//---------------------------------------------------------------------------
// Sprinting, by the key or by what the sprint control has made of it
simulated final function bool HolderSprints()
{
	return SprintControl != None && (SprintControl.bSprinting || SprintControl.IsSprintActive());
}

// Whether a fire mode needs the gun pointed where its holder looks: the ones that shoot something.
// With the rule switched off none does, and a gun fires from where the sprint holds it
simulated function bool FireEndsSprint(int Mode)
{
	if (!class'BallisticReplicationInfo'.default.bFireEndsSprint)
		return false;
	if (bAimDisabled || FireMode[Mode] == None || !class'BallisticReplicationInfo'.default.bWeaponJumpOffsetting || !AimComponent.HasSprintOffset())
		return false;
	if (BallisticMeleeFire(FireMode[Mode]) != None)
		return false;
	return BallisticInstantFire(FireMode[Mode]) != None || BallisticProjectileFire(FireMode[Mode]) != None;
}

// Whether the key of a fire mode is down or, with bStale, has been since before the sprint under way began
simulated final function bool FireKeyDown(int Mode, optional bool bStale)
{
	local bool bAlt;

	if (Instigator == None || Instigator.Controller == None)
		return false;

	bAlt = (Mode == 1);
	if (default.ExchangeFireModes != 0)
		bAlt = !bAlt;

	if (bStale)
	{
		if (SprintControl == None)
			return false;
		if (bAlt)
			return SprintControl.bStaleAltFire;
		return SprintControl.bStaleFire;
	}

	if (bAlt)
		return Instigator.Controller.bAltFire != 0;
	return Instigator.Controller.bFire != 0;
}

// The gun is wanted: a sprint ends, and the gun comes back from where the sprint put it within MaxTime
simulated function EndSprintPose(float MaxTime)
{
	if (SprintControl != None)
		SprintControl.CancelSprint(MaxTime);
	if (!bAimDisabled)
		AimComponent.CancelSprintOffset(MaxTime);
}

// Fire can start. True if a sprint, or the gun not being back from one, keeps it from starting just yet. This is asked
// again on every tick the trigger stays down, and TickSprintFire sees to a trigger that does not
simulated function bool SprintHoldsFire(int Mode)
{
	if (Instigator == None || PlayerController(Instigator.Controller) == None || !FireEndsSprint(Mode))
		return false;

	if (!Instigator.IsLocallyControlled())
	{
		EndRemoteSprint(Mode);
		return false;
	}

	// down since before the sprint began: sprinting was the later wish
	if (HolderSprints() && FireKeyDown(Mode, true))
		return true;

	// The sprint ends here. One that is over already may have left the gun on its way back at its own pace
	if (HolderSprints() || AimComponent.InSprintOffset())
		EndSprintPose(AimComponent.Params.SprintCancelTime);
	if (!AimComponent.InSprintOffset())
		return false;

	SprintQueuedFire[Mode] = 1;
	return true;
}

// A mode that fires when it is let go is being let go. That is its shot: it ends a sprint and waits for the gun as any
// other does. Only the trigger going up is held back, not a weapon being put away or one that stops by itself
simulated function bool SprintHoldsRelease(int Mode)
{
	if (Instigator == None || !Instigator.IsLocallyControlled() || PlayerController(Instigator.Controller) == None)
		return false;
	if (bNoSprintHold || ClientState != WS_ReadyToFire || Instigator.PendingWeapon != None || FireKeyDown(Mode) || !FireEndsSprint(Mode))
		return false;

	if (HolderSprints() || AimComponent.InSprintOffset())
		EndSprintPose(AimComponent.Params.SprintCancelTime);
	return AimComponent.InSprintOffset();
}

// Server: the owner's machine has ended the sprint for a shot or its sights and its gun is coming back within MaxTime.
// Where this server keeps a copy of the gun's sprint offset, that does the same
function HurrySprintOffset(float MaxTime)
{
	if (!bAimDisabled)
		AimComponent.CancelSprintOffset(FClamp(MaxTime, 0, AimComponent.Params.SprintCancelTime));
}

// Server: a remote player's fire mode is about to shoot. That player's machine has held it back until its gun was
// there and has ended the sprint. This ends a sprint the word of which has not got here first
function EndRemoteSprint(int Mode)
{
	if (Role == ROLE_Authority && Instigator != None && !Instigator.IsLocallyControlled() && PlayerController(Instigator.Controller) != None
		&& SprintControl != None && SprintControl.bSprintActive && FireEndsSprint(Mode))
		SprintControl.StopSprint();
}

// The holder has begun to sprint. With the trigger down that was the later of the two wishes: the gun stops firing
// and the trigger does nothing until it is pressed again or the sprint is over. A mode that fires when it is let go
// stays held, and letting it go is what ends the sprint (SprintHoldsRelease)
simulated function SprintStarted()
{
	local int m;

	if (Instigator == None || PlayerController(Instigator.Controller) == None)
		return;

	for (m = 0; m < NUM_FIRE_MODES; m++)
	{
		SprintQueuedFire[m] = 0;
		if (FireMode[m] == None || !FireMode[m].bIsFiring || FireMode[m].bFireOnRelease || !FireEndsSprint(m))
			continue;
		if (Instigator.IsLocallyControlled())
			ClientStopFire(m);
		// the owner's machine does that for itself: this is for one that does not
		else if (Role == ROLE_Authority)
			StopFire(m);
	}
}

// Local player: fire was pressed while the gun was coming back from a sprint and let go again before it was there.
// The press is not lost, the shot goes when the gun is back. With the trigger down the engine asks by itself
simulated function TickSprintFire()
{
	local int m;

	if (Instigator == None || !Instigator.IsLocallyControlled() || PlayerController(Instigator.Controller) == None)
		return;

	for (m = 0; m < NUM_FIRE_MODES; m++)
	{
		if (SprintQueuedFire[m] == 0 || FireKeyDown(m))
			continue;
		if (FireMode[m] == None || FireMode[m].bIsFiring || ClientState != WS_ReadyToFire || HolderSprints())
		{
			SprintQueuedFire[m] = 0;
			continue;
		}
		if (AimComponent.InSprintOffset())
			continue;

		SprintQueuedFire[m] = 0;
		ClientStartFire(m);
		// With the trigger up the engine stops it again on this tick, before the shot it would fire on the next.
		// A mode that fires when it is let go fires then anyway
		if (FireMode[m].bIsFiring && !FireMode[m].bFireOnRelease && FireMode[m].PreFireTime <= 0)
			FireMode[m].ModeDoFire();
	}
}

simulated event ClientStopFire(int Mode)
{
	// The engine comes back with this on every tick the trigger is up
	if (FireMode[Mode] != None && FireMode[Mode].bFireOnRelease && FireMode[Mode].bIsFiring && SprintHoldsRelease(Mode))
		return;

	Super.ClientStopFire(Mode);
}

// Stops all fire on the spot, for getting into a vehicle
simulated function ImmediateStopFire()
{
	bNoSprintHold = true;
	Super.ImmediateStopFire();
	bNoSprintHold = false;
}

// The sight key was pressed. True if the sights can come up, which they can out of a sprint: it ends here, and the
// gun comes back from where the sprint put it while the sights rise
simulated function bool SightsEndSprint()
{
	local bool bWasSprinting, bCan;

	if (!class'BallisticReplicationInfo'.default.bSightsEndSprint)
		return CanUseSights();
	if (!HolderSprints() && (bAimDisabled || !AimComponent.InSprintOffset()))
		return CanUseSights();

	// would they come up but for the sprint?
	bWasSprinting = SprintControl != None && SprintControl.bSprinting;
	if (bWasSprinting)
		SprintControl.bSprinting = false;
	bCan = CanUseSights();
	if (bWasSprinting)
		SprintControl.bSprinting = true;

	if (bCan)
		EndSprintPose(FMin(AimComponent.Params.SprintCancelTime, SightingTime));
	return bCan;
}

//===========================================================================
// RELOADING
//
// Run on client, send call to server. It will send it back if reload is valid.
//---------------------------------------------------------------------------
exec simulated function Reload (optional byte i)
{
	if (ClientState == WS_ReadyToFire && ReloadState == RS_None) 
		ServerStartReload(i);	
}

//First this is run on the server
function ServerStartReload (optional byte i)
{
	local int m;

	if (bPreventReload)
		return;
		
	if (ReloadState != RS_None)
		return;
		
	if (MagAmmo >= GetMagCapacity() + (int(!bNeedCock) * int(bMagPlusOne) * int(!bNonCocking)))
	{
		if (bNeedCock)
			ServerCockGun(0);
		return;
	}
	
	if (Ammo[0].AmmoAmount < 1)
		return;

	for (m=0; m < NUM_FIRE_MODES; m++)
		if (FireMode[m] != None && FireMode[m].bIsFiring)
			StopFire(m);

	bServerReloading = true;
	
	if (BallisticAttachment(ThirdPersonActor) != None && BallisticAttachment(ThirdPersonActor).ReloadAnim != '')
		if (Instigator.IsA('BallisticPawn'))
			Instigator.SetAnimAction('ReloadGun');
		
	CommonStartReload(i);	//Server animation
	ClientStartReload(i);	//Client animation
}
//This is called by the server once it has decided that the reload is possible
//This is run on client by server
simulated function ClientStartReload(optional byte i)
{
	if (Level.NetMode == NM_Client)
		CommonStartReload(i);
}
// Prepare to reload, set reload state, start anims. Called on client and server
simulated function CommonStartReload (optional byte i)
{
	local int m;
	if (ClientState == WS_BringUp)
		ClientState = WS_ReadyToFire;
	if (bShovelLoad)
		ReloadState = RS_StartShovel;
	else
		ReloadState = RS_PreClipOut;
	PlayReload();

	if (bScopeView && Instigator.IsLocallyControlled())
		TemporaryScopeDown(Default.SightingTime);
	for (m=0; m < NUM_FIRE_MODES; m++)
		if (BFireMode[m] != None)
			BFireMode[m].ReloadingGun(i);

	if (bCockAfterReload)
		bNeedCock=true;
	if (bCockOnEmpty && MagAmmo < 1)
		bNeedCock=true;
	bNeedReload=false;
}
exec simulated function ReloadRelease(optional byte i);
function ServerReloadRelease(optional byte i);
simulated function ClientReloadRelease(optional byte i);
simulated function CommonReloadRelease(optional byte i);
//---------------------------------------------------------------------------
// END RELOADING
//===========================================================================

//===========================================================================
// FIRE MODE SWITCHING
//
// Request is sent to server to switch mode. 
// Server validates request and replicates to clientif switch was successful. 
// Each side then implements any necessary switching by itself.
//---------------------------------------------------------------------------
exec simulated function SwitchWeaponMode (optional byte ModeNum)	
{
	if (ModeNum == 0)
		ServerSwitchWeaponMode(255);
	else ServerSwitchWeaponMode(ModeNum-1);
}

// Cycle through the various weapon modes
function ServerSwitchWeaponMode (byte NewMode)
{
	if (NewMode == 255)
		NewMode = CurrentWeaponMode + 1;
	
	while (NewMode != CurrentWeaponMode && (NewMode >= WeaponModes.length || WeaponModes[NewMode].bUnavailable) )
	{
		if (NewMode >= WeaponModes.length)
			NewMode = 0;
		else
			NewMode++;
	}

	if (!WeaponModes[NewMode].bUnavailable)
	{
		CommonSwitchWeaponMode(NewMode);
		ClientSwitchWeaponMode(CurrentWeaponMode);
		NetUpdateTime = Level.TimeSeconds - 1;
	}
}

simulated function CommonSwitchWeaponMode(byte NewMode)
{
	local int LastMode;

	if (Instigator == None)
		return;

	LastMode = CurrentWeaponMode;
	CurrentWeaponMode = NewMode;

    ParamsClasses[GameStyleIndex].static.SetFireParams(self);

	BFireMode[0].SwitchWeaponMode(CurrentWeaponMode);
	BFireMode[1].SwitchWeaponMode(CurrentWeaponMode);

	if (WeaponModes[LastMode].RecoilParamsIndex != WeaponModes[CurrentWeaponMode].RecoilParamsIndex)
	{
		ParamsClasses[GameStyleIndex].static.SetRecoilParams(self);
	}

	if (WeaponModes[LastMode].AimParamsIndex != WeaponModes[CurrentWeaponMode].AimParamsIndex)
	{
		ParamsClasses[GameStyleIndex].static.SetAimParams(self);
	}

	CheckBurstMode();

	// a bot's switch (local on a server) is not the player's choice
	if (ModeHandling == MR_Last && Instigator.IsLocallyControlled() && Instigator.IsHumanControlled())
    {
        default.LastWeaponMode = CurrentWeaponMode;
    }

	// A mode that changes what alt fire does shows the key hints again, with the new alt fire
	if (Instigator.IsLocallyControlled() && bShowKeyHints && GetAltFireHint() != KeyHintAlt)
		StartKeyHints();
}

simulated function ClientSwitchWeaponMode (byte NewMode)
{
	if (Level.NetMode != NM_Client)
		return;

	CommonSwitchWeaponMode(NewMode);
}

simulated function CheckBurstMode()
{	
	// Azarael - This assumes that all firemodes implementing burst modify the primary fire alone.
	// To my knowledge, this is the case.
	if (WeaponModes[CurrentWeaponMode].ModeID ~= "WM_Burst" || WeaponModes[CurrentWeaponMode].ModeID ~= "WM_BigBurst")
	{
		BFireMode[0].bBurstMode = True;
		BFireMode[0].MaxBurst = WeaponModes[CurrentWeaponMode].Value;
	}
	
	else if(BFireMode[0].bBurstMode)
	{	
		BFireMode[0].bBurstMode = False;
	}
}

// See if firing modes will let us fire another round or not
simulated function bool CheckWeaponMode (int Mode)
{
	if (WeaponModes[CurrentWeaponMode].ModeID ~= "WM_FullAuto" || WeaponModes[CurrentWeaponMode].ModeID ~= "WM_None" || WeaponModes[CurrentWeaponMode].ModeID ~= "WM_Burst")
		return true;
	if (FireCount >= WeaponModes[CurrentWeaponMode].Value)
		return false;
	return true;
}
//---------------------------------------------------------------------------
// END FIRE MODE SWITCH
//===========================================================================

//===========================================================================
// DUAL WIELD
//---------------------------------------------------------------------------

// Base function for dual select key is to 'quick draw' the last dual wielded weapons.
// If there was no last pair, pick two handguns.
// If there is only one, pick it

// Go through chain and find the last handgun used. Make it pull the last slave or the best slave
// If there is no last, find the best handgun. Make it pull out the best slave
// If there are no handguns, don't do anything.

simulated function DoQuickDraw();

simulated function BallisticWeapon FindQuickDraw(BallisticWeapon CurrentChoice, float ChoiceRank)
{
    local Inventory Inv;
	local BallisticWeapon Best;

	for ( Inv=Inventory; Inv!=None; Inv=Inv.Inventory )
		if (BallisticWeapon(Inv) != None)
		{	Best = BallisticWeapon(Inv).FindQuickDraw(CurrentChoice, ChoiceRank);	break;	}

	if (Best == None)
		return CurrentChoice;
	else
		return Best;
}

exec simulated function DualSelect (optional class<Weapon> NewWeaponClass )
{
	local BallisticWeapon Best;
    local Inventory Inv;

	for ( Inv=Instigator.Inventory; Inv!=None; Inv=Inv.Inventory )
	{
		if (BallisticWeapon(Inv) != None)
		{
			Best = BallisticWeapon(Inv).FindQuickDraw(None, 0);
			break;
		}
	}
	if (Best != None)
		Best.DoQuickDraw();
}
//---------------------------------------------------------------------------
// END DUAL WIELD
//===========================================================================

//---------------------------------------------------------------------------
// END KEY EVENT
//===========================================================================

// Big powerful cheat to give you all the ballistic weapons and some ammo of course
exec simulated function Reloaded()
{
	ServerReloaded(-1);
}

// Slightly less powerful cheat to give you all the ballistic weapons and some ammo of course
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

	if ((Level.Netmode != NM_Standalone && !Instigator.PlayerReplicationInfo.bAdmin)|| Instigator == None || Vehicle(Instigator) != None)
		return;

	class'CacheManager'.static.GetWeaponList(Recs);
	for (i=0;i<Recs.Length;i++)
	{
		if (!class'BC_WeaponInfoCache'.static.AutoWeaponInfo(Recs[i].ClassName).bIsBW || (Group != -1 && class'BC_WeaponInfoCache'.static.AutoWeaponInfo(Recs[i].ClassName).InventoryGroup != Group))
			continue;
		Weap = class<Weapon>(DynamicLoadObject(Recs[i].ClassName, class'Class'));
		
		if (Weap != None && ClassIsChildOf(Weap, class'BallisticWeapon'))
			Instigator.GiveWeapon(Recs[i].ClassName);
	}
	class'BC_WeaponInfoCache'.static.EndSession();

	for(Inv=Instigator.Inventory; Inv!=None; Inv=Inv.Inventory)
		if (Weapon(Inv)!=None)
			Weapon(Inv).SuperMaxOutAmmo();
}

//Overwrites old HasAmmo() so that we can use our weapons when there is still ammo in the mag
simulated function bool HasAmmo()
{
	return (HasMagAmmo(255) || HasNonMagAmmo(255) || MeleeFireMode != None);	//This weapon is empty?
}

simulated function bool HasMagAmmo(byte Mode)
{
	if (!bNoMag)
	{
		// AmmoPerFire > 0 check stops bots from continuing to use up empty guns
		if ((Mode == 255 || Mode == 0) && BFireMode[0] != None && BFireMode[0].bUseWeaponMag && (FireMode[0].AmmoPerFire == 0 || MagAmmo >= FireMode[0].AmmoPerFire))
			return true;
		if ((Mode == 255 || Mode == 1) && BFireMode[1] != None && BFireMode[1].bUseWeaponMag && (FireMode[1].AmmoPerFire == 0 || MagAmmo >= FireMode[1].AmmoPerFire))
			return true;
	}
	return false;
}

simulated function bool HasNonMagAmmo(byte Mode)
{
	// AmmoPerFire > 0 check stops bots from continuing to use up empty guns
	if ((Mode == 255 || Mode == 0) && Ammo[0] != None && FireMode[0] != None && (FireMode[0].AmmoPerFire == 0 || Ammo[0].AmmoAmount >= FireMode[0].AmmoPerFire))
		return true;
	if ((Mode == 255 || Mode == 1) && Ammo[1] != None && FireMode[1] != None && (FireMode[1].AmmoPerFire == 0 || Ammo[1].AmmoAmount >= FireMode[1].AmmoPerFire))
		return true;
	return false;
}
simulated function bool HasAmmoLoaded(byte Mode)
{
	if (bNoMag)
		return HasNonMagAmmo(Mode);
	else
		return HasMagAmmo(Mode);
}

// Consume ammo from one of the possible sources depending on various factors
simulated function bool ConsumeMagAmmo(int Mode, float Load, optional bool bAmountNeededIsMax)
{
	if (BFireMode[Mode] != None && !BFireMode[Mode].bUseWeaponMag)
		ConsumeAmmo(Mode, Load, bAmountNeededIsMax);
	// with reloading off, from what a reload would fill the magazine from (see BallisticFire.AllowFire)
	else if (bNoMag)
		ConsumeAmmo(0, Load, bAmountNeededIsMax);
	else
	{
		if (MagAmmo < Load)
			MagAmmo = 0;
		else
			MagAmmo -= Load;
	}
	return true;
}

// End Main Core functions ---------------------------------------------------------------------------------------------

// Misc and Barely changed old functions -------------------------------------------------------------------------------
// FIXME: Clean up this section!

final function string GetSpecialInfo (name InfoID)
{
	local int i;

	for(i=0;i<SpecialInfo.length;i++)
	{
		if (Specialinfo[i].ID == InfoID)
			return Specialinfo[i].Info;
	}
	return "";
}

final static function string StaticGetSpecialInfo (name InfoID)
{
	local int i;

	for(i=0;i<default.SpecialInfo.length;i++)
	{
		if (default.Specialinfo[i].ID == InfoID)
			return default.Specialinfo[i].Info;
	}
	return "";
}

static function class<Pickup> RecommendAmmoPickup(int Mode)
{
	if (Mode == 1)
		return default.FireModeClass[1].default.AmmoClass.default.PickupClass;
	else
		return default.FireModeClass[0].default.AmmoClass.default.PickupClass;
}

// Initialize and reset a lot of thing on bringup
simulated function BringUp(optional Weapon PrevWeapon)
{
	local int mode, i;

	// Set ambient sound when gun is held
	if (UsedAmbientSound != None)
		AmbientSound = UsedAmbientSound;

    if (SightFXClass!=None && Instigator.IsLocallyControlled() && Instigator.IsHumanControlled() && level.DetailMode == DM_SuperHigh && SightFX == None && class'BallisticMod'.default.EffectsDetailMode >= 2)
    {
		SightFX = Spawn(SightFXClass);
		if (SightFX != None)
			class'BallisticEmitter'.static.ScaleEmitter(Emitter(SightFX), DrawScale);
	}

	InstigatorController = Instigator.Controller;
	Instigator.bCountJumps = true;
	// Reset Reloading
	if (Role == ROLE_Authority)
		bServerReloading=false;
	bPreventReload=False;
	ReloadState = RS_None;
	// Reset Melee
	MeleeState = MS_None;

	if (PlayerSpeedFactor != default.PlayerSpeedFactor)
		PlayerSpeedFactor = default.PlayerSpeedFactor;

	// WeaponTick is too late for this. GunGame and pickup guns didn't know their holder was already sprinting
	LinkSprintControl();

	AimComponent.OnWeaponSelected();

	if (WeaponParams != None)
		Instigator.WalkingPct = class'BallisticReplicationInfo'.static.GetAimMoveFactor(WeaponParams.SightMoveSpeedFactor);

	if (Role == ROLE_Authority)
	{
		// If factor differs from previous wep, or no previous wep, set groundspeed anew
		if (BallisticWeapon(PrevWeapon) == None || BallisticWeapon(PrevWeapon).PlayerSpeedFactor != PlayerSpeedFactor)
		{
			UpdateSpeed();
		}
		
		//Transfer over SpeedUp responsibility if we can
		if (BallisticWeapon(PrevWeapon) != None)
			BallisticWeapon(PrevWeapon).PlayerSpeedUp = False;
		PlayerSpeedUp = True;
	}	
	
	if (BallisticWeapon(PrevWeapon) != None)
		AimComponent.DisplaceEndTime = BallisticWeapon(PrevWeapon).AimComponent.DisplaceEndTime;

	// Change certain skins to show team colors
	if (Instigator.PlayerReplicationInfo != None && Instigator.PlayerReplicationInfo.Team != None)
	{
		for (i=0;i<TeamSkins.Length;i++)
		{
			if (Instigator.PlayerReplicationInfo.Team.TeamIndex == 0)
			{
				if (TeamSkins[i].RedTex != None)
					Skins[TeamSkins[i].SkinNum]=TeamSkins[i].RedTex;
			}
			else if (TeamSkins[i].BlueTex != None)
				Skins[TeamSkins[i].SkinNum]=TeamSkins[i].BlueTex;
		}
	}
	if (PlayerController(Instigator.Controller) != None && PlayerController(Instigator.Controller).MyHud != None)
	{
		if (class'BallisticWeapon'.default.CrosshairMode == CHM_Unreal)
			HideStockCrosshair(false);
		else
			HideStockCrosshair(true);
	}

	// Old Stuff from weapon.uc
    if (ClientState == WS_Hidden)
    {
		if (BringUpSound.Sound != None)
			class'BUtil'.static.PlayFullSound(self, BringUpSound);
		ClientPlayForceFeedback(SelectForce);  // jdf

        if (Instigator.IsLocallyControlled())
        {
			StartKeyHints();
			if (CocksInBringUp())
				PlayAnim(CockSelectAnim, CockSelectAnimRate, 0.0);
            else if (HasAnim(SelectAnim))
                PlayAnim(SelectAnim, SelectAnimRate, 0.0);
		}
        ClientState = WS_BringUp;
	}
	if (CocksInBringUp())
		BringUpTime = CockingBringUpTime;
	else
	{
		BringUpTime = default.BringUpTime;
		// Dumber bots take longer to change weapons (not a cocking pullout: Timer tells one by its BringUpTime)
		if (AIController(InstigatorController) != None && AIController(InstigatorController).Skill <= 4)
			BringUpTime *= 2 - AIController(InstigatorController).Skill / 4;
	}
	
	if (!IsInState('PendingClientWeaponSet'))
		SetTimer(BringUpTime, false);
	else bPendingBringupTimer = True;
		
    for (Mode = 0; Mode < NUM_FIRE_MODES; Mode++)
	{
		if (FireMode[Mode] == None)
			continue;
		FireMode[Mode].bIsFiring = false;
		FireMode[Mode].HoldTime = 0.0;
		FireMode[Mode].bServerDelayStartFire = false;
		FireMode[Mode].bServerDelayStopFire = false;
		FireMode[Mode].bInstantStop = false;
	}
	   if ( (PrevWeapon != None) && PrevWeapon.HasAmmo() && !PrevWeapon.bNoVoluntarySwitch )
		OldWeapon = PrevWeapon;
	else
		OldWeapon = None;

}

// Runs fire mode timers still waiting when the weapon leaves the hand (see BallisticFire.FlushTimer)
simulated function FlushFireTimers()
{
	local int m;

	for (m = 0; m < NUM_FIRE_MODES; m++)
		if (BFireMode[m] != None)
			BFireMode[m].FlushTimer();
}

// Server side this is where a switch or a throw takes the weapon out of the hand. A thrown gun's pickup copies its ammo
// right after, so the last shot's ammo has to be taken first
function DetachFromPawn(Pawn P)
{
	FlushFireTimers();
	Super.DetachFromPawn(P);
}

//Azarael - Anti TCC compatible weapon zoom.
simulated function bool PutDown()
{
    local int Mode;

    if (ClientState == WS_BringUp || ClientState == WS_ReadyToFire)
    {
        if (Instigator.PendingWeapon != None && !Instigator.PendingWeapon.bForceSwitch)
        {
            for (Mode = 0; Mode < NUM_FIRE_MODES; Mode++)
            {
                if (FireMode[Mode]!=None && FireMode[Mode].bFireOnRelease && FireMode[Mode].bIsFiring)
                    return false;
            }
        }

        if (Instigator.IsLocallyControlled())
        {
            for (Mode = 0; Mode < NUM_FIRE_MODES; Mode++)
            {
                if (FireMode[Mode]!=None && FireMode[Mode].bIsFiring)
                    ClientStopFire(Mode);
            }

            if (ClientState != WS_BringUp && HasAnim(PutDownAnim))
                PlayAnim(PutDownAnim, PutDownAnimRate, 0.0);
        }
        ClientState = WS_PutDown;

		if (bScopeView)
			StopScopeView(true);

		if (ReloadState != RS_None)
		{
			if (level.NetMode == NM_Client)
				ServerStopReload();
			ReloadState = RS_None;
		}
		if (MeleeState != MS_None)
			MeleeState = MS_None;
		bPendingSightUp=false;
//		if (PlayerController(Instigator.Controller) != None && PlayerController(Instigator.Controller).MyHud != None)
		if (class'BallisticWeapon'.default.CrosshairMode != CHM_Unreal && (Instigator.PendingWeapon == None || BallisticWeapon(Instigator.PendingWeapon) == None) && PlayerController(Instigator.Controller) != None && PlayerController(Instigator.Controller).MyHud != None)
			HideStockCrosshair(false);
		if (PutDownSound.Sound != None)
			class'BUtil'.static.PlayFullSound(self, PutDownSound);
		SetTimer(PutDownTime, false);
	}
    for (Mode = 0; Mode < NUM_FIRE_MODES; Mode++)
    {
		if (FireMode[Mode]==None)
			continue;
		FireMode[Mode].bServerDelayStartFire = false;
		FireMode[Mode].bServerDelayStopFire = false;
	}
    Instigator.AmbientSound = None;
	AmbientSound = None;
    OldWeapon = None;
    
    if(PlayerController(Instigator.Controller) != None)
		PlayerController(Instigator.Controller).bZooming = False;

    return true; // return false if preventing weapon switch
}

simulated function Weapon WeaponChange( byte F, bool bSilent )
{
    local Weapon newWeapon;

    if ( InventoryGroup == F )
    {
		if ( !HasAmmo() )
		{
			if (Inventory != None)
			{
                newWeapon = Inventory.WeaponChange(F,bSilent);
				if (newWeapon != None && newWeapon != Instigator.Weapon && newWeapon.HasAmmo())
					return newWeapon;
			}
            if ( !bSilent && (newWeapon == None) && Instigator.IsHumanControlled() )
                Instigator.ClientMessage( ItemName$MessageNoAmmo );
		}
		else
			return self;
    }
    else if ( Inventory == None )
        return None;
    else
        return Inventory.WeaponChange(F,bSilent);
}

// need to figure out modified rating based on enemy/tactical situation
simulated function float RateSelf()
{
	// A weapon that is used up and about to go (the last grenade thrown, a mine or sandbags laid) says so with an
	// AIRating of -999. A player's rating is its class's Priority, which never sees that (the Priority = -999 written
	// beside it is a byte: it reads 25), and on its owner's machine the weapon stays in the inventory until the server
	// takes it away (a client cannot destroy it): the best weapon switch picked it again
	if (AIRating <= -999)
	{
		CurrentRating = -999;
		return CurrentRating;
	}
    if ( !HasAmmo() )
        CurrentRating = -2;
	else if ( Instigator.Controller == None )
		return 0;
	else
	{
		CurrentRating = Instigator.Controller.RateWeapon(self);
		if (!bNoMag){
			if(!HasNonMagAmmo(255) && MagAmmo < GetMagCapacity() / 4)
				CurrentRating /= (1+AIReloadTime);
//				CurrentRating = CurrentRating * 0.25;
			else if (MagAmmo <= 0)
				CurrentRating /= (2+AIReloadTime);
//				CurrentRating = FClamp(CurrentRating / (1+AIReloadTime), 2, CurrentRating);
		}
		else if (!HasNonMagAmmo(255))
			CurrentRating /= (2+AIReloadTime);
	}
	return CurrentRating;
}

function float GetAIRating()
{
	if (bNoMag)
		return AIRating;
	if (DiscourageReload())
		return AIRating * 0.25;
	return AIRating;
}

simulated function float DesireAmmo(class<Inventory> NewAmmoClass, bool bDetour)
{
	local int i;
	local float curr, max , result;

	for ( i=0; i<2; i++ )
	{
		if ( NewAmmoClass == AmmoClass[i] )
		{
			if ( AmmoMaxed(i) )
				return -100;
			curr = AmmoAmount(i);
			if ( curr == 0 )
				return 1;
			max = MaxAmmo(i);
			result = 2.0 * (max - curr) / max;
			return result; //Thanks Epic for breaking this function in the first place
		}
	}
	return 0;
}

function bool DiscourageReload()
{
	return MagAmmo < 1 && AIController(Instigator.Controller).Enemy != None && (Level.TimeSeconds - AIController(Instigator.Controller).LastSeenTime < AIReloadTime || AmmoAmount(0) < 1);
}

// Makes a bot reload if they have the skill or its forced
// Allows clever bots to reload when they get the chance and dumb ones only when they have to
function bool BotReload(optional bool bForced)
{
	// Bots ask CanAttack about the players they fight too, and this is not the place to touch a player's gun
	if (AIController(Instigator.Controller) == None)
		return false;
	if (bForced || AIController(Instigator.Controller).Skill > Rand(5))
	{
		ServerStartReload();
		return true;
	}
	return false;
}

// Is reloading a good idea???
function bool BotShouldReload ()
{
	if (AIController(Instigator.Controller) == None)
		return false;
	if ( (Level.TimeSeconds - AIController(Instigator.Controller).LastSeenTime > AIReloadTime + AIReloadTime * (float(MagAmmo) / Max(1, GetMagCapacity()))) &&
		 (Level.TimeSeconds - Instigator.LastPainTime > AIReloadTime) )
		return true;
	return false;
}

// return false if out of range, can't see target, etc.
function bool CanAttack(Actor Other)
{
    local float Dist, CheckDist;
    local vector HitLocation, HitNormal,X,Y,Z, projStart;
    local actor HitActor;
    local int m;
	local bool bInstantHit;

    if ( (Instigator == None) || (Instigator.Controller == None) )
		return false;

	if (ReloadState != RS_None)
		return false;
		
	if (!bNoMag && (bNeedReload || MagAmmo < 1))
	{
		BotReload(true);
		return false;
	}
	
	if (!bNonCocking && bNeedCock && !bNeedReload && MagAmmo > 0)
	{
		if (AIController(Instigator.Controller) != None)
			CommonCockGun();
		return false;
	}

    // check that target is within range
    Dist = VSize(Instigator.Location - Other.Location);

    if (Dist > FireMode[0].MaxRange() && Dist > FireMode[1].MaxRange())
	{
		if (!bNoMag && BotShouldReload())
			BotReload();
        return false;
	}

    // check that can see target
    if (!Instigator.Controller.LineOfSightTo(Other))
	{
		if (!bNoMag && BotShouldReload())
			BotReload();
        return false;
	}

	// Skilled bots can conserve ammo by not firing when the spread is too high
	if (AIController(Instigator.Controller) != None && (Rand(6) < AIController(Instigator.Controller).Skill) && !RcComponent.BotShouldFire(Dist) )
		return false;

    for (m = 0; m < NUM_FIRE_MODES; m++)
    {
		if (FireMode[m] == None)
			continue;
		if ( FireMode[m].bInstantHit )
			bInstantHit = true;
		else
		{
			CheckDist = FMax(CheckDist, 0.5 * FireMode[m].ProjectileClass.Default.Speed);
	        CheckDist = FMax(CheckDist, 300);
	        CheckDist = FMin(CheckDist, VSize(Other.Location - Location));
		}
	}
    // check that would hit target, and not a friendly
    GetAxes(GetPlayerAim(), X,Y,Z);
    projStart = GetFireStart(X,Y,Z);
    if ( bInstantHit )
        HitActor = Trace(HitLocation, HitNormal, Other.Location + Other.CollisionHeight * vect(0,0,0.8), projStart, true);
    else
    {
        // for non-instant hit, only check partial path (since others may move out of the way)
        HitActor = Trace(HitLocation, HitNormal,
                projStart + CheckDist * Normal(Other.Location + Other.CollisionHeight * vect(0,0,0.8) - Location),
                projStart, true);
    }

    if ( (HitActor == None) || (HitActor == Other) || (Pawn(HitActor) == None)
		|| (Pawn(HitActor).Controller == None) || !Instigator.Controller.SameTeamAs(Pawn(HitActor).Controller) )
        return true;

    return false;
}

function bool RecommendHeal(Bot B)
{
	local DestroyableObjective O;
	local Vehicle V;
	
	V = B.Squad.GetLinkVehicle(B);
	
	if ( (V != None)
		&& (VSize(Instigator.Location - V.Location) < 1.5 * FireMode[0].MaxRange())
		&& (V.Health < V.HealthMax) && (V.LinkHealMult > 0) )
		return true;

	if ( Vehicle(B.RouteGoal) != None && B.Enemy == None && VSize(Instigator.Location - B.RouteGoal.Location) < 1.5 * FireMode[0].MaxRange()
	     && Vehicle(B.RouteGoal).TeamLink(B.GetTeamNum()) )
		return true;

	O = DestroyableObjective(B.Squad.SquadObjective);
	if ( O != None && B.Enemy == None && O.TeamLink(B.GetTeamNum()) && O.Health < O.DamageCapacity
	     && VSize(Instigator.Location - O.Location) < 1.1 * FireMode[0].MaxRange() && B.LineOfSightTo(O) )
		return true;
		
	return false;
}

simulated function bool IsFiring() // called by pawn animation, mostly
{
    if (Level.NetMode == NM_DedicatedServer || Level.NetMode == NM_ListenServer)
        return (FireMode[0].IsFiring() || (FireMode[1] != None && FireMode[1].IsFiring()) || MeleeState > MS_Pending);

    return  ( ClientState == WS_ReadyToFire && (FireMode[0].IsFiring() || (FireMode[1] != None && FireMode[1].IsFiring())  || MeleeState > MS_Pending) );
}

simulated function bool ReadyToFire(int Mode)
{
    local int alt;

    if ( Mode == 0 )
        alt = 1;
    else
        alt = 0;

	if (FireMode[Mode] == None)
		return false;

    if ( (FireMode[alt] != FireMode[Mode] && FireMode[alt].bModeExclusive && FireMode[alt].bIsFiring) // block if other mode is firing or pending fire
		|| !FireMode[Mode].AllowFire() // block if this mode disallows fire
		|| (FireMode[Mode].NextFireTime > Level.TimeSeconds + FireMode[Mode].PreFireTime) ) // block if pre fire time would not last until weapon is ready to fire again
    {
        return false;
    }

	return true;
}

function bool BotFire(bool bFinished, optional name FiringMode)
{
	if (ReloadState != RS_None)
		return false;

	if (!bNoMag && (bNeedReload || MagAmmo < 1))
		BotReload(true);
	else
		return Super.BotFire(bFinished, FiringMode);

	return false;
}

simulated function bool StartFire(int Mode)
{
    local int alt;

    if (!ReadyToFire(Mode))
        return false;

	// not out of a sprint, and not before the gun is back from one
	if (SprintHoldsFire(Mode))
		return false;
	SprintQueuedFire[Mode] = 0;

    if (Mode == 0)
        alt = 1;
    else
        alt = 0;

    FireMode[Mode].bIsFiring = true;
    FireMode[Mode].NextFireTime = Level.TimeSeconds + FireMode[Mode].PreFireTime;

    if (FireMode[alt] != None && FireMode[alt].bModeExclusive)
    {
        // prevents rapidly alternating fire modes
        FireMode[Mode].NextFireTime = FMax(FireMode[Mode].NextFireTime, FireMode[alt].NextFireTime);
    }

    if (Instigator.IsLocallyControlled())
    {
        if (FireMode[Mode].PreFireTime > 0.0 || FireMode[Mode].bFireOnRelease)
        {
            FireMode[Mode].PlayPreFire();
        }
        FireMode[Mode].FireCount = 0;
    }

    return true;
}

//Give to code sets up ammo as well as layout and camo. When overriding, ensure GenerateLayout and Camo are preserved
function GiveTo(Pawn Other, optional Pickup Pickup)
{
    local int m;
    local weapon w;
    local bool bPossiblySwitch, bJustSpawned;

    Instigator = Other;
    W = Weapon(Other.FindInventoryType(class));
    if ( W == None || class != W.Class)
    {
		bJustSpawned = true;
        Super(Inventory).GiveTo(Other);
        bPossiblySwitch = true;
        W = self;
		// whoever made the weapon said so after PostNetBeginPlay had read it: a remote owner gets it with the weapon,
		// the player on this machine needs it here
		bDeferInitialSwitch = bServerDeferInitialSwitch;
		if (Pickup != None && BallisticWeaponPickup(Pickup) != None)
		{
			//log("gun received with Layout "$BallisticWeaponPickup(Pickup).LayoutIndex$" and Camo "$BallisticWeaponPickup(Pickup).CamoIndex); 
			GenerateLayout(BallisticWeaponPickup(Pickup).LayoutIndex);
			GenerateCamo(BallisticWeaponPickup(Pickup).CamoIndex);
			if (Role == ROLE_Authority)
				ParamsClasses[GameStyleIndex].static.Initialize(self);
			MagAmmo = BallisticWeaponPickup(Pickup).MagAmmo;
			//log(GetHumanReadableName()@"gun received with MagAmmo "$MagAmmo);
		}
		else
		{
			//log("randomizing"); 
			GenerateLayout(255);
			GenerateCamo(255);
			if (Role == ROLE_Authority)
				ParamsClasses[GameStyleIndex].static.Initialize(self);
            MagAmmo = MagAmmo + (int(!bNonCocking) *  int(bMagPlusOne) * int(!bNeedCock));
			//log(GetHumanReadableName()@"no pickup gun received with MagAmmo "$MagAmmo);
		}
    }
   	else if ( !W.HasAmmo() )
	    bPossiblySwitch = true;
    if ( Pickup == None )
        bPossiblySwitch = true;

    for (m = 0; m < NUM_FIRE_MODES; m++)
    {
        if ( FireMode[m] != None )
        {
            FireMode[m].Instigator = Instigator;
			W.GiveAmmo(m,WeaponPickup(Pickup),bJustSpawned);
        }
    }

	if (MeleeFireMode != None)
		MeleeFireMode.Instigator = Instigator;

	if (bJustSpawned)
		StartNetHurry();

	if ( (Instigator.Weapon != None) && Instigator.Weapon.IsFiring() )
		bPossiblySwitch = false;

	if ( Instigator.Weapon != W )
		W.ClientWeaponSet(bPossiblySwitch);

	if (Role == ROLE_Authority)
		ClientSetMagAmmo(MagAmmo);
		
	//Disable aim for weapons picked up by AI-controlled pawns
	bAimDisabled = default.bAimDisabled || !Instigator.IsHumanControlled();

    if ( !bJustSpawned )
	{
        for (m = 0; m < NUM_FIRE_MODES; m++)
			Ammo[m] = None;
		Destroy();
	}
}

// A loadout handed out at once reaches its owner as a dozen new actors whose links to each other (the inventory chain,
// a weapon's link to its ammunition) can only be sent once the other end has arrived. On a busy connection inventory
// waits behind everything else, ammunition most of all, and those links came seconds late: the weapons were there
// but could not be picked, or did not come up at all for want of their ammunition. For two seconds a new weapon and
// its ammunition are looked at every tick, ahead of the rest
function StartNetHurry()
{
	if (Level.NetMode == NM_Standalone || Instigator == None || Instigator.IsLocallyControlled())
		return;
	NetHurryEnd = Level.TimeSeconds + 2.0;
	TickNetHurry();
}

function TickNetHurry()
{
	local int m;
	local bool bOn;

	bOn = Level.TimeSeconds < NetHurryEnd;
	if (bOn)
	{
		NetPriority = FMax(default.NetPriority, 4.0);
		NetUpdateTime = Level.TimeSeconds - 1;
	}
	else
	{
		NetPriority = default.NetPriority;
		NetHurryEnd = 0;
	}
	for (m = 0; m < NUM_FIRE_MODES; m++)
	{
		if (Ammo[m] == None)
			continue;
		if (bOn)
		{
			Ammo[m].NetPriority = FMax(Ammo[m].default.NetPriority, 4.0);
			Ammo[m].NetUpdateTime = Level.TimeSeconds - 1;
		}
		else
			Ammo[m].NetPriority = Ammo[m].default.NetPriority;
	}
}

//Now adds initial ammo in all cases
function GiveAmmo(int m, WeaponPickup WP, bool bJustSpawned)
{
	// also here: pistols and a dozen other weapons have hand-out code of their own, which calls this
	if (bJustSpawned)
		StartNetHurry();
    if ( FireMode[m] != None && FireMode[m].AmmoClass != None )
    {
		Ammo[m] = Ammunition(Instigator.FindInventoryType(FireMode[m].AmmoClass));
        if (Ammo[m] == None)
        {
            Ammo[m] = Spawn(FireMode[m].AmmoClass, instigator);
            Instigator.AddInventory(Ammo[m]);
        }
		RaiseNoMagCap(m);
		//Dropped pickup, just add ammo
        if ((WP != None) && (WP.bDropped || WP.AmmoAmount[m] > 0))
			Ammo[m].AddAmmo(WP.AmmoAmount[m]);
		//else add initial complement

		else if (bJustSpawned && (WP==None || !WP.bDropped) && (m == 0 || FireMode[m].AmmoClass != FireMode[0].AmmoClass))
			Ammo[m].AddAmmo(Ammo[m].InitialAmount);
		GiveNoMagRounds(m, bJustSpawned && (WP == None || !WP.bDropped));
        Ammo[m].GotoState('');
		//log(GetHumanReadableName()@" given ammo: mode "$m$" now has "$Ammo[m].AmmoAmount$" ammo.");
	}
}

// With reloading off there is no magazine to keep rounds in: the most of the weapon's first ammo a player can carry grows
// by the magazine they would have carried loaded (once for that ammo). Before any rounds go in: a dropped weapon can hold
// that many. Weapons with a GiveAmmo of their own call this too
function RaiseNoMagCap(int m)
{
	if (m == 0 && Ammo[0] != None && Ammo[0].MaxAmmo == GetBaseMaxAmmo())
		Ammo[0].MaxAmmo += NoMagAllowance();
}

// A new weapon comes with its loaded rounds among the rest. A dropped weapon hands on only what its owner had left.
// Weapons with a GiveAmmo of their own call this too
function GiveNoMagRounds(int m, bool bNewWeapon)
{
	if (m == 0 && bNewWeapon && Ammo[0] != None && NoMagAllowance() != 0)
		Ammo[0].AddAmmo(MagAmmo);
}

// The engine's reads the class's cap, which Magazine Size Scale and reloading being off don't change
simulated function int MaxAmmo(int mode)
{
	if (Ammo[mode] != None)
		return Ammo[mode].MaxAmmo;
	return Super.MaxAmmo(mode);
}

// The most a player can carry of the weapon's first ammo, with no magazine on top
simulated final function int GetBaseMaxAmmo()
{
	if (BallisticAmmo(Ammo[0]) != None)
		return BallisticAmmo(Ammo[0]).static.GetScaledMaxAmmo();
	return Ammo[0].default.MaxAmmo;
}

// With reloading off (a weapon that has a magazine but may not use it), what its magazine holds; else 0
simulated final function int NoMagAllowance()
{
	if (bNoMag && !default.bNoMag)
		return GetMagCapacity();
	return 0;
}

//Azarael - used in BallisticTurrets and by Loadout
function SetAmmoTo(int Amount, int m)
{
	if (Amount > Ammo[m].MaxAmmo || Amount < 0)
		return;
		
	Ammo[m].AmmoAmount = Amount;
}

simulated function ClientWeaponSet(bool bPossiblySwitch)
{
    local int Mode;

    Instigator = Pawn(Owner);

    bPendingSwitch = bPossiblySwitch;

    if( Instigator == None )
    {
        GotoState('PendingClientWeaponSet');
        return;
    }

	// Clients only get their params in PostNetBeginPlay, which can run after this call arrives
	// (e.g. reclaimed sandbags or an undeployed turret weapon whose ammo already exists on the client).
	// Wait for them, or BringUp/SetHand run without params and the client never gets the right WalkingPct.
	if (WeaponParams == None && Level.NetMode == NM_Client && ParamsClasses[GameStyleIndex] != None)
	{
		GotoState('PendingClientWeaponSet');
		return;
	}

    for( Mode = 0; Mode < NUM_FIRE_MODES; Mode++ )
    {
        if( FireModeClass[Mode] != None )
        {
            if(FireMode[Mode] == None )
            {
                GotoState('PendingClientWeaponSet');
                return;
            }
            
            else if (( FireMode[Mode].AmmoClass != None ) && ( Ammo[Mode] == None ) )
            {
                GotoState('PendingClientWeaponSet');
                return;
            }
        }
		if (FireMode[Mode] != None)
			FireMode[Mode].Instigator = Instigator;
			
		if (MeleeFireMode != None)
			MeleeFireMode.Instigator = Instigator;
    }

    ClientState = WS_Hidden;
    GotoState('Hidden');

    if( Level.NetMode == NM_DedicatedServer || !Instigator.IsHumanControlled() )
        return;
		
    // set up mode handling
	if (Instigator.IsLocallyControlled())
	{
		if (ModeHandling == MR_Last)
		{
			if(LastWeaponMode != CurrentWeaponMode && LastWeaponMode != 255)
				ServerSwitchWeaponMode(LastWeaponMode);
		}
	
		else if (ModeHandling == MR_SavedDefault)
		{
			if (SavedWeaponMode != CurrentWeaponMode && SavedWeaponMode != 255)
				ServerSwitchWeaponMode(SavedWeaponMode);
		}
	}

    // if this weapon was switched to while waiting for replication, switch to it now
    if( Instigator.Weapon == self || Instigator.PendingWeapon == self ) 
    {
        if (Instigator.PendingWeapon != None)
            Instigator.ChangedWeapon();
        else
            BringUp();
        return;
    }

    // don't allow switching if pending weapon is game-relevant and would block it (bombing run ball launcher)
    if( Instigator.PendingWeapon != None && Instigator.PendingWeapon.bForceSwitch ) 
        return;

    // we don't want to do this in loadout - we want to set our desired weapon only:
    // the others neither come up when nothing is held nor take over from it by their priority
    if (bDeferInitialSwitch)
    {
        bDeferInitialSwitch = false;
        return;
    }

    // if there is no active weapon, use this one
    if( Instigator.Weapon == None ) 
    {
        Instigator.PendingWeapon = self;
        Instigator.ChangedWeapon();
    }



    // otherwise, check if player would want to switch
    else if ( bPossiblySwitch && !Instigator.Weapon.IsFiring() ) 
    {
        // don't switch if player has it disabled
		if ( PlayerController(Instigator.Controller) != None && PlayerController(Instigator.Controller).bNeverSwitchOnPickup )
			return;

        // rate weapons against each other to determine if we should switch
        if ( Instigator.PendingWeapon != None )
        {
            if ( RateSelf() > Instigator.PendingWeapon.RateSelf() )
            {
                Instigator.PendingWeapon = self;
                Instigator.Weapon.PutDown();
            }
        }
        else if ( RateSelf() > Instigator.Weapon.RateSelf() )
        {
            Instigator.PendingWeapon = self;
            Instigator.Weapon.PutDown();
        }
    }

}

simulated function ClientSetMagAmmo(int NewMag) //Added because picking up a weapon doesn't cause a replication of MagAmmo until a bullet is fired/some other update on the client
{
    MagAmmo = NewMag;
}

state PendingClientWeaponSet
{
    simulated function Timer()
    {
        if ( Pawn(Owner) != None )
            ClientWeaponSet(bPendingSwitch);
        if ( IsInState('PendingClientWeaponSet') )
		{
			// Still waiting, but it was switched to and is being put down again (the engine marks a held weapon that never
			// came up as ready to fire): finish the switch, or the player is stuck with it. It comes up the normal way
			// once what it waits for arrives
			if (ClientState == WS_PutDown && Instigator != None && Instigator.Weapon == self && Instigator.PendingWeapon != None)
			{
				ClientState = WS_Hidden;
				Instigator.ChangedWeapon();
			}
			SetTimer(0.05, false);
		}
		if (bPendingBringupTimer)
		{
			SetTimer(BringUpTime, false);
			bPendingBringupTimer=False;
		}
    }

    simulated function BeginState()
    {
        SetTimer(0.05, false);
    }

    simulated function EndState()
    {
    }
}

function bool HandlePickupQuery( pickup Item )
{
    local WeaponPickup wpu;
	local BallisticWeaponPickup BWP;
	local Inventory Inv;
	local int TotalSize;

	if (class == Item.InventoryType)
    {
        wpu = WeaponPickup(Item);
        if (wpu != None)
            return !wpu.AllowRepeatPickup();
        else
            return false;
    }
	
	// prevent pickup of a weapon if we don't have enough space for it
	if (
            default.MaxInventoryCapacity > 0 && 
            //AIController(InstigatorController) == None && 
            class<BallisticWeapon>(Item.InventoryType) != None && 
            (!bWT_Super && !class<BallisticWeapon>(Item.InventoryType).default.bWT_Super)
        )
	{
		BWP = BallisticWeaponPickup(Item);

		if (BWP != None)
		{
			BWP.DetectedInventorySize += ParamsClasses[GameStyleIndex].default.Layouts[0].InventorySize;

			if (BWP.DetectedInventorySize >= default.MaxInventoryCapacity)
			{
				BWP.DetectedInventorySize = 0;
				return true;
			}
		}
		else if (Instigator != None)
		{
			//For weapon lockers
			TotalSize = class<BallisticWeapon>(Item.InventoryType).static.GetInventorySize();

			for (Inv = Instigator.Inventory; Inv != None; Inv = Inv.Inventory)
			{
				if (BallisticWeapon(Inv) != None && !BallisticWeapon(Inv).bWT_Super)
					TotalSize += BallisticWeapon(Inv).ParamsClasses[BallisticWeapon(Inv).GameStyleIndex].default.Layouts[0].InventorySize;
			}

			if (TotalSize >= default.MaxInventoryCapacity)
				return true;
		}
	}

    if ( Inventory == None )
		return false;

	return Inventory.HandlePickupQuery(Item);
}

simulated function Destroyed()
{
    local int m,i;

	AmbientSound = None;

	if (SightFX != None)
		SightFX.Destroy();

	if (Instigator != None)
	{
		if (PlayerSpeedUp)
		{
			UpdateSpeed();
			PlayerSpeedUp=false;
		}
		
		// Not while another weapon is in hand: its zoom and crosshair are not this one's to reset. A copy that is picked up
		// and merged into the one already carried is destroyed too, and put the UT2004 crosshair under that weapon's own
		if((Instigator.Weapon == self || Instigator.Weapon == None) && Instigator.Controller != None && PlayerController(Instigator.Controller) != None)
		{
			PlayerController(Instigator.Controller).bZooming = False;
			PlayerController(Instigator.Controller).DesiredZoomLevel=0.0;
			
			if (PlayerController(Instigator.Controller).MyHud != None)
			{
				if (bStandardCrosshairOff)
					HideStockCrosshair(false);
				else HideStockCrosshair(false);
				Instigator.Controller.bRun = 0;
			}
		}
	}

    for (m = 0; m < NUM_FIRE_MODES; m++)
    {
		if ( FireMode[m] != None )
			FireMode[m].DestroyEffects();
		if (Ammo[m] != None)
		{
		    if (Instigator == None || Instigator.Health < 1)
				Ammo[m].Destroy();
			Ammo[m] = None;
		}
	}
	
	for (i = 0; i < GunAugments.Length; ++i)
	{
		GunAugments[i].Destroy();
	}
	
	//Actor references may cause us severe pain.
	//They MUST be cleaned up.
	if (MeleeFireMode != None)
	{
		MeleeFireMode.Weapon = None;
		MeleeFireMode.BW = None;
		MeleeFireMode.Instigator = None;
		MeleeFireMode.Level = None;
		MeleeFireMode.Owner = None;
		MeleeFireMode.DestroyEffects();
		Level.ObjectPool.FreeObject(MeleeFireMode);
		MeleeFireMode = None;
	}

    if (RwColMgr != None)
    {
        if (RewindActive)
            RwColMgr.RestoreCollisions();

        RwColMgr = None;
    }

	WeaponParams = None;
	WeaponCamo = None;

    if (RcComponent != None)
    {
	    RcComponent.Cleanup();
	    Level.ObjectPool.FreeObject(RcComponent);
	    RcComponent = None;
    }

    if (AimComponent != None)
    {
	    AimComponent.Cleanup();
	    Level.ObjectPool.FreeObject(AimComponent);
	    AimComponent = None;
    }
    
	Super(Inventory).Destroyed();

	if (Role == ROLE_Authority && Instigator != None)
		class'NullGun'.static.RearmBot(Instigator, self);
}

function HolderDied()
{
    local int m;

	if (AmbientSound != None)
		AmbientSound = None;
    for (m = 0; m < NUM_FIRE_MODES; m++)
    {
		if (FireMode[m] == None)
			continue;
        if (FireMode[m].bIsFiring)
        {
            StopFire(m);
            if (FireMode[m].bFireOnRelease && (BFireMode[m] == None || BFireMode[m].bReleaseFireOnDie))
                FireMode[m].ModeDoFire();
        }
    }
}

simulated event StopFire(int Mode)
{
	// a mode that fires when it is let go shoots now
	if (FireMode[Mode].bFireOnRelease && FireMode[Mode].bIsFiring)
		EndRemoteSprint(Mode);

	if ( FireMode[Mode].bIsFiring )
	    FireMode[Mode].bInstantStop = true;
    if (Instigator.IsLocallyControlled() && !FireMode[Mode].bFireOnRelease)
        FireMode[Mode].PlayFireEnd();

    FireMode[Mode].bIsFiring = false;
    FireMode[Mode].StopFiring();
    if (!FireMode[Mode].bFireOnRelease)
        ZeroFlashCount(Mode);
}

function DropFrom(vector StartLocation)
{
    local int m, i;
	local Pickup Pickup;
	local Material N;

    if (!bCanThrow || !Level.Game.bAllowWeaponThrowing)// || !HasAmmo())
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
		//log("Dropped pickup" @ Pickup);
	    Pickup.Velocity = Velocity;
		if (Role == ROLE_Authority && BallisticWeaponPickup(Pickup) != None)
		{
			BallisticWeaponPickup(Pickup).LayoutIndex = LayoutIndex;
			BallisticWeaponPickup(Pickup).CamoIndex = CamoIndex;
			//Change mesh if layout dictates it
			if (WeaponParams != None && WeaponParams.PickupMesh != None)
			{
				BallisticWeaponPickup(Pickup).SetStaticMesh(WeaponParams.PickupMesh);
				BallisticWeaponPickup(Pickup).NewStaticMesh = WeaponParams.PickupMesh;
				BallisticWeaponPickup(Pickup).NewLowPolyStaticMesh = WeaponParams.PickupMesh;
				BallisticWeaponPickup(Pickup).bNewMesh=true;
				if (WeaponParams.PickupDrawScale != 0)
					BallisticWeaponPickup(Pickup).SetDrawScale(WeaponParams.PickupDrawScale);
					
			}
			//set up camo
			if (WeaponCamo != None)
			{
				for (i = 0; i < WeaponCamo.WeaponMaterialSwaps.Length; ++i)
				{
					if (WeaponCamo.WeaponMaterialSwaps[i].PIndex != -1)
					{
						if (WeaponCamo.WeaponMaterialSwaps[i].Material != None)
							BallisticWeaponPickup(Pickup).Skins[WeaponCamo.WeaponMaterialSwaps[i].PIndex] = WeaponCamo.WeaponMaterialSwaps[i].Material;
						if (WeaponCamo.WeaponMaterialSwaps[i].MaterialName != "")
						{
							N = Material(DynamicLoadObject(WeaponCamo.WeaponMaterialSwaps[i].MaterialName, class'Material'));
							if (N != None)
								BallisticWeaponPickup(Pickup).Skins[WeaponCamo.WeaponMaterialSwaps[i].PIndex] = N;
						}
					}
				}
			}
		}
    }
    Destroy();
}
simulated function ClientWeaponThrown()
{
    local int m;

    if (Instigator != None && PlayerController(Instigator.Controller) != None)
        PlayerController(Instigator.Controller).EndZoom();
    AmbientSound = None;
    Instigator.AmbientSound = None;

    if( Level.NetMode != NM_Client )
        return;

    Instigator.DeleteInventory(self);
    if (Instigator == None || Instigator.Health < 1)
    {
	    for (m = 0; m < NUM_FIRE_MODES; m++)
    	{
        	if (Ammo[m] != None)
            	Instigator.DeleteInventory(Ammo[m]);
    	}
    }
}

simulated function bool CanThrow()
{
	local int Mode;

    for (Mode = 0; Mode < NUM_FIRE_MODES; Mode++)
    {
        if ( FireMode[Mode].bFireOnRelease && FireMode[Mode].bIsFiring )
            return false;
        if ( FireMode[Mode].NextFireTime > Level.TimeSeconds)
			return false;
    }
    return (bCanThrow && (ClientState == WS_ReadyToFire || (Level.NetMode == NM_DedicatedServer) || (Level.NetMode == NM_ListenServer)));
}

simulated event Timer()
{
	local int Mode;

	AimComponent.Reaim(0.1);

    if (ClientState == WS_BringUp)
    {
		for( Mode = 0; Mode < NUM_FIRE_MODES; Mode++ )
			if (FireMode[Mode] != None)
				FireMode[Mode].InitEffects();
        PlayIdle();
        ClientState = WS_ReadyToFire;
		if (class'BallisticWeapon'.default.CrosshairMode != CHM_Unreal && PlayerController(Instigator.Controller) != None && PlayerController(Instigator.Controller).MyHud != None)
			HideStockCrosshair(true);
		if (bNeedCock)
		{
			if (BringUpTime == CockingBringUpTime)
				bNeedCock = False;
			else if (MagAmmo > 0)
				CommonCockGun();
		}
    }
    else if (ClientState == WS_PutDown)
    {
		if (SightFX != None)
		{
			SightFX.Destroy();
			SightFX=None;
		}

		if ( Instigator.PendingWeapon == None )
		{
			PlayIdle();
			ClientState = WS_ReadyToFire;
		}
		else
		{
			ClientState = WS_Hidden;
			FlushFireTimers();
			Instigator.ChangedWeapon();
			for( Mode = 0; Mode < NUM_FIRE_MODES; Mode++ )
				if (FireMode[Mode] != None)
					FireMode[Mode].DestroyEffects();
		}
    }
	else if (Clientstate == WS_None && bNeedCock)
	{
		if (BringUpTime == CockingBringUpTime)
			bNeedCock = False;
		else if(Instigator.PendingWeapon == none)
		{
			if (MagAmmo > 0)
				CommonCockGun();
		}
	}
}

simulated function bool AllowWeapPrevUI()
{
	if (bScopeView && ZoomType != ZT_Irons)
		return false;
	return true;
}
simulated function bool AllowWeapNextUI()
{
	if (bScopeView && ZoomType != ZT_Irons)
		return false;
	return true;
}

/*
Old weapon switch behavior

simulated function Weapon PrevWeapon(Weapon CurrentChoice, Weapon CurrentWeapon)
{
	// Adjust zoom level when in scope...
	if (bScopeView && CurrentWeapon == self && ZoomType > ZT_Fixed)
	{
		ChangeZoom(1/ZoomStages);
		return None;
	}

    if ( HasAmmo() )
    {
    	//First Weapon
        if ( (CurrentChoice == None) )
        {
            if ( CurrentWeapon != self )
                CurrentChoice = self;
        }
        
		//Most Previous Weapon Within Same Group
        else if ( InventoryGroup == CurrentWeapon.InventoryGroup )
        {
            if ( (GroupOffset < CurrentWeapon.GroupOffset)
                && ((CurrentChoice.InventoryGroup != InventoryGroup) || (GroupOffset > CurrentChoice.GroupOffset) || (CurrentWeapon.GroupOffset < CurrentChoice.GroupOffset)) )
                CurrentChoice = self;
		}
		
		//Closest Weapon Within Choice's Own Group
        else if ( InventoryGroup == CurrentChoice.InventoryGroup )
        {
            if ( GroupOffset > CurrentChoice.GroupOffset )
                CurrentChoice = self;
        }
        
        //Group Higher Than Choice
        //AND Group Lower Than Weapon
        //OR Choice Higher Than Weapon
        else if ( InventoryGroup > CurrentChoice.InventoryGroup && ( InventoryGroup < CurrentWeapon.InventoryGroup
                || CurrentChoice.InventoryGroup > CurrentWeapon.InventoryGroup ) )
                CurrentChoice = self;
        
        //Group Lower Than Weapon and Choice is Higher
        else if ( (CurrentChoice.InventoryGroup > CurrentWeapon.InventoryGroup)
                && (InventoryGroup < CurrentWeapon.InventoryGroup) )
            CurrentChoice = self;
            
        //Choice Equal to Weapon
        //Choice Offset Greater than Weapon Offset
        //Group Any Group Except That Of Choice And Weapon
        else if ( InventoryGroup != CurrentChoice.InventoryGroup &&
        		CurrentChoice.InventoryGroup == CurrentWeapon.InventoryGroup &&
        		CurrentChoice.GroupOffset > CurrentWeapon.GroupOffset)
            CurrentChoice = self;
    }
    
    if ( Inventory == None )
        return CurrentChoice;
    else
		return Inventory.PrevWeapon(CurrentChoice,CurrentWeapon);
}

simulated function Weapon NextWeapon(Weapon CurrentChoice, Weapon CurrentWeapon)
{
	// Adjust zoom level when in scope...
	if (bScopeView && CurrentWeapon == self && ZoomType > ZT_Fixed)
	{
		ChangeZoom(-1/ZoomStages);
		return None;
	}

    if ( HasAmmo() )
    {
    	// - First Weapon Selected
        if ( (CurrentChoice == None) )
        {
            if ( CurrentWeapon != self )
                CurrentChoice = self;
        }
        
        //Next Weapon Within Weapon's Own Group
        else if ( InventoryGroup == CurrentWeapon.InventoryGroup )
        {
            if ( (GroupOffset > CurrentWeapon.GroupOffset)
                && ((CurrentChoice.InventoryGroup != InventoryGroup) || (GroupOffset < CurrentChoice.GroupOffset) || (CurrentWeapon.GroupOffset > CurrentChoice.GroupOffset)) )
                CurrentChoice = self;
        }
        
        //Closest Weapon Within Choice's Own Group
        else if ( InventoryGroup == CurrentChoice.InventoryGroup )
        {
			if ( GroupOffset < CurrentChoice.GroupOffset )
                CurrentChoice = self;
        }
		
		//Self < Choice && Weapon < Self || Choice < Weapon
        else if ( InventoryGroup < CurrentChoice.InventoryGroup && (InventoryGroup > CurrentWeapon.InventoryGroup
        || CurrentChoice.InventoryGroup < CurrentWeapon.InventoryGroup) )
                CurrentChoice = self;
        
        //Choice < Weapon < Self 
        else if ( (CurrentChoice.InventoryGroup < CurrentWeapon.InventoryGroup)
        && (InventoryGroup > CurrentWeapon.InventoryGroup) )
                CurrentChoice = self;
            

        //Choice Group = Weapon Group
        //Choice Offset < Weapon Offset
        //Self group not Weapon group
        else if ( InventoryGroup != CurrentChoice.InventoryGroup &&
        CurrentChoice.InventoryGroup == CurrentWeapon.InventoryGroup &&
        CurrentChoice.GroupOffset < CurrentWeapon.GroupOffset)
                CurrentChoice = self;
    }
    if ( Inventory == None )
        return CurrentChoice;
    else
        return Inventory.NextWeapon(CurrentChoice,CurrentWeapon);
}

*/

//New weapon switch behavior w/ StrCmp
simulated function Weapon PrevWeapon(Weapon CurrentChoice, Weapon CurrentWeapon)
{
	local int WepRelPos;  //This to curwep - negative if this weapon is before the currentweapon, positive if it's after
	local int ChoiceRelPos; //This to choice
	local int ChoiceWepRelPos; //Choice to curwep
	
	// Adjust zoom level when in scope...
	if (bScopeView && CurrentWeapon == self && ZoomType > ZT_Fixed)
	{
		ChangeZoom(1/ZoomStages);
		return None;
	}

    if ( HasAmmo() )
    {
    	//First Weapon
        if ( (CurrentChoice == None) )
        {
			// not a second gun of the weapon in hand: nothing replaces a choice that sorts the same as the weapon in hand
            if ( CurrentWeapon != self && Class != CurrentWeapon.Class )
                CurrentChoice = self;
			if ( Inventory == None )
				return CurrentChoice;
			else
				return Inventory.PrevWeapon(CurrentChoice,CurrentWeapon);
        }
		
		if (Class != CurrentWeapon.Class)
		{
			WepRelPos = StrCmp(ItemName, CurrentWeapon.ItemName, 6, True);
			ChoiceRelPos = StrCmp(ItemName, CurrentChoice.ItemName, 6, True);
			ChoiceWepRelPos = StrCmp(CurrentChoice.ItemName, CurrentWeapon.ItemName, 6, True);
			
			//Most Previous Weapon Within Same Group
			if ( InventoryGroup == CurrentWeapon.InventoryGroup )
			{
				if ( WepRelPos < 0
					&& ((CurrentChoice.InventoryGroup != InventoryGroup) || ChoiceRelPos > 0 || ChoiceWepRelPos > 0) )
						CurrentChoice = self;
			}
			
			//Closest Weapon Within Choice's Own Group
			else if ( InventoryGroup == CurrentChoice.InventoryGroup )
			{
				if (ChoiceRelPos > 0 ) //comes after the choice
					CurrentChoice = self;
			}
			
			//Inv Group Higher Than Choice
			//AND Inv Group Lower Than Weapon
			//OR Choice Inv Group Higher Than Weapon Inv Group
			else if ( InventoryGroup > CurrentChoice.InventoryGroup && ( InventoryGroup < CurrentWeapon.InventoryGroup
					|| CurrentChoice.InventoryGroup > CurrentWeapon.InventoryGroup ) )
						CurrentChoice = self;
			
			//Group Lower Than Weapon and Choice is Higher
			else if ( (CurrentChoice.InventoryGroup > CurrentWeapon.InventoryGroup)
					&& (InventoryGroup < CurrentWeapon.InventoryGroup) )
					CurrentChoice = self;
				
			//Choice Equal to Weapon
			//Choice Offset Greater than Weapon Offset
			//Group Any Group Except That Of Choice And Weapon
			else if ( InventoryGroup != CurrentChoice.InventoryGroup &&
					CurrentChoice.InventoryGroup == CurrentWeapon.InventoryGroup &&
					ChoiceWepRelPos > 0)
					CurrentChoice = self;
		}
    }
    
    if ( Inventory == None )
        return CurrentChoice;
    else
		return Inventory.PrevWeapon(CurrentChoice,CurrentWeapon);
}

simulated function Weapon NextWeapon(Weapon CurrentChoice, Weapon CurrentWeapon)
{
	local int WepRelPos;  //This to wep - -1 if this weapon is before the currentweapon, 1 if it's after
	local int ChoiceRelPos; //This to choice - -1 if this weapon is before the choice, 1 if it's after
	local int ChoiceWepRelPos; //Choice to wep - -1 if choice is before wep, 1 if it's after
	
	// Adjust zoom level when in scope...
	if (bScopeView && CurrentWeapon == self && ZoomType > ZT_Fixed)
	{
		ChangeZoom(-1/ZoomStages);
		return None;
	}

    if ( HasAmmo() )
    {
    	// - First Weapon Selected
        if ( (CurrentChoice == None) )
        {
			// not a second gun of the weapon in hand: nothing replaces a choice that sorts the same as the weapon in hand
            if ( CurrentWeapon != self && Class != CurrentWeapon.Class )
                CurrentChoice = self;
			if ( Inventory == None )
				return CurrentChoice;
			else
				return Inventory.NextWeapon(CurrentChoice,CurrentWeapon);
        }
		
		if (Class != CurrentWeapon.Class)
		{		
			WepRelPos = StrCmp(ItemName, CurrentWeapon.ItemName, 6, True);
			ChoiceRelPos = StrCmp(ItemName, CurrentChoice.ItemName, 6, True);
			ChoiceWepRelPos = StrCmp(CurrentChoice.ItemName, CurrentWeapon.ItemName, 6, True);
			
			//Next Weapon Within Weapon's Own Group
			if ( InventoryGroup == CurrentWeapon.InventoryGroup )
			{
				if ( WepRelPos > 0
					&& ((CurrentChoice.InventoryGroup != InventoryGroup) || ChoiceRelPos < 0|| ChoiceWepRelPos < 0) )
					CurrentChoice = self;
			}
			
			//Closest Weapon Within Choice's Own Group
			else if ( InventoryGroup == CurrentChoice.InventoryGroup )
			{
				if (ChoiceRelPos < 0 )
					CurrentChoice = self;
			}
			
			//Self < Choice && Weapon < Self || Choice < Weapon
			else if ( InventoryGroup < CurrentChoice.InventoryGroup && (InventoryGroup > CurrentWeapon.InventoryGroup
			|| CurrentChoice.InventoryGroup < CurrentWeapon.InventoryGroup) )
					CurrentChoice = self;
			
			//Choice < Weapon < Self 
			else if ( (CurrentChoice.InventoryGroup < CurrentWeapon.InventoryGroup)
			&& (InventoryGroup > CurrentWeapon.InventoryGroup) )
					CurrentChoice = self;
				
			//Choice Group = Weapon Group
			//Choice Offset < Weapon Offset
			//Self group not Weapon group
			else if ( InventoryGroup != CurrentChoice.InventoryGroup &&
			CurrentChoice.InventoryGroup == CurrentWeapon.InventoryGroup &&
			ChoiceWepRelPos < 0)
			CurrentChoice = self;
		}
    }
    if ( Inventory == None )
        return CurrentChoice;
    else
        return Inventory.NextWeapon(CurrentChoice,CurrentWeapon);
}

// Obsolete since new attachement system
simulated function IncrementFlashCount(int Mode){}
simulated function ZeroFlashCount(int Mode) {}

// End of misc stuff ---------------------------------------------------------------------------------------------------

// The Aiming system ---------------------------------------------------------------------------------------------------

// Receive aim info from server
simulated final function ReceiveNetAim(float Yaw, float Pitch, float Time, float oChaos, float nChaos)
{
	if (Role == ROLE_Authority)
		return;

	AimComponent.ReceiveNetAim(Yaw, Pitch, Time, oChaos, nChaos);
}

// Compress and send recoil data from server
final function SendNetRecoil(int count, int recoil, int pitch, int yaw, float shift_time)
{
	if (Level.NetMode == NM_DedicatedServer || Level.NetMode == NM_ListenServer && !Instigator.IsLocallyControlled())
		ReceiveNetRecoil(count, recoil, pitch, yaw, int(shift_time * 100) );
}

// Apply recoil from server.
simulated final function ReceiveNetRecoil(int count, int recoil, int pitch, int yaw, int shift_time)
{
	if (Role == ROLE_Authority)
		return;

	RcComponent.ReceiveNetRecoil(count, recoil, pitch, yaw, shift_time * 0.01f);
}

// End Net Stuff <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// Core functions >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

//Using OffsetAdjustTime

simulated final function bool IsDisplaced()
{
	return AimComponent.IsDisplaced();
}



simulated final function OnDisplaceStart()
{
	// As in TickSighting: the owner's machine runs the same check and reports its sights to the server. The server's own
	// check can differ at the edge of the gun's length, and it would lower the sights with nobody to raise them again
	if (bScopeView && Instigator.IsLocallyControlled())
		TemporaryScopeDown();
}

simulated final function OnDisplaceEnd()
{
	if (bPendingSightUp && SightingState < SS_Raising)
		ScopeBackUp();
}

// The client always asks for 0.1; its number is not used, as it divides the turn chaos
final function ServerReaim(float deltaTime)
{
	AimComponent.Reaim(0.1);
	AimComponent.ForceReaim();
}

// Azarael - Zeros aim over TimeMod
// for ADS support
simulated final function ZeroAim (float TimeMod)
{
	if (bAimDisabled)
		return;

	ServerZeroAim(TimeMod);
}

// The client sends its SightingTime: never zero faster than that, or the aim would snap to the middle at once
final function ServerZeroAim (float TimeMod)
{
	AimComponent.ZeroAim(FMax(TimeMod, SightingTime));
}

simulated final function Rotator GetAimPivot()
{
	return AimComponent.GetAimPivot();
}

simulated final function Rotator CalcFutureAim(float ExtraTime, bool bIgnoreViewAim)
{
	return AimComponent.CalcFutureAim(ExtraTime, bIgnoreViewAim);
}

// visual rotation of weapon from component of recoil that is not bound
// due to fovs and simplified calculations, this varies with the FOV...
simulated final function Rotator GetRecoilPivot()
{
	local float mult_factor;
	
	if (Instigator != None && Instigator.Controller != None)
		mult_factor = DisplayFOV / Instigator.Controller.FOVAngle;

	// if (Instigator.Weapon == self)
	//		log("GetRecoilPivot: MultFactor "$mult_factor$" Display FOV "$DisplayFOV$" FOV angle: "$Instigator.Controller.FOVAngle);

	return RcComponent.GetViewEscapePivot() * mult_factor;
}

simulated final function Rotator GetFireRot()
{
	return GetAimPivot() + RcComponent.GetEscapePivot();
}

simulated final function Vector GetFireDir()
{
	// a remote player's shot goes where that player saw the gun pointing (see SaveFireRot)
	if (Role == ROLE_Authority && FireRotHistory.Length > 0)
		return Vector(GetPastFireRot());
	return Vector(GetFireRot());
}

simulated final function Rotator GetBasePlayerView()
{
	return GetPlayerAim() - AimComponent.GetViewPivot() - RcComponent.GetViewPivot();
}

// Rotate weapon and view according to aim
simulated function ApplyAimRotation()
{
	ApplyAimToView();
	PlayerViewPivot = default.PlayerViewPivot + (GetAimPivot() + GetRecoilPivot()) * (DisplayFOV / Instigator.Controller.FovAngle); // ? is that correct?
}

// Rotates the player's view according to Aim
// Split into recoil and aim to accomodate no view decline
simulated function ApplyAimToView()
{
	local Rotator AimPivotDelta, RecoilPivotDelta;

	//DC 110313
	if (Instigator.Controller == None || AIController(Instigator.Controller) != None || !Instigator.IsLocallyControlled())
		return;

	RecoilPivotDelta 	= RcComponent.CalcViewPivotDelta();
	AimPivotDelta  		= AimComponent.CalcViewPivotDelta();

	if (RcComponent.ShouldUpdateView())
		Instigator.SetViewRotation(Instigator.Controller.Rotation + AimPivotDelta + RecoilPivotDelta);
	else 
		Instigator.SetViewRotation(Instigator.Controller.Rotation + AimPivotDelta);
}

simulated function byte GetAimParamsIndex()
{
	return WeaponModes[CurrentWeaponMode].AimParamsIndex;
}

// End Core <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// Quick Access to aiming aystem output >>>>>>>>>>>>

//Firemodes use this to convert the portion of ChaosAimSpread not used for movement-related shenanigans
simulated function float GetConeInaccuracy()
{
	if (bAimDisabled)
		return 0;

	return AimComponent.CalcConeInaccuracy();
}

// Should return where the player is aiming this gun. Override this to point the gun in a wierd direction (e.g: Auto Tracking)
// To make WeaponFire code skip normal AdjustAim and use this, set bUseSpecialAim to true
simulated function Rotator GetPlayerAim(optional bool bFire)
{
	if (Instigator != None)
		return Instigator.GetViewRotation();

	else if (Owner != None)
		return Owner.Rotation;
	else
		return Rotation;
}
// End Access functions <<<<<<<<<<<<<<<<<<<<<<<<<<<<

// Some input events and similar >>>>>>>>>>>>>>>>>>>

// Aim goes bad when player takes damage
function AdjustPlayerDamage( out int Damage, Pawn InstigatedBy, Vector HitLocation, out Vector Momentum, class<DamageType> DamageType)
{
	local class<BallisticDamageType> BDT;
    local float DisplaceDuration;
	
	if (InstigatedBy != None && InstigatedBy.Controller != None && InstigatedBy.Controller.SameTeamAs(InstigatorController))
		return;
	
	if (bBerserk)
		Damage *= 0.75;
	
	BDT = class<BallisticDamageType>(DamageType);
	
	if (BDT != None && BDT.static.Displaces() && Damage >= BDT.default.AimDisplacementDamageThreshold)
    {
        DisplaceDuration = BDT.default.AimDisplacementDuration;

        if (BDT.static.ScalingDisplace())
            DisplaceDuration *= float(Damage) / float(BDT.default.AimDisplacementDamageThreshold);

         AimComponent.DisplaceAim(DisplaceDuration);	
    }			
		
	if (AimKnockScale == 0)
		return;

	AimComponent.ApplyDamageFactor(Damage);
}

// The server has displaced the aim already and ended the scope view on its side (AimComponent.DisplaceAim). It sends this
// in the packet of the hit, and when the hit kills, the same packet goes on to throw the weapon away and close its channel.
// A machine acknowledges a packet before it reads it, so a call this machine sends on the weapon while it reads that
// packet reaches a server that has already deleted the channel. The engine refuses it as a channel opened by a client,
// and that refusal leaves the server's next channel on the same slot unable to reach this machine: the weapon handed out
// first in the next life (or the next pawn, or whatever came next) never arrived, and nothing was logged (#474).
// So the scope view going down is sent from the next tick, which a weapon thrown away in this packet does not get
final simulated final function ClientDisplaceAim(float Duration)
{
	if (Level.NetMode != NM_Client)
		return;
	bServerScopeChange = true;
	AimComponent.StartDisplacement(Duration);
	bServerScopeChange = false;
}

simulated function ClientPlayerDamaged(int Damage)
{
	if (Level.NetMode != NM_Client)
		return;
	AimComponent.ApplyDamageFactor(Damage);
}

simulated function OnWeaponDisplaced()
{
	local int m;
	
	if (bScopeView)
		StopScopeView();
		
	for (m = 0; m < NUM_FIRE_MODES; m++)
	{
		if (FireMode[m].bIsFiring)
			StopFire(m);
		// a shot still waiting to start would go off on its own after the stagger
		FireMode[m].bServerDelayStartFire = false;
		FireMode[m].bServerDelayStopFire = false;
	}

	if (BallisticAttachment(ThirdPersonActor) != None && BallisticAttachment(ThirdPersonActor).StaggerAnim != '')
        if (Instigator.IsA('BallisticPawn'))
        	Instigator.SetAnimAction('Stagger');
}

// Do stuff when player sprints or jumps
// Azarael - workaround for Reloaded cheat
// Skips all Ammo and inactive Weapons
function OwnerEvent(name EventName)
{
	local Inventory Inv;
	
	if (Instigator.Weapon == Self)
	{
		if(EventName == 'Dodged' && class'BallisticReplicationInfo'.default.bWeaponJumpOffsetting && !AimComponent.PendingForcedReaim() && Instigator.IsA('BallisticPawn'))
		{
			ClientDodged();
			AimComponent.OnPlayerJumped();

			if (!class'BallisticReplicationInfo'.static.IsRealism())
				NextCheckScopeTime = Level.TimeSeconds + 0.75;
		}
		else if ((EventName == 'Jumped' || EventName == 'Dodged') && class'BallisticReplicationInfo'.default.bWeaponJumpOffsetting && !AimComponent.PendingForcedReaim())
		{
			AimComponent.OnPlayerJumped();
		}
	}
		
	for (Inv = Inventory; Inv != None; Inv = Inv.Inventory)
	{
		if (Ammunition(Inv) != None)
			continue;
		if (Weapon(Inv) != None && Inv != Instigator.Weapon)
			continue;

		break;
	}
	
	if (Inv != None)
		Inv.OwnerEvent(EventName);
}

simulated function PlayerSprint(bool bSprinting)
{
	if (!class'BallisticReplicationInfo'.default.bWeaponJumpOffsetting)
	{
		AimComponent.OnPlayerSprint(false);
		return;
	}

	if (bScopeView && Instigator.IsLocallyControlled())
		StopScopeView();

	if (bAimDisabled)
		return;

	AimComponent.OnPlayerSprint(bSprinting);
}

//Hold scope when dodging
simulated function ClientDodged()
{
	if (Level.NetMode != NM_Client)
		return;

	if(bScopeView && !class'BallisticReplicationInfo'.static.IsRealism())
		NextCheckScopeTime = Level.TimeSeconds + 0.75;

	AimComponent.OnPlayerJumped();
}

simulated function ClientJumped()
{
	if (Level.NetMode != NM_Client)
		return;

	if(bScopeView && !class'BallisticReplicationInfo'.static.IsRealism())
		NextCheckScopeTime = Level.TimeSeconds + 1;

	AimComponent.OnPlayerJumped();
}

//====================================================================================
// RECOIL
//
// Mostly moved to the RecoilComponent class. 
//------------------------------------------------------------------------------------
simulated function AddRecoil(float Recoil, float FireChaos, optional byte Mode)
{
	RcComponent.AddRecoil(Recoil, Mode);
	AimComponent.AddFireChaos(FireChaos);
}

simulated function float GetFireChaos()
{
	return AimComponent.GetFireChaos();
}

// The owner's machine, for a shot of its own (see RecoilComponent: prediction). The server is told the view the
// shot was fired with (see ServerShotView)
simulated final function PredictRecoil(float Recoil)
{
	local Rotator V;

	if (Role == ROLE_Authority || RcComponent == None || Instigator == None || !Instigator.IsLocallyControlled() || Instigator.Controller == None)
		return;

	V = Instigator.Controller.Rotation;
	if (RcComponent.PredictRecoil(Recoil))
		ServerShotView(RcComponent.GetShotCount(), ((V.Yaw & 65535) << 16) + (V.Pitch & 65535));
}

//================================================================================
// ServerShotView, ShotViewAim
//
// The owner's machine kicks its view with the recoil of a shot it predicted as
// it fires the shot. The kicked view comes here with its next moves, and often
// before the server fires the shot, a tick after it is told the trigger is
// down: the whole kick of a recoil that climbs at once (M99) went into the shot
// it came from about every second time. So the owner's machine sends the view
// it fired with, and the shot is aimed from that view.
// A report is used for the shot about to add recoil with its number, and only
// when it came after the last shot that added recoil here: when the counts of
// the two machines part (a shot one of them fired and the other did not) the
// view of an older shot is not taken.
//================================================================================
function ServerShotView(int Count, int View)
{
	ShotViews[NextShotView].Count = Count;
	ShotViews[NextShotView].View = View;
	ShotViews[NextShotView].Time = Level.TimeSeconds;
	NextShotView = (NextShotView + 1) & 3;
}

// Server: Aim, worked out from the remote shooter's view as it is here now, turned to the view the shot was fired with
final function Rotator ShotViewAim(Rotator Aim)
{
	local int i, j, Count, DP, DY;

	if (Instigator == None || Instigator.IsLocallyControlled() || PlayerController(Instigator.Controller) == None || RcComponent == None)
		return Aim;

	Count = RcComponent.GetShotCount() + 1;
	for (j = 1; j <= 4; j++)
	{
		i = (NextShotView - j) & 3;
		if (ShotViews[i].Count == Count && ShotViews[i].Time >= RcComponent.GetLastRecoilTime() && Level.TimeSeconds - ShotViews[i].Time <= 0.5)
			break;
	}
	if (j > 4)
		return Aim;

	DP = ((ShotViews[i].View & 65535) - Instigator.Controller.Rotation.Pitch) & 65535;
	DY = (((ShotViews[i].View >> 16) & 65535) - Instigator.Controller.Rotation.Yaw) & 65535;
	if (DP > 32767)
		DP -= 65536;
	if (DY > 32767)
		DY -= 65536;
	// never more than a quarter turn
	if (Abs(DP) > 16384 || Abs(DY) > 16384)
		return Aim;

	Aim.Pitch += DP;
	Aim.Yaw += DY;
	return Aim;
}

// Whether the owner's machine predicts the recoil of this fire mode
final function bool ModePredictsRecoil(byte Mode)
{
	return Mode < NUM_FIRE_MODES && BFireMode[Mode] != None && BFireMode[Mode].bPredictRecoil;
}

// Owner's machine: the trigger of a fire mode that predicts its recoil is down here
simulated final function bool OwnShotDue()
{
	local int m;

	for (m = 0; m < NUM_FIRE_MODES; m++)
	{
		if (BFireMode[m] != None && BFireMode[m].bPredictRecoil && BFireMode[m].bIsFiring)
			return true;
	}
	return false;
}

simulated function AddFireChaos(float chaos)
{
	AimComponent.AddFireChaos(chaos);
}

simulated function byte GetRecoilParamsIndex()
{
	return WeaponModes[CurrentWeaponMode].RecoilParamsIndex;
}

// Used to query whether the weapon is being held left-handed, so we can reverse the recoil curve.
simulated function int Handedness()
{
	return Hand;
}

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// OnRecoilParamsChanged
//
// Called whenever the RecoilComponent is asked to recalculate, either 
// explicitly or when its basic parameters are changed.
//
// If this function has been called, any modifications applied on top of 
// the recoil component's basic parameters (such as suppressor, berserk etc) 
// have been removed and must be reapplied.
//
// Mod authors should override this function and check which of their 
// modifications still apply, then reapply them from here, as is done 
// for berserk below.
//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
simulated function OnRecoilParamsChanged()
{
	if (bBerserk)
		UpdateBerserkRecoil();
}
//------------------------------------------------------------------------------------
// END RECOIL
//====================================================================================

//====================================================================================
// Turrets
//====================================================================================

// These can be called when a turret undeploys and gives this weapon. Override in sub-classes to add some functionality
// Used to set weapon modes in case the turret had different modes


function Notify_Deploy() {}

function Notify_Undeploy() {}

function InitWeaponFromTurret(BallisticTurret Turret)
{
	LastTurretDeployTime = Level.TimeSeconds;

	while (CurrentWeaponMode >= WeaponModes.length || WeaponModes[CurrentWeaponMode].bUnavailable )
	{
		if (CurrentWeaponMode >= WeaponModes.length)
			CurrentWeaponMode = 0;
		else
			CurrentWeaponMode++;
	}
	
	if (!WeaponModes[CurrentWeaponMode].bUnavailable)
	{
		CommonSwitchWeaponMode(CurrentWeaponMode);
		ClientSwitchWeaponMode(CurrentWeaponMode);
		NetUpdateTime = Level.TimeSeconds - 1;
	}
	
}
simulated function ClientInitWeaponFromTurret(BallisticTurret Turret);
function InitTurretWeapon(BallisticTurret Turret);
// Whatever else a weapon keeps when it is deployed and when it is picked up again (a silencer...): the turret holds on to
// what GetTurretData gives and hands it to SetTurretData of its turret weapon and of the weapon it gives back
function int GetTurretData()	{	return 0;	}
function SetTurretData(int Data);
//same for automated turrets
function InitWeaponFromAutoTurret(BallisticAutoTurret AutoTurret)
{
	LastTurretDeployTime = Level.TimeSeconds;
}
simulated function ClientInitWeaponFromAutoTurret(BallisticAutoTurret AutoTurret);
function InitAutoTurretWeapon(BallisticAutoTurret AutoTurret);

// End input functions <<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// End Aiming ----------------------------------------------------------------------------------------------------------

// Rendering and HUD functions -----------------------------------------------------------------------------------------

// Put the mag ammo on the HUD instead of normal ammo
simulated function GetAmmoCount(out float MaxAmmoPrimary, out float CurAmmoPrimary)
{
	if ( Ammo[0] == None )
		return;

	if (bNoMag)
	{
		// a client's ammo keeps its class's cap: the server's has the magazine on top (GiveAmmo)
		MaxAmmoPrimary = Max(Ammo[0].MaxAmmo, GetBaseMaxAmmo() + NoMagAllowance());
		CurAmmoPrimary = Ammo[0].AmmoAmount;
	}
	else
	{
		MaxAmmoPrimary = GetMagCapacity();
		CurAmmoPrimary = MagAmmo;
	}
}

simulated final static function Font GetFontSizeIndex(Canvas C, int FontSize)
{
    if ( C.ClipX >= 512 )
		FontSize++;
	if ( C.ClipX >= 640 )
		FontSize++;
	if ( C.ClipX >= 800 )
		FontSize++;
	if ( C.ClipX >= 1024 )
		FontSize++;
	if ( C.ClipX >= 1280 )
		FontSize++;
	if ( C.ClipX >= 1600 )
		FontSize++;

	return class'HudBase'.static.LoadFontStatic(Clamp( 8-FontSize, 0, 8));
}

simulated function string GetHUDAmmoText(int Mode)
{
	if (Ammo[Mode] != None)
		return string(Ammo[Mode].AmmoAmount);
	return "";
}

//Draw special weapon info on the hud
simulated function NewDrawWeaponInfo(Canvas C, float YPos)
{
	local float		ScaleFactor, XL, YL, YL2;
	local string	Temp;

	Super.NewDrawWeaponInfo (C, YPos);

	DrawCrosshairs(C);
	
	DrawKeyHints(C);

	if (bSkipDrawWeaponInfo)
		return;

	ScaleFactor = C.ClipX / 1600;
	// Draw the spare ammo amount
	C.Font = GetFontSizeIndex(C, -2 + int(2 * class'HUD'.default.HudScale));
	C.DrawColor = class'hud'.default.WhiteColor;
	if (!bNoMag)
	{
		Temp = GetHUDAmmoText(0);
		if (Temp == "0")
			C.DrawColor = class'hud'.default.RedColor;
		C.TextSize(Temp, XL, YL);
		C.CurX = C.ClipX - 20 * ScaleFactor * class'HUD'.default.HudScale - XL;
		C.CurY = C.ClipY - 120 * ScaleFactor * class'HUD'.default.HudScale - YL;
		C.DrawText(Temp, false);
		C.DrawColor = class'hud'.default.WhiteColor;
	}
	if (Ammo[1] != None && Ammo[1] != Ammo[0])
	{
		Temp = GetHUDAmmoText(1);
		if (Temp == "0")
			C.DrawColor = class'hud'.default.RedColor;
		C.TextSize(Temp, XL, YL);
		C.CurX = C.ClipX - 160 * ScaleFactor * class'HUD'.default.HudScale - XL;
		C.CurY = C.ClipY - 120 * ScaleFactor * class'HUD'.default.HudScale - YL;
		C.DrawText(Temp, false);
		C.DrawColor = class'hud'.default.WhiteColor;
	}

	if (CurrentWeaponMode < WeaponModes.length && !WeaponModes[CurrentWeaponMode].bUnavailable && WeaponModes[CurrentWeaponMode].ModeName != "")
	{
		C.Font = GetFontSizeIndex(C, -3 + int(2 * class'HUD'.default.HudScale));
		C.TextSize(WeaponModes[CurrentWeaponMode].ModeName, XL, YL2);
		C.CurX = C.ClipX - 15 * ScaleFactor * class'HUD'.default.HudScale - XL;
		C.CurY = C.ClipY - 130 * ScaleFactor * class'HUD'.default.HudScale - YL2 - YL;
		C.DrawText(WeaponModes[CurrentWeaponMode].ModeName, false);
	}
}

//===========================================================================
// KEY HINTS
//
// For a few seconds after a gun is drawn, the HUD says what alt fire, Weapon Special and Switch Fire Mode do on it, with
// the player's own keys: "[F] Special: Laser sight". Only keys that do something on this gun get a line.
//---------------------------------------------------------------------------
const KEY_HINT_TIME = 4.0;		// seconds the hints are shown in full
const KEY_HINT_FADE = 1.0;		// then the seconds they take to fade out

simulated final function StartKeyHints()
{
	local int i, n;
	local string Modes, Hint;

	KeyHintStart = 0;
	if (!bShowKeyHints || PlayerController(Instigator.Controller) == None)
		return;

	for (i = 0; i < ArrayCount(KeyHintLines); i++)
		KeyHintLines[i] = "";

	Hint = GetAltFireHint();
	KeyHintAlt = Hint;
	if (Hint != "")
		KeyHintLines[n++] = KeyHintKey("AltFire", "Alt Fire") @ "Alt:" @ Hint;
	Hint = GetSpecialHint();
	if (Hint != "")
		KeyHintLines[n++] = KeyHintKey("WeaponSpecial|OnRelease WeaponSpecialRelease", "Weapon Special") @ "Special:" @ Hint;

	// The fire modes the gun can switch between, when there are two or more
	for (i = 0; i < WeaponModes.Length; i++)
	{
		if (WeaponModes[i].bUnavailable || WeaponModes[i].ModeName == "")
			continue;
		if (Modes != "")
			Modes $= " / ";
		Modes $= WeaponModes[i].ModeName;
	}
	if (InStr(Modes, " / ") != -1)
		KeyHintLines[n++] = KeyHintKey("SwitchWeaponMode|OnRelease WeaponModeRelease", "Switch Fire Mode") @ "Mode:" @ Modes;

	if (n > 0)
		KeyHintStart = Level.TimeSeconds;
}

// What alt fire does on this gun as it is now. A layout or game style can make alt fire raise the scope or sights
// (BallisticScopeFire, or a fire mode in its Scope state): that is found here, not written per gun
simulated function string GetAltFireHint()
{
	local name AltState;
	local int i;

	if (FireMode[1] != None && (BallisticScopeFire(FireMode[1]) != None || FireMode[1].IsInState('Scope')))
	{
		if (ZoomType == ZT_Irons)
			return "Aim down sights";
		return "Scope";
	}
	if (FireMode[1] != None)
	{
		AltState = FireMode[1].GetStateName();
		for (i = 0; i < AltStateHints.Length; i++)
			if (AltStateHints[i].State == AltState)
				return AltStateHints[i].Hint;
	}
	return LayoutHint(AltFireHint, true);
}

simulated function string GetSpecialHint()
{
	return LayoutHint(SpecialHint, false);
}

// The gun's hint, or the one its layout in this game style has in its place ("-" there: none)
simulated final function string LayoutHint(string GunHint, bool bAltFire)
{
	local WeaponParams Layout;
	local string Hint;

	if (GameStyleIndex < ParamsClasses.Length && ParamsClasses[GameStyleIndex] != None
		&& LayoutIndex < ParamsClasses[GameStyleIndex].default.Layouts.Length)
		Layout = ParamsClasses[GameStyleIndex].default.Layouts[LayoutIndex];

	if (Layout != None)
	{
		if (bAltFire)
			Hint = Layout.AltFireHint;
		else
			Hint = Layout.SpecialHint;
	}
	if (Hint == "-")
		return "";
	if (Hint != "")
		return Hint;
	return GunHint;
}

// "[F]" for the key the player has bound to Command (a binding as the Ballistic key binding page writes it), or
// "[Weapon Special]" when nothing is bound to it
simulated final function string KeyHintKey(string Command, string Unbound)
{
	local PlayerController PC;
	local string Key;
	local int i;

	PC = PlayerController(Instigator.Controller);
	Key = class'GameInfo'.static.GetKeyBindName(Command, PC);
	// GetKeyBindName picks among mouse buttons, letters, numbers, arrows and the like only: a key such as Mouse4 or F1
	// comes back as the command. Then the first key bound to it, by its own name
	if (Key == "" || Key == Command)
	{
		Key = PC.ConsoleCommand("BINDINGTOKEY" @ "\"" $ Command $ "\"");
		i = InStr(Key, ",");
		if (i != -1)
			Key = Left(Key, i);
	}
	if (Key == "")
		Key = Unbound;
	return "[" $ Key $ "]";
}

simulated final function DrawKeyHints(Canvas C)
{
	local float Age, Fade, ScaleFactor, XL, YL, YLAmmo, Y;
	local int i;

	if (KeyHintStart == 0)
		return;

	Age = Level.TimeSeconds - KeyHintStart;
	if (Age < 0 || Age > KEY_HINT_TIME + KEY_HINT_FADE || Instigator == None || Instigator.Weapon != self)
	{
		KeyHintStart = 0;
		return;
	}
	Fade = FClamp((KEY_HINT_TIME + KEY_HINT_FADE - Age) / KEY_HINT_FADE, 0, 1);

	ScaleFactor = C.ClipX / 1600;
	// The spare ammo's line height, in its font (NewDrawWeaponInfo)
	C.Font = GetFontSizeIndex(C, -2 + int(2 * class'HUD'.default.HudScale));
	C.TextSize("0", XL, YLAmmo);
	// The fire mode name's font
	C.Font = GetFontSizeIndex(C, -3 + int(2 * class'HUD'.default.HudScale));
	C.TextSize("0", XL, YL);
	C.DrawColor = class'HUD'.default.WhiteColor;
	C.DrawColor.A = byte(230 * Fade);
	C.Style = ERenderStyle.STY_Alpha;

	// Right aligned, the last line just above where the fire mode name goes (above the spare ammo)
	Y = C.ClipY - 130 * ScaleFactor * class'HUD'.default.HudScale - YLAmmo - YL - 4 * ScaleFactor;
	for (i = ArrayCount(KeyHintLines) - 1; i >= 0; i--)
	{
		if (KeyHintLines[i] == "")
			continue;
		C.TextSize(KeyHintLines[i], XL, YL);
		Y -= YL;
		C.CurX = C.ClipX - 15 * ScaleFactor * class'HUD'.default.HudScale - XL;
		C.CurY = Y;
		C.DrawText(KeyHintLines[i], false);
	}
	C.DrawColor = class'HUD'.default.WhiteColor;
}

// What a crosshair has to warn of, if the player wants warnings: an empty magazine, then a gun that needs cocking
simulated final function bool GetCrosshairWarning(out Color Warning)
{
	if (!class'BC_CrosshairSettings'.default.bWarningColours)
		return false;

	if (!bNoMag && MagAmmo == 0)
		Warning = class'BC_CrosshairSettings'.default.MagEmptyColor;
	else if (bNeedCock)
		Warning = class'BC_CrosshairSettings'.default.CockingColor;
	else
		return false;

	return true;
}

// The Simple crosshair round a point of the canvas. Size is 1 at 1080p with the default Global Size, where the bars are 10
// by 2. The gaps show an angle and stay as they are given. BarScale changes the bars alone (GetCrosshairDistanceScale).
// DrawTile and not DrawTileStretched, which takes no notice of the canvas's origin (see DrawCrosshairs)
static final function DrawCrosshairBars(Canvas C, float X, float Y, int XGap, int YGap, Color Col, float Size, float BarScale, bool bDot)
{
	local int LongBound, ShortBound, Odd;

	LongBound = Max(2, int(10 * Size * BarScale + 0.5));
	ShortBound = Max(1, int(2 * Size * BarScale + 0.5));

	// Bars of an odd thickness have their middle in a pixel, half a pixel past X and Y, so the far bars move out one to match
	Odd = ShortBound & 1;

	C.DrawColor = Col;

	//hor
	C.SetPos(X - (LongBound + XGap), Y - (ShortBound/2));
	C.DrawTile(Texture'Engine.WhiteTexture', LongBound, ShortBound, 0, 0, 1, 1);

	C.SetPos(X + XGap + Odd, Y - (ShortBound/2));
	C.DrawTile(Texture'Engine.WhiteTexture', LongBound, ShortBound, 0, 0, 1, 1);

	//ver
	C.SetPos(X - (ShortBound/2), Y - (LongBound + YGap));
	C.DrawTile(Texture'Engine.WhiteTexture', ShortBound, LongBound, 0, 0, 1, 1);

	C.SetPos(X - (ShortBound/2), Y + YGap + Odd);
	C.DrawTile(Texture'Engine.WhiteTexture', ShortBound, LongBound, 0, 0, 1, 1);

	if (bDot)
	{
		// As thick as the bars and in line with them, but stronger: solid at the default opacity
		C.DrawColor.A = Min(255, int(Col.A * 1.7));
		C.SetPos(X - (ShortBound/2), Y - (ShortBound/2));
		C.DrawTile(Texture'Engine.WhiteTexture', ShortBound, ShortBound, 0, 0, 1, 1);
	}
}

simulated final function DrawSimpleCrosshairBars(Canvas C, int XOffset, int YOffset)
{
	local Color Col, Warning, SavedDrawColor;

	SavedDrawColor = C.DrawColor;

	Col = class'BC_CrosshairSettings'.default.CrosshairColor;
	if (GetCrosshairWarning(Warning))
	{
		Warning.A = Col.A;
		Col = Warning;
	}
	DrawCrosshairBars(C, C.ClipX / 2, C.ClipY / 2, XOffset, YOffset, Col, C.ClipY / 1080 * class'HUD'.default.CrosshairScale,
		GetCrosshairDistanceScale(), class'BallisticWeapon'.default.bDrawCrosshairDot);

	C.DrawColor = SavedDrawColor;
}

simulated function DrawSimpleCrosshairs(Canvas C)
{
	local float 		OffsetAdjustment;

	OffsetAdjustment = AimComponent.CalcCrosshairOffset(C);
	DrawSimpleCrosshairBars(C, OffsetAdjustment, OffsetAdjustment);
}

// A graphical crosshair's two images round a point of the canvas
static final function DrawCrosshairImages(Canvas C, float X, float Y, NonDefCrosshairCfg CHCfg, IntBox Size)
{
	if (CHCfg.Pic1 != None)
	{
		C.DrawColor = CHCfg.Color1;
		C.SetPos(X - (Size.X1/2), Y - (Size.Y1/2));
		C.DrawTile(CHCfg.Pic1, Size.X1, Size.Y1, 0, 0, CHCfg.USize1, CHCfg.VSize1);
	}

	if (CHCfg.Pic2 != None)
	{
		C.DrawColor = CHCfg.Color2;
		C.SetPos(X - (Size.X2/2), Y - (Size.Y2/2));
		C.DrawTile(CHCfg.Pic2, Size.X2, Size.Y2, 0, 0, CHCfg.USize2, CHCfg.VSize2);
	}
}

simulated function DrawGraphicalCrosshairs(Canvas C)
{
	local IntBox				Size;
	local NonDefCrosshairCfg 	CHCfg;
	local float					ScaleFactor;
	local Color					Warning;

	ScaleFactor = C.ClipX / 1600 * class'HUD'.default.CrosshairScale * GetCrosshairDistanceScale();

	CHCfg = NDCrosshairCfg;

	if (class'BC_CrosshairSettings'.default.bOneColour)
	{
		CHCfg.Color1 = class'BC_CrosshairSettings'.default.CrosshairColor;
		CHCfg.Color2 = CHCfg.Color1;
	}

	if (GetCrosshairWarning(Warning))
	{
		Warning.A = CHCfg.Color1.A;
		CHCfg.Color1 = Warning;
		Warning.A = CHCfg.Color2.A;
		CHCfg.Color2 = Warning;
	}

	if (bScopeView)
	{
		CHCfg.Color1.A = float(CHCfg.Color1.A) / 1.3;
		CHCfg.Color2.A = float(CHCfg.Color2.A) / 1.5;
	}

	// Inaccuracy and recoil spread it out
	NDCrosshairInfo.CurrentScale = FMin(1, AimComponent.GetCrosshairChaos() * NDCrosshairChaosFactor * class'BallisticReplicationInfo'.default.AccuracyScale
		+ RcComponent.GetRecoilFactor() * class'BallisticReplicationInfo'.default.RecoilScale) * NDCrosshairInfo.MaxScale * class'BallisticWeapon'.default.NDCrosshairScaleFactor;

	//Work out the exact size of the crosshair
	Size.X1 = CHCfg.StartSize1 * NDCrosshairInfo.SizeFactors.X1 * (1 + (NDCrosshairInfo.CurrentScale * NDCrosshairInfo.SpreadRatios.X1)) * ScaleFactor;
	Size.Y1 = CHCfg.StartSize1 * NDCrosshairInfo.SizeFactors.Y1 * (1 + (NDCrosshairInfo.CurrentScale * NDCrosshairInfo.SpreadRatios.Y1)) * ScaleFactor;
	Size.X2 = CHCfg.StartSize2 * NDCrosshairInfo.SizeFactors.X2 * (1 + (NDCrosshairInfo.CurrentScale * NDCrosshairInfo.SpreadRatios.X2)) * ScaleFactor;
	Size.Y2 = CHCfg.StartSize2 * NDCrosshairInfo.SizeFactors.Y2 * (1 + (NDCrosshairInfo.CurrentScale * NDCrosshairInfo.SpreadRatios.Y2)) * ScaleFactor;

	DrawCrosshairImages(C, C.ClipX / 2, C.ClipY / 2, CHCfg, Size);
}

//Draws simple crosshairs to accurately describe hipfire at any FOV and resolution.
simulated function DrawCrosshairs(Canvas C)
{
	local float X, Y, OldX, OldY;
	local bool bMoved;
	local byte OldStyle;

	// Hide the UT2004 crosshair here, the R9A1 and a few others have their own NewDrawWeaponInfo
	ApplyStockCrosshair();

	// Draw weapon specific Crosshairs
	if (PlayerController(Instigator.Controller) == None || (Instigator.IsFirstPerson() && bScopeView))
		return;

	// round where the shot will land, if that is wanted: the crosshairs are drawn round the middle of the canvas
	if (class'BallisticWeapon'.default.CrosshairMode != CHM_Unreal && GetCrosshairAim(C, X, Y))
	{
		OldX = C.OrgX;
		OldY = C.OrgY;
		C.SetOrigin(int(X - C.ClipX / 2), int(Y - C.ClipY / 2));
		bMoved = true;
	}

	// The canvas has the style of what the HUD drew last: a team HUD's score leaves alpha, but a Deathmatch HUD leaves the
	// plain style, which takes no notice of a crosshair's opacity
	OldStyle = C.Style;
	C.Style = ERenderStyle.STY_Alpha;

	switch (class'BallisticWeapon'.default.CrosshairMode)
	{
		case CHM_Simple:
			DrawSimpleCrosshairs(C);
			break;
		case CHM_Graphical:
			DrawGraphicalCrosshairs(C);
			break;
		case CHM_Unreal:
			break;
	}

	C.Style = OldStyle;

	if (bMoved)
		C.SetOrigin(OldX, OldY);
}

// Where a shot fired now would land: the line of fire from the eyes, with the gun's aim and recoil, to what it meets
// first. Worked out once a frame
simulated final function vector GetCrosshairHit()
{
	local vector Start, HitLocation, HitNormal;

	if (CrosshairAimTime != Level.TimeSeconds)
	{
		CrosshairAimTime = Level.TimeSeconds;
		Start = Instigator.Location + Instigator.EyePosition();
		CrosshairAimEnd = Start + 20000 * (Vector(GetFireRot()) >> GetPlayerAim());
		if (Instigator.Trace(HitLocation, HitNormal, CrosshairAimEnd, Start, true) != None)
			CrosshairAimEnd = HitLocation;
	}
	return CrosshairAimEnd;
}

// Where on the screen (X, Y) the crosshair goes, if it is to go where the shot lands. Always in third person: the camera is
// beside the eyes, so the middle of the screen is only right far off. In first person, where the gun moves off the
// middle, if the player wants it (BC_CrosshairSettings, Crosshair Follows Aim In First Person) and the game style allows
// it (Pro and Classic). The HUD's own crosshair uses it too (BallisticPawn)
simulated final function bool GetCrosshairAim(Canvas C, out float X, out float Y)
{
	local PlayerController PC;
	local vector P;

	if (Instigator == None)
		return false;
	PC = PlayerController(Instigator.Controller);
	if (PC == None || PC.ViewTarget != Instigator)
		return false;
	if (!PC.bBehindView && (class'BC_CrosshairSettings'.default.CrosshairAim != ECrosshairAim.CHA_Always
		|| !class'BallisticReplicationInfo'.static.AllowsFirstPersonCrosshairAim()))
		return false;

	P = C.WorldToScreen(GetCrosshairHit());
	X = P.X;
	Y = P.Y;
	return true;
}

// How large a crosshair is drawn on something this far off: a little larger up close, down to about half far away, and
// evenly per doubling of the distance, as what is further off changes less
static final function float CrosshairDistanceScale(float Distance)
{
	return Lerp(FClamp(Loge(FMax(Distance, CROSSHAIR_NEAR) / CROSSHAIR_NEAR) / Loge(CROSSHAIR_FAR / CROSSHAIR_NEAR), 0, 1), CROSSHAIR_NEAR_SIZE, CROSSHAIR_FAR_SIZE);
}

// The size for what the shot would hit now, if the player wants that (BC_CrosshairSettings). It eases there, as the distance
// jumps when the aim crosses an edge. The first frame after a while starts where it should be
simulated final function float GetCrosshairDistanceScale()
{
	local float Wanted;

	if (!class'BC_CrosshairSettings'.default.bDistanceSize || Instigator == None)
		return 1;

	if (CrosshairSizeTime != Level.TimeSeconds)
	{
		Wanted = CrosshairDistanceScale(VSize(GetCrosshairHit() - (Instigator.Location + Instigator.EyePosition())));
		CrosshairSize += (Wanted - CrosshairSize) * (1 - Exp((CrosshairSizeTime - Level.TimeSeconds) * 15));
		CrosshairSizeTime = Level.TimeSeconds;
	}
	return CrosshairSize;
}

// End render stuff ----------------------------------------------------------------------------------------------------

// Targeted hurt radius moved here to avoid crashing

// During a rewind a blast of a shot (an explosive round, a beam's end) is to meet the players where the shot saw them:
// their rewound collisions, which hand the damage on to them, and not their pawns as well
final function bool StoodInByRewind(Actor Other)
{
	return RwColMgr != None && Pawn(Other) != None && RwColMgr.IsStoodIn(Pawn(Other));
}

// Actor's HurtRadius, but a pawn its rewound collision stands in for is left to the collision
simulated function HurtRadius( float DamageAmount, float DamageRadius, class<DamageType> DamageType, float Momentum, vector HitLocation )
{
	local actor Victims;
	local float damageScale, dist;
	local vector dir;

	if( bHurtEntry )
		return;

	bHurtEntry = true;
	foreach VisibleCollidingActors( class 'Actor', Victims, DamageRadius, HitLocation )
	{
		// don't let blast damage affect fluid - VisibleCollisingActors doesn't really work for them - jag
		if( (Victims != self) && (Victims.Role == ROLE_Authority) && (!Victims.IsA('FluidSurfaceInfo')) && !StoodInByRewind(Victims) )
		{
			dir = Victims.Location - HitLocation;
			dist = FMax(1,VSize(dir));
			dir = dir/dist;
			damageScale = 1 - FMax(0,(dist - Victims.CollisionRadius)/DamageRadius);
			Victims.TakeDamage
			(
				damageScale * DamageAmount,
				Instigator,
				Victims.Location - 0.5 * (Victims.CollisionHeight + Victims.CollisionRadius) * dir,
				(damageScale * Momentum * dir),
				DamageType
			);
			if (Instigator != None && Vehicle(Victims) != None && Vehicle(Victims).Health > 0)
				Vehicle(Victims).DriverRadiusDamage(DamageAmount, DamageRadius, Instigator.Controller, DamageType, Momentum, HitLocation);
		}
	}
	bHurtEntry = false;
}

simulated function TargetedHurtRadius( float DamageAmount, float DamageRadius, class<DamageType> DamageType, float Momentum, vector HitLocation, optional Pawn ExcludedPawn )
{
	local actor target;
	local float damageScale, dist;
	local vector dir;
    local UnlaggedPawnCollision col;

	if( bHurtEntry ) //not handled well...
		return;

	bHurtEntry = true;
	
	foreach VisibleCollidingActors( class 'Actor', target, DamageRadius, HitLocation )
	{
		// don't let blast damage affect fluid - VisibleCollisingActors doesn't really work for them - jag
		if
            ( 
                (target != self) && 
                (target.Role == ROLE_Authority) && 
                FluidSurfaceInfo(target) == None && 
                target != ExcludedPawn
            )
		{
            col = UnlaggedPawnCollision(target);

            if (col != None && col.UnlaggedPawn == ExcludedPawn)
                continue;

            if (StoodInByRewind(target))
                continue;

			dir = target.Location - HitLocation;
			dist = FMax(1,VSize(dir));
			dir = dir/dist;
			damageScale = 1 - FMax(0,(dist - target.CollisionRadius)/DamageRadius);
			class'BallisticDamageType'.static.GenericHurt
			(
				target,
				damageScale * DamageAmount,
				Instigator,
				target.Location - 0.5 * (target.CollisionHeight + target.CollisionRadius) * dir,
				(damageScale * Momentum * dir),
				DamageType
			);
		}
	}
	bHurtEntry = false;
}

exec simulated final function SetDefaultMode()
{
	SavedWeaponMode = CurrentWeaponMode;
	Instigator.ClientMessage("Default mode for"@ItemName@"is now"@WeaponModes[SavedWeaponMode].ModeName$".");
	SaveConfig();
}

exec simulated final function ClearDefaultMode()
{
	SavedWeaponMode = 255; // none saved
	Instigator.ClientMessage("Cleared default mode for"@ItemName$".");
	SaveConfig();
}

exec simulated final function GetDefaultMode()
{
	if (SavedWeaponMode == 255)
		Instigator.ClientMessage("No mode saved for "@ItemName$".");
	else 	Instigator.ClientMessage("Default mode for"@ItemName$":"@WeaponModes[SavedWeaponMode].ModeName$".");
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

// Brass is a thing in the world and is drawn with the player's field of view. The first person gun it comes out of
// is drawn with a field of view of its own (DisplayFOV), so the same place is somewhere else on screen for the two,
// and how far apart depends on both angles. GunLocation is a place on the first person gun; this gives the place in
// the world that is seen in the same spot, and where a thing is drawn as large as it would be as a part of the gun:
// as far to the side of the line of sight and above it as on the gun, and along it nearer or farther by
// GetBrassDepthScale. So brass sits against the gun, and is as large against it, whatever field of view the player
// has set, from the hip and in the sights
simulated function vector GetBrassStart(vector GunLocation)
{
	local vector Eye, X, Y, Z, Dir;
	local float DepthScale;

	DepthScale = GetBrassDepthScale();
	if (DepthScale == 1)
		return GunLocation;
	Eye = Instigator.Location + Instigator.EyePosition();
	GetAxes(Instigator.GetViewRotation(), X, Y, Z);
	Dir = GunLocation - Eye;
	// the place is not in front of the eye
	if ((Dir dot X) < 1)
		return GunLocation;
	return Eye + X * ((Dir dot X) * DepthScale) + Y * (Dir dot Y) + Z * (Dir dot Z);
}

// The gun's field of view against the player's: how much nearer to the eye (below 1) or farther from it a thing in
// the world has to be to look like a part of the first person gun. 1 when nobody looks through this player's eyes
simulated function float GetBrassDepthScale()
{
	local PlayerController PC;

	if (Instigator != None)
		PC = PlayerController(Instigator.Controller);
	if (PC == None)
		return 1;
	return tan(DisplayFOV * PI / 360) / tan(PC.FOVAngle * PI / 360);
}

// A piece of brass for the first person gun, thrown out at GunLocation on it.
// Where the world shows that place (GetBrassStart) a casing is in the right spot and as large across as on the gun,
// but that is all. What it measures along the line of sight the world draws longer than the gun would, by as much as
// the depth was scaled (1.4 times with a field of view of 95, 2.3 times with 120), so a casing that points at the
// player grows with the field of view. And when a shot shoves the player back or kicks the view, a thing in the world
// moves against the gun by more or less than a part of the gun would, again by the field of view.
// So while this gun is being drawn the casing is made at its place on the gun and is a part of the gun's picture: it
// flies in the gun's space, this weapon draws it with the gun's field of view (DrawGunBrass), and it is behind or in
// front of the gun's parts as it should be. It becomes the world's when the place the world's picture has it at meets
// something (TickGunBrass, BrassToWorld). Else it is made at that place in the world to begin with, and the speed it
// has along the line of sight is scaled as the place was.
// Pushback is what the shot has just taken off the player's speed, where it has (BallisticFire.GetBrassPushback).
// The casing has that from its owner like the rest, and gives it back here: the player loses the push again within a
// few steps, the casing would keep it, fly back with him and on past the camera
simulated function Actor SpawnBrass(class<Actor> BrassClass, vector GunLocation, rotator Dir, optional vector Pushback)
{
	local Actor Made;
	local BallisticBrass Brass;
	local vector Start, Eye, X, Own, HitLoc, HitNorm;
	local bool bWithGun;

	Start = GetBrassStart(GunLocation);
	if (Instigator != None)
	{
		// no room for it at its place in the world (the player has his nose to a wall): as far along the line from
		// the eye as there is room, which is the same spot on screen. Not when that is at the eye itself
		Eye = Instigator.Location + Instigator.EyePosition();
		if (Trace(HitLoc, HitNorm, Start, Eye, false, GetBrassSize(BrassClass)) == None)
			// in the gun's picture: the gun is being drawn, and the casing's place on it is not beyond a wall
			bWithGun = GunBrassTime > 0 && Level.TimeSeconds - GunBrassDrawn < 0.2 && class<BallisticBrass>(BrassClass) != None
				&& (Start == GunLocation || FastTrace(GunLocation, Start));
		else if (VSize(HitLoc - Eye) > 8)
			Start = HitLoc + HitNorm;
	}
	if (bWithGun)
	{
		Made = Spawn(BrassClass, self,, GunLocation, Dir);
		bWithGun = Made != None;
	}
	if (Made == None)
		Made = Spawn(BrassClass, self,, Start, Dir);
	Brass = BallisticBrass(Made);
	if (Brass == None || Instigator == None)
		return Made;
	if (Brass.bAddOwnerVelocity)
	{
		Brass.Velocity = Brass.Velocity + Pushback;
		Own = Instigator.Velocity + Pushback;
	}
	if (bWithGun)
	{
		// each is a draw of its own: no more than these at a time, the oldest goes
		if (GunBrass.Length >= 16)
		{
			if (GunBrass[0] != None && GunBrass[0].bGunView)
				BrassToWorld(GunBrass[0], GunBrass[0].GunViewPlace);
			GunBrass.Remove(0, 1);
		}
		Brass.StartGunView(GunBrassTime, Start);
		GunBrass[GunBrass.Length] = Brass;
	}
	else if (Start != GunLocation)
	{
		X = vector(Instigator.GetViewRotation());
		Brass.Velocity = Brass.Velocity + X * (((Brass.Velocity - Own) dot X) * (GetBrassDepthScale() - 1));
	}
	return Made;
}

// The brass in this gun's picture, drawn as the gun has just been
simulated function DrawGunBrass(Canvas Canvas)
{
	local BallisticBrass Brass;
	local int i, j;

	GunBrassDrawn = Level.TimeSeconds;
	for (i = GunBrass.Length - 1; i >= 0; i--)
	{
		Brass = GunBrass[i];
		if (Brass == None || !Brass.bGunView)
		{
			GunBrass.Remove(i, 1);
			continue;
		}
		Brass.GunViewSeen = Level.TimeSeconds;
		Canvas.DrawActor(Brass, false, false, DisplayFOV);
		for (j = 0; j < Brass.Attached.Length; j++)
			if (Brass.Attached[j] != None)
				Canvas.DrawActor(Brass.Attached[j], false, false, DisplayFOV);
	}
}

// Every tick for a piece of brass in this gun's picture: is it still a part of it? The world does not stop it there,
// so this moves the place the world's picture has it at as the engine would move a casing, from where that was to
// where it is now. When that runs into something the casing is put there, to bounce off it as any brass would. It
// also goes to the world when something of the world hides that place, when the casing itself is beyond a wall, when
// its time is up and when the gun has stopped drawing it (put away, third person, a scope raised)
simulated function TickGunBrass(BallisticBrass Brass)
{
	local vector Eye, Place, HitLoc, HitNorm;

	if (Instigator == None)
	{
		Brass.EndGunView();
		return;
	}
	Eye = Instigator.Location + Instigator.EyePosition();
	// left behind (its player has been taken somewhere else): the world's where it is
	if (VSize(Brass.Location - Eye) > 400)
	{
		Brass.EndGunView();
		return;
	}
	Place = GetBrassStart(Brass.Location);
	if (Trace(HitLoc, HitNorm, Place, Brass.GunViewPlace, false, GetBrassSize(Brass.Class)) != None)
		BrassToWorld(Brass, HitLoc + HitNorm);
	else if (Level.TimeSeconds >= Brass.GunViewEnd || Level.TimeSeconds - Brass.GunViewSeen > 0.2
		|| !FastTrace(Place, Eye) || (Place != Brass.Location && !FastTrace(Brass.Location, Place)))
		BrassToWorld(Brass, Place);
	else
		Brass.GunViewPlace = Place;
}

// A piece of brass leaves the gun's picture for the world's: to Place, where the world shows it in the spot it was
// seen in, and with the speed it has along the line of sight scaled as that place is. Place has been looked at: it
// is moved there before the world stops it again, which would refuse a place close to the floor
simulated function BrassToWorld(BallisticBrass Brass, vector Place)
{
	local vector X;

	if (Instigator != None && Place != Brass.Location && Brass.SetLocation(Place))
	{
		X = vector(Instigator.GetViewRotation());
		Brass.Velocity = Brass.Velocity + X * (((Brass.Velocity - Instigator.Velocity) dot X) * (GetBrassDepthScale() - 1));
	}
	Brass.EndGunView();
}

// The box the engine moves a piece of brass as
simulated function vector GetBrassSize(class<Actor> BrassClass)
{
	local vector Size;

	Size.X = BrassClass.default.CollisionRadius;
	Size.Y = Size.X;
	Size.Z = BrassClass.default.CollisionHeight;
	return Size;
}

simulated function vector GetEffectStart()
{
    // 1st person
    if (Instigator.IsFirstPerson())
    {
        if ( WeaponCentered() )
			return CenteredEffectStart();
			
		return ConvertFOVs(GetBoneCoords('tip').Origin, DisplayFOV, Instigator.Controller.FovAngle, 32);
    }
    // 3rd person
    else
    {
        return (Instigator.Location +
            Instigator.EyeHeight*Vect(0,0,0.5) +
            Vector(Instigator.Rotation) * 40.0);
    }
}

//===========================================================================
//
// Debug stuff --------------------------------------------------------------------------------------------------
//
//===========================================================================

simulated function DebugMessage(coerce string message)
{
	if (PlayerController(Instigator.Controller) != None)
	{
		if (Role == ROLE_Authority)
			PlayerController(Instigator.Controller).ClientMessage("SERVER:"@message);
		else
			PlayerController(Instigator.Controller).ClientMessage("CLIENT:"@message);
	}
}

exec function AlignHelp() { Instigator.ClientMessage("BWBrassOff[X,Y,Z]; BWCenteredOffset; BWPlayerOffset[X,Y,Z]; BWDisplayFOV; BWDrawScale; BWSightOffset[X,Y,Z];"); }
// These ca be used to align the BrassOffset during the game
exec function BWBrassOffX (float V)	{	BFireMode[0].BrassOffset.X = V;		BrassMessage();	}
exec function BWBrassOffY (float V)	{	BFireMode[0].BrassOffset.Y = V;		BrassMessage();	}
exec function BWBrassOffZ (float V)	{	BFireMode[0].BrassOffset.Z = V;		BrassMessage();	}
function BrassMessage ()	{	Instigator.ClientMessage("BrassOffset is "$BFireMode[0].BrassOffset);	}

// These are to align the 1st person weapon itself
exec function BWCenteredOffset (float f)	{	CenteredOffsetY = f;	default.CenteredOffsetY = f;	Instigator.ClientMessage("CenteredOffset: Y"$CenteredOffsetY);	}

exec function BWPlayerOffsetX (float f) {	PlayerViewOffset.X = f;	default.PlayerViewOffset.X = f;	RVMessage();	}
exec function BWPlayerOffsetY (float f) {	PlayerViewOffset.Y = f;	default.PlayerViewOffset.Y = f;	RVMessage();	}
exec function BWPlayerOffsetZ (float f) {	PlayerViewOffset.Z = f;	default.PlayerViewOffset.Z = f;	RVMessage();	}

exec function BWDisplayFOV (float f) {	DisplayFov = f;			default.DisplayFov = f;			RVMessage();	}
exec function BWDrawScale (float f) {	SetDrawScale (F);										RVMessage();	}

function RVMessage (){	Instigator.ClientMessage("PlayerViewOffset: X: "$PlayerViewOffset.X$", Y: "$PlayerViewOffset.Y$", Z: "$PlayerViewOffset.Z$", Scale: "$DrawScale$", FOV: "$DisplayFov);	}

exec function BWSightOffsetX (float f) {	SightOffset.X = f;	default.SightOffset.X = f;	SVMessage();	}
exec function BWSightOffsetY (float f) {	SightOffset.Y = f;	default.SightOffset.Y = f;	SVMessage();	}
exec function BWSightOffsetZ (float f) {	SightOffset.Z = f;	default.SightOffset.Z = f;	SVMessage();	}

function SVMessage (){	Instigator.ClientMessage("SightOffset: X: "$SightOffset.X$", Y: "$SightOffset.Y$", Z: "$SightOffset.Z$", Scale: "$DrawScale$", Sight Display FOV: "$SightDisplayFov);	}

// temporary tuning functions for smooth recoil - standalone only
exec function ClimbTime(float f) 
{ 
	if (Level.NetMode == NM_Standalone) 
	{ 
		RcComponent.Params.ClimbTime = f; 
	} 
}

exec function DeclineDelay(float f) 
{ 
	if (Level.NetMode == NM_Standalone) 
	{ 
		RcComponent.DeclineDelay = f; 
	} 
}

exec function DeclineTime(float f) 
{ 
	if (Level.NetMode == NM_Standalone) 
	{ 
		RcComponent.DeclineTime = f; 
	} 
}

exec function PrimaryRecoil(float f)
{
	if (Level.NetMode == NM_Standalone) 
	{ 
		BFireMode[0].FireRecoil = f; 
	} 
}

// tunes aim escape
exec function ADSSway(float f) 
{ 
	if (Level.NetMode == NM_Standalone) 
	{ 
		AimComponent.Params.ADSMultiplier = f; 
	} 
}

// tunes recoil escape
exec function ADSBind(float f) 
{ 
	if (Level.NetMode == NM_Standalone) 
	{ 
		RcComponent.Params.ADSViewBindFactor = f; 
	} 
}

exec function EscapeMult(float f) 
{ 
	if (Level.NetMode == NM_Standalone) 
	{ 
		RcComponent.Params.EscapeMultiplier = f; 
	} 
}

delegate DumpHead(array<CacheManager.WeaponRecord> Recs);
delegate DumpLine(class<BallisticWeapon> Weap, int Line);
delegate DumpTail(array<CacheManager.WeaponRecord> Recs);
function DumpClassWeapInfo ()
{
	local class<BallisticWeapon> Weap;
	local int i, j;
	local array<CacheManager.WeaponRecord> Recs;

	if (level.NetMode != NM_Standalone)
		return;
	class'CacheManager'.static.GetWeaponList(Recs);
	DumpHead(Recs);
	for (i=0;i<Recs.Length;i++)
	{
		if (!class'BC_WeaponInfoCache'.static.AutoWeaponInfo(Recs[i].ClassName).bIsBW)
			continue;
		Weap = class<BallisticWeapon>(DynamicLoadObject(Recs[i].ClassName, class'Class'));
		if (Weap != None)
		{
			DumpLine(Weap, j);
			j++;
		}
	}
	class'BC_WeaponInfoCache'.static.EndSession();
	DumpTail(Recs);
}

delegate DumpIHead();
delegate DumpILine(BallisticWeapon Weap, int Line);
delegate DumpITail(int Count);
function DumpInvWeapInfo ()
{
	local Inventory Inv;
	local int i;

	if (level.NetMode != NM_Standalone)
		return;

	DumpIHead();
	for (Inv=Instigator.Inventory; Inv!=None; Inv=Inv.Inventory)
		if (BallisticWeapon(Inv) != None)
		{
			DumpILine(BallisticWeapon(Inv), i);
			i++;
		}
	DumpITail(i);
}
// This dumps to the log all the playerviewpivot and other stuff that can be changed with the RV# commands
exec function DumpRVInfo ()	{
	DumpIHead = DumpRVHead; DumpILine = DumpRVLine;	DumpITail = DumpRVTail; DumpInvWeapInfo ();	}
function DumpRVHead()	{
	local string s; s = "Dumping Review stuff for equiped weapons:"; log(s);	Instigator.ClientMessage(s);	}
function DumpRVLine(BallisticWeapon Weap, int Line)	{
	log(Line$" "$Weap.ItemName$"::PlayerViewOffset "$Weap.PlayerViewOffset$", DisplayFov "$Weap.DisplayFov$", DrawScale "$Weap.DrawScale$", CenteredOffsetY "$Weap.CenteredOffsetY);	}
function DumpRVTail(int Count)	{
	local string s; s = "Review stuff for "$Count$" weapons:"; log(s);	Instigator.ClientMessage(s);	}
/*
exec function DumpRVInfo ()	{
	DumpHead = DumpRVHead; DumpLine = DumpRVLine;	DumpTail = None; DumpClassWeapInfo ();	}
function DumpRVHead(array<CacheManager.WeaponRecord> Recs)	{
	local string s; s = "Dumping Review stuff: "$Recs.length$" Weapons found."; log(s);	Instigator.ClientMessage(s);	}
function DumpRVLine(class<BallisticWeapon> Weap, int Line)	{
	log(Line$" "$Weap.default.ItemName$"::PlayerViewOffset "$Weap.default.PlayerViewOffset$", DisplayFov "$Weap.default.DisplayFov$", DrawScale "$Weap.default.DrawScale$", CenteredOffsetY "$Weap.default.CenteredOffsetY);	}
*/
// This dumps to the log all the Sight alignments stuff. Use 'Set' in the consol to change things, then dump with this.
exec function DumpSightInfo ()	{
	DumpHead = DumpSightHead; DumpLine = DumpSightLine;	DumpTail = None; DumpClassWeapInfo ();	}
function DumpSightHead(array<CacheManager.WeaponRecord> Recs)	{
	local string s; s = "Dumping Sight stuff: "$Recs.length$" Weapons found."; log(s);	Instigator.ClientMessage(s);	}
function DumpSightLine(class<BallisticWeapon> Weap, int Line)	{
	log(Line$" "$Weap.default.ItemName$"::SightOffset "$Weap.default.SightOffset$", SightPivot "$Weap.default.SightPivot$", SightDisplayFOV "$Weap.default.SightDisplayFOV$", SightBone "$Weap.default.SightBone$", FullZoomFOV "$Weap.default.FullZoomFOV);	}

// Add extra Ballistic info to the debug readout
simulated function DisplayDebug(Canvas Canvas, out float YL, out float YPos)
{
    local string s;

	super.DisplayDebug(Canvas, YL, YPos);

    Canvas.SetDrawColor(255,128,0);
    s = "Ballistic Weapon: ReloadState: ";
	Switch( ReloadState )
	{
	   	case RS_None: s=s$"None"; break;
    	case RS_PreClipOut: s=s$"PreClipOut"; break;
		case RS_PreClipIn: s=s$"PreClipIn"; break;
 		case RS_PostClipIn: s=s$"PostClipIn"; break;
		case RS_StartShovel: s=s$"StartShovel"; break;
		case RS_Shovel: s=s$"Shovel"; break;
		case RS_PostShellIn: s=s$"PostShellIn"; break;
		case RS_EndShovel: s=s$"EndShovel"; break;
		case RS_Cocking: s=s$"Cocking"; break;
	}
	s $= " MeleeState: ";
	Switch(MeleeState)
	{
		case MS_None: s $= "None"; break;
		case MS_Pending: s $= "Pending"; break;
		case MS_Held: s $= "Held"; break;
		case MS_Strike: s $= "Striking"; break;
		case MS_StrikePending: s $= "Striking, Pending"; break;
	}
	s = s $ ", MagAmmo: "$MagAmmo $ ", WeaponMode: "$WeaponModes[CurrentWeaponMode].ModeName $ ", FireCount: "$FireCount;
	Canvas.DrawText(s);
    YPos += YL;
    Canvas.SetPos(4,YPos);

	Canvas.DrawText("bNeedCock: "$bNeedCock$", bNeedReload: "$bNeedReload$", bPreventReload: "$bPreventReload$", bServerReloading: "$bServerReloading);
    YPos += YL;
	Canvas.SetPos(4,YPos);

	YPos = RcComponent.DrawDebug(Canvas, YPos, YL);
    YPos += YL;
	Canvas.SetPos(4,YPos);
	
	AimComponent.DrawDebug(Canvas);
    YPos += YL;
    Canvas.SetPos(4,YPos);
}
// End debug -----------------------------------------------------------------------------------------------------------

simulated function UpdatePenetrationStatus(int Count)
{
	if (Count > 0)
		bHasPenetrated = true;
	else
		bHasPenetrated = false;
}

simulated final function bool HasSecondaryAmmo()
{
    return (Ammo[1] != None) && (Ammo[1] != Ammo[0]);
}

simulated final function ClientWeaponReloaded()
{
	bNeedReload=False;
}

static simulated final function int GetPickupMagAmmo()
{
    local int i;

    i = int(class'BallisticReplicationInfo'.default.GameStyle);

    if (i >= default.ParamsClasses.Length || default.ParamsClasses[i] == None)
    {
        Log(default.ItemName $ "::GetPickupMagAmmo: No params found for game style " $ class'BallisticReplicationInfo'.default.GameStyle $": Falling back");
        i = 0;
    }

    return default.ParamsClasses[i].default.Layouts[0].MagAmmo;
}

static simulated final function int GetInventorySize()
{
    local int i;

    i = int(class'BallisticReplicationInfo'.default.GameStyle);

    if (i >= default.ParamsClasses.Length || default.ParamsClasses[i] == None)
    {
        Log(default.ItemName $ "::GetInventorySize: No params found for game style " $ class'BallisticReplicationInfo'.default.GameStyle $": Falling back");
        i = 0;
    }

    return default.ParamsClasses[i].default.Layouts[0].InventorySize;
}

static function String GetManual()
{
	local String S;
	
	S = class'GUIComponent'.static.MakeColorCode(default.HeaderColor)$"Description"$class'GUIComponent'.static.MakeColorCode(default.TextColor)$"|";
	S $= default.Description$"||";
	
	if (default.ManualLines.Length < 3)
		return S;
	
	S $= class'GUIComponent'.static.MakeColorCode(default.HeaderColor)$"Primary Fire"$class'GUIComponent'.static.MakeColorCode(default.TextColor)$"|";
	S $= default.ManualLines[0]$"||";
	
	S $= class'GUIComponent'.static.MakeColorCode(default.HeaderColor)$"Alt Fire"$class'GUIComponent'.static.MakeColorCode(default.TextColor)$"|";
	S $= default.ManualLines[1]$"||";
	
	S $= class'GUIComponent'.static.MakeColorCode(default.HeaderColor)$"Additional Information"$class'GUIComponent'.static.MakeColorCode(default.TextColor)$"|";
	S $= default.ManualLines[2];
	return S;
}

static function String GetShortManual(optional int layoutIndex)
{
	local String S;

	S $= class'GUIComponent'.static.MakeColorCode(default.HeaderColor)$"Basic Stats"$class'GUIComponent'.static.MakeColorCode(default.TextColor)$"|";

	// iterate and calculate damage and basic fire rate
	if (static.GetParams().default.Layouts[layoutIndex].FireParams.Length > 0)
		S $= static.GetParams().default.Layouts[layoutIndex].FireParams[0].BuildShortManualString();
	// iterate and get basic gun stats
	S $= static.GetParams().default.Layouts[layoutIndex].BuildShortManualString();

	S $= "||";

	if (default.ManualLines.Length < 3)
	{
		S $= class'GUIComponent'.static.MakeColorCode(default.HeaderColor)$"No further information available."$class'GUIComponent'.static.MakeColorCode(default.TextColor);
		return S;
	}
	
	S $= class'GUIComponent'.static.MakeColorCode(default.HeaderColor)$"Primary Fire"$class'GUIComponent'.static.MakeColorCode(default.TextColor)$"|";
	S $= default.ManualLines[0]$"||";
	
	S $= class'GUIComponent'.static.MakeColorCode(default.HeaderColor)$"Alt Fire"$class'GUIComponent'.static.MakeColorCode(default.TextColor)$"|";
	S $= default.ManualLines[1]$"||";
	
	S $= class'GUIComponent'.static.MakeColorCode(default.HeaderColor)$"Additional Information"$class'GUIComponent'.static.MakeColorCode(default.TextColor)$"|";
	S $= default.ManualLines[2];
	return S;
}

defaultproperties
{
     AIReloadTime=2.000000
     BigIconCoords=(Y1=48,X2=511,Y2=212)
     bAllowWeaponInfoOverride=True
     IdleTweenTime=0.200000
     GunBrassTime=2.000000
     SightFXBone="tip"
     HeaderColor=(B=50,G=50,R=255)
     TextColor=(G=175,R=255)
     SpecialInfo(0)=(Id="EvoDefs",Info="0.0;10.0;0.5;50.0;0.2;0.2;0.1")
	 
     BringUpSound=(Volume=0.500000,Radius=24.000000,Slot=SLOT_Interact,Pitch=1.000000,batten=false)
     PutDownSound=(Volume=0.500000,Radius=24.000000,Slot=SLOT_Interact,Pitch=1.000000,batten=false)
	 
	 MagAmmo=30
	 
	 CockAnim="Cock"
	 CockAnimPostReload="ReloadEndCock"
	 CockAnimRate=1.000000
     CockSelectAnim="PulloutFancy"
	 CockSelectAnimRate=1.000000
     CockSound=(Volume=0.500000,Radius=24.000000,Slot=SLOT_Interact,Pitch=1.000000,batten=false)
	 CockSelectSound=(Volume=0.500000,Radius=24.000000,Slot=SLOT_Interact,Pitch=1.000000,batten=false)
	 
     ReloadAnim="Reload"
     ReloadAnimRate=1.000000
	 ReloadEmptyAnim="ReloadEmpty"
	 
	 StartShovelAnimRate=1.000000
	 EndShovelAnimRate=1.000000
	 
     ClipHitSound=(Volume=0.500000,Radius=24.000000,Slot=SLOT_Interact,Pitch=1.000000,batten=false)
     ClipOutSound=(Volume=0.500000,Radius=24.000000,Slot=SLOT_Interact,Pitch=1.000000,batten=false)
     ClipInSound=(Volume=0.500000,Radius=24.000000,Slot=SLOT_Interact,Pitch=1.000000,batten=false)
     ClipInFrame=0.900000
     ShovelIncrement=1
     bPlayThirdPersonReload=True
	 
     FireAnimCutThreshold=0.600000
     WeaponModes(0)=(ModeName="Semi",ModeID="WM_SemiAuto",Value=1.000000)
     WeaponModes(1)=(ModeName="Burst",ModeID="WM_Burst",Value=3.000000)
     WeaponModes(2)=(ModeName="Auto",ModeID="WM_FullAuto")
     CurrentWeaponMode=2
     LastWeaponMode=255
	 SavedWeaponMode=255

     NetInventoryGroup=255
	 bDrawCrosshairDot=True
	 NDCrosshairCfg=(USize1=128,VSize1=128,USize2=128,VSize2=128,Color1=(R=255,A=255),Color2=(G=255,R=255,A=255),StartSize1=96,StartSize2=96)
     NDCrosshairInfo=(SpreadRatios=(X1=0.500000,Y1=0.500000,X2=0.500000,Y2=0.750000),SizeFactors=(X1=1.000000,Y1=1.000000,X2=1.000000,Y2=1.000000),MaxScale=4.000000)
     NDCrosshairChaosFactor=0.400000
	 NDCrosshairScaleFactor=1.000000
	 CrosshairMode=CHM_Simple
	 
     bUseSights=True
	 ScopeScale=1
     ScopeXScale=1.000000
     FullZoomFOV=80.000000
     SightZoomFactor=1.35
     SightOffset=(Z=2.500000)
     SightDisplayFOV=30.000000
	 SightingTime=0.350000
	 SightAnimScale=1
     MinFixedZoomLevel=0.050000
     MinZoom=1.000000
     MaxZoom=2.000000
     ZoomStages=2
	 SightBobScale=0.15f
	 
     SMuzzleFlashOffset=(X=25.000000,Z=-15.000000)
     GunLength=64.000000
     LongGunPivot=(Pitch=-4000,Yaw=-12000)
     LongGunOffset=(X=5.000000,Y=10.000000,Z=-11.000000)
	 
	 ScopeHandling=SH_Hold
	 bShowKeyHints=False
     SelectAnim="Pullout"
     PutDownAnim="putaway"
     SelectAnimRate=1.000000
     PutDownAnimRate=1.000000
     PutDownTime=0.300000
     BringUpTime=0.300000
     bNoAmmoInstances=False
     DisplayFOV=75.000000 // works now with clipping changes - more accurate to weapon size
     Priority=2
     CenteredOffsetY=0.000000
     CenteredRoll=500
     CustomCrosshair=7
     BobDamping=1.700000
     ItemName="BallisticWeapon"
     LightPeriod=3
     AmbientGlow=12
     bAcceptsProjectors=False
     TransientSoundVolume=0.500000
	 Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
}
