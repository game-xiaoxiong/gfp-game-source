package com.gfp.module.app.bag
{
   import com.gfp.core.behavior.NicknameBehavior;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.MainManager;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import flash.ui.Keyboard;
   import flash.utils.ByteArray;
   import org.taomee.manager.ToolTipManager;
   import org.taomee.utils.StringUtil;
   
   public class ChangeNickName
   {
      
      private var chNickBtn:SimpleButton;
      
      private var chNickTagBtn:SimpleButton;
      
      private var nickTxt:TextField;
      
      public function ChangeNickName()
      {
         super();
      }
      
      public function init(mc:Sprite) : void
      {
         this.nickTxt = mc["name_txt"];
         this.nickTxt.text = MainManager.actorInfo.nick;
         this.nickTxt.selectable = true;
         this.nickTxt.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         this.chNickBtn = mc["chNickBtn"] as SimpleButton;
         this.chNickTagBtn = mc["chNickTagBtn"] as SimpleButton;
         this.chNickTagBtn.visible = false;
         this.chNickBtn.addEventListener(MouseEvent.CLICK,this.onChangeTag);
         ToolTipManager.add(this.chNickBtn,"修改昵称");
         ToolTipManager.add(this.chNickTagBtn,"修改昵称");
      }
      
      private function onChangeTag(e:MouseEvent) : void
      {
         this.chNickTagBtn.visible = true;
         this.chNickBtn.visible = false;
         this.nickTxt.type = TextFieldType.INPUT;
         this.nickTxt.background = true;
         this.nickTxt.textColor = 3355443;
         this.chNickTagBtn.addEventListener(MouseEvent.CLICK,this.onChangeName);
      }
      
      private function onKeyDown(e:KeyboardEvent) : void
      {
         if(e.keyCode == Keyboard.ENTER)
         {
            this.changeName();
         }
      }
      
      private function onBadName(e:Event) : void
      {
         this.nickTxt.text = MainManager.actorInfo.nick;
      }
      
      private function onChangeName(e:MouseEvent) : void
      {
         this.changeName();
      }
      
      private function changeName() : void
      {
         this.nickTxt.text = StringUtil.trim(this.nickTxt.text);
         if(this.nickTxt.text == "")
         {
            return;
         }
         if(this.checkNickLength())
         {
            this.onChangeTag(null);
            return;
         }
         this.chNickTagBtn.visible = false;
         this.chNickBtn.visible = true;
         this.nickTxt.type = TextFieldType.DYNAMIC;
         this.nickTxt.background = false;
         if(this.nickTxt.text == MainManager.actorInfo.nick)
         {
            return;
         }
         MainManager.actorModel.execBehavior(new NicknameBehavior(this.nickTxt.text));
      }
      
      private function checkNickLength() : Boolean
      {
         var bToLong:Boolean = false;
         var nickByte:ByteArray = new ByteArray();
         nickByte.writeUTFBytes(this.nickTxt.text);
         if(nickByte.length > 15)
         {
            this.nickTxt.text = StringUtil.trim(this.nickTxt.text);
            this.nickTxt.type = TextFieldType.DYNAMIC;
            this.nickTxt.setSelection(0,1);
            AlertManager.showSimpleAlarm("输入的文字太长了",this.onReceive);
            bToLong = true;
         }
         return bToLong;
      }
      
      private function onReceive() : void
      {
         this.nickTxt.type = TextFieldType.INPUT;
      }
      
      private function onTxtChange(e:Event) : void
      {
         if(this.checkNickLength())
         {
            return;
         }
      }
      
      public function destory() : void
      {
         this.chNickTagBtn.visible = false;
         this.chNickBtn.visible = true;
         this.nickTxt.type = TextFieldType.DYNAMIC;
         this.nickTxt.background = false;
      }
      
      public function update() : void
      {
         this.nickTxt.text = MainManager.actorInfo.nick;
         this.chNickTagBtn.visible = false;
         this.chNickBtn.visible = true;
         this.nickTxt.type = TextFieldType.DYNAMIC;
         this.nickTxt.background = false;
      }
   }
}

