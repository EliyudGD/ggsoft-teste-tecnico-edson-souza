package;

import haxe.io.Bytes;
import haxe.io.Path;
import lime.utils.AssetBundle;
import lime.utils.AssetLibrary;
import lime.utils.AssetManifest;
import lime.utils.Assets;

#if sys
import sys.FileSystem;
#end

#if disable_preloader_assets
@:dox(hide) class ManifestResources {
	public static var preloadLibraries:Array<Dynamic>;
	public static var preloadLibraryNames:Array<String>;
	public static var rootPath:String;

	public static function init (config:Dynamic):Void {
		preloadLibraries = new Array ();
		preloadLibraryNames = new Array ();
	}
}
#else
@:access(lime.utils.Assets)


@:keep @:dox(hide) class ManifestResources {


	public static var preloadLibraries:Array<AssetLibrary>;
	public static var preloadLibraryNames:Array<String>;
	public static var rootPath:String;


	public static function init (config:Dynamic):Void {

		preloadLibraries = new Array ();
		preloadLibraryNames = new Array ();

		rootPath = null;

		if (config != null && Reflect.hasField (config, "rootPath")) {

			rootPath = Reflect.field (config, "rootPath");

			if(!StringTools.endsWith (rootPath, "/")) {

				rootPath += "/";

			}

		}

		if (rootPath == null) {

			#if (ios || tvos)
			rootPath = "assets/";
			#elseif android
			rootPath = "";
			#elseif (emscripten || webassembly)
			rootPath = "";
			#elseif (console || sys)
			rootPath = lime.system.System.applicationDirectory;
			#else
			rootPath = "./";
			#end

		}

		#if (openfl && !flash && !display)
		
		#end

		var data, manifest, library, bundle;

		data = '{"name":null,"assets":"aoy4:pathy28:assets%2Fcharacter%2FArm.pngy4:sizei609y4:typey5:IMAGEy2:idR1y7:preloadtgoR0y29:assets%2Fcharacter%2FBody.pngR2i1728R3R4R5R7R6tgoR0y29:assets%2Fcharacter%2FHead.pngR2i2049R3R4R5R8R6tgoR0y28:assets%2Fcharacter%2FLeg.pngR2i476R3R4R5R9R6tgoR0y40:assets%2Fcharacter%2Fpersonagem_base.pngR2i5263R3R4R5R10R6tgoR0y32:assets%2Fspine%2Fcharacter.atlasR2i178R3y4:TEXTR5R11R6tgoR0y31:assets%2Fspine%2Fcharacter.jsonR2i29393R3R12R5R13R6tgoR0y30:assets%2Fspine%2Fcharacter.pngR2i5263R3R4R5R14R6tgh","rootPath":null,"version":2,"libraryArgs":[],"libraryType":null}';
		manifest = AssetManifest.parse (data, rootPath);
		library = AssetLibrary.fromManifest (manifest);
		Assets.registerLibrary ("default", library);
		

		library = Assets.getLibrary ("default");
		if (library != null) preloadLibraries.push (library);
		else preloadLibraryNames.push ("default");
		

	}


}

#if !display
#if flash

@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_character_arm_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_character_body_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_character_head_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_character_leg_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_character_personagem_base_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_spine_character_atlas extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_spine_character_json extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_spine_character_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__manifest_default_json extends null { }


#elseif (desktop || cpp)

@:keep @:image("assets/character/Arm.png") @:noCompletion #if display private #end class __ASSET__assets_character_arm_png extends lime.graphics.Image {}
@:keep @:image("assets/character/Body.png") @:noCompletion #if display private #end class __ASSET__assets_character_body_png extends lime.graphics.Image {}
@:keep @:image("assets/character/Head.png") @:noCompletion #if display private #end class __ASSET__assets_character_head_png extends lime.graphics.Image {}
@:keep @:image("assets/character/Leg.png") @:noCompletion #if display private #end class __ASSET__assets_character_leg_png extends lime.graphics.Image {}
@:keep @:image("assets/character/personagem_base.png") @:noCompletion #if display private #end class __ASSET__assets_character_personagem_base_png extends lime.graphics.Image {}
@:keep @:file("assets/spine/character.atlas") @:noCompletion #if display private #end class __ASSET__assets_spine_character_atlas extends haxe.io.Bytes {}
@:keep @:file("assets/spine/character.json") @:noCompletion #if display private #end class __ASSET__assets_spine_character_json extends haxe.io.Bytes {}
@:keep @:image("assets/spine/character.png") @:noCompletion #if display private #end class __ASSET__assets_spine_character_png extends lime.graphics.Image {}
@:keep @:file("") @:noCompletion #if display private #end class __ASSET__manifest_default_json extends haxe.io.Bytes {}



#else



#end

#if (openfl && !flash)

#if html5

#else

#end

#end
#end

#end