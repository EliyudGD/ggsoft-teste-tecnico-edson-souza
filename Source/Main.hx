package;

import openfl.display.Bitmap;
import openfl.display.Shape;
import openfl.display.Sprite;
import openfl.text.TextField;
import openfl.text.TextFormat;
import openfl.utils.Assets;

/**
 * Ponto de partida do teste técnico GGSoft.
 *
 * O que este arquivo faz (e SÓ isso):
 *   1. Carrega e exibe o personagem estático (assets/character/personagem_base.png).
 *   2. Mostra, ao lado, um exemplo bem simples de animação por tempo (um
 *      quadrado que pulsa em loop) — só pra ilustrar o padrão de "tick"
 *      usado neste projeto. NÃO tem relação com o desafio em si.
 *
 * O que este arquivo NÃO faz (e é o que você precisa construir):
 *   - Não recorta o personagem em partes.
 *   - Não monta hierarquia de bones.
 *   - Não anima o personagem.
 * Ver docs/TECNICA_ANIMACAO.md para o enunciado completo do desafio.
 */
class Main extends Sprite {

	// Pega os caminhos para os arquivos
	static inline var CHARACTER_PATH = "assets/character/personagem_base.png";

	// Intervalo do "tick" do exemplo de animação — ~60 atualizações/s.
	static inline var TIMER_INTERVAL_MS:Int = 16;

	var demoSquare:Shape;
	var demoTimer:haxe.Timer;
	var demoLastTime:Float = -1;
	var demoElapsed:Float = 0;

	// Posições das partes
	static inline var LEG_Y = 570;
	static inline var BODY_X = 420;
	static inline var BODY_Y = 300;
	static inline var ARM_Y = 350;
	static inline var HEAD_X = 440;
	static inline var HEAD_Y = 150;

	// Caminhos para as partes
	static inline var BODY_PATH = "assets/character/Body.png";
	static inline var HEAD_PATH = "assets/character/Head.png";
	static inline var ARM_PATH = "assets/character/Arm.png";
	static inline var LEG_PATH = "assets/character/Leg.png";

	// Controladores de tempo para a animaçao
	var idleTimer:haxe.Timer;
	var idleLastTime:Float = -1;
	var idleElapsed:Float = 0;

	// Objetos do personagem e seus membros
	var character:Sprite;
	var body:Bitmap;
	var head:Bitmap;
	var arm1:Bitmap;
	var arm2:Bitmap;
	var leg1:Bitmap;
	var leg2:Bitmap;

	public function new() {
		super();

		addCharacter();
		//addInstructionsLabel();
		//addSimpleTimingDemo();
	}

	// --- 1. Personagem estático (o material bruto do desafio) -------------

	function addCharacter():Void {

		/* var bitmapData = Assets.getBitmapData(CHARACTER_PATH);
		if (bitmapData == null) {
			trace('Aviso: não achei $CHARACTER_PATH — confira o project.xml/assets.');
			return;
		}
		var bitmap = new Bitmap(bitmapData);
		bitmap.x = 80;
		bitmap.y = 80;
		addChild(bitmap); */

		// Para poder acoplar os membros do personagem, Sprite faz-se necessário.
		character = new Sprite();

		body = new Bitmap(getBitmap(BODY_PATH).bitmapData);
		body.x = BODY_X;
		body.y = BODY_Y;
		character.addChild(body);

		head = new Bitmap(getBitmap(HEAD_PATH).bitmapData);
		head.x = HEAD_X;
		head.y = HEAD_Y;
		character.addChild(head);

		arm1 = new Bitmap(getBitmap(ARM_PATH).bitmapData); 
		arm1.x = (BODY_X - arm1.width) + 25; // Ajustar para posicionar o braço corretamente
		arm1.y = ARM_Y;
		character.addChild(arm1);

		arm2 = new Bitmap(getBitmap(ARM_PATH).bitmapData);
		arm2.x = (BODY_X + body.width) - 25; // Ajustar para posicionar o braço corretamente
		arm2.y = ARM_Y;
		character.addChild(arm2);

		leg1 = new Bitmap(getBitmap(LEG_PATH).bitmapData);
		leg1.x = ((BODY_X - leg1.width) + body.width / 2) - 10; // Ajustar para posicionar a perna corretamente
		leg1.y = LEG_Y;
		character.addChild(leg1);

		leg2 = new Bitmap(getBitmap(LEG_PATH).bitmapData);
		leg2.x = (BODY_X + body.width / 2) + 10; // Ajustar para posicionar a perna corretamente
		leg2.y = LEG_Y;
		character.addChild(leg2);

		addChild(character);

		idleTimer = new haxe.Timer(TIMER_INTERVAL_MS);
		idleTimer.run = onIdleTick;
	}

	function addInstructionsLabel():Void {
		var label = new TextField();
		label.width = 480;
		label.x = 600;
		label.y = 90;
		label.selectable = false;
		label.multiline = true;
		label.wordWrap = true;
		label.defaultTextFormat = new TextFormat(null, 16, 0x222222);
		label.text = "Personagem estático — sem animação nenhuma ainda.\n\n"
			+ "Seu desafio: recortar essa imagem em partes (cabeça, tronco, "
			+ "braços, pernas) e montar uma animação de IDLE em LOOP, com "
			+ "bone + malha (skinning).\n\n"
			+ "O quadrado à direita é só um exemplo de código de animação "
			+ "por tempo — não é a resposta do desafio.\n\n"
			+ "Detalhes completos: docs/TECNICA_ANIMACAO.md";
		addChild(label);
	}

	// --- 2. Exemplo simples de animação por tempo (não resolve o desafio) -

	function addSimpleTimingDemo():Void {
		demoSquare = new Shape();
		demoSquare.graphics.beginFill(0x56a0d6);
		demoSquare.graphics.drawRect(-30, -30, 60, 60);
		demoSquare.graphics.endFill();
		demoSquare.x = 700;
		demoSquare.y = 500;
		addChild(demoSquare);

		demoTimer = new haxe.Timer(TIMER_INTERVAL_MS);
		demoTimer.run = onDemoTick;
	}

	// Padrão do projeto: haxe.Timer + delta-time real (haxe.Timer.stamp()),
	// não openfl.events.Event.ENTER_FRAME — mantém a animação estável
	// independente da taxa de quadros real do navegador/dispositivo.
	function onDemoTick():Void {
		var now = haxe.Timer.stamp();
		if (demoLastTime < 0)
			demoLastTime = now;
		var dt = now - demoLastTime;
		demoLastTime = now;

		demoElapsed += dt;
		var scale = 1.0 + 0.15 * Math.sin(demoElapsed * 3.0);
		demoSquare.scaleX = scale;
		demoSquare.scaleY = scale;
	}
	function onIdleTick():Void {
		var now = haxe.Timer.stamp();
		if (idleLastTime < 0)
			idleLastTime = now;
		var dt = now - idleLastTime;
		idleLastTime = now;

		idleElapsed += dt;
		var value = 1.0 + 0.15 * Math.sin(idleElapsed * 3.0);
		
		arm1.y = ARM_Y - value * 30;
		arm2.y = ARM_Y - value * 30;
		head.y = (HEAD_Y + 40) - value * 45;
		body.y = (BODY_Y + 20) - value * 15;

	}
	function getBitmap(path:String):Bitmap {
		var bitmapData = Assets.getBitmapData(path);
		if (bitmapData == null) {
			trace('Aviso: não achei $path — confira o project.xml/assets.');
			return null;
		}
		return new Bitmap(bitmapData);
	}
}
