package com.gfp.core.buff.movie
{
   import com.gfp.core.buff.BaseBuff;
   import com.gfp.core.buff.BuffInfo;
   import com.gfp.core.buff.bitmap.BitmapBuff;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.info.fight.BuffConfigInfo;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.player.SpngPlayer;
   import org.taomee.utils.DisplayUtil;
   
   public class IconBuff extends BaseBuff
   {
      
      public static const ICON_BUFF_CENTER:int = 1;
      
      public static const ICON_BUFF_RIGHT:int = 2;
      
      public static const ICON_BUFF_LEFT:int = 3;
      
      protected var _player:SpngPlayer;
      
      private var _bitMapBuff:BitmapBuff;
      
      public function IconBuff(param1:BuffInfo, param2:Boolean = true)
      {
         super(param1,param2);
         this._player = new SpngPlayer();
         this._player.isTick = true;
      }
      
      override public function execute(param1:IActionSprite) : void
      {
         super.execute(param1);
         var _loc2_:BuffConfigInfo = SkillXMLInfo.getBuffConfigInfo(_info.id);
         if(_loc2_.isIconBuff)
         {
            this._player.setView(ClientConfig.getIconBuff(_info.view.toString()));
            this._player.y = -(_target.height + 65);
            _target.sprite.addChildAt(this._player,0);
         }
         if(Boolean(_loc2_) && _loc2_.isEffectBuff)
         {
            this.executeEffectBuff();
         }
         this.alignCenter();
      }
      
      private function executeEffectBuff() : void
      {
         this._bitMapBuff = new BitmapBuff(_info,false);
         this._bitMapBuff.execute(_target);
      }
      
      override public function setInterval(param1:int) : Boolean
      {
         if(Boolean(this._bitMapBuff) && this._bitMapBuff.setInterval(param1))
         {
            this._bitMapBuff.destroy();
            this._bitMapBuff = null;
         }
         return super.setInterval(param1);
      }
      
      override public function destroy() : void
      {
         if(this._player)
         {
            DisplayUtil.removeForParent(this._player);
            this._player.destroy();
            this._player = null;
         }
         if(this._bitMapBuff)
         {
            this._bitMapBuff.destroy();
            this._bitMapBuff = null;
         }
         super.destroy();
      }
      
      override protected function update() : void
      {
         super.update();
         this._player.position = _position;
      }
      
      override public function hide() : void
      {
         this._player.visible = false;
      }
      
      override public function show() : void
      {
         this._player.visible = true;
      }
      
      public function alignLeft() : void
      {
         this._player.x = -(25 + 30);
      }
      
      public function alignCenter() : void
      {
         this._player.x = -25;
      }
      
      public function alignRight() : void
      {
         this._player.x = 20;
      }
   }
}

