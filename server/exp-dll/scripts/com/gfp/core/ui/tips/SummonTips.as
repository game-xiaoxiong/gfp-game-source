package com.gfp.core.ui.tips
{
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.manager.UIManager;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class SummonTips extends BaseTips
   {
      
      private var _numSprite:Sprite;
      
      public function SummonTips(param1:*)
      {
         super(param1);
      }
      
      override public function setup() : void
      {
         mcContainer = new UI_SummonTipPanel();
         mcContainer["nickTxt"].text = this.info.nick;
         mcContainer["lvTxt"].text = this.info.lv.toString();
         mcContainer["graduationTxt"].text = this.info.gradation.toString();
         mcContainer["growTxt"].text = SummonManager.getAllGrow(this.info) + "/" + SummonManager.getMaxGrowth(this.info);
         mcContainer["classTxt"].text = SummonXMLInfo.getClassID(this.info.roleID);
         mcContainer["turnTxt"].text = this.info.isTurnBack ? "已转生" : "未转生";
         this._numSprite = this.getNumSprite(this.info.props.fightPower);
         this._numSprite.x = 87;
         this._numSprite.y = 175.45;
         mcContainer.addChild(this._numSprite);
         addChild(mcContainer);
      }
      
      private function getNumSprite(param1:uint) : Sprite
      {
         var _loc3_:DisplayObject = null;
         var _loc4_:Sprite = null;
         var _loc8_:String = null;
         var _loc2_:Number = 0;
         _loc4_ = new Sprite();
         var _loc5_:String = param1.toString();
         var _loc6_:int = _loc5_.length;
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc8_ = _loc5_.charAt(_loc7_);
            _loc3_ = UIManager.getBitmapDirect("NumberEX_Crit_" + _loc8_);
            if(_loc3_)
            {
               _loc3_.cacheAsBitmap = true;
               _loc3_.x = _loc2_;
               _loc4_.addChild(_loc3_);
               _loc2_ += _loc3_.width - 20;
            }
            _loc7_++;
         }
         return _loc4_;
      }
      
      public function get info() : SummonInfo
      {
         return _info as SummonInfo;
      }
      
      override public function hide() : void
      {
         DisplayUtil.removeForParent(this._numSprite);
         this._numSprite = null;
         super.hide();
      }
   }
}

