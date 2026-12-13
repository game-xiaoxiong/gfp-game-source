package com.gfp.core.ui
{
   import com.gfp.core.events.ItemLinkEvent;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.utils.TextUtil;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import flash.ui.Keyboard;
   
   public class LinkInputText extends TextField
   {
      
      public static const ON_ENTER_PRESS:String = "on_enter_press";
      
      public function LinkInputText()
      {
         this.initEvent();
         super();
      }
      
      private function initEvent() : void
      {
         addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyBoardInput);
         ItemManager.addListener(ItemLinkEvent.ITEM_LINK,this.onItemLinkHandle);
      }
      
      private function onItemLinkHandle(param1:ItemLinkEvent) : void
      {
         var _loc2_:int = param1.itemId;
         this.addLink(TextUtil.getCodeByItemId(_loc2_,0));
      }
      
      private function removeEvent() : void
      {
         removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyBoardInput);
      }
      
      override public function get text() : String
      {
         var _loc3_:String = null;
         if(super.text == "")
         {
            return "";
         }
         var _loc1_:Object = null;
         var _loc2_:String = "";
         if(super.text != "")
         {
            _loc3_ = htmlText;
            if(_loc3_.indexOf("TEXTFORMAT") == -1)
            {
               _loc3_ = "<TEXTFORMAT LEADING=\"6\">" + _loc3_ + "</TEXTFORMAT>";
            }
         }
         return _loc1_.text;
      }
      
      private function onKeyBoardInput(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.ENTER)
         {
            dispatchEvent(new Event(ON_ENTER_PRESS));
         }
      }
      
      private function addLink(param1:String) : void
      {
         htmlText += TextUtil.decode(param1);
         htmlText += "<font> </font>";
      }
   }
}

