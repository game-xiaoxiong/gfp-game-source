package org.taomee.player.utils
{
   import flash.display.BitmapData;
   import flash.system.ApplicationDomain;
   import flash.utils.Dictionary;
   import org.taomee.player.data.FrameInfo;
   import org.taomee.player.data.SheetInfo;
   import org.taomee.player.data.ValidFrameInfo;
   
   public class SheetUtil
   {
      
      public function SheetUtil()
      {
         super();
      }
      
      public static function makeSheetMap(param1:ApplicationDomain) : Dictionary
      {
         var _loc5_:SheetInfo = null;
         var _loc2_:Object = getFrameData(param1);
         if(_loc2_ == null)
         {
            return null;
         }
         if(_loc2_.vec == null)
         {
            return null;
         }
         var _loc3_:Vector.<SheetInfo> = getSheetVec(_loc2_.vec);
         var _loc4_:Dictionary = new Dictionary();
         for each(_loc5_ in _loc3_)
         {
            _loc4_[_loc5_.id] = makeFrameVec(param1,_loc5_);
         }
         return _loc4_;
      }
      
      public static function makeFrameVec(param1:ApplicationDomain, param2:SheetInfo) : Vector.<FrameInfo>
      {
         var _loc4_:FrameInfo = null;
         var _loc9_:ValidFrameInfo = null;
         var _loc10_:BitmapData = null;
         var _loc3_:Vector.<FrameInfo> = new Vector.<FrameInfo>(param2.totalFrames,true);
         var _loc5_:Dictionary = new Dictionary();
         var _loc6_:Dictionary = param2.frames;
         var _loc7_:uint = param2.totalFrames;
         var _loc8_:uint = 0;
         while(_loc8_ < _loc7_)
         {
            _loc4_ = null;
            _loc9_ = _loc6_[_loc8_];
            if(_loc9_ != null)
            {
               _loc4_ = new FrameInfo();
               if(_loc9_.index in _loc5_)
               {
                  _loc4_.data = _loc5_[_loc9_.index];
               }
               else
               {
                  _loc10_ = getBitmapData(param1,"Frame_" + _loc9_.index.toString());
                  _loc5_[_loc9_.index] = _loc10_;
                  _loc4_.data = _loc10_;
               }
               _loc4_.x = _loc9_.x;
               _loc4_.y = _loc9_.y;
            }
            if(_loc4_ == null && _loc8_ > 0)
            {
               _loc3_[_loc8_] = _loc3_[_loc8_ - 1];
            }
            else
            {
               _loc3_[_loc8_] = _loc4_;
            }
            _loc8_++;
         }
         _loc6_ = null;
         _loc5_ = null;
         return _loc3_;
      }
      
      public static function getSheetVec(param1:Vector.<int>) : Vector.<SheetInfo>
      {
         var _loc5_:SheetInfo = null;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:ValidFrameInfo = null;
         var _loc9_:uint = 0;
         var _loc2_:Vector.<SheetInfo> = new Vector.<SheetInfo>();
         var _loc3_:uint = 0;
         var _loc4_:uint = param1.length;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = new SheetInfo();
            _loc5_.id = param1[_loc3_++];
            _loc5_.totalFrames = param1[_loc3_++];
            _loc6_ = uint(param1[_loc3_++]);
            _loc5_.frames = new Dictionary();
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc8_ = new ValidFrameInfo();
               _loc9_ = uint(param1[_loc3_++]);
               _loc8_.index = param1[_loc3_++];
               _loc8_.x = param1[_loc3_++];
               _loc8_.y = param1[_loc3_++];
               _loc5_.frames[_loc9_] = _loc8_;
               _loc7_++;
            }
            _loc2_.push(_loc5_);
         }
         return _loc2_;
      }
      
      private static function getBitmapData(param1:ApplicationDomain, param2:String) : BitmapData
      {
         var bmd:BitmapData = null;
         var classReference:Class = null;
         var domain:ApplicationDomain = param1;
         var name:String = param2;
         try
         {
            classReference = domain.getDefinition(name) as Class;
            bmd = new classReference(0,0) as BitmapData;
         }
         catch(e:Error)
         {
            trace("getBitmapData error:" + e.toString());
         }
         return bmd;
      }
      
      private static function getFrameData(param1:ApplicationDomain) : Object
      {
         var classReference:Class = null;
         var domain:ApplicationDomain = param1;
         try
         {
            classReference = domain.getDefinition("FrameData") as Class;
         }
         catch(e:Error)
         {
            trace("getFrameData error:" + e.toString());
         }
         if(classReference == null)
         {
            return null;
         }
         return new classReference();
      }
   }
}

