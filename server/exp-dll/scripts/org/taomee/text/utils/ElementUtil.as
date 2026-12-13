package org.taomee.text.utils
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.text.StyleSheet;
   import flash.text.engine.ContentElement;
   import flash.text.engine.ElementFormat;
   import flash.text.engine.GroupElement;
   import flash.text.engine.TextElement;
   import org.taomee.text.TextMix;
   import org.taomee.text.elements.IElement;
   
   public class ElementUtil
   {
      
      public function ElementUtil()
      {
         super();
      }
      
      public static function getParagraphText(param1:String) : Vector.<String>
      {
         var _loc8_:XML = null;
         param1 = StringUtil.reviseBr(param1);
         var _loc2_:Vector.<String> = new Vector.<String>();
         var _loc3_:Boolean = Boolean(XML.ignoreWhitespace);
         var _loc4_:Boolean = Boolean(XML.prettyPrinting);
         XML.ignoreWhitespace = false;
         XML.prettyPrinting = false;
         var _loc5_:XML = XML("<p>" + param1 + "</p>");
         var _loc6_:XMLList = _loc5_.children();
         var _loc7_:String = "";
         for each(_loc8_ in _loc6_)
         {
            switch(_loc8_.nodeKind())
            {
               case "element":
                  if(_loc8_.localName() == HtmlLabel.P)
                  {
                     if(_loc7_ != "")
                     {
                        _loc7_ = StringUtil.reviseText(_loc7_);
                        _loc2_.push(_loc7_);
                        _loc7_ = "";
                     }
                     _loc2_.push(StringUtil.reviseText(_loc8_.children().toXMLString()));
                  }
                  else
                  {
                     _loc7_ += _loc8_.toXMLString();
                  }
                  break;
               case "text":
                  _loc7_ += _loc8_.toXMLString();
            }
         }
         if(_loc7_ != "")
         {
            _loc7_ = StringUtil.reviseText(_loc7_);
            _loc2_.push(_loc7_);
            _loc7_ = "";
         }
         XML.ignoreWhitespace = _loc3_;
         XML.prettyPrinting = _loc4_;
         return _loc2_;
      }
      
      public static function getElementVector(param1:XML, param2:ElementFormat, param3:StyleSheet, param4:EmbedMap, param5:EventDispatcher, param6:Function) : Vector.<ContentElement>
      {
         var _loc8_:ContentElement = null;
         var _loc9_:String = null;
         var _loc7_:Vector.<ContentElement> = new Vector.<ContentElement>();
         switch(param1.nodeKind())
         {
            case "element":
               _loc9_ = param1.localName().toLocaleLowerCase();
               param2 = reviseFormat(_loc9_,param1,param2,param3);
               if(ElementLabel.hasElement(_loc9_))
               {
                  _loc8_ = getViewElement(_loc9_,param1,param2,param4,param6);
                  _loc7_.push(_loc8_);
               }
               else if(param1.hasSimpleContent())
               {
                  _loc8_ = getTextElement(_loc9_,param1,param2,param5);
                  _loc7_.push(_loc8_);
               }
               else
               {
                  _loc8_ = getGroupElement(_loc9_,param1,param2,param3,param4,param5,param6);
                  _loc7_.push(_loc8_);
               }
               break;
            case "text":
               _loc8_ = new TextElement(param1.toString(),param2);
               _loc7_.push(_loc8_);
         }
         return _loc7_;
      }
      
      private static function reviseFormat(param1:String, param2:XML, param3:ElementFormat, param4:StyleSheet) : ElementFormat
      {
         var _loc5_:Object = null;
         var _loc6_:String = null;
         param3 = FormatUtil.getElementFormat(param1,param2,param3);
         if(param4)
         {
            _loc5_ = param4.getStyle(param1);
            if(_loc5_ != null)
            {
               param3 = StyleUtil.getElementFormat(_loc5_,param3);
            }
            if(HtmlProp._class in param2)
            {
               _loc6_ = "." + String(param2.attribute("class"));
               _loc5_ = param4.getStyle(_loc6_);
               if(_loc5_ != null)
               {
                  param3 = StyleUtil.getElementFormat(_loc5_,param3);
               }
            }
         }
         return param3;
      }
      
      private static function getViewElement(param1:String, param2:XML, param3:ElementFormat, param4:EmbedMap, param5:Function) : ContentElement
      {
         var _loc6_:Class = ElementLabel.getElement(param1);
         var _loc7_:IElement = new _loc6_() as IElement;
         _loc7_.addEventListener(Event.CHANGE,param5,false,0,true);
         var _loc8_:String = param2.attribute("name").toString();
         if(param4.hasEmbed(_loc8_))
         {
            _loc7_.apply(param2,param3,param4[_loc8_]);
         }
         else
         {
            _loc7_.apply(param2,param3,TextMix.getEmbed(_loc8_));
         }
         return _loc7_.element;
      }
      
      private static function getTextElement(param1:String, param2:XML, param3:ElementFormat, param4:EventDispatcher) : ContentElement
      {
         var _loc5_:TextElement = new TextElement(param2.toString(),param3);
         if(param1 == HtmlLabel.A)
         {
            setLinkData(_loc5_,param2);
            _loc5_.eventMirror = param4;
         }
         return _loc5_;
      }
      
      private static function getGroupElement(param1:String, param2:XML, param3:ElementFormat, param4:StyleSheet, param5:EmbedMap, param6:EventDispatcher, param7:Function) : ContentElement
      {
         var _loc10_:GroupElement = null;
         var _loc8_:Vector.<ContentElement> = new Vector.<ContentElement>();
         var _loc9_:XMLList = param2.children();
         for each(param2 in _loc9_)
         {
            _loc8_ = _loc8_.concat(getElementVector(param2,param3,param4,param5,param6,param7));
         }
         _loc10_ = new GroupElement(_loc8_,param3);
         if(param1 == HtmlLabel.A)
         {
            setLinkData(_loc10_,param2);
            _loc10_.eventMirror = param6;
         }
         return _loc10_;
      }
      
      private static function setLinkData(param1:ContentElement, param2:XML) : void
      {
         param1.userData = {
            "target":String(param2.@target),
            "href":String(param2.@href)
         };
      }
   }
}

