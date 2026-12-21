//----------------------------------------------------------------------------------------------//
//								    SHADER WEATHER INDEX FILE									//
//----------------------------------------------------------------------------------------------//
//								==================================								//
//								//		Silent Horizons ENB     //								//
//								//								//								//
//								//		 by LonelyKitsuune      //								//
//								==================================								//
//----------------------------------------------------------------------------------------------//
//Weather index ranges from weatherlist.ini - required for weather specific shader effects


//Cathedral
#define ENABLE_WEATHERFX_SHADERS
#define ENABLE_SUNRAY_WEATHERSEPARATION
//#define DISABLE_AURORA_WEATHERSEPARATION


//----------------------------------------- WEATHER FX -----------------------------------------//

#define WFX_RAINY_WEATHERS_START 1
#define WFX_RAINSTORMS_START     3
#define WFX_RAINY_WEATHERS_END   8

#define WFX_SNOWY_WEATHERS_START 24
#define WFX_SNOWSTORM            25
#define WFX_SNOWY_WEATHERS_END   29


//------------------------------------------ SUN RAYS ------------------------------------------//

#define SR_CLEAR_WEATHERS_START    90
#define SR_CLEAR_A_WEATHERS_START  91
#define SR_CLOUDY_WEATHERS_START   92
#define SR_CLOUDY_A_WEATHERS_START 93
#define SR_RAINY_WEATHERS_START    94
#define SR_SNOWY_WEATHERS_START    95
#define SR_FOGGY_WEATHERS_START    96
#define SR_ASH_WEATHERS_START      97
#define SR_WEATHERS_END            98
