package com.gfp.core.ui.component
{
   import com.gfp.core.cache.EffectCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.GuideRectInfo;
   import com.gfp.core.ui.tips.ArrowTip;
   import com.gfp.core.utils.Direction;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class GuideArrow extends Sprite
   {
      
      public var info:GuideRectInfo;
      
      private var _arrowTip:ArrowTip;
      
      private var _movie:MovieClip;
      
      public function GuideArrow(param1:GuideRectInfo)
      {
         super();
         this.info = param1;
         var _loc2_:Object = this.getArrowInfo();
         if(_loc2_)
         {
            this._arrowTip = new ArrowTip();
            this._arrowTip.show(_loc2_.ao,_loc2_.ax,_loc2_.ay,this);
         }
         this.checkMovie();
      }
      
      public function checkMovie() : void
      {
         if(Boolean(this.info.arrowInfo) && Boolean(this.info.arrowInfo.effectId))
         {
            EffectCache.getSwfInfo(ClientConfig.getEffect(this.info.arrowInfo.effectId),this.loadComplete);
         }
      }
      
      public function destory() : void
      {
         if(this._arrowTip)
         {
            this._arrowTip.destory();
            this._arrowTip = null;
         }
         if(this._movie)
         {
            DisplayUtil.removeForParent(this._movie);
            this._movie = null;
         }
         if(Boolean(this.info.arrowInfo) && Boolean(this.info.arrowInfo.effectId))
         {
            EffectCache.cancel(ClientConfig.getEffect(this.info.arrowInfo.effectId),this.loadComplete);
         }
      }
      
      private function loadComplete(param1:SwfInfo) : void
      {
         this._movie = param1.content as MovieClip;
         this.addChild(this._movie);
         this.refresh();
      }
      
      public function refresh() : void
      {
         var _loc1_:Object = this.getArrowInfo();
         if(_loc1_)
         {
            this._arrowTip.show(_loc1_.ao,_loc1_.ax,_loc1_.ay,this);
            if(this._movie)
            {
               this._movie.x = this._arrowTip.x;
               this._movie.y = this._arrowTip.y;
            }
         }
      }
      
      public function getArrowInfo() : Object
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(Boolean(this.info.arrowInfo) && Boolean(this.info.arrowInfo.direct))
         {
            if(this.info.arrowInfo.direct == Direction.UP)
            {
               _loc3_ = 90;
               _loc1_ = this.info.x + this.info.width / 2;
               _loc2_ = this.info.y - 5;
            }
            else if(this.info.arrowInfo.direct == Direction.DOWN)
            {
               _loc3_ = 270;
               _loc1_ = this.info.x + this.info.width / 2;
               _loc2_ = this.info.y + this.info.height + 5;
            }
            else if(this.info.arrowInfo.direct == Direction.LEFT)
            {
               _loc3_ = 0;
               _loc1_ = this.info.x - 5;
               _loc2_ = this.info.y + this.info.height / 2;
            }
            else
            {
               _loc3_ = 180;
               _loc1_ = this.info.x + this.info.width + 5;
               _loc2_ = this.info.y + this.info.height / 2;
            }
            return {
               "ao":_loc3_,
               "ax":_loc1_,
               "ay":_loc2_
            };
         }
         return null;
      }
   }
}

