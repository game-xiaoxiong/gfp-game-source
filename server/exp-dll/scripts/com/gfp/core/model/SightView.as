package com.gfp.core.model
{
   import com.gfp.core.player.NpcPlayer;
   import com.gfp.core.player.SimpleBitmapPlayer;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class SightView extends Sprite implements IPlayer
   {
      
      public static const TYPE_FIXED:String = "typeFixed";
      
      public static const TYPE_MOVIECLIP:String = "typeMovieClip";
      
      public static const TYPE_NPCSIMPLE:String = "typeNpcSimple";
      
      public static const TYPE_NPC:String = "typeNpc";
      
      private var _mcView:MovieClip;
      
      private var _bmpView:SimpleBitmapPlayer;
      
      private var _npcView:NpcPlayer;
      
      private var _isPlaying:Boolean = false;
      
      private var _position:Number = 0;
      
      public function SightView()
      {
         super();
      }
      
      public function get currentFrame() : uint
      {
         if(this._mcView)
         {
            return this._mcView.currentFrame;
         }
         if(this._bmpView)
         {
            return this._bmpView.currentFrame;
         }
         if(this._npcView)
         {
            return this._npcView.currentFrame;
         }
         return 0;
      }
      
      public function get isPlaying() : Boolean
      {
         return this._isPlaying;
      }
      
      public function get position() : Number
      {
         return this._position;
      }
      
      public function set position(param1:Number) : void
      {
         this._position = param1;
      }
      
      public function init(param1:uint, param2:uint = 0, param3:uint = 0) : void
      {
         if(this._npcView)
         {
            this._npcView.init(param1,param2,param3);
         }
      }
      
      public function nextFrame() : void
      {
      }
      
      public function prevFrame() : void
      {
      }
      
      public function play() : void
      {
         if(this._mcView)
         {
            this._mcView.play();
         }
         if(this._bmpView)
         {
            this._bmpView.play();
         }
         if(this._npcView)
         {
            this._npcView.play();
         }
      }
      
      public function stop() : void
      {
      }
      
      public function gotoAndPlay(param1:uint) : void
      {
         if(this._mcView)
         {
            this._mcView.gotoAndPlay(Object(param1));
         }
         if(this._bmpView)
         {
            this._bmpView.gotoAndPlay(uint(param1));
         }
         if(this._npcView)
         {
            this._npcView.gotoAndPlay(uint(param1));
         }
      }
      
      public function gotoAndStop(param1:uint) : void
      {
         if(this._mcView)
         {
            this._mcView.gotoAndStop(Object(param1));
         }
         if(this._bmpView)
         {
            this._bmpView.gotoAndStop(uint(param1));
         }
         if(this._npcView)
         {
            this._npcView.gotoAndStop(uint(param1));
         }
      }
      
      public function destroy() : void
      {
         if(this._mcView)
         {
            DisplayUtil.removeForParent(this._mcView);
            this._mcView = null;
         }
         if(this._npcView)
         {
            DisplayUtil.removeForParent(this._npcView);
            this._npcView.destroy();
            this._npcView = null;
         }
         if(this._bmpView)
         {
            DisplayUtil.removeForParent(this._bmpView);
            this._bmpView.destroy();
            this._bmpView = null;
         }
      }
      
      public function setSource(param1:*, param2:String) : void
      {
         if(param2 == TYPE_MOVIECLIP && param1 is MovieClip)
         {
            this._mcView = param1;
            addChild(this._mcView);
         }
         else if(param2 == TYPE_FIXED && param1 is Array)
         {
            this._bmpView = new SimpleBitmapPlayer();
            this._bmpView.frameList = Vector.<BitmapData>(param1);
            addChild(this._bmpView);
         }
         else if(param2 == TYPE_NPC && param1 is uint)
         {
            this._npcView = new NpcPlayer(param1);
            addChild(this._npcView);
         }
      }
      
      public function set offset(param1:Array) : void
      {
         if(param1.length != 2)
         {
            return;
         }
         if(this._mcView)
         {
            this._mcView.x = -int(param1[0]);
            this._mcView.y = -int(param1[1]);
         }
         if(this._bmpView)
         {
            this._bmpView.x = -int(param1[0]);
            this._bmpView.y = -int(param1[1]);
         }
         if(this._npcView)
         {
            this._npcView.x = -int(param1[0]);
            this._npcView.y = -int(param1[1]);
         }
      }
      
      public function get totalFrames() : uint
      {
         if(this._mcView)
         {
            return this._mcView.totalFrames;
         }
         if(this._bmpView)
         {
            return this._bmpView.totalFrames;
         }
         if(this._npcView)
         {
            return this._npcView.totalFrames;
         }
         return 0;
      }
      
      public function setView(param1:uint, param2:Boolean = false) : void
      {
         if(this._npcView)
         {
            this._npcView.init(param1);
            if(param2)
            {
               this._npcView.play();
            }
         }
      }
   }
}

