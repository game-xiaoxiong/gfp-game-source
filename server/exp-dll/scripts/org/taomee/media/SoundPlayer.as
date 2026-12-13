package org.taomee.media
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.net.URLRequest;
   
   public class SoundPlayer extends EventDispatcher
   {
      
      public var fadeTime:uint = 0;
      
      public var autoStart:Boolean;
      
      public var cyc:Boolean;
      
      private var _sound:Sound;
      
      private var _soundChannel:SoundChannel;
      
      private var _position:Number = 0;
      
      private var _soundState:int = SoundPlayerState.NOTLOADED;
      
      private var _url:String = "";
      
      private var _volume:Number = 1;
      
      private var _fadeOutTween:FadeTween;
      
      private var _fadeInTween:FadeTween;
      
      private var _fadeOutChannel:SoundChannel;
      
      public function SoundPlayer(param1:String = "", param2:Boolean = false, param3:Boolean = false)
      {
         super();
         this.load(param1,param2,param3);
      }
      
      public function dispose() : void
      {
         this.doStop();
         this._sound = null;
         this._soundChannel = null;
         this._fadeOutChannel = null;
         this.clearFadeOut();
         if(this._fadeOutTween)
         {
            this._fadeOutTween.dispose();
         }
         if(this._fadeInTween)
         {
            this._fadeInTween.removeEventListener(Event.COMPLETE,this.onFadeOutComplete);
            this._fadeInTween.dispose();
         }
      }
      
      public function get leftPeak() : Number
      {
         if(this._soundChannel)
         {
            return this._soundChannel.leftPeak;
         }
         return NaN;
      }
      
      public function get rightPeak() : Number
      {
         if(this._soundChannel)
         {
            return this._soundChannel.rightPeak;
         }
         return NaN;
      }
      
      public function get position() : Number
      {
         if(this._soundChannel)
         {
            return this._soundChannel.position;
         }
         return NaN;
      }
      
      public function set position(param1:Number) : void
      {
         var _loc2_:Boolean = this._soundState == SoundPlayerState.PLAYING;
         this.pause();
         this._position = param1;
         if(_loc2_)
         {
            this.play();
         }
      }
      
      public function get duration() : Number
      {
         return this._sound.length;
      }
      
      public function get volume() : Number
      {
         return this._volume;
      }
      
      public function set volume(param1:Number) : void
      {
         this._volume = param1;
         this.updateVolume(this._volume);
      }
      
      private function updateVolume(param1:Number) : void
      {
         var _loc2_:SoundTransform = null;
         if(this._soundChannel)
         {
            _loc2_ = this._soundChannel.soundTransform;
            _loc2_.volume = param1;
            this._soundChannel.soundTransform = _loc2_;
         }
      }
      
      public function get url() : String
      {
         return this._url;
      }
      
      public function get state() : int
      {
         return this._soundState;
      }
      
      public function load(param1:String, param2:Boolean = false, param3:Boolean = false) : void
      {
         if(param1 == null || param1 == "")
         {
            return;
         }
         if(this._url == param1)
         {
            this.play();
            return;
         }
         this._url = param1;
         this._sound = new Sound();
         this._sound.addEventListener(Event.OPEN,this.onLoadOpen);
         this._sound.addEventListener(ProgressEvent.PROGRESS,this.onLoadProgress);
         this._sound.addEventListener(Event.COMPLETE,this.onLoadComplete);
         this._sound.addEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         this._sound.load(new URLRequest(param1));
         this.autoStart = param2;
         this.cyc = param3;
      }
      
      public function play() : void
      {
         if(this._url == "")
         {
            return;
         }
         if(this._soundState == SoundPlayerState.NOTLOADED)
         {
            return;
         }
         if(this._soundState == SoundPlayerState.PLAYING)
         {
            return;
         }
         this.clearSoundChannel(true);
         this._soundChannel = this._sound.play(this._position);
         if(this._soundChannel)
         {
            if(this.fadeTime > 0)
            {
               this.execFadeIn();
            }
            else
            {
               this.updateVolume(this._volume);
            }
            this._soundChannel.addEventListener(Event.SOUND_COMPLETE,this.onSoundComplete);
            this._soundState = SoundPlayerState.PLAYING;
         }
      }
      
      public function pause() : void
      {
         if(this._soundState == SoundPlayerState.NOTLOADED)
         {
            return;
         }
         if(this._soundChannel == null)
         {
            this._soundState = SoundPlayerState.PAUSED;
            return;
         }
         if(this._soundState == SoundPlayerState.PAUSED)
         {
            return;
         }
         this._position = this._soundChannel.position;
         this.clearSoundChannel(true);
         this._soundState = SoundPlayerState.PAUSED;
      }
      
      public function stop() : void
      {
         this.doStop(true);
      }
      
      private function doStop(param1:Boolean = false) : void
      {
         this.removeEvent();
         if(this._soundState == SoundPlayerState.NOTLOADED)
         {
            return;
         }
         if(this._soundChannel == null)
         {
            this._soundState = SoundPlayerState.STOPPED;
            return;
         }
         this._position = 0;
         this.clearSoundChannel(param1);
         this._soundState = SoundPlayerState.STOPPED;
      }
      
      private function clearSoundChannel(param1:Boolean) : void
      {
         if(this._soundChannel)
         {
            if(this.fadeTime > 0 && param1 == true)
            {
               this.clearFadeOut();
               this._fadeOutChannel = this._soundChannel;
               this.execFadeOut();
            }
            else
            {
               this._soundChannel.stop();
               this.clearFadeIn();
            }
            this._soundChannel.removeEventListener(Event.SOUND_COMPLETE,this.onSoundComplete);
            this._soundChannel = null;
         }
      }
      
      private function clearFadeOut() : void
      {
         if(this._fadeOutChannel)
         {
            this._fadeOutChannel.stop();
            this._fadeOutTween.removeEventListener(Event.COMPLETE,this.onFadeOutComplete);
            this._fadeOutTween.clear();
            this._fadeOutChannel = null;
         }
      }
      
      private function execFadeOut() : void
      {
         if(this._fadeOutTween == null)
         {
            this._fadeOutTween = new FadeTween();
         }
         this._fadeOutTween.addEventListener(Event.COMPLETE,this.onFadeOutComplete);
         this._fadeOutTween.init(this._fadeOutChannel,0,this.fadeTime);
         this._fadeOutTween.start();
      }
      
      private function onFadeOutComplete(param1:Event) : void
      {
         this.clearFadeOut();
      }
      
      private function clearFadeIn() : void
      {
         if(this._fadeInTween)
         {
            this._fadeInTween.removeEventListener(Event.COMPLETE,this.onFadeInComplete);
            this._fadeInTween.clear();
         }
      }
      
      private function execFadeIn() : void
      {
         if(this._fadeInTween == null)
         {
            this._fadeInTween = new FadeTween();
         }
         this.updateVolume(0);
         this._fadeInTween.addEventListener(Event.COMPLETE,this.onFadeInComplete);
         this._fadeInTween.init(this._soundChannel,this._volume,this.fadeTime);
         this._fadeInTween.start();
      }
      
      private function onFadeInComplete(param1:Event) : void
      {
         this.clearFadeIn();
      }
      
      private function onLoadOpen(param1:Event) : void
      {
         this._sound.removeEventListener(Event.OPEN,this.onLoadOpen);
         this._sound.removeEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         if(this.autoStart)
         {
            if(this._soundState == SoundPlayerState.PAUSED)
            {
               return;
            }
            this._soundState = SoundPlayerState.LOADED;
            this._position = 0;
            this.play();
         }
         dispatchEvent(param1);
      }
      
      private function onLoadProgress(param1:ProgressEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onLoadComplete(param1:Event) : void
      {
         this._sound.removeEventListener(ProgressEvent.PROGRESS,this.onLoadProgress);
         this._sound.removeEventListener(Event.COMPLETE,this.onLoadComplete);
         dispatchEvent(param1);
      }
      
      private function onSoundComplete(param1:Event) : void
      {
         this.doStop();
         dispatchEvent(param1);
         if(this.cyc)
         {
            this.play();
         }
      }
      
      private function onIoError(param1:IOErrorEvent) : void
      {
         this.removeEvent();
         trace("SoundPlayer:IoError",this._url);
         this._soundState = SoundPlayerState.NOTLOADED;
      }
      
      private function removeEvent() : void
      {
         if(this._sound)
         {
            this._sound.removeEventListener(Event.OPEN,this.onLoadOpen);
            this._sound.removeEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
            this._sound.removeEventListener(ProgressEvent.PROGRESS,this.onLoadProgress);
            this._sound.removeEventListener(Event.COMPLETE,this.onLoadComplete);
         }
      }
   }
}

