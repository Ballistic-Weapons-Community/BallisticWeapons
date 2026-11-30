//=============================================================================
// ConfigTab_ThirdPerson
//
// The third person camera's settings (BC_ThirdPersonSettings), kept on this
// machine: whether to play in third person on foot, where the camera sits,
// and how the sights work with it. Three presets set the camera's place in
// one go. Whether the crosshair goes where shots land is on ConfigTab_GameplayPrefs.
//=============================================================================
class ConfigTab_ThirdPerson extends ConfigTabBase;

var automated moCheckbox	ch_ThirdPerson, ch_SightsFirstPerson;
var automated moSlider		sl_Distance, sl_Height, sl_Side, sl_Smoothing;
var automated GUILabel		l_Keys;
var automated GUIButton		b_Shoulder, b_High, b_Close;
var automated BWMenuSection	i_Camera, i_Presets;	// titled boxes round the rows

function InitComponent(GUIController MyController, GUIComponent MyOwner)
{
	Super.InitComponent(MyController, MyOwner);

	SectionRow(i_Camera, ch_ThirdPerson);
	SectionRow(i_Camera, sl_Distance);
	SectionRow(i_Camera, sl_Height);
	SectionRow(i_Camera, sl_Side);
	SectionRow(i_Camera, sl_Smoothing);
	SectionRow(i_Camera, ch_SightsFirstPerson);
	SectionRow(i_Presets, b_Shoulder);
	SectionRow(i_Presets, b_High);
	SectionRow(i_Presets, b_Close);

	// under the presets
	l_Keys.WinLeft = 0.525;
	l_Keys.WinTop = 0.37;
	l_Keys.WinWidth = 0.445;
	l_Keys.WinHeight = 0.2;
}

function LoadSettings()
{
	ch_ThirdPerson.Checked(class'BC_ThirdPersonSettings'.default.bThirdPerson);
	sl_Distance.SetValue(class'BC_ThirdPersonSettings'.default.Distance);
	sl_Height.SetValue(class'BC_ThirdPersonSettings'.default.Height);
	sl_Side.SetValue(class'BC_ThirdPersonSettings'.default.Side);
	sl_Smoothing.SetValue(class'BC_ThirdPersonSettings'.default.Smoothing);
	ch_SightsFirstPerson.Checked(class'BC_ThirdPersonSettings'.default.bSightsFirstPerson);
}

function SaveSettings()
{
	if (!bInitialized)
		return;

	class'BC_ThirdPersonSettings'.default.bThirdPerson			= ch_ThirdPerson.IsChecked();
	class'BC_ThirdPersonSettings'.default.Distance				= sl_Distance.GetValue();
	class'BC_ThirdPersonSettings'.default.Height				= sl_Height.GetValue();
	class'BC_ThirdPersonSettings'.default.Side					= sl_Side.GetValue();
	class'BC_ThirdPersonSettings'.default.Smoothing				= sl_Smoothing.GetValue();
	class'BC_ThirdPersonSettings'.default.bSightsFirstPerson	= ch_SightsFirstPerson.IsChecked();
	class'BC_ThirdPersonSettings'.static.StaticSaveConfig();
}

function DefaultSettings()
{
	ch_ThirdPerson.Checked(false);
	SetCamera(1);
	sl_Smoothing.SetValue(0.3);
	ch_SightsFirstPerson.Checked(true);
}

// One of the camera places the Next Camera Position key also goes through (BC_ThirdPersonSettings.Places)
function SetCamera(int Place)
{
	sl_Distance.SetValue(class'BC_ThirdPersonSettings'.default.Places[Place].Distance);
	sl_Height.SetValue(class'BC_ThirdPersonSettings'.default.Places[Place].Height);
	sl_Side.SetValue(class'BC_ThirdPersonSettings'.default.Places[Place].Side);
}

function bool InternalOnClick(GUIComponent Sender)
{
	switch (Sender)
	{
		case b_Close:		SetCamera(0);	break;
		case b_Shoulder:	SetCamera(1);	break;
		case b_High:		SetCamera(2);	break;
	}
	return true;
}

