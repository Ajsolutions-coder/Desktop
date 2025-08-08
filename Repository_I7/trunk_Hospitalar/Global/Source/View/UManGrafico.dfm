object frmManGrafico: TfrmManGrafico
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Gr'#225'fico'
  ClientHeight = 642
  ClientWidth = 1203
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object dbchtGrafico: TDBChart
    Left = 0
    Top = 70
    Width = 1203
    Height = 572
    BackImage.Inside = True
    Border.Color = clDefault
    Gradient.Colors = <
      item
        Color = clSilver
        Transparency = 100
      end
      item
        Color = clWhite
        Offset = 1.000000000000000000
      end>
    Gradient.EndColor = clWhite
    Gradient.StartColor = clSilver
    Gradient.SubGradient.Transparency = 42
    Gradient.Visible = True
    LeftWall.AutoHide = True
    MarginBottom = 5
    MarginLeft = 0
    MarginRight = 0
    MarginTop = 0
    PrintProportional = False
    ScrollMouseButton = mbLeft
    SubTitle.Font.Color = clNavy
    SubTitle.Text.Strings = (
      'filtros e subtitulos')
    Title.Font.Color = clBlack
    Title.Font.Height = -20
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'TITULO DO GRAFICO')
    BottomAxis.LogarithmicBase = 2.718281828459050000
    BottomAxis.Visible = False
    Chart3DPercent = 22
    Legend.Alignment = laLeft
    Legend.CheckBoxesStyle = cbsRadio
    Legend.HorizMargin = 69
    Legend.LegendStyle = lsValues
    Legend.Symbol.Pen.Color = clDefault
    Legend.TextStyle = ltsPlain
    Legend.TopPos = 50
    Panning.MouseWheel = pmwNone
    View3DOptions.Elevation = 337
    View3DOptions.OrthoAngle = 50
    View3DOptions.Perspective = 0
    View3DOptions.Rotation = 360
    View3DOptions.Zoom = 99
    View3DOptions.ZoomText = ztNo
    Zoom.Animated = True
    Zoom.Brush.Color = clDefault
    Zoom.Brush.Style = bsSolid
    Zoom.MouseButton = mbMiddle
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    DefaultCanvas = 'TTeeCanvas3D'
    PrintMargins = (
      15
      29
      15
      29)
    ColorPaletteIndex = -2
    ColorPalette = (
      10708548
      3513587
      1330417
      11048782
      7028779
      6519581
      919731
      6144242
      10401629
      7368816
      9300723
      11842740)
    object graColuna: TBarSeries
      BarBrush.Gradient.EndColor = 1330417
      BarBrush.Gradient.Visible = True
      BarPen.Color = clDefault
      ColorEachPoint = True
      Marks.Margins.Left = 21
      Marks.Style = smsValue
      Marks.Arrow.Color = clDefault
      Marks.Arrow.Visible = False
      Marks.AutoPosition = False
      Marks.Callout.Draw3D = True
      Marks.Callout.Arrow.Color = clDefault
      Marks.Callout.Arrow.Visible = False
      Marks.TextAlign = taLeftJustify
      DataSource = DMGrafico.fdmGrafico
      Title = 'Coluna'
      ValueFormat = '#,#00.00'
      XLabelsSource = 'GRA_LABELS'
      BarStyle = bsRectGradient
      BarWidthPercent = 50
      DepthPercent = 70
      Gradient.EndColor = 1330417
      Gradient.Visible = True
      MarksLocation = mlStart
      MultiBar = mbStacked
      Shadow.Clip = True
      XValues.Name = 'X'
      XValues.Order = loNone
      YValues.Name = 'Bar'
      YValues.Order = loDescending
      YValues.ValueSource = 'GRA_BAR'
      Data = {
        04030000000000000000003440FF0900000031202D2054657374650000000000
        003940FF08000000322D2054657374650000000000003840FF0900000033202D
        205465737465}
    end
    object graPizza: TPieSeries
      Cursor = crHelp
      Marks.Frame.Visible = False
      Marks.Style = smsValue
      Marks.Callout.Length = 20
      DataSource = DMGrafico.fdmGrafico
      Title = 'Pizza'
      XLabelsSource = 'GRA_LABELS'
      XValues.Order = loAscending
      YValues.Name = 'Pie'
      YValues.Order = loAscending
      YValues.ValueSource = 'GRA_PIE'
      Frame.InnerBrush.BackColor = clRed
      Frame.InnerBrush.Gradient.EndColor = clGray
      Frame.InnerBrush.Gradient.MidColor = clWhite
      Frame.InnerBrush.Gradient.StartColor = 4210752
      Frame.InnerBrush.Gradient.Visible = True
      Frame.MiddleBrush.BackColor = clYellow
      Frame.MiddleBrush.Gradient.EndColor = 8553090
      Frame.MiddleBrush.Gradient.MidColor = clWhite
      Frame.MiddleBrush.Gradient.StartColor = clGray
      Frame.MiddleBrush.Gradient.Visible = True
      Frame.OuterBrush.BackColor = clGreen
      Frame.OuterBrush.Gradient.EndColor = 4210752
      Frame.OuterBrush.Gradient.MidColor = clWhite
      Frame.OuterBrush.Gradient.StartColor = clSilver
      Frame.OuterBrush.Gradient.Visible = True
      Frame.Visible = True
      Frame.Width = 4
      Active = False
      Gradient.EndColor = 6519581
      Gradient.StartColor = 6519581
      Gradient.Visible = True
      OtherSlice.Legend.Alignment = laTop
      OtherSlice.Legend.Visible = False
      OtherSlice.Style = poBelowPercent
      PieMarks.Rotated = True
      PiePen.Color = clDefault
      Data = {
        04030000000000000000002440FF0900000031202D2054657374650000000000
        003240FF08000000322D2054657374650000000000003340FF0900000033202D
        205465737465}
    end
    object graHorizontal: THorizBarSeries
      Active = False
      BarBrush.Gradient.Direction = gdLeftRight
      BarBrush.Gradient.EndColor = 1330417
      ColorEachPoint = True
      HorizAxis = aTopAxis
      Marks.Style = smsValue
      Marks.Arrow.Visible = False
      Marks.Callout.Arrow.Visible = False
      DataSource = DMGrafico.fdmGrafico
      Title = 'Barras'
      XLabelsSource = 'GRA_LABELS'
      BarStyle = bsRectGradient
      Emboss.Visible = True
      Gradient.Direction = gdLeftRight
      Gradient.EndColor = 1330417
      MultiBar = mbStacked
      SideMargins = False
      XValues.Name = 'Bar'
      XValues.Order = loAscending
      XValues.ValueSource = 'GRA_BAR'
      YValues.Name = 'Y'
      YValues.Order = loNone
      Data = {
        050300000000000000000000400000000000001440FF00000000000000000000
        F03F0000000000002440FF0000000000000000000000000000000000002E40FF
        0900000033202D205465737465}
    end
  end
  object pnlConfig: TPanel
    Left = 0
    Top = 0
    Width = 1203
    Height = 70
    Align = alTop
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    TabOrder = 1
    object rgTipo: TcxRadioGroup
      AlignWithMargins = True
      Left = 7
      Top = 7
      Align = alLeft
      Caption = '| Tipo |'
      ParentFont = False
      Properties.Columns = 3
      Properties.Items = <
        item
          Caption = 'Coluna'
        end
        item
          Caption = 'Pizza'
        end
        item
          Caption = 'Barras'
        end>
      Properties.OnChange = rgTipoPropertiesChange
      ItemIndex = 0
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.Shadow = False
      Style.TextStyle = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 0
      Height = 56
      Width = 218
    end
    object btnImprimir: TBitBtn
      Left = 229
      Top = 12
      Width = 117
      Height = 53
      Caption = 'Imprimir [F10]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FF868484868484FF00FFFF00FF868484868484FF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868484BCBABAB5B3B386848486
        8484868484EBEAEA868484868484868484FF00FFFF00FFFF00FFFF00FFFF00FF
        868484E3E2E2B5B3B3B5B3B3B5B3B35150504F4F4F868787CDCDCDE8E9E9C7C6
        C6868484868484868484FF00FF868484DEDDDDD6D6D6A4A3A3A4A3A3A4A3A356
        5555161516121212181818121212939393CACACA868484FF00FF868484D6D6D6
        D6D6D6A4A3A3E0DEDED9D7D7CDCBCBC2C0C0B6B4B49F9D9D7976771212121414
        141313138684848F8C8C868484D6D6D6A4A3A3F3F2F2FFFEFEFCFBFBEAE7E8E6
        E6E6E6E5E5DAD9D9CCCBCBBFBDBDA2A0A07371719391918E8C8C868484A4A3A3
        FFFFFFFEFDFDFBFBFBDFDEDFADA7A9B4ADAEC3BDBED1CECFE0E0E0E1E1E1D4D3
        D3C7C6C6A7A5A5868383FF00FF868484868484F1F0F0C2B9BA93898BA19B9FAB
        A8AAABA6A7B1ACADAFA9AAB2ADAECAC9C9DCDCDCD0D0D0868484FF00FFFF00FF
        FF00FF868484CAA097BA9E87A2897E95817B897C7F928C92A5A2A4BBB6B7D7D6
        D6CFCFCF868484FF00FFFF00FFFF00FFFF00FFFF00FFCC9A99FFEAC4FFDDB3EE
        C399D5AE8CC9A786CC9A99989596868484868484FF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFCC9A99FFE7C8FFDDBAFFDBB1FFD9A6FFD39FCC9A99FF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCE9D9BFFEDDAFFE7CEFFE2C3FF
        DDB8FFDBAECC9A99FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFCC9A99FEF0E1FFECD8FFE6CCFFE1C2FEDDB7CC9A99FF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFCC9A99FFFFF5FFFFF5FFF0E1FFEBD6FF
        E8CCF6D4BACC9A99FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        CC9A99CC9A99CC9A99FCF3E9FCEADAFCE5D0CC9A99FF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCC9A99CC9A99CC
        9A99FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      Layout = blGlyphTop
      ParentFont = False
      TabOrder = 1
      OnClick = btnImprimirClick
    end
  end
  object ACBrEnterTab1: TACBrEnterTab
    Left = 792
    Top = 16
  end
end
