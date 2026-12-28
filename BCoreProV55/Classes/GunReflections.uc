//=============================================================================
// GunReflections.
//
// Makes the gloves, and the guns that have ShinySkins, reflect the room the
// player is in. There's one of these per map on the player's machine and guns
// call Dress and Undress around drawing themselves in first person.
//
// A cubemap can't be drawn during the game, its sides have to be finished
// textures. This takes one wide picture ahead of the player, tipped up a bit to
// catch the ceiling lamps, and lays it on the gun by the way each part reflects.
// Parts that face the player should show what's behind them, but they get the
// room ahead too.
//=============================================================================
class GunReflections extends Actor
	notplaceable;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec TEXTURE IMPORT NAME=GloveShine FILE=Textures\GloveShine.dds GROUP=Textures MIPS=ON ALPHA=1 DXT=5 LODSET=2

struct LiveSkin
{
	var Material	Skin;
	var Material	Shine;
	var Shader		Live;
};

var ScriptedTexture	View;		// The room
var ScriptedTexture	Lit;		// The room with more contrast, so lamps stand out and dark walls don't make the gun grey
var ScriptedTexture	GloveLit;	// The room with the glare the gloves always had on their metal
var FinalBlend		ViewUnseen, LitUnseen, GloveUnseen;	// These change nothing on screen, but the engine has to draw the textures for them
var FinalBlend		ViewOver, ViewSquared, ViewAdded, Glare;
var TexMatrix		Env, GloveEnv;
var GunScreenView	ScreenView;	// For the renderers that get a DrawPortal wrong
var array<LiveSkin>	LiveSkins;	// Every skin that got a live copy so far
var array<Material>	OldSkins;	// What the gun had on before Dress

var bool			bSupported;
var float			NextPicture;
var vector			Eye;
var rotator			Aim;

var() int			PictureSize;
var() int			PictureFOV;
var() float			PictureRate;	// Pictures per second at most
var() float			Tip;			// How far up the picture looks, in radians
var() float			Spread;			// How far out in the picture a sideways reflection ends up
var() byte			Strength;

static function GunReflections GetFor(BallisticWeapon Gun)
{
	local GunReflections R;

	foreach Gun.DynamicActors(class'GunReflections', R)
		return R;
	return Gun.Spawn(class'GunReflections');
}

simulated function PostBeginPlay()
{
	local string Device;

	Super.PostBeginPlay();

	Device = Caps(ConsoleCommand("get ini:Engine.Engine.RenderDevice Class"));
	bSupported = InStr(Device, "D3D9DRV") >= 0 || InStr(Device, "D3D11DRV") >= 0 || InStr(Device, "ANTIDRV") >= 0;
	if (!bSupported)
		return;

	View = NewPicture();
	Lit = NewPicture();
	GloveLit = NewPicture();
	ViewUnseen = NewBlend(View, FB_Invisible);
	LitUnseen = NewBlend(Lit, FB_Invisible);
	GloveUnseen = NewBlend(GloveLit, FB_Invisible);
	ViewOver = NewBlend(View, FB_Overwrite);
	ViewSquared = NewBlend(View, FB_Modulate);
	ViewAdded = NewBlend(View, FB_Translucent);
	Glare = NewBlend(Texture'BW_Core_WeaponTex.Effects.ConSpec5', FB_Modulate);

	Env = NewEnv(Lit);
	// The metal cuff on the gloves is black without a reflection, Lit would leave it that way in most rooms
	GloveEnv = NewEnv(GloveLit);
}

simulated function TexMatrix NewEnv(Material Picture)
{
	local TexMatrix T;
	local Matrix M;

	T = TexMatrix(Level.ObjectPool.AllocateObject(class'TexMatrix'));
	T.Material = Picture;
	T.TexCoordSource = TCS_CameraEnvMapCoords;
	T.TexCoordCount = TCN_2DCoords;
	T.TexCoordProjected = false;
	// A reflection comes in as right, up and ahead from the camera
	M.XPlane.X = 0.5 * Spread;
	M.YPlane.Y = -0.5 * Spread * Cos(Tip);
	M.ZPlane.Y = 0.5 * Spread * Sin(Tip);
	M.ZPlane.Z = 1;
	M.WPlane.X = 0.5;
	M.WPlane.Y = 0.5;
	M.WPlane.W = 1;
	T.Matrix = M;
	return T;
}

