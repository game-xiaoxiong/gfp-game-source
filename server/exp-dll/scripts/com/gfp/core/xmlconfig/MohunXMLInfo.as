package com.gfp.core.xmlconfig
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.MohunLevelInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.utils.XmlLoaderHelper;
   import com.taomee.plugins.versionManager.TaomeeVersionManager;
   
   public class MohunXMLInfo
   {
      
      public static var isLoaded:Boolean;
      
      public static var isLoading:Boolean;
      
      private static var _source:Vector.<MohunLevelInfo>;
      
      private static var _callBack:Function;
      
      public function MohunXMLInfo()
      {
         super();
      }
      
      public static function setup(param1:Function = null) : void
      {
         _callBack = param1;
         var _loc2_:XmlLoaderHelper = new XmlLoaderHelper();
         var _loc3_:String = TaomeeVersionManager.getInstance().getVerURLByNameSpace(ClientConfig.getResPath("xml/mohun.xml"));
         _loc2_.load(_loc3_,loadComplete);
         isLoading = true;
      }
      
      private static function loadComplete(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc4_:MohunLevelInfo = null;
         isLoaded = true;
         isLoading = false;
         _source = new Vector.<MohunLevelInfo>();
         var _loc2_:XMLList = param1.Level;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = parseMohunInfo(_loc3_);
            _source.push(_loc4_);
         }
         if(_callBack != null)
         {
            _callBack();
            _callBack = null;
         }
      }
      
      public static function getLevelInfo(param1:int) : MohunLevelInfo
      {
         var _loc2_:MohunLevelInfo = null;
         for each(_loc2_ in _source)
         {
            if(_loc2_.level == param1 && _loc2_.isTurnBack == MainManager.actorInfo.isTurnBack)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private static function parseMohunInfo(param1:XML) : MohunLevelInfo
      {
         var _loc2_:MohunLevelInfo = new MohunLevelInfo();
         _loc2_.level = int(param1.@StartLevel);
         _loc2_.isTurnBack = param1.@Rcn.toString() == "1";
         _loc2_.maxAtk = int(param1.@MaxAtk);
         _loc2_.maxDef = int(param1.@MaxDef);
         _loc2_.maxDodge = int(param1.@MaxDodge);
         _loc2_.maxCrit = int(param1.@MaxCrit);
         _loc2_.maxHP = int(param1.@MaxHP);
         _loc2_.maxMP = int(param1.@MaxMP);
         _loc2_.maxHit = int(param1.@MaxHit);
         return _loc2_;
      }
   }
}

