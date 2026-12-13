package com.mmc.styles
{
   import com.mmc.styles.mee.AutoCompleteStyle;
   import com.mmc.styles.mee.BaseButtonStyle;
   import com.mmc.styles.mee.BaseLayoutPaneStyle;
   import com.mmc.styles.mee.BaseScrollPaneStyle;
   import com.mmc.styles.mee.ButtonStyle;
   import com.mmc.styles.mee.CarouselItemRendererStyle;
   import com.mmc.styles.mee.CarouselStyle;
   import com.mmc.styles.mee.CheckBoxStyle;
   import com.mmc.styles.mee.ColorPickerStyle;
   import com.mmc.styles.mee.ComboBoxStyle;
   import com.mmc.styles.mee.DataGridStyle;
   import com.mmc.styles.mee.GlobalStyle;
   import com.mmc.styles.mee.HeaderRendererStyle;
   import com.mmc.styles.mee.IndeterminateBarStyle;
   import com.mmc.styles.mee.ItemRendererStyle;
   import com.mmc.styles.mee.LabelButtonStyle;
   import com.mmc.styles.mee.LabelStyle;
   import com.mmc.styles.mee.ListStyle;
   import com.mmc.styles.mee.MenuBarStyle;
   import com.mmc.styles.mee.MenuButtonRowStyle;
   import com.mmc.styles.mee.MenuButtonStyle;
   import com.mmc.styles.mee.MenuItemRendererStyle;
   import com.mmc.styles.mee.MenuStyle;
   import com.mmc.styles.mee.NumericStepperStyle;
   import com.mmc.styles.mee.ProgressBarStyle;
   import com.mmc.styles.mee.RadioButtonStyle;
   import com.mmc.styles.mee.ScrollBarStyle;
   import com.mmc.styles.mee.ScrollPaneStyle;
   import com.mmc.styles.mee.SelectableListStyle;
   import com.mmc.styles.mee.SliderStyle;
   import com.mmc.styles.mee.TabBarStyle;
   import com.mmc.styles.mee.TabButtonStyle;
   import com.mmc.styles.mee.TextAreaStyle;
   import com.mmc.styles.mee.TextInputStyle;
   import com.mmc.styles.mee.TileListStyle;
   import com.mmc.styles.mee.TreeItemRendererStyle;
   import com.mmc.styles.mee.UIComponentStyle;
   import com.mmc.styles.mee.UIScrollBarStyle;
   import com.mmc.styles.mee.dot.DownArrowButtonStyle;
   import com.mmc.styles.mee.dot.DropdownStyle;
   import com.mmc.styles.mee.dot.ThumbStyle;
   import com.mmc.styles.mee.dot.TrackStyle;
   import com.mmc.styles.mee.dot.UpArrowButtonStyle;
   
   public class InitStyles
   {
      
      public function InitStyles()
      {
         super();
      }
      
      public static function setup() : void
      {
         StyleManager.addStyleDeclaration("global",new GlobalStyle());
         StyleManager.addStyleDeclaration("UIComponent",new UIComponentStyle());
         StyleManager.addStyleDeclaration("AutoComplete",new AutoCompleteStyle());
         StyleManager.addStyleDeclaration("BaseButton",new BaseButtonStyle());
         StyleManager.addStyleDeclaration("BaseLayoutPane",new BaseLayoutPaneStyle());
         StyleManager.addStyleDeclaration("BaseScrollPane",new BaseScrollPaneStyle());
         StyleManager.addStyleDeclaration("Button",new ButtonStyle());
         StyleManager.addStyleDeclaration("CarouselItemRenderer",new CarouselItemRendererStyle());
         StyleManager.addStyleDeclaration("Carousel",new CarouselStyle());
         StyleManager.addStyleDeclaration("ItemRenderer",new ItemRendererStyle());
         StyleManager.addStyleDeclaration("CheckBox",new CheckBoxStyle());
         StyleManager.addStyleDeclaration("ColorPicker",new ColorPickerStyle());
         StyleManager.addStyleDeclaration("ComboBox",new ComboBoxStyle());
         StyleManager.addStyleDeclaration("DataGrid",new DataGridStyle());
         StyleManager.addStyleDeclaration("HeaderRenderer",new HeaderRendererStyle());
         StyleManager.addStyleDeclaration("IndeterminateBar",new IndeterminateBarStyle());
         StyleManager.addStyleDeclaration("LabelButton",new LabelButtonStyle());
         StyleManager.addStyleDeclaration("Label",new LabelStyle());
         StyleManager.addStyleDeclaration("List",new ListStyle());
         StyleManager.addStyleDeclaration("MenuBar",new MenuBarStyle());
         StyleManager.addStyleDeclaration("MenuButtonRow",new MenuButtonRowStyle());
         StyleManager.addStyleDeclaration("MenuButton",new MenuButtonStyle());
         StyleManager.addStyleDeclaration("MenuItemRenderer",new MenuItemRendererStyle());
         StyleManager.addStyleDeclaration("Menu",new MenuStyle());
         StyleManager.addStyleDeclaration("NumericStepper",new NumericStepperStyle());
         StyleManager.addStyleDeclaration("ProgressBar",new ProgressBarStyle());
         StyleManager.addStyleDeclaration("RadioButton",new RadioButtonStyle());
         StyleManager.addStyleDeclaration("ScrollBar",new ScrollBarStyle());
         StyleManager.addStyleDeclaration("ScrollPane",new ScrollPaneStyle());
         StyleManager.addStyleDeclaration("SelectableList",new SelectableListStyle());
         StyleManager.addStyleDeclaration("Slider",new SliderStyle());
         StyleManager.addStyleDeclaration("TabBar",new TabBarStyle());
         StyleManager.addStyleDeclaration("TabButton",new TabButtonStyle());
         StyleManager.addStyleDeclaration("TextArea",new TextAreaStyle());
         StyleManager.addStyleDeclaration("TextInput",new TextInputStyle());
         StyleManager.addStyleDeclaration("TileList",new TileListStyle());
         StyleManager.addStyleDeclaration("TreeItemRenderer",new TreeItemRendererStyle());
         StyleManager.addStyleDeclaration("UIScrollBar",new UIScrollBarStyle());
         StyleManager.setStyleDeclaration(".dropdown",new DropdownStyle());
         StyleManager.setStyleDeclaration(".downArrowButton",new DownArrowButtonStyle());
         StyleManager.setStyleDeclaration(".upArrowButton",new UpArrowButtonStyle());
         StyleManager.setStyleDeclaration(".track",new TrackStyle());
         StyleManager.setStyleDeclaration(".thumb",new ThumbStyle());
      }
   }
}

