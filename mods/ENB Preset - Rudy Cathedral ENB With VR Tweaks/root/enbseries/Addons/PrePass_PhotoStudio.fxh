//----------------------------------------------------------------------------------------------//
//								PHOTOS STUDIO FOR SILENT HORIZONS								//
//----------------------------------------------------------------------------------------------//
//																								//
//					   Photo Studio Addon by LonelyKitsuune aka Skratzer						//
//						 for Skyrim SE ENB (DirectX 11 Shader Model 5)							//
//																								//
//				  Copyright (c) 2020 LonelyKitsuune / T.Thanner - CC BY-NC-ND 4.0				//
//																								//
//----------------------------------------------------------------------------------------------//
//								==================================								//
//								//		Silent Horizons ENB     //								//
//								//								//								//
//								//		 by LonelyKitsuune      //								//
//								==================================								//
//----------------------------------------------------------------------------------------------//

//---------------------//--------------//
#ifndef _PHOTO_STUDIO_ // DONT CHANGE! //
#define _PHOTO_STUDIO_ //              //
//---------------------//--------------//

//----------------------------------------------------------------------------------------------//
//								      Custom User Parameters									//
//----------------------------------------------------------------------------------------------//

//Apply color grading to imagebased lighting as well
#define COLOR_GRADE_IBL 1 //[0-1]


//Background folder
#define BACKGROUND_FOLDER "Textures/Backgrounds/"


//Background file names
#define CUSTOM_BACKGROUND1_FILENAME  "CustomBackground_1.png"
#define CUSTOM_BACKGROUND2_FILENAME  "CustomBackground_2.png"
#define CUSTOM_BACKGROUND3_FILENAME  "CustomBackground_3.png"
#define CUSTOM_BACKGROUND4_FILENAME  "CustomBackground_4.png"
#define CUSTOM_BACKGROUND5_FILENAME  "CustomBackground_5.png"
#define CUSTOM_BACKGROUND6_FILENAME  "CustomBackground_6.png"
#define CUSTOM_BACKGROUND7_FILENAME  "CustomBackground_7.png"
#define CUSTOM_BACKGROUND8_FILENAME  "CustomBackground_8.png"
#define CUSTOM_BACKGROUND9_FILENAME  "CustomBackground_9.png"
#define CUSTOM_BACKGROUND10_FILENAME "CustomBackground_10.png"


//--------------------- NOTHING TO EDIT FOR NORMAL USERS BELOW THIS POINT ----------------------//


//----------------------------------------------------------------------------------------------//
//								    Initialization Parameters									//
//----------------------------------------------------------------------------------------------//

#define CREATE_BACKGROUND_TEXTURE(a,b)\
Texture2D BackgroundTex##a <string ResourceName=BACKGROUND_FOLDER b;>;

CREATE_BACKGROUND_TEXTURE(1, CUSTOM_BACKGROUND1_FILENAME)
CREATE_BACKGROUND_TEXTURE(2, CUSTOM_BACKGROUND2_FILENAME)
CREATE_BACKGROUND_TEXTURE(3, CUSTOM_BACKGROUND3_FILENAME)
CREATE_BACKGROUND_TEXTURE(4, CUSTOM_BACKGROUND4_FILENAME)
CREATE_BACKGROUND_TEXTURE(5, CUSTOM_BACKGROUND5_FILENAME)
CREATE_BACKGROUND_TEXTURE(6, CUSTOM_BACKGROUND6_FILENAME)
CREATE_BACKGROUND_TEXTURE(7, CUSTOM_BACKGROUND7_FILENAME)
CREATE_BACKGROUND_TEXTURE(8, CUSTOM_BACKGROUND8_FILENAME)
CREATE_BACKGROUND_TEXTURE(9, CUSTOM_BACKGROUND9_FILENAME)
CREATE_BACKGROUND_TEXTURE(10, CUSTOM_BACKGROUND10_FILENAME)


//----------------------------------------------------------------------------------------------//
//								       Internal UI Parameters									//
//----------------------------------------------------------------------------------------------//

