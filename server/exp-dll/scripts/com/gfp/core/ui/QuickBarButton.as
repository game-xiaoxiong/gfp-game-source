package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.events.SkillStateEvent;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.SkillStateInfo;
   import com.gfp.core.manager.SkillStateManager;
   import com.gfp.core.utils.FilterUtil;
   import com.gfp.core.utils.KeyCodeType;
   import com.gfp.core.xmlconfig.SkillStateXMLInfo;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import org.taomee.manager.DepthManager;
   import org.taomee.utils.AlignType;
   import org.taomee.utils.DisplayUtil;
   
   public class QuickBarButton extends QuickButton
   {
      
      private var _labelMC:MovieClip;
      
      public function QuickBarButton(param1:KeyInfo, param2:int = -1, param3:Boolean = false)
      {
         var _loc4_:SkillStateInfo = null;
         super(param1,param2);
         if(param1.type == KeyCodeType.SKILL && param3)
         {
            _loc4_ = SkillStateXMLInfo.getInfo(param1.dataID);
            if(_loc4_)
            {
               this.updateStageEnabled();
               SkillStateManager.getInstance().addEventListener(SkillStateEvent.CHANGE,this.skillStateChangeHandle);
            }
         }
      }
      
      private function skillStateChangeHandle(param1:SkillStateEvent) : void
      {
         if(param1.skillID == keyInfo.dataID)
         {
            this.updateStageEnabled();
         }
      }
      
      private function updateStageEnabled() : void
      {
         var _loc1_:SkillStateInfo = SkillStateXMLInfo.getInfo(keyInfo.dataID);
         if(_loc1_)
         {
            this.filters = SkillStateManager.getInstance().getValue(keyInfo.dataID) >= _loc1_.needValue ? [] : FilterUtil.GRAY_FILTER;
         }
      }
      
      override protected function creatNameTxt() : void
      {
      }
      
      override protected function creatGrayMC() : void
      {
         _cdGray = new Shape();
         _cdGray.graphics.beginFill(0,0.6);
         _cdGray.graphics.drawRoundRect(0,0,35,35,10,10);
         _cdGray.graphics.endFill();
      }
      
      override protected function onLoad(param1:SwfInfo) : void
      {
         super.onLoad(param1);
         DepthManager.bringToTop(this._labelMC);
         _icon.width = 32;
         _icon.height = 32;
         DisplayUtil.align(_icon,new Rectangle(0,0,_width,_height),AlignType.MIDDLE_CENTER);
      }
      
      override public function setBackground(param1:Sprite, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         if(param1)
         {
            _bg = param1;
            _bg.cacheAsBitmap = true;
            addChildAt(_bg,0);
            width = _bg["background"].width;
            height = _bg["background"].height;
            _txtNum = param1["num_tf"];
            this._labelMC = param1["labelMC"];
            _loc3_ = this._labelMC.totalFrames;
            _loc4_ = "_" + _keyName.toLocaleLowerCase();
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               if((this._labelMC.currentLabels[_loc5_] as FrameLabel).name == _loc4_)
               {
                  this._labelMC.gotoAndStop(_loc5_ + 1);
                  this._labelMC.visible = true;
                  return;
               }
               _loc5_++;
            }
            this._labelMC.gotoAndStop(1);
            this._labelMC.visible = false;
         }
      }
      
      override public function destroy() : void
      {
         SkillStateManager.getInstance().removeEventListener(SkillStateEvent.CHANGE,this.skillStateChangeHandle);
         super.destroy();
      }
   }
}

