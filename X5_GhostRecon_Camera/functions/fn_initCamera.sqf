if (!hasInterface) exitWith {};

X5_GRC_scriptCamActive = false;
X5_GRC_cam = objNull;
X5_GRC_ehID = -1;


// =====================================================
// STOP SCRIPT CAMERA
// =====================================================

X5_GRC_fnc_stopScriptCam = {

	if (!isNull X5_GRC_cam) then {
		X5_GRC_cam cameraEffect ["Terminate", "Back"];
		camDestroy X5_GRC_cam;
		X5_GRC_cam = objNull;
	};

	if (X5_GRC_ehID != -1) then {
		removeMissionEventHandler ["EachFrame", X5_GRC_ehID];
		X5_GRC_ehID = -1;
	};

	X5_GRC_scriptCamActive = false;
};


// =====================================================
// START SCRIPT CAMERA
// =====================================================

X5_GRC_fnc_startScriptCam = {

	private _unit = player;

	if (!alive _unit) exitWith {};
	if (vehicle _unit != _unit) exitWith {};

	X5_GRC_scriptCamActive = true;

	X5_GRC_cam = "camera" camCreate (getPosATL _unit);

	X5_GRC_cam cameraEffect ["Internal", "Back"];

	showCinemaBorder false;


	X5_GRC_ehID = addMissionEventHandler ["EachFrame", {

		if (!X5_GRC_scriptCamActive) exitWith {};

		private _unit = player;


		// Player died
		if (!alive _unit) exitWith {
			call X5_GRC_fnc_stopScriptCam;
		};


		// Player entered a vehicle
		if (vehicle _unit != _unit) exitWith {
			call X5_GRC_fnc_stopScriptCam;
		};


		// ---------------------------------------------
		// Camera position
		// ---------------------------------------------

		private _camPos =
			_unit modelToWorldVisualWorld [0, -3.2, 1.65];

		private _targetPos =
			_unit modelToWorldVisualWorld [0, 5, 1.45];


		X5_GRC_cam setPosWorld _camPos;

		X5_GRC_cam camSetTarget
			(ASLToAGL _targetPos);

		X5_GRC_cam camCommit 0;
	}];
};


// =====================================================
// CBA KEYBIND
// =====================================================

[
	"X5 Ghost Recon Camera",
	"X5_GRC_ToggleScriptCam",

	[
		"Toggle Script Camera",
		"Toggle between Ghost Recon camera and X5 script camera"
	],

	{
		if (X5_GRC_scriptCamActive) then {

			call X5_GRC_fnc_stopScriptCam;

		} else {

			call X5_GRC_fnc_startScriptCam;

		};
	},

	{},

	[0x2F, [false, true, false]]

] call CBA_fnc_addKeybind;