defaultproperties
{
	Begin Object Class=BWMenuSection Name=CameraSection
		Caption="Camera"
		WinTop=0.030000
		WinLeft=0.015000
		WinWidth=0.475000
		WinHeight=0.493000
	End Object
	i_Camera=BWMenuSection'BallisticProV55.ConfigTab_ThirdPerson.CameraSection'

	Begin Object Class=BWMenuSection Name=PresetsSection
		Caption="Camera Presets"
		WinTop=0.030000
		WinLeft=0.510000
		WinWidth=0.475000
		WinHeight=0.304000
	End Object
	i_Presets=BWMenuSection'BallisticProV55.ConfigTab_ThirdPerson.PresetsSection'

	Begin Object Class=moCheckBox Name=ch_ThirdPersonCheck
		ComponentJustification=TXTA_Left
		CaptionWidth=0.900000
		Caption="Third Person Camera"
		OnCreateComponent=ch_ThirdPersonCheck.InternalOnCreateComponent
		IniOption="@Internal"
		Hint="Play on foot in third person. The behind view key (Toggle BehindView in Controls, F4 unless changed) switches it in the game, and your choice is kept. Online, the server has to allow behind view."
		WinTop=0.100000
		WinLeft=0.250000
		WinHeight=0.040000
	End Object
	ch_ThirdPerson=moCheckBox'ch_ThirdPersonCheck'

	Begin Object Class=moSlider Name=sl_DistanceSlider
		MinValue=40.000000
		MaxValue=300.000000
		bIntSlider=True
		ComponentJustification=TXTA_Left
		CaptionWidth=0.450000
		Caption="Camera Distance"
		OnCreateComponent=sl_DistanceSlider.InternalOnCreateComponent
		IniOption="@Internal"
		Hint="How far behind your head the camera sits. A player is about 90 units tall."
		WinTop=0.170000
		WinLeft=0.250000
		WinWidth=0.500000
	End Object
	sl_Distance=moSlider'sl_DistanceSlider'

	Begin Object Class=moSlider Name=sl_HeightSlider
		MinValue=-20.000000
		MaxValue=100.000000
		bIntSlider=True
		ComponentJustification=TXTA_Left
		CaptionWidth=0.450000
		Caption="Camera Height"
		OnCreateComponent=sl_HeightSlider.InternalOnCreateComponent
		IniOption="@Internal"
		Hint="How far above your eyes the camera sits."
		WinTop=0.220000
		WinLeft=0.250000
		WinWidth=0.500000
	End Object
	sl_Height=moSlider'sl_HeightSlider'

	Begin Object Class=moSlider Name=sl_SideSlider
		MinValue=-80.000000
		MaxValue=80.000000
		bIntSlider=True
		ComponentJustification=TXTA_Left
		CaptionWidth=0.450000
		Caption="Shoulder (Left - Right)"
		OnCreateComponent=sl_SideSlider.InternalOnCreateComponent
		IniOption="@Internal"
		Hint="How far to the side of your head the camera sits: to the right above 0, to the left below, straight behind at 0. The Swap Shoulder key moves it to the other side."
		WinTop=0.270000
		WinLeft=0.250000
		WinWidth=0.500000
	End Object
	sl_Side=moSlider'sl_SideSlider'

	Begin Object Class=moSlider Name=sl_SmoothingSlider
		MinValue=0.000000
		MaxValue=1.000000
		ComponentJustification=TXTA_Left
		CaptionWidth=0.450000
		Caption="Camera Smoothing"
		OnCreateComponent=sl_SmoothingSlider.InternalOnCreateComponent
		IniOption="@Internal"
		Hint="How loosely the camera follows you over steps, jumps and turns of speed. At 0 it keeps exactly to you. Turning is never smoothed."
		WinTop=0.320000
		WinLeft=0.250000
		WinWidth=0.500000
	End Object
	sl_Smoothing=moSlider'sl_SmoothingSlider'

	Begin Object Class=moCheckBox Name=ch_SightsFirstPersonCheck
		ComponentJustification=TXTA_Left
		CaptionWidth=0.900000
		Caption="First Person While Using Sights"
		OnCreateComponent=ch_SightsFirstPersonCheck.InternalOnCreateComponent
		IniOption="@Internal"
		Hint="Switch to first person while the sights or the scope are up, and back when they come down."
		WinTop=0.390000
		WinLeft=0.250000
		WinHeight=0.040000
	End Object
	ch_SightsFirstPerson=moCheckBox'ch_SightsFirstPersonCheck'


	Begin Object Class=GUIButton Name=ShoulderButton
		Caption="Shoulder"
		Hint="Over the shoulder: behind and to the side of your head, at eye height."
		WinTop=0.570000
		WinLeft=0.250000
		WinWidth=0.160000
		OnClick=ConfigTab_ThirdPerson.InternalOnClick
		OnKeyEvent=ShoulderButton.InternalOnKeyEvent
	End Object
	b_Shoulder=GUIButton'ShoulderButton'

	Begin Object Class=GUIButton Name=HighButton
		Caption="Far"
		Hint="Over the shoulder, further back: more of the room in view."
		WinTop=0.570000
		WinLeft=0.420000
		WinWidth=0.160000
		OnClick=ConfigTab_ThirdPerson.InternalOnClick
		OnKeyEvent=HighButton.InternalOnKeyEvent
	End Object
	b_High=GUIButton'HighButton'

	Begin Object Class=GUIButton Name=CloseButton
		Caption="Close"
		Hint="Over the shoulder, close up: just behind your head."
		WinTop=0.570000
		WinLeft=0.590000
		WinWidth=0.160000
		OnClick=ConfigTab_ThirdPerson.InternalOnClick
		OnKeyEvent=CloseButton.InternalOnKeyEvent
	End Object
	b_Close=GUIButton'CloseButton'

	Begin Object Class=GUILabel Name=KeysLabel
		Caption="Keys: Toggle BehindView (F4 unless changed) switches the camera; in a vehicle it works as before. Swap Shoulder and Next Camera Position (Close, Shoulder, Far in turn) are under Controls > Ballistic Weapons Keybinds."
		TextColor=(B=200,G=200,R=200)
		bMultiLine=True
		WinTop=0.660000
		WinLeft=0.250000
		WinWidth=0.500000
		WinHeight=0.150000
	End Object
	l_Keys=GUILabel'KeysLabel'
}
