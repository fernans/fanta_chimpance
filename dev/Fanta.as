package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.net.NetStream;
	import flash.net.NetConnection;
	import flash.events.NetStatusEvent;
	import flash.events.AsyncErrorEvent;
	import flash.media.Sound;
	import com.greensock.TweenLite;
	import flash.media.Video;
	import flash.media.StageVideo;
	import flash.media.StageVideoAvailability;
	import flash.geom.Rectangle;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	
	public class Fanta extends MovieClip {
		
		public const ESTADO_ESPERA:Number=1;
		public const ESTADO_INTRO:Number=2;
		public const ESTADO_VIDEO:Number=3;
		public const ESTADO_PREGUNTA:Number=4;
		public const ESTADO_PRERESPUESTA:Number=5;
		public const ESTADO_RESPUESTA:Number=6;
		public const ESTADO_FINAL:Number=7;
		public const ESTADO_POST:Number=8;
		
		public var ESTADO:Number=0;
		
		public const videoEspera:String="media/espera.mp4";
		public const videoIntro:String="media/intro.mp4";
		public const videoFinal:String="media/final.mp4";
		public const videoPregunta:Array=["media/p1.mp4","media/p2.mp4","media/p3.mp4","media/p4.mp4","media/p5.mp4"];
		public const videoRespuesta:String="media/respuesta.mp4";
		public const videoVerdadVerdad:Array=["media/vv1.mp4","media/vv2.mp4","media/vv3.mp4","media/vv4.mp4","media/v5.mp4"];
		public const videoVerdadMentira:Array=["media/vm1.mp4","media/vm2.mp4","media/vm3.mp4","media/vm4.mp4","media/v5.mp4"];
		public const videoMentiraVerdad:Array=["media/mv1.mp4","media/mv2.mp4","media/mv3.mp4","media/mv4.mp4","media/m5.mp4"];
		public const videoMentiraMentira:Array=["media/mm1.mp4","media/mm2.mp4","media/mm3.mp4","media/mm4.mp4","media/m5.mp4"];

		private var video:StageVideo;
		private var ns:NetStream=null;
		
		public var preguntas:Array=null;
		public var preguntasHechas:Number=0;
		public const preguntasPorHacer:Number=3;
		public var preguntaActual:Number=NaN;
		public var respuestaVerdad:Boolean=true;
		
		public var resetTimer:Timer=new Timer(3*60*1000); // 3 MINUTOS (*60=en segundos, *1000=en milisegundos)
		
		// ----------------------------------------------------------------   INIT
		public function Fanta() {
			// constructor code
			trace("Fanta");
			addEventListener(Event.ADDED_TO_STAGE, init);
			stop();
		}
		
		public function init(e:Event=null) {
			trace("init");

			video=stage.stageVideos[0];
			//video.viewPort=new Rectangle((1024-1280)*0.5,0,1280,720);
			video.viewPort=new Rectangle(0,0,1024,768);
			//video=new Video(1024,768);
			//holder.addChild(video);
			
			// inicializar video
			var nc:NetConnection=new NetConnection();
			nc.connect(null); // local
			ns=new NetStream(nc);
			ns.addEventListener(NetStatusEvent.NET_STATUS, netStatus);
			ns.addEventListener(AsyncErrorEvent.ASYNC_ERROR, asyncErrorHandler);
			ns.client=this;
			ns.bufferTime=10;
			video.attachNetStream(ns);
			
			// inicializar botones
			bVerdad.addEventListener(MouseEvent.MOUSE_DOWN, verdadClick);
			bMentira.addEventListener(MouseEvent.MOUSE_DOWN, mentiraClick);
			//bVerdad.addEventListener(MouseEvent.CLICK, verdadClick);
			//bMentira.addEventListener(MouseEvent.CLICK, mentiraClick);
			
			// inicializar boton de reset
			botonReset.addEventListener(MouseEvent.MOUSE_DOWN, resetDown);
			botonReset.addEventListener(MouseEvent.MOUSE_UP, resetUp);
			botonReset.addEventListener(MouseEvent.MOUSE_OUT, resetUp);
			
			resetTimer.addEventListener(TimerEvent.TIMER, resetTimeout);
			resetTimer.start();
			
			gotoEstado(ESTADO_ESPERA);
		}
	
		
		// ----------------------------------------------------------------   RESET
		public function resetDown(e:Event) {
			TweenLite.delayedCall(2,reset);
		}
		
		public function resetUp(e:Event) {
			TweenLite.killDelayedCallsTo(reset);
		}
		
		public function reset() {
			gotoEstado(ESTADO_ESPERA);
		}
		
		
		
		public function gotoEstado(nuevo:Number=NaN) {
			if (isNaN(nuevo)) return;
			if (this.ESTADO==nuevo) return; // no re-entrar
			salirEstado();
			entrarEstado(nuevo);
		}
		
		// ----------------------------------------------------------------   ENTRAR
		public function entrarEstado(nuevo:Number) {
			resetTimer.reset();resetTimer.start();
			ESTADO=nuevo;
			gotoAndStop(nuevo);
			switch (nuevo) {
				case ESTADO_ESPERA:
				trace("ESPERA");
					mosca.addEventListener(MouseEvent.CLICK, esperaClick);
					trace("ns.play: "+videoEspera);
					ns.play(videoEspera);
				break;
				case ESTADO_INTRO:
				trace("INTRO");
					trace("ns.play: "+videoIntro);
					ns.play(videoIntro);
					// preparar lista de preguntas
					preguntasHechas=0;
					preguntas=[0,1,2,3]; // posibles preguntas para hacer
					trace("preguntas: "+preguntas.toString());
				break;
				case ESTADO_VIDEO:
				trace("VIDEO");
					// elegir pregunta
					if (preguntasHechas==(preguntasPorHacer-1)) {
						preguntaActual=4;
					} else {
						preguntaActual=preguntas.splice(Math.floor(Math.random()*preguntas.length),1)[0];
					}
					trace("     actual: "+preguntaActual);
					trace("  restantes: "+preguntas);
					preguntasHechas++;
					// lanzar video de la pregunta
					trace("ns.play: "+videoPregunta[preguntaActual]);
					ns.play(videoPregunta[preguntaActual]);
				break;
				case ESTADO_PREGUNTA:
				trace("PREGUNTA");
					// mostrar los botones
					bVerdad.visible=true;
					bMentira.visible=true;
					// esperar hasta que pulsen un boton
				break;
				case ESTADO_PRERESPUESTA:
				trace("PRE-RESPUESTA");
				trace("ns.play: "+videoRespuesta);
					ns.play(videoRespuesta);
				break;
				case ESTADO_RESPUESTA:
				trace("RESPUESTA");
					// lanzar video respuesta
					var detectado:Boolean=(Math.random()>0.5);
					trace("  verdad: "+respuestaVerdad);
					trace("  detect: "+detectado);
					trace("  actual: "+preguntaActual);
					var lanzar:String;
					if (respuestaVerdad) {
						if (detectado) lanzar=videoVerdadVerdad[preguntaActual];
						else lanzar=videoVerdadMentira[preguntaActual];
					} else {
						if (detectado) lanzar=videoMentiraVerdad[preguntaActual];
						else lanzar=videoMentiraMentira[preguntaActual];
					}
					trace("ns.play: "+lanzar);
					ns.play(lanzar);
				break;
				case ESTADO_FINAL:
				trace("FINAL");
					// lanzar video final
					trace("ns.play: "+videoFinal);
					ns.play(videoFinal);
				break;
				case ESTADO_POST:
				trace("POST");
					// esperar hasta que pulsen en la pantalla
					mosca.addEventListener(MouseEvent.CLICK, postClick);
				break;
				default:
				break;
			}
		}
		
		// ----------------------------------------------------------------   SALIR
		public function salirEstado() {
			switch (ESTADO) {
				case ESTADO_ESPERA:
					mosca.removeEventListener(MouseEvent.CLICK, esperaClick);
				break;
				case ESTADO_INTRO:
				break;
				case ESTADO_VIDEO:
				break;
				case ESTADO_PREGUNTA:
					// ocultar los botones;
					bVerdad.visible=false;
					bMentira.visible=false;
				break;
				case ESTADO_PRERESPUESTA:
				break;
				case ESTADO_RESPUESTA:
				break;
				case ESTADO_FINAL:
				break;
				case ESTADO_POST:
					mosca.removeEventListener(MouseEvent.CLICK, postClick);
				break;
				default:
				break;
			}
		}
		
		// ----------------------------------------------------------------   RESET_TIMEROUT
		public function resetTimeout(e:Event=null) {
			trace("RESET timeout");
			gotoEstado(ESTADO_ESPERA);
		}
		
		// ----------------------------------------------------------------   CLICK_FONDO
		public function esperaClick(e:Event=null) {
			gotoEstado(ESTADO_INTRO);
		}
		public function postClick(e:Event=null) {
			gotoEstado(ESTADO_ESPERA);
		}
		
		// ----------------------------------------------------------------   BOTONES
		public function verdadClick(e:Event=null) {
			(new SonidoVerdad()).play();
			respuestaVerdad=true;
			gotoEstado(ESTADO_PRERESPUESTA);
		}
		public function mentiraClick(e:Event=null) {
			(new SonidoMentira()).play();
			respuestaVerdad=false;
			gotoEstado(ESTADO_PRERESPUESTA);
		}
		
		// ----------------------------------------------------------------   VIDEOS
		// ================================================= METADATAS ===============================
		public function onXMPData(infoObject:Object):void {}
		public function asyncErrorHandler(event:AsyncErrorEvent):void {
			trace("asyncErrorHandler: "+event.text);  // this will handle any errors with video playback  
		}
		public function onMetaData(newMeta:Object):void {  
			//trace("Metadata: duration=" + newMeta.duration + " width=" + newMeta.width + " height=" + newMeta.height + " framerate=" + newMeta.framerate);  // traces what it says  
			//duration = newMeta.duration;  // set the duration variable to the newMeta's duration 
			//if (this.activeVideo1) {
			//	TweenNano.to(holder2,currentEstado.fadeTime,{delay:0.2,alpha:0,onUpdate:fadeAudio});
			//} else {
			//	TweenNano.to(holder2,currentEstado.fadeTime,{delay:0.2,alpha:1,onUpdate:fadeAudio});
			//}
		}
		public function onPlayStatus(status:Object):void {}
		function netStatus(event:NetStatusEvent):void  { 
			//trace(event.info.code);  // this will handle any events that are fired when the video is playing back  
			//trace("  "+ns.time);
			switch(event.info.code)  //  switch statement to handle the various events with the NetConnection  
			{  
				
				case "NetStream.Play.StreamNotFound": //error if stream file not found in location specified
					trace("  ERR: Stream not found... ");
				break;
				/*/
				case "NetStream.Buffer.Full":  //  when our buffer is full fire the code below  
					if (this.activeVideo1) {
						TweenNano.to(holder2,currentEstado.fadeTime,{delay:0,alpha:0,onUpdate:fadeAudio});
					} else {
						TweenNano.to(holder2,currentEstado.fadeTime,{delay:0,alpha:1,onUpdate:fadeAudio});
					}
				break;  
				/*
				case "NetStream.Buffer.Empty":  //  when our buffer is empty fire the code below  
					ns.bufferTime = 10;  // set buffer time to 10 seconds  
					Tweener.addTween(videoPreloader, {alpha:1, time:.3});  // tween videoPreloaders alpha to 1  
				break;  
				/*
				case "NetStream.Play.Start":  //  when our video starts playing we fire the code below  
					if (this.activeVideo1) {
						TweenNano.to(holder2,currentEstado.fadeTime,{delay:0,alpha:0,onUpdate:fadeAudio});
					} else {
						TweenNano.to(holder2,currentEstado.fadeTime,{delay:0,alpha:1,onUpdate:fadeAudio});
					}
				break; 
				/*
				case "NetStream.Seek.Notify":  // when you seek with the scrubber it sends a notify signal of the time  
					ns.bufferTime = 10;  // set the buffer time to 10 seconds  
					Tweener.addTween(videoPreloader, {alpha:1, time:.3});  //  tween videoPreloaders alpha to 1  
				break;  
				case "NetStream.Seek.InvalidTime":  // when you release the scrubber ahead of the video that has been loaded, you get this error.  it will jump you back to the last frame that has been loaded  
					ns.bufferTime = 10;  // set the buffer time to 10 seconds  
					Tweener.addTween(videoPreloader, {alpha:1, time:.3});  //  tween videoPreloaders alpha to 1  
				break;  
				case "NetStream.Buffer.Flush":
					if (tns==ns1) this.flushed1=true;
					if (tns==ns2) this.flushed2=true;
				break;
				//*/
				case "NetStream.Play.Stop":  // when you reach the end of the video  
				//case "NetStream.Buffer.Empty":  // when you reach the end of the video  
					if ((!ns.time>0)) return;
					switch (ESTADO) {
						case ESTADO_ESPERA:
							// none (tiene que pulsar la pantalla)
							////// reload (hasta que pulse la pantalla)
							////entrarEstado(ESTADO);
						break;
						case ESTADO_INTRO:
							// pasar a lanzar pregunta
							gotoEstado(ESTADO_VIDEO);
						break;
						case ESTADO_VIDEO:
							// pasar a mostrar botones
							gotoEstado(ESTADO_PREGUNTA);
						break;
						case ESTADO_PREGUNTA:
							// none (tiene que pulsar algo)
						break;
						case ESTADO_PRERESPUESTA:
							// pasar a respuesta
							gotoEstado(ESTADO_RESPUESTA);
						break;
						case ESTADO_RESPUESTA:
							// depende de cuantas preguntas llevemos
							if (preguntasHechas<preguntasPorHacer) {
								// lanzar nueva pregunta
								gotoEstado(ESTADO_VIDEO);
							} else {
								// o ir al final
								gotoEstado(ESTADO_FINAL);
							}
						break;
						case ESTADO_FINAL:
							// pasar al estado post
							gotoEstado(ESTADO_POST);
						break;
						case ESTADO_POST:
							// none (tiene que pulsar la pantalla)
						break;
						default:
						break;
					}
				break;  
			}  
		} 
		// ================================================= METADATAS ===============================

		
		
	}
	
}