UI_WHITESPACE(PHOTO_WS1)
UI_WHITESPACE(PHOTO_WS2)
UI_ELEMENT(_PHOTO_Header,"           >>>>>>PHOTO STUDIO<<<<<<")
UI_WHITESPACE(PHOTO_WS3)
bool   UIPS_Enable         <string UIName="|- PS - Enable";                                                                            > = {false};
int    UIPS_Index          <string UIName="|- PS - Select Background";                            int   UIMin=1;    int   UIMax=  10;  > = {1};
float  UIPS_BgPlaneDepth   <string UIName="|- PS - Background Plane Depth";   float UIStep=0.001; float UIMin=0.0;  float UIMax=  1.0; > = {0.1};
float4 UIPS_BgColor        <string UIName="|- PS - Background Color";                             string UIWidget="Color";             > = {0.0, 0.0, 0.0, 0.0};
float2 UIPS_BgOffset       <string UIName="|- PS - Background Offset - ";                         float UIMin=-1.0; float UIMax=  1.0; > = {0.0, 0.0};
float  UIPS_BgZoom         <string UIName="|- PS - Background Zoom";                              float UIMin= 0.0; float UIMax= 20.0; > = {1.0};
float  UIPS_BgRotation     <string UIName="|- PS - Background Rotation (\xB0)"; float UIStep=1.0; float UIMin= 0.0; float UIMax=360.0; > = {0.0};
UI_SPECIAL_WHITESPACE(PHOTO_SWS1)
bool   UIPS_HDRBackground  <string UIName="|- PS - Approximate HDR Background";                                                        > = {false};
float  UIPS_Brightness     <string UIName="|- PS - Background Brightness";                        float UIMin= 0.0; float UIMax= 20.0; > = {1.0};
float  UIPS_Contrast       <string UIName="|- PS - Background Contrast";                          float UIMin= 0.0; float UIMax= 20.0; > = {1.0};
float  UIPS_Saturation     <string UIName="|- PS - Background Saturation";                        float UIMin= 0.0; float UIMax= 10.0; > = {1.0};
UI_SPECIAL_WHITESPACE(PHOTO_SWS2)
bool   UIPS_EnableDirLight <string UIName="|- PS - Enable Additional Directional Light";                                               > = {false};
float3 UIPS_LightDir       <string UIName="|- PS - Light Direction";                              string UIWidget="Vector";            > = {0.0, 0.0, 1.0};
float  UIPS_LightIntensity <string UIName="|- PS - Light Intensity";                              float UIMin= 0.0; float UIMax= 20.0; > = {1.0};
float  UIPS_LightCurve     <string UIName="|- PS - Light Curve";                                  float UIMin= 0.1; float UIMax= 20.0; > = {1.0};
bool   UIPS_UseIBL         <string UIName="|- PS - Use Imagebased Lighting";                                                           > = {true};
float3 UIPS_LightColor     <string UIName="|- PS - Light Color (without IBL)";                    string UIWidget="Color";             > = {1.0, 1.0, 1.0};



//----------------------------------------------------------------------------------------------//
//										      Structs											//
//																								//
//----------------------------------------------------------------------------------------------//

struct VertexShaderOutputPhoto
{
   float4 pos      : SV_POSITION;
   float4 texcoord : TEXCOORD0;
NI float  IBL_LOD  : TEXCOORD1;
};


//----------------------------------------------------------------------------------------------//
//								     Functions and Variables									//
//																								//
//----------------------------------------------------------------------------------------------//

const static float IBLInputRes = 8.0;

float2 GetTexSize(Texture2D Tex)
{ float2 a; Tex.GetDimensions(a.x,a.y); return a; }


//Switch functions - because we can't use texture arrays here
float4 SampleSelectedBackground(float2 Coords, float LOD)
{
	#define SAMPLEMACRO(a)\
	case a: return BackgroundTex##a.SampleLevel(Linear_Sampler, Coords, LOD);
	
	[forcecase] switch(UIPS_Index)
	{
		default: return 0.0;
		SAMPLEMACRO(1) SAMPLEMACRO(2)
		SAMPLEMACRO(3) SAMPLEMACRO(4)
		SAMPLEMACRO(5) SAMPLEMACRO(6)
		SAMPLEMACRO(7) SAMPLEMACRO(8)
		SAMPLEMACRO(9) SAMPLEMACRO(10)
	}
	#undef SAMPLEMACRO
}

float4 SampleSelectedBackground(float2 Coords)
{
	#define SAMPLEMACRO(a)\
	case a: return BackgroundTex##a.Sample(Linear_Sampler, Coords);
	
	[forcecase] switch(UIPS_Index)
	{
		default: return 0.0;
		SAMPLEMACRO(1) SAMPLEMACRO(2)
		SAMPLEMACRO(3) SAMPLEMACRO(4)
		SAMPLEMACRO(5) SAMPLEMACRO(6)
		SAMPLEMACRO(7) SAMPLEMACRO(8)
		SAMPLEMACRO(9) SAMPLEMACRO(10)
	}
	#undef SAMPLEMACRO
}

