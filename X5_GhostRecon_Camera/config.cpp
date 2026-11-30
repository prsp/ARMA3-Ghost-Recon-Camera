class CfgPatches
{
	class 3rdView
	{
		name = "X5 Ghost Recon Camera";
		author = "X5XFIRE";

		units[] = {};
		weapons[] = {};

		requiredVersion = 2.14;

		requiredAddons[] =
		{
			"A3_Characters_F",
			"cba_main"
		};
	};
};

class CfgVehicles
{
	class Man;
	class CAManBase: Man
	{
		extCameraPosition[] = {0.4, 0.3, -1.1};
	};
};

class CfgFunctions
{
	class X5_GRC
	{
		class Camera
		{
			file = "\X5_GhostRecon_Camera\functions";

			class initCamera
			{
				postInit = 1;
			};
		};
	};
};
