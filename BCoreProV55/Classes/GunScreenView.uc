//=============================================================================
// GunScreenView.
//
// Draws a view of the level on a gun's little screen, like the M50's camera.
// On most renderers that's a plain DrawPortal. Two of them in patch 3374 get it
// wrong, and the gun has one of these spawned for it there:
//
// AntiDrv (the new OpenGL) measures from the bottom of the game window, even in
// a texture. A small texture misses the view completely and stays black. It also
// draws the view upside down and lets things show through walls. The view goes
// into a texture as tall as the window here, and that gets drawn on the screen.
//
// Direct3D 11 comes with UseStencil on and paints the sky over the whole view.
// It's turned off here while the view gets drawn.
//=============================================================================
class GunScreenView extends Actor
	notplaceable;

var ScriptedTexture	Tall;		// The view on AntiDrv, as tall as the game window
var FinalBlend		TallSeen;
var FinalBlend		TallUnseen;	// Doesn't change the picture, but the engine has to draw Tall for it
var ScriptedTexture	Tiny;		// Drawn in the middle of the view to get AntiDrv's depth test going
var FinalBlend		TinyUnseen;

var ScriptedTexture	Screen;		// The gun's texture and the view it asked for
var Actor			Cam;
var vector			CamLocation;
var rotator			CamRotation;
var int				CamFOV;
var bool			bCamNoSee;
var bool			bWanted;	// Tall has to be drawn before the gun is
var bool			bDrawn;		// Tall has what the gun asked for

var bool			bChecked;	// These four are only used as defaults
var bool			bAntiDrv;
var bool			bStencil;
var string			Renderer;	// The name Direct3D 11 goes by in the game's objects

// Call this for the local player's gun when it comes up. It's None where a DrawPortal works
static function GunScreenView GetFor(Weapon Gun)
{
	local string Device;

	if (Gun.Instigator == None || PlayerController(Gun.Instigator.Controller) == None)
		return None;
	if (!default.bChecked)
	{
		Device = Caps(Gun.ConsoleCommand("get ini:Engine.Engine.RenderDevice Class"));
		default.bAntiDrv = InStr(Device, "ANTIDRV") >= 0;
		default.bStencil = InStr(Device, "D3D11DRV") >= 0 && Gun.ConsoleCommand("get ini:Engine.Engine.RenderDevice UseStencil") ~= "True";
		if (default.bStencil)
			default.Renderer = FindRenderer();
		default.bChecked = true;
	}
	if (default.bAntiDrv || default.bStencil)
		return Gun.Spawn(class'GunScreenView', Gun);
	return None;
}

// Use this in RenderTexture instead of Tex.DrawPortal. View can be None
static function DrawView(GunScreenView View, ScriptedTexture Tex, Actor InCam, vector InLocation, rotator InRotation, int InFOV)
{
	if (View == None)
		Tex.DrawPortal(0, 0, Tex.USize, Tex.VSize, InCam, InLocation, InRotation, InFOV);
	else if (default.bAntiDrv)
		View.DrawTall(Tex, InCam, InLocation, InRotation, InFOV);
	else
		View.DrawNoStencil(Tex, InCam, InLocation, InRotation, InFOV);
}

// Tall can't be drawn from here. AntiDrv loses the gun's texture when another one gets drawn in the middle of it.
// So this asks for it, and the gun's texture is drawn again when Tall is done.
simulated function DrawTall(ScriptedTexture Tex, Actor InCam, vector InLocation, rotator InRotation, int InFOV)
{
	local int Width, Height;

	if (!bDrawn)
	{
		Screen = Tex;
		Cam = InCam;
		CamLocation = InLocation;
		CamRotation = InRotation;
		CamFOV = InFOV;
		bCamNoSee = InCam.bOwnerNoSee;
		bWanted = true;
	}
	bDrawn = false;
	if (Tall != None)
	{
		Width = Min(Tex.USize, Tall.USize);
		Height = Min(Tex.VSize, Tall.VSize);
		Tex.DrawTile(0, 0, Tex.USize, Tex.VSize, 0, Tall.VSize, Width, -Height, TallSeen, class'Canvas'.static.MakeColor(255, 255, 255, 255));
	}
}

