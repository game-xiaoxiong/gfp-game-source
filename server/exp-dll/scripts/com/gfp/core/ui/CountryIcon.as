package com.gfp.core.ui
{
   import com.gfp.core.manager.UIManager;
   import flash.display.Sprite;
   import flash.utils.getDefinitionByName;
   import org.taomee.utils.DisplayUtil;
   
   public class CountryIcon extends Sprite
   {
      
      private var _countryId:int;
      
      private var _score:int;
      
      private var _userId:int;
      
      private var _createTime:int;
      
      private var _back:Sprite;
      
      private const NAMES:Array = ["UI_SanGuoWei","UI_SanGuoShu","UI_SanGuoWu"];
      
      public function CountryIcon(param1:int, param2:int)
      {
         super();
         this._userId = param1;
         this._createTime = param2;
      }
      
      public function setValue(param1:int, param2:int) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         this._countryId = param1;
         this._score = param2;
         if(this._back)
         {
            DisplayUtil.removeForParent(this._back);
         }
         if(this._countryId >= 0 && this._countryId <= 2)
         {
            _loc3_ = this.NAMES[this._countryId];
            _loc4_ = int(getDefinitionByName("com.gfp.app.manager.SanGuoSystemManager").getInstance().getGuanMingIndex(this._score,this._userId,this._createTime,this._countryId));
            this._back = UIManager.getSprite(_loc3_ + _loc4_);
            this._back.y = -6;
            addChild(this._back);
         }
      }
   }
}

