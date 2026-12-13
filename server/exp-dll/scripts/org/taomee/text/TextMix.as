package org.taomee.text
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.StyleSheet;
   import flash.text.engine.ContentElement;
   import flash.text.engine.ElementFormat;
   import flash.text.engine.FontDescription;
   import flash.text.engine.GroupElement;
   import flash.text.engine.TextBlock;
   import flash.text.engine.TextLine;
   import flash.text.engine.TextLineMirrorRegion;
   import flash.ui.Mouse;
   import flash.ui.MouseCursor;
   import org.taomee.text.elements.*;
   import org.taomee.text.utils.ElementLabel;
   import org.taomee.text.utils.ElementUtil;
   import org.taomee.text.utils.EmbedMap;
   import org.taomee.text.utils.StringUtil;
   import org.taomee.text.utils.StyleUtil;
   
   public class TextMix extends Sprite
   {
      
      private static var _globalEmbedMap:EmbedMap = new EmbedMap();
      
      public var maxParagraph:uint = 50;
      
      private var _embedMap:EmbedMap = new EmbedMap();
      
      private var _width:Number = 0;
      
      private var _elementFormat:ElementFormat = new ElementFormat();
      
      private var _styleSheet:StyleSheet;
      
      private var _leading:int = 2;
      
      private var _paragraphs:Vector.<Paragraph> = new Vector.<Paragraph>();
      
      private var _contentWidth:Number = 0;
      
      private var _contentHeight:Number = 0;
      
      private var _eventMirror:EventDispatcher = new EventDispatcher();
      
      private var _isReseting:Boolean;
      
      private var _viewRect:Rectangle = new Rectangle();
      
      private var _viewRectEnabled:Boolean;
      
      public function TextMix(param1:Number = 100)
      {
         super();
         this._width = param1;
         this._eventMirror.addEventListener(MouseEvent.CLICK,this.onElementClick);
         this._eventMirror.addEventListener(MouseEvent.MOUSE_OUT,this.onElementMouseOut);
         this._eventMirror.addEventListener(MouseEvent.MOUSE_OVER,this.onElementMouseOver);
      }
      
      public static function addElement(param1:String, param2:Class) : void
      {
         ElementLabel.addElement(param1,param2);
      }
      
      public static function removeElement(param1:String) : void
      {
         ElementLabel.removeElement(param1);
      }
      
      public static function getElement(param1:String) : Class
      {
         return ElementLabel.getElement(param1);
      }
      
      public static function addEmbed(param1:String, param2:Object) : void
      {
         _globalEmbedMap.addEmbed(param1,param2);
      }
      
      public static function removeEmbed(param1:String) : void
      {
         _globalEmbedMap.removeEmbed(param1);
      }
      
      public static function getEmbed(param1:String) : Class
      {
         return _globalEmbedMap.getEmbed(param1);
      }
      
      public static function clearEmbed() : void
      {
         return _globalEmbedMap.clear();
      }
      
      public function dispose() : void
      {
         var _loc1_:Paragraph = null;
         this._eventMirror.removeEventListener(MouseEvent.CLICK,this.onElementClick);
         this._eventMirror.removeEventListener(MouseEvent.MOUSE_OUT,this.onElementMouseOut);
         this._eventMirror.removeEventListener(MouseEvent.MOUSE_OVER,this.onElementMouseOver);
         this._eventMirror = null;
         this._embedMap = null;
         this._elementFormat = null;
         this._styleSheet = null;
         for each(_loc1_ in this._paragraphs)
         {
            _loc1_.dispose();
         }
         this._paragraphs = null;
      }
      
      public function get paragraphNum() : uint
      {
         return this._paragraphs.length;
      }
      
      public function get contentWidth() : Number
      {
         return this._contentWidth;
      }
      
      public function get contentHeight() : Number
      {
         return this._contentHeight + this._leading;
      }
      
      public function set viewRectEnabled(param1:Boolean) : void
      {
         this._viewRectEnabled = param1;
         if(this._viewRectEnabled)
         {
            scrollRect = this._viewRect;
         }
         else
         {
            scrollRect = null;
         }
      }
      
      public function setViewRect(param1:Number, param2:Number) : void
      {
         if(param1 != this._viewRect.width || param2 != this._viewRect.height)
         {
            this._viewRect.width = param1;
            this._viewRect.height = param2;
            if(this._viewRectEnabled)
            {
               scrollRect = this._viewRect;
            }
         }
      }
      
      public function set viewWidth(param1:Number) : void
      {
         if(param1 != this._viewRect.width)
         {
            this._viewRect.width = param1;
            if(this._viewRectEnabled)
            {
               scrollRect = this._viewRect;
            }
         }
      }
      
      public function set viewHeight(param1:Number) : void
      {
         if(param1 != this._viewRect.height)
         {
            this._viewRect.height = param1;
            if(this._viewRectEnabled)
            {
               scrollRect = this._viewRect;
            }
         }
      }
      
      public function set scrollH(param1:int) : void
      {
         if(param1 != this._viewRect.y)
         {
            this._viewRect.y = param1;
            if(this._viewRectEnabled)
            {
               scrollRect = this._viewRect;
            }
         }
      }
      
      public function set scrollV(param1:int) : void
      {
         if(param1 != this._viewRect.x)
         {
            this._viewRect.x = param1;
            if(this._viewRectEnabled)
            {
               scrollRect = this._viewRect;
            }
         }
      }
      
      public function get text() : String
      {
         var _loc2_:Paragraph = null;
         var _loc1_:String = "";
         for each(_loc2_ in this._paragraphs)
         {
            _loc1_ += StringUtil.enterToBr(_loc2_.text);
         }
         return _loc1_;
      }
      
      public function set text(param1:String) : void
      {
         var _loc3_:String = null;
         this._paragraphs.length = 0;
         if(param1 == null || param1 == "")
         {
            this.clearChildren();
            return;
         }
         var _loc2_:Vector.<String> = ElementUtil.getParagraphText(param1);
         if(_loc2_.length > this.maxParagraph)
         {
            _loc2_ = _loc2_.splice(0,_loc2_.length - this.maxParagraph);
         }
         for each(_loc3_ in _loc2_)
         {
            this._paragraphs.push(this.getParagraph(_loc3_));
         }
         this.invalidateReset();
      }
      
      public function appendText(param1:String) : void
      {
         var _loc2_:Vector.<String> = null;
         var _loc3_:String = null;
         var _loc4_:Paragraph = null;
         if(param1 != "" && param1 != null)
         {
            _loc2_ = ElementUtil.getParagraphText(param1);
            for each(_loc3_ in _loc2_)
            {
               _loc4_ = this.getParagraph(_loc3_);
               this._paragraphs.push(_loc4_);
               this.createTextLine(_loc4_);
            }
            this.removeParagraphByAppend();
            this.invalidateLayout();
         }
      }
      
      override public function get width() : Number
      {
         return this._width;
      }
      
      override public function set width(param1:Number) : void
      {
         if(this._width != param1)
         {
            this._width = param1;
            this.invalidateReset();
         }
      }
      
      public function get styleSheet() : StyleSheet
      {
         return this._styleSheet;
      }
      
      public function set styleSheet(param1:StyleSheet) : void
      {
         var _loc2_:Object = null;
         if(param1)
         {
            this._styleSheet = param1;
            if(this._styleSheet)
            {
               _loc2_ = this.styleSheet.getStyle("*");
               if(_loc2_ != null)
               {
                  this._elementFormat = StyleUtil.getElementFormat(_loc2_,this._elementFormat);
               }
            }
            this.invalidateReset();
         }
      }
      
      public function set leading(param1:int) : void
      {
         if(this._leading != param1)
         {
            this._leading = param1;
            this.invalidateLayout();
         }
      }
      
      public function set textColor(param1:uint) : void
      {
         if(param1 != this._elementFormat.color)
         {
            this._elementFormat.color = param1;
            this.invalidateReset();
         }
      }
      
      public function set fontFamily(param1:String) : void
      {
         var _loc2_:FontDescription = null;
         if(param1 != this._elementFormat.fontDescription.fontName)
         {
            _loc2_ = this._elementFormat.fontDescription.clone();
            _loc2_.fontName = param1;
            this._elementFormat.fontDescription = _loc2_;
            this.invalidateReset();
         }
      }
      
      public function set fontSize(param1:Number) : void
      {
         if(param1 != this._elementFormat.fontSize)
         {
            this._elementFormat.fontSize = param1;
            this.invalidateReset();
         }
      }
      
      private function getParagraph(param1:String) : Paragraph
      {
         var _loc7_:XML = null;
         var _loc2_:Paragraph = new Paragraph();
         _loc2_.text = "<p>" + param1 + "</p>";
         var _loc3_:Boolean = Boolean(XML.ignoreWhitespace);
         XML.ignoreWhitespace = false;
         var _loc4_:XML = XML(_loc2_.text);
         var _loc5_:Vector.<ContentElement> = new Vector.<ContentElement>();
         var _loc6_:XMLList = _loc4_.children();
         for each(_loc7_ in _loc6_)
         {
            _loc5_ = _loc5_.concat(ElementUtil.getElementVector(_loc7_,this._elementFormat,this._styleSheet,this._embedMap,this._eventMirror,this.onElementChange));
         }
         XML.ignoreWhitespace = _loc3_;
         _loc2_.textBlock = new TextBlock();
         _loc2_.textBlock.content = new GroupElement(_loc5_);
         return _loc2_;
      }
      
      private function removeParagraphByAppend() : void
      {
         var _loc1_:Vector.<Paragraph> = null;
         var _loc2_:Paragraph = null;
         if(this._paragraphs.length > this.maxParagraph)
         {
            _loc1_ = this._paragraphs.splice(0,this._paragraphs.length - this.maxParagraph);
            for each(_loc2_ in _loc1_)
            {
               _loc2_.dispose();
            }
            _loc1_ = null;
         }
      }
      
      private function resetTextLine() : void
      {
         var _loc1_:Paragraph = null;
         this.clearChildren();
         for each(_loc1_ in this._paragraphs)
         {
            this.createTextLine(_loc1_);
         }
         dispatchEvent(new Event(Event.RESIZE));
      }
      
      private function createTextLine(param1:Paragraph) : void
      {
         param1.textLines = new Vector.<TextLine>();
         var _loc2_:TextLine = param1.textBlock.createTextLine(null,this._width);
         while(_loc2_)
         {
            param1.textLines.push(_loc2_);
            addChild(_loc2_);
            this._contentHeight += _loc2_.height + this._leading;
            _loc2_.y = this._contentHeight;
            this._contentWidth = Math.max(this._contentWidth,_loc2_.width);
            _loc2_ = param1.textBlock.createTextLine(_loc2_,this._width);
         }
      }
      
      private function layoutTextLine() : void
      {
         var _loc1_:TextLine = null;
         this._contentHeight = 0;
         this._contentWidth = 0;
         var _loc2_:int = 0;
         while(_loc2_ < numChildren)
         {
            _loc1_ = getChildAt(_loc2_) as TextLine;
            this._contentHeight += _loc1_.height + this._leading;
            _loc1_.y = this._contentHeight;
            this._contentWidth = Math.max(this._contentWidth,_loc1_.width);
            _loc2_++;
         }
         dispatchEvent(new Event(Event.RESIZE));
      }
      
      private function clearChildren() : void
      {
         while(numChildren)
         {
            removeChildAt(0);
         }
         this._contentHeight = 0;
         this._contentWidth = 0;
      }
      
      private function onElementClick(param1:MouseEvent) : void
      {
         var _loc3_:TextLineMirrorRegion = null;
         var _loc5_:TextLineMirrorRegion = null;
         var _loc6_:* = undefined;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc2_:TextLine = param1.target as TextLine;
         var _loc4_:Vector.<TextLineMirrorRegion> = _loc2_.mirrorRegions;
         for each(_loc5_ in _loc4_)
         {
            if(_loc5_.bounds.contains(param1.localX,param1.localY))
            {
               _loc3_ = _loc5_;
               break;
            }
         }
         if(_loc3_ != null)
         {
            _loc6_ = _loc3_.element.userData;
            if(_loc6_ != null && _loc6_ != "")
            {
               _loc7_ = _loc6_.href;
               if(_loc7_.substring(0,6) == "event:")
               {
                  dispatchEvent(new TextEvent(TextEvent.LINK,false,false,_loc7_.substring(6)));
               }
               else
               {
                  _loc8_ = _loc6_.target;
                  if(_loc8_ == null || _loc8_ == "")
                  {
                     _loc8_ = "_blank";
                  }
                  navigateToURL(new URLRequest(_loc7_),_loc8_);
               }
            }
         }
      }
      
      private function onElementMouseOver(param1:MouseEvent) : void
      {
         Mouse.cursor = MouseCursor.BUTTON;
      }
      
      private function onElementMouseOut(param1:MouseEvent) : void
      {
         Mouse.cursor = MouseCursor.AUTO;
      }
      
      public function addEmbed(param1:String, param2:Object) : void
      {
         this._embedMap.addEmbed(param1,param2);
      }
      
      public function removeEmbed(param1:String) : void
      {
         this._embedMap.removeEmbed(param1);
      }
      
      public function getEmbed(param1:String) : Class
      {
         return this._embedMap.getEmbed(param1);
      }
      
      public function clearEmbed() : void
      {
         return this._embedMap.clear();
      }
      
      protected function invalidateReset() : void
      {
         this._isReseting = true;
         addEventListener(Event.ENTER_FRAME,this.onInvalidateReset);
      }
      
      protected function onInvalidateReset(param1:Event) : void
      {
         removeEventListener(Event.ENTER_FRAME,this.onInvalidateReset);
         this.resetTextLine();
         this._isReseting = false;
      }
      
      private function onElementChange(param1:Event) : void
      {
         this.invalidateLayout();
      }
      
      protected function invalidateLayout() : void
      {
         if(this._isReseting == false)
         {
            addEventListener(Event.ENTER_FRAME,this.onInvalidateLayout);
         }
      }
      
      protected function onInvalidateLayout(param1:Event) : void
      {
         removeEventListener(Event.ENTER_FRAME,this.onInvalidateLayout);
         this.layoutTextLine();
      }
   }
}