// Call this at the start of the gun's RenderOverlays
simulated function PreDraw(Canvas C)
{
	local float X, Y;
	local int Width, Height;

	if (!bWanted || Screen == None)
		return;
	Height = WindowHeight();
	if (Height < 1)
		return;
	if (Tall == None)
	{
		Tall = ScriptedTexture(Level.ObjectPool.AllocateObject(class'ScriptedTexture'));
		Tall.Client = self;
		TallSeen = NewBlend(Tall, FB_Overwrite);
		TallUnseen = NewBlend(Tall, FB_Invisible);
		Tiny = ScriptedTexture(Level.ObjectPool.AllocateObject(class'ScriptedTexture'));
		Tiny.SetSize(8, 8);
		TinyUnseen = NewBlend(Tiny, FB_Invisible);
	}
	// The view gets stretched if Tall isn't the same shape as the gun's screen
	Width = Height * Screen.USize / Screen.VSize;
	if (Tall.USize != Width || Tall.VSize != Height)
		Tall.SetSize(Width, Height);
	Tall.Revision++;
	X = C.CurX;
	Y = C.CurY;
	C.SetPos(0, 0);
	C.DrawTile(TallUnseen, 1, 1, 0, 0, 1, 1);
	C.SetPos(X, Y);
}

simulated event RenderTexture(ScriptedTexture Tex)
{
	local bool bWasNoSee;

	bWanted = false;
	if (Screen == None || Cam == None || Cam.bDeleteMe)
		return;
	// The depth test is off in a texture until another one gets drawn
	Tiny.Revision++;
	Tex.DrawTile(0, 0, 1, 1, 0, 0, 1, 1, TinyUnseen, class'Canvas'.static.MakeColor(255, 255, 255, 255));

	bWasNoSee = Cam.bOwnerNoSee;
	Cam.bOwnerNoSee = bCamNoSee;
	Tex.DrawPortal(0, 0, Min(Screen.USize, Tex.USize), Min(Screen.VSize, Tex.VSize), Cam, CamLocation, CamRotation, CamFOV);
	Cam.bOwnerNoSee = bWasNoSee;
	bDrawn = true;
	Screen.Revision++;
}

// The setting goes straight back, so the player's own one stays
simulated function DrawNoStencil(ScriptedTexture Tex, Actor InCam, vector InLocation, rotator InRotation, int InFOV)
{
	local PlayerController PC;

	PC = Level.GetLocalPlayerController();
	if (PC == None)
		return;
	SetStencil(PC, "False");
	Tex.DrawPortal(0, 0, Tex.USize, Tex.VSize, InCam, InLocation, InRotation, InFOV);
	SetStencil(PC, "True");
}

static function string FindRenderer()
{
	local class<Object> RendererClass;
	local Object O;

	RendererClass = class<Object>(DynamicLoadObject("D3D11Drv.D3D11RenderDevice", class'Class', true));
	if (RendererClass != None)
		foreach AllObjects(RendererClass, O)
			return string(O);
	return "";
}

// The set command takes over a millisecond, so it's only used when the renderer itself can't be found
simulated function SetStencil(PlayerController PC, string Value)
{
	local Object O;

	if (default.Renderer != "")
		O = FindObject(default.Renderer, class'Object');
	if (O == None || !O.SetPropertyText("UseStencil", Value))
		PC.ConsoleCommand("set ini:Engine.Engine.RenderDevice UseStencil" @ Value);
}

simulated function int WindowHeight()
{
	local PlayerController PC;
	local string Res;

	PC = Level.GetLocalPlayerController();
	if (PC == None)
		return 0;
	Res = PC.ConsoleCommand("GETCURRENTRES");
	return int(Mid(Res, InStr(Caps(Res), "X") + 1));
}

simulated function FinalBlend NewBlend(Material M, FinalBlend.EFrameBufferBlending Blending)
{
	local FinalBlend FB;

	FB = FinalBlend(Level.ObjectPool.AllocateObject(class'FinalBlend'));
	FB.Material = M;
	FB.FrameBufferBlending = Blending;
	FB.ZWrite = false;
	FB.ZTest = false;
	return FB;
}

simulated function FreeBlend(FinalBlend FB)
{
	FB.Material = None;
	FB.FrameBufferBlending = FB_Overwrite;
	FB.ZWrite = true;
	FB.ZTest = true;
	Level.ObjectPool.FreeObject(FB);
}

simulated event Destroyed()
{
	if (Tall != None)
	{
		FreeBlend(TallSeen);
		FreeBlend(TallUnseen);
		FreeBlend(TinyUnseen);
		TallSeen = None;
		TallUnseen = None;
		TinyUnseen = None;
		Tall.Client = None;
		Level.ObjectPool.FreeObject(Tall);
		Level.ObjectPool.FreeObject(Tiny);
		Tall = None;
		Tiny = None;
	}
	Super.Destroyed();
}

defaultproperties
{
	DrawType=DT_None
	bHidden=True
	RemoteRole=ROLE_None
	bCollideActors=False
	bCollideWorld=False
	bBlockActors=False
	bBlockPlayers=False
}
