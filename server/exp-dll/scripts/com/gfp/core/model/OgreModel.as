package com.gfp.core.model
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.MonsterDialogXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.utils.SpriteType;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class OgreModel extends UserModel
   {
      
      private var _timeoutCode:uint;
      
      public function OgreModel(param1:UserInfo)
      {
         super(param1);
         _spriteType = SpriteType.OGRE;
      }
      
      public function setOgreNicStyle() : void
      {
         var _loc1_:int = RoleXMLInfo.getFlag(info.roleType);
         if(_loc1_ == 1)
         {
            setNicStyle(16711680);
         }
         else if(_loc1_ == 2)
         {
            setNicStyle(13369548);
            if(info.roleType == 11211)
            {
               setNicStyle(65280);
            }
         }
         if(!ClientConfig.isRelease())
         {
            setNickText(info.roleType + " Lv." + info.lv + info.nick,false);
         }
         if(info.roleType == 11347)
         {
            hideBloodBar();
            setNickText("",false);
         }
      }
      
      public function showDialog(param1:uint) : void
      {
         var _loc2_:String = MonsterDialogXMLInfo.getDialog(_info.roleType,param1);
         if(_loc2_ != "")
         {
            showBox(_loc2_);
            this._timeoutCode = setTimeout(this.hideBox,3000);
         }
      }
      
      public function hideBox() : void
      {
         this._timeoutCode = 0;
         if(_dialogBox)
         {
            _dialogBox.destroy();
            _dialogBox = null;
         }
      }
      
      override public function destroy() : void
      {
         if(this._timeoutCode != 0)
         {
            clearTimeout(this._timeoutCode);
            this._timeoutCode = 0;
         }
         super.destroy();
      }
   }
}

