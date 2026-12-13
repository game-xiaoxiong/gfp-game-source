package com.gfp.core.manager
{
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.TextFormatUtil;
   import org.taomee.ds.HashMap;
   
   public class MonsterHpAlertManager
   {
      
      private static var _instance:MonsterHpAlertManager;
      
      private var _monsterHpList:HashMap;
      
      public function MonsterHpAlertManager()
      {
         super();
         this._monsterHpList = new HashMap();
      }
      
      public static function get instance() : MonsterHpAlertManager
      {
         if(_instance == null)
         {
            _instance = new MonsterHpAlertManager();
         }
         return _instance;
      }
      
      public static function destroy() : void
      {
         if(_instance)
         {
            _instance.destroy();
            _instance = null;
         }
      }
      
      public function addMonster(param1:uint, param2:uint) : void
      {
         this._monsterHpList.add(param1,param2);
      }
      
      public function removeMonster(param1:uint) : void
      {
         this._monsterHpList.remove(param1);
      }
      
      public function clearList() : void
      {
         this._monsterHpList.clear();
      }
      
      public function showForMonster(param1:uint, param2:uint) : void
      {
         if(this._monsterHpList.containsKey(param1))
         {
            if(this._monsterHpList.getValue(param1) >= param2)
            {
               if(param1 == 13054)
               {
                  TextAlert.show(TextFormatUtil.getRedText(CoreLanguageDefine.MONSTERHPALERTMANAGER_CHARACTER_COLLECTION[0]));
               }
               else
               {
                  TextAlert.show(TextFormatUtil.getRedText(CoreLanguageDefine.MONSTERHPALERTMANAGER_CHARACTER_COLLECTION[1]));
               }
            }
         }
      }
      
      public function destroy() : void
      {
         this._monsterHpList.clear();
         this._monsterHpList = null;
      }
   }
}