simulated function ScriptedTexture NewPicture()
{
	local ScriptedTexture T;

	T = ScriptedTexture(Level.ObjectPool.AllocateObject(class'ScriptedTexture'));
	T.SetSize(PictureSize, PictureSize);
	T.UClampMode = TC_Clamp;
	T.VClampMode = TC_Clamp;
	T.Client = self;
	return T;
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

// Puts the live skins on Gun and takes a new picture if it's time for one. Call Undress when this says true
simulated function bool Dress(BallisticWeapon Gun, Canvas C)
{
	local Material M;
	local int i;

	if (!bSupported || Gun.Instigator == None || !Gun.Instigator.IsLocallyControlled() || PlayerController(Gun.Instigator.Controller) == None)
		return false;

	TakePicture(Gun, C);

	OldSkins = Gun.Skins;
	for (i = 0; i < Gun.Skins.Length; i++)
	{
		if (Shader(Gun.Skins[i]) != None && Shader(Gun.Skins[i]).SpecularityMask == Texture'BW_Core_WeaponTex.Hands.BallisticHand-SpecMask')
			Gun.Skins[i] = GetLive(Gun.Skins[i], Texture'GloveShine');
	}
	for (i = 0; i < Gun.ShinySkins.Length; i++)
	{
		M = None;
		if (Gun.ShinySkins[i].Index < OldSkins.Length)
			M = OldSkins[Gun.ShinySkins[i].Index];
		if (M == None)
			M = Gun.ShinySkins[i].Skin;
		Gun.Skins[Gun.ShinySkins[i].Index] = GetLive(M, Gun.ShinySkins[i].Shine);
	}
	return true;
}

simulated function Undress(BallisticWeapon Gun)
{
	Gun.Skins = OldSkins;
}

simulated function Material GetLive(Material Skin, Material Shine)
{
	local Shader S, L;
	local int i;

	for (i = 0; i < LiveSkins.Length; i++)
		if (LiveSkins[i].Skin == Skin && LiveSkins[i].Shine == Shine)
			return LiveSkins[i].Live;

	S = Shader(Skin);
	// Some camos have an effect of their own there, those stay the way they are
	if (S != None && TexEnvMap(S.Specular) == None)
		L = S;
	else
	{
		L = Shader(Level.ObjectPool.AllocateObject(class'Shader'));
		if (S == None)
			L.Diffuse = Skin;
		else
		{
			L.Diffuse = S.Diffuse;
			L.Opacity = S.Opacity;
			L.SelfIllumination = S.SelfIllumination;
			L.SelfIlluminationMask = S.SelfIlluminationMask;
			L.Detail = S.Detail;
			L.DetailScale = S.DetailScale;
			L.OutputBlending = S.OutputBlending;
			L.TwoSided = S.TwoSided;
			// A shiny camo knows best where it shines
			if (S.SpecularityMask != None && Shine != Texture'GloveShine')
				Shine = S.SpecularityMask;
		}
		if (Shine == Texture'GloveShine')
			L.Specular = GloveEnv;
		else
			L.Specular = Env;
		L.SpecularityMask = Shine;
	}
	i = LiveSkins.Length;
	LiveSkins.Length = i + 1;
	LiveSkins[i].Skin = Skin;
	LiveSkins[i].Shine = Shine;
	LiveSkins[i].Live = L;
	return L;
}

simulated function TakePicture(BallisticWeapon Gun, Canvas C)
{
	local vector X, Y, Z;
	local float OldX, OldY;

	if (ScreenView == None)
		ScreenView = class'GunScreenView'.static.GetFor(Gun);
	if (Level.TimeSeconds < NextPicture && NextPicture - Level.TimeSeconds < 1)
		return;
	NextPicture = Level.TimeSeconds + 1 / PictureRate;

	Eye = Gun.Instigator.Location + Gun.Instigator.EyePosition();
	GetAxes(Gun.Instigator.GetViewRotation(), X, Y, Z);
	Aim = OrthoRotation(X * Cos(Tip) + Z * Sin(Tip), Y, Z * Cos(Tip) - X * Sin(Tip));

	OldX = C.CurX;
	OldY = C.CurY;
	// DrawActor(None) has the engine draw what's waiting. Each texture has to be done before the next one is marked,
	// Direct3D 9 can crash when one gets drawn in the middle of another
	if (ScreenView != None)
	{
		ScreenView.PreDraw(C);
		C.DrawActor(None, false, false);
	}
	View.Revision++;
	C.SetPos(0, 0);
	C.DrawTile(ViewUnseen, 1, 1, 0, 0, 1, 1);
	C.DrawActor(None, false, false);
	Lit.Revision++;
	C.SetPos(0, 0);
	C.DrawTile(LitUnseen, 1, 1, 0, 0, 1, 1);
	C.DrawActor(None, false, false);
	GloveLit.Revision++;
	C.SetPos(0, 0);
	C.DrawTile(GloveUnseen, 1, 1, 0, 0, 1, 1);
	C.DrawActor(None, false, false);
	C.SetPos(OldX, OldY);
}

simulated event RenderTexture(ScriptedTexture Tex)
{
	local PlayerController PC;
	local Color Tone, White;

	White = class'Canvas'.static.MakeColor(255, 255, 255, 255);
	if (Tex == GloveLit)
	{
		Tex.DrawTile(0, 0, Tex.USize, Tex.VSize, 0, 0, Tex.USize, Tex.VSize, ViewOver, White);
		Tex.DrawTile(0, 0, Tex.USize, Tex.VSize, 0, 0, Tex.USize, Tex.VSize, ViewAdded, White);
		// Only a corner of it, all of it is too busy for something as small as a cuff
		Tex.DrawTile(0, 0, Tex.USize, Tex.VSize, 0, 0.15 * Glare.MaterialVSize(), 0.45 * Glare.MaterialUSize(), 0.45 * Glare.MaterialVSize(), Glare, White);
		return;
	}
	if (Tex == Lit)
	{
		// FB_Modulate doubles, so this comes out as twice the picture times itself times Strength
		Tone = class'Canvas'.static.MakeColor(Strength, Strength, Strength, 255);
		Tex.DrawTile(0, 0, Tex.USize, Tex.VSize, 0, 0, Tex.USize, Tex.VSize, ViewOver, Tone);
		Tex.DrawTile(0, 0, Tex.USize, Tex.VSize, 0, 0, Tex.USize, Tex.VSize, ViewSquared, White);
		return;
	}
	PC = Level.GetLocalPlayerController();
	if (PC != None && PC.Pawn != None)
		class'GunScreenView'.static.DrawView(ScreenView, Tex, PC.Pawn, Eye, Aim, PictureFOV);
}

defaultproperties
{
	PictureSize=256
	PictureFOV=110
	PictureRate=60.000000
	Tip=0.350000
	Spread=0.800000
	Strength=195
	DrawType=DT_None
	bHidden=True
	RemoteRole=ROLE_None
	bCollideActors=False
	bCollideWorld=False
	bBlockActors=False
	bBlockPlayers=False
}