float2 GetSelectedBackgroundDimensions()
{
	#define DIMENSIONMACRO(a)\
	case a: return GetTexSize(BackgroundTex##a);
	
	[forcecase] switch(UIPS_Index)
	{
		default: return 0.0;
		DIMENSIONMACRO(1) DIMENSIONMACRO(2)
		DIMENSIONMACRO(3) DIMENSIONMACRO(4)
		DIMENSIONMACRO(5) DIMENSIONMACRO(6)
		DIMENSIONMACRO(7) DIMENSIONMACRO(8)
		DIMENSIONMACRO(9) DIMENSIONMACRO(10)
	}
	#undef DIMENSIONMACRO
}


float CalculateLOD(float2 TexDim, float2 TargetRes, float MaximumLOD)
{
	float AvgScale = dot(TexDim / TargetRes, 0.5);
	return min(log2(max(AvgScale, 1.0)), MaximumLOD);
}

float CalculateLOD(float2 TexDim, float2 TargetRes)
{
	float AvgScale = dot(TexDim / TargetRes, 0.5);
	return log2(max(AvgScale, 1.0));
}


void BackgroundColorGrading(inout float3 Color, bool ApproxHDR)
{
	float MiddleGrey = ApproxHDR ? 0.18 : 0.5;
	float MaxBright  = 16384.0;//ApproxHDR ? 16384.0 : 1.0;
	
	//Reverse tonemapping (modified inverse Reinhard)
	Color *= ApproxHDR ? rsqrt(saturate(1.0 - Color * 0.998)) : 1.0;
	
	Color = lerp(dot(Color, K_LUM), Color, UIPS_Saturation);
	Color = lerp(MiddleGrey, Color, UIPS_Contrast);
	Color = clamp(Color * UIPS_Brightness, 0.0, MaxBright);
	Color = lerp(Color, UIPS_BgColor.rgb, UIPS_BgColor.a);
}


//----------------------------------------------------------------------------------------------//
//										    Shaders												//
//																								//
//----------------------------------------------------------------------------------------------//

VertexShaderOutputPhoto VS_DrawPhoto(VertexShaderInput IN)
{
	VertexShaderOutputPhoto OUT;
	OUT.pos      = float4(IN.pos.xyz, 1.0);
	OUT.texcoord = IN.txcoord.xyxy;
	
	float2 ScreenRatio = { ScreenSize.z, 1.0 };
	OUT.texcoord.zw = (OUT.texcoord.zw * 2.0 - 1.0) / UIPS_BgZoom * ScreenRatio;
	OUT.texcoord.zw = MatrixRotate(OUT.texcoord.zw, UIPS_BgRotation, false);
	OUT.texcoord.zw = (OUT.texcoord.zw / ScreenRatio * 0.5 + 0.5) + UIPS_BgOffset;
	
	float BgDim = GetSelectedBackgroundDimensions();
	OUT.IBL_LOD = CalculateLOD(BgDim, IBLInputRes * float2(ScreenSize.z, 1.0));
	
	return OUT;
}

float4 PS_PhotoStudio(VertexShaderOutputPhoto IN) : SV_Target
{
	float4 Color = TextureColor.Sample(Point_Sampler, IN.texcoord.xy);
	
	if(!UIPS_Enable) return Color;
	
	float LinDepth = TextureDepth.Sample(Point_Sampler, IN.texcoord.xy).x;
		  LinDepth = FastLinDepth(LinDepth, 1000.0);
	bool  BgMask   = LinDepth > UIPS_BgPlaneDepth;
		  BgMask   = BgMask && all(saturate(IN.texcoord.zw - IN.texcoord.zw * IN.texcoord.zw));
	
	[branch] if(UIPS_EnableDirLight)
	{
		float3 SSNormal = TextureNormal.Sample(Point_Sampler, IN.texcoord.xy).xyz;
			   SSNormal = SSNormal * float3(-2.0, -2.0, 2.0) + float3(1.0, 1.0, -1.0);
		
		float3 LightColor = UIPS_LightColor;
		
		[branch] if(UIPS_UseIBL)
		{
			float2 IBLCoords = IN.texcoord.xy - (SSNormal.xy / SSNormal.z) * 0.03;
			LightColor = SampleSelectedBackground(IBLCoords, IN.IBL_LOD).rgb;
			
			#if COLOR_GRADE_IBL
				BackgroundColorGrading(LightColor, UIPS_HDRBackground);
			#endif
		}
		
		LightColor *= pow(saturate(dot(UIPS_LightDir, SSNormal)), UIPS_LightCurve);
		Color.rgb  += LightColor * UIPS_LightIntensity;
	}
	
	float3 BgColor = SampleSelectedBackground(IN.texcoord.zw).rgb;
	BackgroundColorGrading(BgColor, UIPS_HDRBackground);
	
	Color.rgb = BgMask ? BgColor : Color.rgb;
	return Color;
}


//-------------------------------- Photo Studio Technique Macro --------------------------------//

#define PHOTO_TECH(TECH_NAME, a) TECH11(COMBINE(TECH_NAME,a), VS_DrawPhoto(), PS_PhotoStudio())
#endif



