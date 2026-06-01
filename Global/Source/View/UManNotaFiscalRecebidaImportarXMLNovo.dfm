inherited FrmManNotaFiscalRecebidaImportarXMLNovo: TFrmManNotaFiscalRecebidaImportarXMLNovo
  Caption = 'Manuten'#231#227'o de Nota Fiscal Recebida - Importar XML'
  ClientHeight = 638
  ClientWidth = 1730
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1746
  ExplicitHeight = 677
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1730
    Height = 638
    Padding.Left = 3
    Padding.Right = 3
    Padding.Bottom = 3
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1730
    ExplicitHeight = 638
    object grpTotalizadores: TGroupBox [0]
      Left = 5
      Top = 534
      Width = 1720
      Height = 63
      Align = alBottom
      Caption = '| Totalizadores |'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object lbl1: TLabel
        Left = 300
        Top = 18
        Width = 63
        Height = 13
        Caption = 'BC ICMS ST'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl2: TLabel
        Left = 390
        Top = 18
        Width = 78
        Height = 13
        Caption = 'Valor ICMS ST'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl3: TLabel
        Left = 840
        Top = 14
        Width = 58
        Height = 13
        Caption = 'Total Nota'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl4: TLabel
        Left = 480
        Top = 18
        Width = 49
        Height = 13
        Caption = 'Valor IPI'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl5: TLabel
        Left = 570
        Top = 18
        Width = 83
        Height = 13
        Caption = 'Total Produtos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl6: TLabel
        Left = 660
        Top = 18
        Width = 62
        Height = 13
        Caption = 'Total Desc.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl7: TLabel
        Left = 750
        Top = 18
        Width = 73
        Height = 13
        Caption = 'Total Acr'#233'sc.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl8: TLabel
        Left = 30
        Top = 18
        Width = 46
        Height = 13
        Caption = 'BC ICMS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl9: TLabel
        Left = 120
        Top = 18
        Width = 61
        Height = 13
        Caption = 'Valor ICMS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label16: TLabel
        Left = 210
        Top = 18
        Width = 70
        Height = 13
        Caption = 'ICMS Deson.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dbedtXML_VALOR_BC_ICMS_ST: TcxDBCurrencyEdit
        Left = 300
        Top = 34
        DataBinding.DataField = 'XML_VALOR_BC_ICMS_ST'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 0
        Width = 84
      end
      object dbedtXML_VALOR_ICMS_ST: TcxDBCurrencyEdit
        Left = 390
        Top = 34
        DataBinding.DataField = 'XML_VALOR_ICMS_ST'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 84
      end
      object dbedtFC_TOTAL_NOTA: TcxDBCurrencyEdit
        Left = 841
        Top = 30
        DataBinding.DataField = 'XML_VALOR_TOTAL'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsFlat
        Style.Color = clCream
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clBlue
        Style.Font.Height = -16
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.HotTrack = True
        Style.Shadow = False
        Style.IsFontAssigned = True
        TabOrder = 2
        Width = 143
      end
      object dbedtXML_VALOR_IPI: TcxDBCurrencyEdit
        Left = 480
        Top = 34
        DataBinding.DataField = 'XML_VALOR_IPI'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 84
      end
      object dbedtXML_VALOR_PRODUTOS: TcxDBCurrencyEdit
        Left = 570
        Top = 34
        DataBinding.DataField = 'XML_VALOR_PRODUTOS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 4
        Width = 84
      end
      object dbedtXML_DESCONTO: TcxDBCurrencyEdit
        Left = 660
        Top = 34
        DataBinding.DataField = 'XML_DESCONTO'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 5
        Width = 84
      end
      object dbedtXML_OUTRAS_DESPEZAS: TcxDBCurrencyEdit
        Left = 750
        Top = 34
        DataBinding.DataField = 'XML_OUTRAS_DESPEZAS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 6
        Width = 84
      end
      object dbedtXML_VALOR_BC_ICMS: TcxDBCurrencyEdit
        Left = 30
        Top = 34
        DataBinding.DataField = 'XML_VALOR_BC_ICMS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 7
        Width = 84
      end
      object dbedtXML_VALOR_ICMS: TcxDBCurrencyEdit
        Left = 120
        Top = 34
        DataBinding.DataField = 'XML_VALOR_ICMS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 8
        Width = 84
      end
      object btnSalvarRel: TcxButton
        AlignWithMargins = True
        Left = 1555
        Top = 18
        Width = 160
        Height = 40
        Align = alRight
        Caption = 'Relacionamentos [F6]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D361200000000000036000000280000003000000018000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00464646FF3D3D
          3DFF414141FF6B6B6BFFA5A5A5FFADADADFFA9A9A9FFA8A8A8FFA6A6A6FFA4A4
          A4FFA2A2A2FFA0A0A0FF9E9E9EFF9D9D9DFF9A9A9AFF999999FF9A9A9AFF9191
          91FF636363FF3D3D3DFF353535FF414141FFFFFFFF00FFFFFF00919191FF8F8F
          8FFF909090FF9A9A9AFFA9A9A9FFABABABFFAAAAAAFFAAAAAAFFA9A9A9FFA9A9
          A9FFA8A8A8FFA8A8A8FFA7A7A7FFA7A7A7FFA6A6A6FFA6A6A6FFA6A6A6FFA4A4
          A4FF989898FF8F8F8FFF8D8D8DFF909090FFFFFFFF00FFFFFF00404040FF9494
          94FF4B4B4BFF888888FF128BF3FF128BF3FF128BF3FF128BF3FF128BF3FF128B
          F3FF128BF3FF128BF3FF128BF3FF128BF3FF128BF3FF128BF3FF128BF3FF128B
          F3FF787878FF7F7F7FFF505050FF343434FFFFFFFF00FFFFFF00909090FFC3C3
          C3FF989898FFA2A2A2FFA1A1A1FFA1A1A1FFA1A1A1FFA1A1A1FFA1A1A1FFA1A1
          A1FFA1A1A1FFA1A1A1FFA1A1A1FFA1A1A1FFA1A1A1FFA1A1A1FFA1A1A1FFA1A1
          A1FF9E9E9EFFB8B8B8FFA1A1A1FF8D8D8DFFFFFFFF00FFFFFF00454545FFAEAE
          AEFF999999FF858585FF25A5F7FF25A5F7FF25A5F7FF25A5F7FF25A5F7FF25A5
          F7FF25A5F7FF25A5F7FF25A5F7FF25A5F7FF25A5F7FF25A5F7FF25A5F7FF25A5
          F7FF777777FF929292FFA4A4A4FF353535FFFFFFFF00FFFFFF00919191FFD1D1
          D1FFC4C4C4FFA1A1A1FFA5A5A5FFA5A5A5FFA5A5A5FFA5A5A5FFA5A5A5FFA5A5
          A5FFA5A5A5FFA5A5A5FFA5A5A5FFA5A5A5FFA5A5A5FFA5A5A5FFA5A5A5FFA5A5
          A5FF9D9D9DFFC3C3C3FFCECECEFF8D8D8DFFFFFFFF00FFFFFF00474747FF3E3E
          3EFF414141FF868686FFF0F0F0FFFFFFFF00FFFFFF00FDFDFDFFFAFAFAFFF6F6
          F6FFF3F3F3FFF0F0F0FFEEEEEEFFEAEAEAFFE7E7E7FFE4E4E4FFE7E7E7FFD5D5
          D5FF797979FF303030FF212121FF353535FFFFFFFF00FFFFFF00919191FF8F8F
          8FFF909090FFA1A1A1FFBCBCBCFFBFBFBFFFBFBFBFFFBFBFBFFFBEBEBEFFBDBD
          BDFFBCBCBCFFBCBCBCFFBBBBBBFFBABABAFFB9B9B9FFB9B9B9FFB9B9B9FFB5B5
          B5FF9E9E9EFF8C8C8CFF888888FF8D8D8DFFFFFFFF00FFFFFF004A4A4AFF4242
          42FF444444FF878787FFEFEFEFFFFFFFFF00FFFFFF00FFFFFF00FEFEFEFFFBFB
          FBFFF8F8F8FFF5F5F5FFF3F3F3FFEFEFEFFFECECECFFE9E9E9FFECECECFFD9D9
          D9FF797979FF303030FF212121FF353535FFFFFFFF00FFFFFF00929292FF9090
          90FF919191FFA1A1A1FFBBBBBBFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBEBE
          BEFFBEBEBEFFBDBDBDFFBCBCBCFFBBBBBBFFBBBBBBFFBABABAFFBBBBBBFFB6B6
          B6FF9E9E9EFF8C8C8CFF888888FF8D8D8DFFFFFFFF00FFFFFF004D4D4DFF4747
          47FF474747FF878787FFEFEFEFFFCEBDB5FFCEBDB5FFCEBDB5FFCEBDB5FFCEBD
          B5FFCEBDB5FFCEBDB5FFCEBDB5FFCEBDB5FFCEBDB5FFCEBDB5FFCEBDB5FFDEDE
          DEFF7B7B7BFF2F2F2FFF212121FF353535FFFFFFFF00FFFFFF00939393FF9191
          91FF919191FFA1A1A1FFBBBBBBFFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
          B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB7B7
          B7FF9E9E9EFF8B8B8BFF888888FF8D8D8DFFFFFFFF00FFFFFF004F4F4FFF4C4C
          4CFF4B4B4BFF878787FFEFEFEFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FEFEFEFFFCFCFCFFF8F8F8FFF5F5F5FFF1F1F1FFF5F5F5FFE2E2
          E2FF7D7D7DFF2F2F2FFF212121FF353535FFFFFFFF00FFFFFF00939393FF9393
          93FF929292FFA1A1A1FFBBBBBBFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBF
          BFFFBFBFBFFFBFBFBFFFBFBFBFFFBEBEBEFFBDBDBDFFBCBCBCFFBDBDBDFFB8B8
          B8FF9F9F9FFF8B8B8BFF888888FF8D8D8DFFFFFFFF00FFFFFF00535353FF5151
          51FF4E4E4EFF888888FFEFEFEFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFFFAFAFAFFF6F6F6FFFBFBFBFFE6E6
          E6FF7D7D7DFF2F2F2FFF212121FF353535FFFFFFFF00FFFFFF00949494FF9494
          94FF939393FFA2A2A2FFBBBBBBFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBF
          BFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBEBEBEFFBDBDBDFFBEBEBEFFB9B9
          B9FF9F9F9FFF8B8B8BFF888888FF8D8D8DFFFFFFFF00FFFFFF00575757FF5757
          57FF515151FF898989FFEFEFEFFFCEBDB5FFCEBDB5FFCEBDB5FFCEBDB5FFCEBD
          B5FFCEBDB5FFCEBDB5FFCEBDB5FFCEBDB5FFCEBDB5FFCEBDB5FFCEBDB5FFECEC
          ECFF808080FF2F2F2FFF212121FF353535FFFFFFFF00FFFFFF00959595FF9595
          95FF949494FFA2A2A2FFBBBBBBFFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
          B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFBBBB
          BBFFA0A0A0FF8B8B8BFF888888FF8D8D8DFFFFFFFF00FFFFFF00595959FF5B5B
          5BFF555555FF8B8B8BFFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0F0
          F0FF848484FF2F2F2FFF212121FF353535FFFFFFFF00FFFFFF00969696FF9696
          96FF959595FFA2A2A2FFBCBCBCFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBF
          BFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBCBC
          BCFFA1A1A1FF8B8B8BFF888888FF8D8D8DFFFFFFFF00FFFFFF005B5B5BFF6060
          60FF595959FF888888FFE9E9E9FFFCFCFCFFF5F5F5FFF4F4F4FFF4F4F4FFF4F4
          F4FFF5F5F5FFF5F5F5FFF5F5F5FFF5F5F5FFF5F5F5FFF6F6F6FFFFFFFF00EAEA
          EAFF808080FF313131FF222222FF353535FFFFFFFF00FFFFFF00969696FF9898
          98FF969696FFA2A2A2FFBABABAFFBFBFBFFFBDBDBDFFBDBDBDFFBDBDBDFFBDBD
          BDFFBDBDBDFFBDBDBDFFBDBDBDFFBDBDBDFFBDBDBDFFBDBDBDFFBFBFBFFFBABA
          BAFFA0A0A0FF8C8C8CFF888888FF8D8D8DFFFFFFFF00FFFFFF005E5E5EFF6767
          67FF606060FF676767FF878787FF8C8C8CFF888888FF868686FF848484FF8282
          82FF828282FF818181FF818181FF818181FF7F7F7FFF808080FF818181FF7979
          79FF4F4F4FFF323232FF272727FF373737FFFFFFFF00FFFFFF00979797FF9999
          99FF989898FF999999FFA1A1A1FFA3A3A3FFA2A2A2FFA1A1A1FFA1A1A1FFA0A0
          A0FFA0A0A0FFA0A0A0FFA0A0A0FFA0A0A0FF9F9F9FFFA0A0A0FFA0A0A0FF9E9E
          9EFF939393FF8C8C8CFF898989FF8D8D8DFFFFFFFF00FFFFFF00626262FF6B6B
          6BFF6A6A6AFF656565FF626262FF606060FF565656FF4E4E4EFF4A4A4AFF4747
          47FF454545FF424242FF404040FF3D3D3DFF3A3A3AFF393939FF373737FF3737
          37FF373737FF343434FF2D2D2DFF3A3A3AFFFFFFFF00FFFFFF00989898FF9A9A
          9AFF9A9A9AFF999999FF989898FF989898FF959595FF939393FF929292FF9191
          91FF919191FF909090FF909090FF8F8F8FFF8E8E8EFF8E8E8EFF8D8D8DFF8D8D
          8DFF8D8D8DFF8D8D8DFF8B8B8BFF8E8E8EFFFFFFFF00FFFFFF00686868FF7070
          70FF6A6A6AFF646464FF5E5E5EFF5A5A5AFF5B5B5BFF606060FF616161FF5C5C
          5CFF595959FF555555FF535353FF535353FF4F4F4FFF484848FF424242FF3B3B
          3BFF383838FF383838FF333333FF3D3D3DFFFFFFFF00FFFFFF009A9A9AFF9C9C
          9CFF9A9A9AFF999999FF979797FF969696FF969696FF989898FF989898FF9797
          97FF969696FF959595FF949494FF949494FF939393FF929292FF909090FF8E8E
          8EFF8E8E8EFF8E8E8EFF8C8C8CFF8F8F8FFFFFFFFF00FFFFFF006F6F6FFF7373
          73FF545454FF474747FF484848FF3E3E3EFF797979FFB9B9B9FFBFBFBFFFB1B1
          B1FFADADADFFA8A8A8FFA4A4A4FFA1A1A1FF9C9C9CFF989898FF8C8C8CFF6B6B
          6BFF414141FF3C3C3CFF383838FF404040FFFFFFFF00FFFFFF009B9B9BFF9C9C
          9CFF959595FF919191FF929292FF8F8F8FFF9E9E9EFFAEAEAEFFAFAFAFFFACAC
          ACFFABABABFFAAAAAAFFA9A9A9FFA8A8A8FFA7A7A7FFA6A6A6FFA3A3A3FF9A9A
          9AFF909090FF8F8F8FFF8E8E8EFF909090FFFFFFFF00FFFFFF00757575FF7575
          75FF414141FF2C2C2CFF303030FF202020FF909090FFFFFFFF00FFFFFF00F1F1
          F1FFECECECFFEAEAEAFFD5D5D5FFB1B1B1FFB3B3B3FFCECECEFFC7C7C7FF8D8D
          8DFF484848FF404040FF3D3D3DFF434343FFFFFFFF00FFFFFF009D9D9DFF9D9D
          9DFF909090FF8B8B8BFF8C8C8CFF888888FFA4A4A4FFBFBFBFFFBFBFBFFFBCBC
          BCFFBBBBBBFFBABABAFFB5B5B5FFACACACFFACACACFFB3B3B3FFB1B1B1FFA3A3
          A3FF929292FF909090FF8F8F8FFF909090FFFFFFFF00FFFFFF007A7A7AFF7A7A
          7AFF444444FF303030FF343434FF252525FF8E8E8EFFF7F7F7FFFAFAFAFFE7E7
          E7FFE3E3E3FFE6E6E6FFB9B9B9FF5D5D5DFF707070FFBDBDBDFFC3C3C3FF8989
          89FF4C4C4CFF444444FF414141FF464646FFFFFFFF00FFFFFF009E9E9EFF9E9E
          9EFF919191FF8C8C8CFF8D8D8DFF898989FFA3A3A3FFBDBDBDFFBEBEBEFFB9B9
          B9FFB8B8B8FFB9B9B9FFAEAEAEFF979797FF9C9C9CFFAFAFAFFFB0B0B0FFA2A2
          A2FF939393FF919191FF909090FF919191FFFFFFFF00FFFFFF007E7E7EFF7D7D
          7DFF474747FF313131FF353535FF262626FF8D8D8DFFF6F6F6FFFAFAFAFFE6E6
          E6FFE2E2E2FFE7E7E7FFB5B5B5FF4A4A4AFF626262FFBABABAFFC3C3C3FF8B8B
          8BFF505050FF484848FF454545FF494949FFFFFFFF00FFFFFF009F9F9FFF9F9F
          9FFF919191FF8C8C8CFF8D8D8DFF898989FFA3A3A3FFBDBDBDFFBEBEBEFFB9B9
          B9FFB8B8B8FFB9B9B9FFADADADFF929292FF989898FFAEAEAEFFB0B0B0FFA2A2
          A2FF949494FF929292FF919191FF929292FFFFFFFF00FFFFFF00838383FF8282
          82FF484848FF313131FF343434FF272727FF8E8E8EFFF5F5F5FFFAFAFAFFE6E6
          E6FFE2E2E2FFE6E6E6FFB6B6B6FF515151FF676767FFBABABAFFC2C2C2FF8C8C
          8CFF535353FF4C4C4CFF4A4A4AFF4D4D4DFFFFFFFF00FFFFFF00A0A0A0FFA0A0
          A0FF929292FF8C8C8CFF8D8D8DFF898989FFA3A3A3FFBDBDBDFFBEBEBEFFB9B9
          B9FFB8B8B8FFB9B9B9FFADADADFF949494FF999999FFAEAEAEFFB0B0B0FFA3A3
          A3FF949494FF939393FF929292FF939393FFFFFFFF00FFFFFF008A8A8AFF8888
          88FF454545FF2B2B2BFF2F2F2FFF212121FF919191FFFFFFFF00FFFFFF00F0F0
          F0FFECECECFFEAEAEAFFD0D0D0FF9B9B9BFFA2A2A2FFC9C9C9FFC6C6C6FF9393
          93FF585858FF505050FF4E4E4EFF797979FFFFFFFF00FFFFFF00A2A2A2FFA2A2
          A2FF919191FF8A8A8AFF8B8B8BFF888888FFA4A4A4FFBFBFBFFFBFBFBFFFBCBC
          BCFFBBBBBBFFBABABAFFB4B4B4FFA6A6A6FFA8A8A8FFB2B2B2FFB1B1B1FFA4A4
          A4FF969696FF949494FF939393FFB5B5B5FFFFFFFF00FFFFFF00868686FF8484
          84FF5B5B5BFF4B4B4BFF4E4E4EFF454545FF858585FFC5C5C5FFC7C7C7FFBABA
          BAFFB6B6B6FFB3B3B3FFAEAEAEFFA5A5A5FFA2A2A2FFA3A3A3FF9C9C9CFF8080
          80FF5F5F5FFF5A5A5AFF797979FFFFFFFF00FFFFFF00FFFFFF00A1A1A1FFA1A1
          A1FF969696FF929292FF939393FF919191FFA1A1A1FFB1B1B1FFB1B1B1FFAEAE
          AEFFADADADFFACACACFFABABABFFA9A9A9FFA8A8A8FFA8A8A8FFA7A7A7FFA0A0
          A0FF979797FF969696FFB5B5B5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        OptionsImage.NumGlyphs = 2
        TabOrder = 9
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnSalvarRelClick
      end
      object cxDBCurrencyEdit1: TcxDBCurrencyEdit
        Left = 210
        Top = 34
        DataBinding.DataField = 'XML_VALOR_ICMS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 10
        Width = 84
      end
    end
    inherited pgcManutencao: TPageControl
      Left = 5
      Width = 1720
      Height = 532
      ParentFont = False
      TabOrder = 2
      ExplicitLeft = 5
      ExplicitWidth = 1720
      ExplicitHeight = 532
      inherited tsDadosPrincipais: TTabSheet
        ExplicitTop = 25
        ExplicitWidth = 1712
        ExplicitHeight = 503
        inherited pnlDadosPrincipais: TPanel
          Width = 1712
          Height = 503
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 1712
          ExplicitHeight = 503
          object grpDestinatario: TGroupBox
            Left = 5
            Top = 215
            Width = 1702
            Height = 121
            Align = alTop
            Caption = '| Dados do Destinat'#225'rio |'
            Color = clBtnFace
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentBackground = False
            ParentColor = False
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 2
            object Label30: TLabel
              Left = 9
              Top = 20
              Width = 58
              Height = 13
              Caption = 'Destinat'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label79: TLabel
              Left = 309
              Top = 20
              Width = 54
              Height = 13
              Caption = 'CNPJ / CPF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label86: TLabel
              Left = 461
              Top = 20
              Width = 87
              Height = 13
              Caption = 'Inscri'#231#227'o Estadual'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label88: TLabel
              Left = 613
              Top = 20
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label89: TLabel
              Left = 901
              Top = 20
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label90: TLabel
              Left = 239
              Top = 62
              Width = 28
              Height = 13
              Caption = 'Bairro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label91: TLabel
              Left = 418
              Top = 62
              Width = 33
              Height = 13
              Caption = 'Cidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label92: TLabel
              Left = 651
              Top = 62
              Width = 13
              Height = 13
              Caption = 'UF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label93: TLabel
              Left = 774
              Top = 62
              Width = 19
              Height = 13
              Caption = 'CEP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblDestinatarioInvalido: TLabel
              Left = 2
              Top = 103
              Width = 1698
              Height = 16
              Align = alBottom
              Alignment = taCenter
              Caption = 
                'ATEN'#199#195'O: CNPJ DA NFe N'#195'O '#201' IGUAL DA EMPRESA LOGADA, N'#195'O '#201' INDICA' +
                'DA A IMPORTA'#199#195'O.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              Visible = False
              ExplicitWidth = 550
            end
            object Label13: TLabel
              Left = 9
              Top = 62
              Width = 65
              Height = 13
              Caption = 'Complemento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 689
              Top = 62
              Width = 79
              Height = 13
              Caption = 'C'#243'digo Munic'#237'pio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl16: TLabel
              Left = 855
              Top = 62
              Width = 42
              Height = 13
              Caption = 'Telefone'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtDEST_NOME: TcxDBTextEdit
              Left = 9
              Top = 36
              DataBinding.DataField = 'DEST_NOME'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 294
            end
            object dbedtDEST_CNPJ_CPF: TcxDBTextEdit
              Left = 309
              Top = 36
              DataBinding.DataField = 'DEST_CNPJ_CPF'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 146
            end
            object dbedtDEST_IE: TcxDBTextEdit
              Left = 461
              Top = 36
              DataBinding.DataField = 'DEST_IE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 146
            end
            object dbedtDEST_ENDERECO: TcxDBTextEdit
              Left = 613
              Top = 36
              DataBinding.DataField = 'DEST_ENDERECO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 282
            end
            object dbedtDEST_NUMERO: TcxDBTextEdit
              Left = 901
              Top = 36
              DataBinding.DataField = 'DEST_NUMERO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 75
            end
            object dbedtDEST_BAIRRO: TcxDBTextEdit
              Left = 239
              Top = 78
              DataBinding.DataField = 'DEST_BAIRRO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 6
              Width = 173
            end
            object dbedtDEST_CIDADE: TcxDBTextEdit
              Left = 418
              Top = 78
              DataBinding.DataField = 'DEST_CIDADE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 227
            end
            object dbedtDEST_UF: TcxDBTextEdit
              Left = 651
              Top = 78
              DataBinding.DataField = 'DEST_UF'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 8
              Width = 32
            end
            object dbedtDEST_CEP: TcxDBTextEdit
              Left = 774
              Top = 78
              DataBinding.DataField = 'DEST_CEP'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 10
              Width = 75
            end
            object dbedtDEST_COMPL: TcxDBTextEdit
              Left = 9
              Top = 78
              DataBinding.DataField = 'DEST_COMPL'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 224
            end
            object dbedtDEST_COD_MUNICIPIO: TcxDBTextEdit
              Left = 689
              Top = 78
              DataBinding.DataField = 'DEST_COD_MUNICIPIO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 9
              Width = 79
            end
            object dbedtDEST_TELEFONE: TcxDBTextEdit
              Left = 855
              Top = 78
              DataBinding.DataField = 'DEST_TELEFONE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 11
              Width = 121
            end
          end
          object grpEmitente: TGroupBox
            Left = 5
            Top = 68
            Width = 1702
            Height = 147
            Align = alTop
            Caption = '| Dados do Emitente |'
            Color = clBtnFace
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentBackground = False
            ParentColor = False
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 1
            object Label1: TLabel
              Left = 9
              Top = 18
              Width = 42
              Height = 13
              Caption = 'Emitente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 309
              Top = 18
              Width = 54
              Height = 13
              Caption = 'CNPJ / CPF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 461
              Top = 18
              Width = 87
              Height = 13
              Caption = 'Inscri'#231#227'o Estadual'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 606
              Top = 18
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 901
              Top = 18
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 239
              Top = 60
              Width = 28
              Height = 13
              Caption = 'Bairro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 418
              Top = 60
              Width = 33
              Height = 13
              Caption = 'Cidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 651
              Top = 60
              Width = 13
              Height = 13
              Caption = 'UF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 774
              Top = 60
              Width = 19
              Height = 13
              Caption = 'CEP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 9
              Top = 60
              Width = 65
              Height = 13
              Caption = 'Complemento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label12: TLabel
              Left = 685
              Top = 60
              Width = 79
              Height = 13
              Caption = 'C'#243'digo Munic'#237'pio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl13: TLabel
              Left = 855
              Top = 60
              Width = 42
              Height = 13
              Caption = 'Telefone'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtEMI_NOME: TcxDBTextEdit
              Left = 9
              Top = 34
              DataBinding.DataField = 'EMI_NOME'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 294
            end
            object dbedtEMI_CNPJ_CPF: TcxDBTextEdit
              Left = 309
              Top = 34
              DataBinding.DataField = 'EMI_CNPJ_CPF'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 146
            end
            object dbedtEMI_IE: TcxDBTextEdit
              Left = 461
              Top = 34
              DataBinding.DataField = 'EMI_IE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 139
            end
            object dbedtEMI_ENDERECO: TcxDBTextEdit
              Left = 606
              Top = 34
              DataBinding.DataField = 'EMI_ENDERECO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 289
            end
            object dbedtEMI_NUMERO: TcxDBTextEdit
              Left = 901
              Top = 34
              DataBinding.DataField = 'EMI_NUMERO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 75
            end
            object dbedtEMI_BAIRRO: TcxDBTextEdit
              Left = 239
              Top = 76
              DataBinding.DataField = 'EMI_BAIRRO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 6
              Width = 173
            end
            object dbedtEMI_CIDADE: TcxDBTextEdit
              Left = 418
              Top = 76
              DataBinding.DataField = 'EMI_CIDADE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 227
            end
            object dbedtEMI_UF: TcxDBTextEdit
              Left = 651
              Top = 76
              DataBinding.DataField = 'EMI_UF'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 8
              Width = 32
            end
            object dbedtEMI_CEP: TcxDBTextEdit
              Left = 774
              Top = 76
              DataBinding.DataField = 'EMI_CEP'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 10
              Width = 75
            end
            object dbedtEMI_COMPL: TcxDBTextEdit
              Left = 9
              Top = 76
              DataBinding.DataField = 'EMI_COMPL'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 224
            end
            object dbedtEMI_COD_MUNICIPIO: TcxDBTextEdit
              Left = 689
              Top = 76
              DataBinding.DataField = 'EMI_COD_MUNICIPIO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 9
              Width = 79
            end
            object dbedtEMI_TELEFONE: TcxDBTextEdit
              Left = 855
              Top = 76
              DataBinding.DataField = 'EMI_TELEFONE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 11
              Width = 121
            end
            object pnlFornecedor: TPanel
              Left = 2
              Top = 114
              Width = 1698
              Height = 31
              Align = alBottom
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlCliente'
              ParentBackground = False
              ShowCaption = False
              TabOrder = 12
              object lblFornecedorNaoEncontrado: TLabel
                Left = 571
                Top = 2
                Width = 398
                Height = 27
                Align = alLeft
                Alignment = taCenter
                Caption = 'EMITENTE N'#195'O ENCONTRADO, PARA INCLU'#205'-LO CLIQUE NO BOT'#195'O +'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clRed
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                Layout = tlCenter
                ExplicitHeight = 16
              end
              object btnAlterarFornecedor: TSpeedButton
                AlignWithMargins = True
                Left = 171
                Top = 5
                Width = 25
                Height = 21
                Hint = 'Editar Cliente'
                Margins.Left = 0
                Margins.Right = 0
                Align = alLeft
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                  A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                  69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                  9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                  F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                  69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                  BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                  F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                  69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                  A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                  F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                  69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                  7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                  F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                  67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                  81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                  FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                  5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                  ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                  FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                  54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                  C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                  FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                  4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                  CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                  FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                  3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                  8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                  FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                  423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                  D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                  FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                  9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                  F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                  F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                  FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                  DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                  FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                  BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                  F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                  D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                  FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                  B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                NumGlyphs = 2
                ParentFont = False
                OnClick = btnAlterarFornecedorClick
                ExplicitLeft = 184
                ExplicitTop = 0
                ExplicitHeight = 27
              end
              object btnIncluirFornecedor: TSpeedButton
                AlignWithMargins = True
                Left = 146
                Top = 5
                Width = 25
                Height = 21
                Hint = 'Incluir Cliente'
                Margins.Left = 0
                Margins.Right = 0
                Align = alLeft
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                  6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                  0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                  DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                  76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                  1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                  99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                  76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                  A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                  DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                  08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                  0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                  DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                  6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                OnClick = btnIncluirFornecedorClick
                ExplicitLeft = 150
                ExplicitTop = 4
              end
              object lbl10: TLabel
                Left = 2
                Top = 2
                Width = 50
                Height = 27
                Align = alLeft
                Caption = 'Pessoa:    '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                Layout = tlCenter
                ExplicitHeight = 13
              end
              object dbedtEMI_FORNECEDOR: TcxDBTextEdit
                AlignWithMargins = True
                Left = 52
                Top = 5
                Margins.Left = 0
                Margins.Right = 0
                Align = alLeft
                DataBinding.DataField = 'EMI_FORNECEDOR'
                DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.TextStyle = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 94
              end
              object edtRazaoSocial: TcxTextEdit
                AlignWithMargins = True
                Left = 196
                Top = 5
                Margins.Left = 0
                Margins.Right = 0
                Align = alLeft
                Enabled = False
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clBackground
                TabOrder = 1
                Width = 375
              end
            end
          end
          object grpFrete: TGroupBox
            Left = 5
            Top = 336
            Width = 307
            Height = 162
            Align = alLeft
            Caption = '| Frete |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 3
            object lbl14: TLabel
              Left = 9
              Top = 21
              Width = 34
              Height = 13
              Caption = 'Seguro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl15: TLabel
              Left = 101
              Top = 21
              Width = 53
              Height = 13
              Caption = 'Valor Frete'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 192
              Top = 21
              Width = 49
              Height = 13
              Caption = 'Tipo Frete'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtXML_VALOR_SEGURO: TJvDBCalcEdit
              Left = 9
              Top = 37
              Width = 86
              Height = 21
              CheckOnExit = True
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = True
              DataField = 'XML_VALOR_SEGURO'
              DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
            end
            object dbedtXML_VALOR_FRETE: TJvDBCalcEdit
              Left = 100
              Top = 37
              Width = 86
              Height = 21
              CheckOnExit = True
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              DecimalPlacesAlwaysShown = True
              DataField = 'XML_VALOR_FRETE'
              DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
            end
            object dbcbbXML_TIPO_FRETE: TJvDBComboBox
              Left = 192
              Top = 37
              Width = 106
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'XML_TIPO_FRETE'
              DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '0 - CIF'
                '1 - FOB'
                '2 - TERCEIROS'
                '9 - SEM FRETE')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1'
                '2'
                '9')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object grpObservacao: TGroupBox
            Left = 312
            Top = 336
            Width = 1395
            Height = 162
            Align = alClient
            Caption = '| Observa'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 4
            object dbmmoXML_DADOS_ADIC: TcxDBMemo
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'XML_DADOS_ADIC'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              Height = 139
              Width = 1385
            end
          end
          object grpCabecalho: TGroupBox
            Left = 5
            Top = 2
            Width = 1702
            Height = 66
            Align = alTop
            Caption = '| Cabe'#231'alho |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label10: TLabel
              Left = 9
              Top = 21
              Width = 94
              Height = 13
              Caption = 'Natureza Opera'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label19: TLabel
              Left = 149
              Top = 21
              Width = 158
              Height = 13
              Caption = 'Descri'#231#227'o Natureza de Opera'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnIncluirNatOp: TSpeedButton
              Left = 97
              Top = 37
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              OnClick = btnIncluirNatOpClick
            end
            object btnAlterarNatOp: TSpeedButton
              Left = 123
              Top = 37
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
              NumGlyphs = 2
              OnClick = btnAlterarNatOpClick
            end
            object lbl20: TLabel
              Left = 582
              Top = 21
              Width = 34
              Height = 13
              Caption = 'Modelo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl21: TLabel
              Left = 623
              Top = 21
              Width = 24
              Height = 13
              Caption = 'S'#233'rie'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl22: TLabel
              Left = 664
              Top = 21
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl24: TLabel
              Left = 765
              Top = 21
              Width = 83
              Height = 13
              Caption = 'Chave de Acesso'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 389
              Top = 21
              Width = 129
              Height = 13
              Caption = 'Natureza opera'#231#227'o do XML'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtXML_NATUREZA_OPERACAO: TJvDBComboEdit
              Left = 9
              Top = 37
              Width = 87
              Height = 21
              DataField = 'XML_NATUREZA_OPERACAO'
              DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              TabOrder = 0
              OnButtonClick = dbedtXML_NATUREZA_OPERACAOButtonClick
              OnEnter = dbedtXML_NATUREZA_OPERACAOEnter
              OnExit = dbedtXML_NATUREZA_OPERACAOExit
            end
            object dbcbbXML_NATUREZA_OPERACAO: TcxDBLookupComboBox
              Left = 149
              Top = 37
              DataBinding.DataField = 'XML_NATUREZA_OPERACAO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'NOP_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'NOP_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMNaturezaOperacao.dsPESQUISA_NAT_OP
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.HotTrack = False
              Style.IsFontAssigned = True
              TabOrder = 1
              OnEnter = dbedtXML_NATUREZA_OPERACAOEnter
              OnExit = dbedtXML_NATUREZA_OPERACAOExit
              Width = 234
            end
            object dbedtXML_MODELO: TcxDBTextEdit
              Left = 582
              Top = 37
              DataBinding.DataField = 'XML_MODELO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 3
              Width = 35
            end
            object dbedtXML_SERIE: TcxDBTextEdit
              Left = 623
              Top = 37
              DataBinding.DataField = 'XML_SERIE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 4
              Width = 35
            end
            object dbedtXML_CHAVE_ACESSO: TcxDBTextEdit
              Left = 765
              Top = 37
              DataBinding.DataField = 'XML_CHAVE_ACESSO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 5
              Width = 211
            end
            object dbedtXML_NUMERO: TcxDBTextEdit
              Left = 664
              Top = 37
              DataBinding.DataField = 'XML_NUMERO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextStyle = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 6
              Width = 95
            end
            object dbedtXML_NAT_OP: TcxDBTextEdit
              Left = 389
              Top = 37
              DataBinding.DataField = 'XML_NAT_OP'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 2
              Width = 186
            end
          end
        end
      end
      inherited tsCamposPersonalizados: TTabSheet
        ExplicitTop = 25
        ExplicitWidth = 1712
        ExplicitHeight = 503
        inherited pnlCamposPers: TPanel
          Width = 1712
          Height = 503
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 1712
          ExplicitHeight = 503
          inherited dxlytcntrlPersonalizado: TdxLayoutControl
            Width = 1708
            Height = 469
            ExplicitWidth = 1708
            ExplicitHeight = 469
          end
          inherited pnlControleCamposPersLayout: TPanel
            Top = 474
            Width = 1702
            StyleElements = [seFont, seClient, seBorder]
            ExplicitTop = 474
            ExplicitWidth = 1702
            inherited btnDesfazerCamposPersLayout: TcxButton
              Left = 1677
              ExplicitLeft = 1677
            end
            inherited btnResetarCamposPersLayout: TcxButton
              Left = 1652
              ExplicitLeft = 1652
            end
            inherited btnCamposPersLayout: TcxButton
              Left = 1552
              ExplicitLeft = 1552
            end
            inherited btnSalvarCamposPersLayout: TcxButton
              Left = 1577
              ExplicitLeft = 1577
            end
            inherited btnExportarCamposPersLayout: TcxButton
              Left = 1627
              ExplicitLeft = 1627
            end
            inherited btnImportarCamposPersLayout: TcxButton
              Left = 1602
              ExplicitLeft = 1602
            end
          end
        end
      end
      inherited tsFotosPadrao: TTabSheet
        ExplicitTop = 25
        ExplicitWidth = 1712
        ExplicitHeight = 503
        inherited pnlFotosPadrao: TPanel
          Width = 1712
          Height = 503
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 1712
          ExplicitHeight = 503
          inherited pnlControleFotoPadrao: TPanel
            Top = 465
            Width = 1708
            StyleElements = [seFont, seClient, seBorder]
            ExplicitTop = 465
            ExplicitWidth = 1708
          end
          inherited pnlFotosPadrao1: TPanel
            Width = 1708
            Height = 463
            StyleElements = [seFont, seClient, seBorder]
            ExplicitWidth = 1708
            ExplicitHeight = 463
            inherited edtPesquisaFotoPadrao: TcxTextEdit
              ExplicitWidth = 1704
              Width = 1704
            end
            inherited cxgrdFotosPadrao: TcxGrid
              Width = 1698
              Height = 438
              ExplicitWidth = 1698
              ExplicitHeight = 438
            end
          end
        end
      end
      object tsItens: TTabSheet
        Caption = 'Itens Nota Fiscal'
        ImageIndex = 1
        object pnlItensXML: TPanel
          Left = 0
          Top = 0
          Width = 1712
          Height = 503
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlItensXML'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object cxgrdItensNotaFiscal: TcxGrid
            Left = 2
            Top = 35
            Width = 1708
            Height = 446
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            PopupMenu = MenuItem
            TabOrder = 0
            object cxgrdbtblvwItens: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnEditKeyDown = cxgrdbtblvwItensEditKeyDown
              OnFocusedRecordChanged = cxgrdbtblvwItensFocusedRecordChanged
              DataController.DataSource = DMNotaFiscalRecebida.dsXML_ITENS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'ITEM_SEQ'
                  Column = cxgrdbtblvwItensITEM_SEQ
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.ShowEditButtons = gsebAlways
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbtblvwItensITEM_SEQ: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_SEQ'
                Options.Editing = False
                Width = 48
              end
              object cxgrdbtblvwItensITEM_COD_FORN: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_COD_FORN'
                Options.Editing = False
                Width = 113
              end
              object cxgrdbtblvwItensITEM_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_DESCRICAO'
                Options.Editing = False
                Width = 219
              end
              object cxgrdbtblvwItensITEM_INCLUSAO_MASSA: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_INCLUSAO_MASSA'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Options.Editing = False
                Options.Focusing = False
                Width = 89
              end
              object cxgrdbtblvwItensITEM_COD_PROD: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_COD_PROD'
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Action = actPesquisarProduto
                    Default = True
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      424D360400000000000036000000280000001000000010000000010020000000
                      000000000000C40E0000C40E00000000000000000000FF00FF004A667CFFBE95
                      96FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF006B9CC3FF1E89E8FF4B7A
                      A3FFC89693FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF004BB4FEFF51B5FFFF2089
                      E9FF4B7AA2FFC69592FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0051B7FEFF51B3
                      FFFF1D87E6FF4E7AA0FFCA9792FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0051B7
                      FEFF4EB2FFFF1F89E6FF4E7BA2FFB99497FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF0052B8FEFF4BB1FFFF2787D9FF5F6A76FFFF00FF00B0857FFFC09F94FFC09F
                      96FFBC988EFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF0055BDFFFFB5D6EDFFBF9D92FFBB9B8CFFE7DAC2FFFFFFE3FFFFFF
                      E5FFFDFADAFFD8C3B3FFB58D85FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00CEA795FFFDEEBEFFFFFFD8FFFFFFDAFFFFFF
                      DBFFFFFFE6FFFFFFFBFFEADDDCFFAE837FFFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00C1A091FFFBDCA8FFFEF7D0FFFFFFDBFFFFFF
                      E3FFFFFFF8FFFFFFFDFFFFFFFDFFC6A99CFFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00C1A091FFFEE3ACFFF1C491FFFCF2CAFFFFFFDDFFFFFF
                      E4FFFFFFF7FFFFFFF7FFFFFFE9FFEEE5CBFFB9948CFFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00C2A191FFFFE6AEFFEEB581FFF7DCAEFFFEFDD8FFFFFF
                      DFFFFFFFE3FFFFFFE4FFFFFFE0FFF3ECD2FFBB968EFFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00BC978CFFFBE7B7FFF4C791FFF2C994FFF8E5B9FFFEFC
                      D8FFFFFFDDFFFFFFDCFFFFFFE0FFE2D2BAFFB68E86FFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00D9C3A9FFFFFEE5FFF7DCB8FFF2C994FFF5D4
                      A5FFFAE8BDFFFDF4C9FFFDFBD6FFB69089FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00B58D85FFE8DEDDFFFFFEF2FFF9D8A3FFF4C4
                      8CFFF9D49FFFFDEAB8FFD0B49FFFB89086FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00AD827FFFC9AA9EFFEFE0B7FFEFDF
                      B2FFE7CEACFFB89086FFB89086FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00BA968AFFBB98
                      8CFFB79188FFFF00FF00FF00FF00FF00FF00FF00FF00}
                    Hint = 'Pesquisar produto'
                    Kind = bkGlyph
                    Stretchable = False
                  end
                  item
                    Action = actIncluirProduto
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      424D360400000000000036000000280000001000000010000000010020000000
                      000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00035D05FF035D05FFFF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF058C0DFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF05950EFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF05920DFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF06950FFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00035D
                      05FF035D05FF035D05FF035D05FF035D05FF5BF791FF0C9C18FF035D05FF035D
                      05FF035D05FF035D05FF035D05FFFF00FF00FF00FF00FF00FF00035D05FF5BF7
                      91FF3BDA69FF30CF57FF2AC64DFF21B83CFF17A62BFF119F21FF0D9E1CFF0A9A
                      15FF06920EFF05930DFF058B0DFF035D05FFFF00FF00FF00FF00035D05FF5BF7
                      91FF5BF791FF5BF791FF5BF791FF5BF791FF5BF791FF18A92FFF5BF791FF5BF7
                      91FF5BF791FF5BF791FF5BF791FF035D05FFFF00FF00FF00FF00FF00FF00035D
                      05FF035D05FF035D05FF035D05FF035D05FF5BF791FF25BC42FF035D05FF035D
                      05FF035D05FF035D05FF035D05FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF30CE57FF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF3BD968FF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF48EB7FFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF5BF791FF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00035D05FF035D05FFFF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
                    Hint = 'Incluir produto'
                    Kind = bkGlyph
                  end
                  item
                    Action = actAlterarProduto
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      424D360400000000000036000000280000001000000010000000010020000000
                      000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00B78183FFB78183FFB781
                      83FFB78183FFB78183FFB78183FFB78183FFB78183FFB78183FFB78183FFB781
                      83FFB78183FFB78183FFFF00FF00FF00FF00FF00FF00B78183FFFDEFD9FFF4E1
                      C9FFE4CFB4FFD1BCA0FFCDB798FFDAC09AFFE4C599FFE9C896FFEDCB96FFEECC
                      97FFF3D199FFB78183FFFF00FF00FF00FF00FF00FF00B48176FFFEF3E3FFF8E7
                      D3FF494645FF373C3EFF516061FFAE9C82FFBFA889FFD0B48DFFE4C393FFEDCB
                      96FFF3D199FFB78183FFFF00FF00FF00FF00FF00FF00B48176FFFFF7EBFFF9EB
                      DAFFB0A598FF1B617DFF097CA8FF18556FFF66625BFFA79479FFC5AC86FFDCBD
                      8DFFEECD95FFB78183FFFF00FF00FF00FF00FF00FF00BA8E85FFFFFCF4FFFAEF
                      E4FFF2E5D6FF387286FF29799AFF8D787FFF956D6FFF795953FF9D8B73FFBAA3
                      80FFD9BC8CFFB47F81FFFF00FF00FF00FF00FF00FF00BA8E85FFFFFFFDFFFBF4
                      ECFFFAEFE3FFA5B3B1FF7C7078FFE5A6A3FFC89292FFA47272FF765751FF9585
                      6CFFAF9978FFA87779FFFF00FF00FF00FF00FF00FF00CB9A82FFFFFFFFFFFEF9
                      F5FFFBF3ECFFF4EBDFFF85787CFFEEB7B5FFDAA6A6FFC38E8EFF9E6E6EFF7356
                      4FFF93836BFF996E6FFFFF00FF00FF00FF00FF00FF00CB9A82FFFFFFFFFFFFFE
                      FDFFFDF8F4FFFBF3ECFFF0E4D9FFA37978FFE9B5B5FFD9A5A5FFC48F8FFF9D6D
                      6DFF775952FF8F6769FFFF00FF00FF00FF00FF00FF00DCA887FFFFFFFFFFFFFF
                      FFFFFFFEFDFFFEF9F4FFFBF3EBFFE8D9CEFF9E7473FFE8B5B5FFD8A4A4FFC18D
                      8DFF9D6C6CFF7D5556FFFF00FF00FF00FF00FF00FF00DCA887FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFEFDFFFDF9F4FFFBF3EBFFE0CFC5FFA17676FFECB9B9FFD6A2
                      A2FFC68E8EFF965F5DFF585C60FFFF00FF00FF00FF00E3B18EFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFEFDFFFDF8F3FFFDF6ECFFDAC5BCFFAC8080FFF3BC
                      BBFFA3878CFF3392B3FF19ADCCFF19ADCCFFFF00FF00E3B18EFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFCFFFFFEF9FFE3CFC9FFAA7A71FFB278
                      73FF469CBAFF0FCAF4FF00A4E6FF021EAAFF000099FFEDBD92FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4D4D2FFB8857AFFDCA7
                      6AFF10A5CFFF04A8E6FF0936C9FF092CC3FF0318AEFFEDBD92FFFCF7F4FFFCF7
                      F3FFFBF6F3FFFBF6F3FFFAF5F3FFF9F5F3FFF9F5F3FFE1D0CEFFB8857AFFCF9B
                      86FFFF00FF00077DCDFF4860F1FF204ADDFF0416AAFFEDBD92FFDCA887FFDCA8
                      87FFDCA887FFDCA887FFDCA887FFDCA887FFDCA887FFDCA887FFB8857AFFFF00
                      FF00FF00FF00FF00FF003E4BDBFF192DC4FFFF00FF00}
                    Hint = 'Alterar produto'
                    Kind = bkGlyph
                  end>
                Properties.CharCase = ecUpperCase
                Properties.Images = DMBase.ilOpcoes
                Styles.Content = cxstylCor1
                Width = 139
              end
              object cxgrdbtblvwItensITEM_PROD_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_PROD_DESCRICAO'
                Options.Editing = False
                Styles.Content = cxstylCor1
                Width = 226
              end
              object cxgrdbtblvwItensITEM_VARIACAO: TcxGridDBColumn
                Caption = 'Varia'#231#227'o'
                DataBinding.FieldName = 'ITEM_VARIACAO'
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Action = actPesquisarVariacao
                    Default = True
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      424D360400000000000036000000280000001000000010000000010020000000
                      000000000000C40E0000C40E00000000000000000000FF00FF004A667CFFBE95
                      96FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF006B9CC3FF1E89E8FF4B7A
                      A3FFC89693FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF004BB4FEFF51B5FFFF2089
                      E9FF4B7AA2FFC69592FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0051B7FEFF51B3
                      FFFF1D87E6FF4E7AA0FFCA9792FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0051B7
                      FEFF4EB2FFFF1F89E6FF4E7BA2FFB99497FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF0052B8FEFF4BB1FFFF2787D9FF5F6A76FFFF00FF00B0857FFFC09F94FFC09F
                      96FFBC988EFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF0055BDFFFFB5D6EDFFBF9D92FFBB9B8CFFE7DAC2FFFFFFE3FFFFFF
                      E5FFFDFADAFFD8C3B3FFB58D85FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00CEA795FFFDEEBEFFFFFFD8FFFFFFDAFFFFFF
                      DBFFFFFFE6FFFFFFFBFFEADDDCFFAE837FFFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00C1A091FFFBDCA8FFFEF7D0FFFFFFDBFFFFFF
                      E3FFFFFFF8FFFFFFFDFFFFFFFDFFC6A99CFFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00C1A091FFFEE3ACFFF1C491FFFCF2CAFFFFFFDDFFFFFF
                      E4FFFFFFF7FFFFFFF7FFFFFFE9FFEEE5CBFFB9948CFFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00C2A191FFFFE6AEFFEEB581FFF7DCAEFFFEFDD8FFFFFF
                      DFFFFFFFE3FFFFFFE4FFFFFFE0FFF3ECD2FFBB968EFFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00BC978CFFFBE7B7FFF4C791FFF2C994FFF8E5B9FFFEFC
                      D8FFFFFFDDFFFFFFDCFFFFFFE0FFE2D2BAFFB68E86FFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00D9C3A9FFFFFEE5FFF7DCB8FFF2C994FFF5D4
                      A5FFFAE8BDFFFDF4C9FFFDFBD6FFB69089FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00B58D85FFE8DEDDFFFFFEF2FFF9D8A3FFF4C4
                      8CFFF9D49FFFFDEAB8FFD0B49FFFB89086FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00AD827FFFC9AA9EFFEFE0B7FFEFDF
                      B2FFE7CEACFFB89086FFB89086FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00BA968AFFBB98
                      8CFFB79188FFFF00FF00FF00FF00FF00FF00FF00FF00}
                    Hint = 'Pesquisa Varia'#231#227'o'
                    Kind = bkGlyph
                    Stretchable = False
                  end>
                Width = 75
              end
              object cxgrdbtblvwItensITEM_DESC_VARIACAO: TcxGridDBColumn
                Caption = 'Descri'#231#227'o Varia'#231#227'o'
                DataBinding.FieldName = 'ITEM_DESC_VARIACAO'
                Width = 141
              end
              object cxgrdbtblvwItensITEM_UN_FORN: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_UN_FORN'
                Options.Editing = False
                Width = 66
              end
              object cxgrdbtblvwItensITEM_UN: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_UN'
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Action = actPesquisarUN
                    Default = True
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      424D360400000000000036000000280000001000000010000000010020000000
                      000000000000C40E0000C40E00000000000000000000FF00FF004A667CFFBE95
                      96FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF006B9CC3FF1E89E8FF4B7A
                      A3FFC89693FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF004BB4FEFF51B5FFFF2089
                      E9FF4B7AA2FFC69592FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0051B7FEFF51B3
                      FFFF1D87E6FF4E7AA0FFCA9792FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0051B7
                      FEFF4EB2FFFF1F89E6FF4E7BA2FFB99497FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF0052B8FEFF4BB1FFFF2787D9FF5F6A76FFFF00FF00B0857FFFC09F94FFC09F
                      96FFBC988EFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF0055BDFFFFB5D6EDFFBF9D92FFBB9B8CFFE7DAC2FFFFFFE3FFFFFF
                      E5FFFDFADAFFD8C3B3FFB58D85FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00CEA795FFFDEEBEFFFFFFD8FFFFFFDAFFFFFF
                      DBFFFFFFE6FFFFFFFBFFEADDDCFFAE837FFFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00C1A091FFFBDCA8FFFEF7D0FFFFFFDBFFFFFF
                      E3FFFFFFF8FFFFFFFDFFFFFFFDFFC6A99CFFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00C1A091FFFEE3ACFFF1C491FFFCF2CAFFFFFFDDFFFFFF
                      E4FFFFFFF7FFFFFFF7FFFFFFE9FFEEE5CBFFB9948CFFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00C2A191FFFFE6AEFFEEB581FFF7DCAEFFFEFDD8FFFFFF
                      DFFFFFFFE3FFFFFFE4FFFFFFE0FFF3ECD2FFBB968EFFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00BC978CFFFBE7B7FFF4C791FFF2C994FFF8E5B9FFFEFC
                      D8FFFFFFDDFFFFFFDCFFFFFFE0FFE2D2BAFFB68E86FFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00D9C3A9FFFFFEE5FFF7DCB8FFF2C994FFF5D4
                      A5FFFAE8BDFFFDF4C9FFFDFBD6FFB69089FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00B58D85FFE8DEDDFFFFFEF2FFF9D8A3FFF4C4
                      8CFFF9D49FFFFDEAB8FFD0B49FFFB89086FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00AD827FFFC9AA9EFFEFE0B7FFEFDF
                      B2FFE7CEACFFB89086FFB89086FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00BA968AFFBB98
                      8CFFB79188FFFF00FF00FF00FF00FF00FF00FF00FF00}
                    Kind = bkGlyph
                  end
                  item
                    Action = actIncluirConvUN
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      424D360400000000000036000000280000001000000010000000010020000000
                      000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00035D05FF035D05FFFF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF058C0DFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF05950EFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF05920DFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF06950FFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00035D
                      05FF035D05FF035D05FF035D05FF035D05FF5BF791FF0C9C18FF035D05FF035D
                      05FF035D05FF035D05FF035D05FFFF00FF00FF00FF00FF00FF00035D05FF5BF7
                      91FF3BDA69FF30CF57FF2AC64DFF21B83CFF17A62BFF119F21FF0D9E1CFF0A9A
                      15FF06920EFF05930DFF058B0DFF035D05FFFF00FF00FF00FF00035D05FF5BF7
                      91FF5BF791FF5BF791FF5BF791FF5BF791FF5BF791FF18A92FFF5BF791FF5BF7
                      91FF5BF791FF5BF791FF5BF791FF035D05FFFF00FF00FF00FF00FF00FF00035D
                      05FF035D05FF035D05FF035D05FF035D05FF5BF791FF25BC42FF035D05FF035D
                      05FF035D05FF035D05FF035D05FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF30CE57FF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF3BD968FF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF48EB7FFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF5BF791FF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00035D05FF035D05FFFF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
                    Kind = bkGlyph
                  end
                  item
                    Action = actAlterarConvUN
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      424D360400000000000036000000280000001000000010000000010020000000
                      000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00B78183FFB78183FFB781
                      83FFB78183FFB78183FFB78183FFB78183FFB78183FFB78183FFB78183FFB781
                      83FFB78183FFB78183FFFF00FF00FF00FF00FF00FF00B78183FFFDEFD9FFF4E1
                      C9FFE4CFB4FFD1BCA0FFCDB798FFDAC09AFFE4C599FFE9C896FFEDCB96FFEECC
                      97FFF3D199FFB78183FFFF00FF00FF00FF00FF00FF00B48176FFFEF3E3FFF8E7
                      D3FF494645FF373C3EFF516061FFAE9C82FFBFA889FFD0B48DFFE4C393FFEDCB
                      96FFF3D199FFB78183FFFF00FF00FF00FF00FF00FF00B48176FFFFF7EBFFF9EB
                      DAFFB0A598FF1B617DFF097CA8FF18556FFF66625BFFA79479FFC5AC86FFDCBD
                      8DFFEECD95FFB78183FFFF00FF00FF00FF00FF00FF00BA8E85FFFFFCF4FFFAEF
                      E4FFF2E5D6FF387286FF29799AFF8D787FFF956D6FFF795953FF9D8B73FFBAA3
                      80FFD9BC8CFFB47F81FFFF00FF00FF00FF00FF00FF00BA8E85FFFFFFFDFFFBF4
                      ECFFFAEFE3FFA5B3B1FF7C7078FFE5A6A3FFC89292FFA47272FF765751FF9585
                      6CFFAF9978FFA87779FFFF00FF00FF00FF00FF00FF00CB9A82FFFFFFFFFFFEF9
                      F5FFFBF3ECFFF4EBDFFF85787CFFEEB7B5FFDAA6A6FFC38E8EFF9E6E6EFF7356
                      4FFF93836BFF996E6FFFFF00FF00FF00FF00FF00FF00CB9A82FFFFFFFFFFFFFE
                      FDFFFDF8F4FFFBF3ECFFF0E4D9FFA37978FFE9B5B5FFD9A5A5FFC48F8FFF9D6D
                      6DFF775952FF8F6769FFFF00FF00FF00FF00FF00FF00DCA887FFFFFFFFFFFFFF
                      FFFFFFFEFDFFFEF9F4FFFBF3EBFFE8D9CEFF9E7473FFE8B5B5FFD8A4A4FFC18D
                      8DFF9D6C6CFF7D5556FFFF00FF00FF00FF00FF00FF00DCA887FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFEFDFFFDF9F4FFFBF3EBFFE0CFC5FFA17676FFECB9B9FFD6A2
                      A2FFC68E8EFF965F5DFF585C60FFFF00FF00FF00FF00E3B18EFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFEFDFFFDF8F3FFFDF6ECFFDAC5BCFFAC8080FFF3BC
                      BBFFA3878CFF3392B3FF19ADCCFF19ADCCFFFF00FF00E3B18EFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFCFFFFFEF9FFE3CFC9FFAA7A71FFB278
                      73FF469CBAFF0FCAF4FF00A4E6FF021EAAFF000099FFEDBD92FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4D4D2FFB8857AFFDCA7
                      6AFF10A5CFFF04A8E6FF0936C9FF092CC3FF0318AEFFEDBD92FFFCF7F4FFFCF7
                      F3FFFBF6F3FFFBF6F3FFFAF5F3FFF9F5F3FFF9F5F3FFE1D0CEFFB8857AFFCF9B
                      86FFFF00FF00077DCDFF4860F1FF204ADDFF0416AAFFEDBD92FFDCA887FFDCA8
                      87FFDCA887FFDCA887FFDCA887FFDCA887FFDCA887FFDCA887FFB8857AFFFF00
                      FF00FF00FF00FF00FF003E4BDBFF192DC4FFFF00FF00}
                    Kind = bkGlyph
                  end>
                Properties.CharCase = ecUpperCase
                Options.ShowEditButtons = isebAlways
                Styles.Content = cxstylCor1
                Width = 112
              end
              object cxgrdbtblvwItensITEM_FATOR_CONVERSAO: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_FATOR_CONVERSAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'MULTIPLICAR'
                    ImageIndex = 0
                    Value = 'M'
                  end
                  item
                    Description = 'DIVIDIR'
                    Value = 'D'
                  end>
                Options.Editing = False
                Options.ShowEditButtons = isebNever
                Width = 95
              end
              object cxgrdbtblvwItensITEM_QTDE_CONVERSAO: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_QTDE_CONVERSAO'
                Options.Editing = False
                Width = 95
              end
              object cxgrdbtblvwItensITEM_CONVERTER_UNID: TcxGridDBColumn
                Caption = 'Conv. Unid. Principal'
                DataBinding.FieldName = 'ITEM_CONVERTER_UNID'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnChange = cxgrdbtblvwItensITEM_CONVERTER_UNIDPropertiesChange
                Width = 114
              end
              object cxgrdbtblvwItensITEM_QTDE_MOV_ESTOQUE: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_QTDE_MOV_ESTOQUE'
                Options.Editing = False
                Width = 102
              end
              object cxgrdGridDBTableView1ITEM_COD_BARRAS: TcxGridDBColumn
                Caption = 'C'#243'd. de Barras XML'
                DataBinding.FieldName = 'ITEM_COD_BARRAS'
                Options.Editing = False
                Width = 90
              end
              object cxgrdbtblvwItensITEM_QTDE: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_QTDE'
                Options.Editing = False
                Width = 68
              end
              object cxgrdbtblvwItensITEM_QTDE_TRIB: TcxGridDBColumn
                Caption = 'Qtde Trib.'
                DataBinding.FieldName = 'ITEM_QTDE_TRIB'
                Options.Editing = False
              end
              object cxgrdbtblvwItensITEM_VALOR_UNITARIO: TcxGridDBColumn
                Caption = 'Vlr Unit'#225'rio'
                DataBinding.FieldName = 'ITEM_VALOR_UNITARIO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 67
              end
              object cxgrdbtblvwItensITEM_VALOR_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_VALOR_DESC'
                Options.Editing = False
                Width = 59
              end
              object cxgrdbtblvwItensITEM_VALOR_ACRES: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_VALOR_ACRES'
                Options.Editing = False
                Width = 73
              end
              object cxgrdbtblvwItensITEM_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_VALOR_TOTAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 70
              end
              object cxgrdbtblvwItensITEM_CFOP: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_CFOP'
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Action = actPesqCFOP
                    Default = True
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      424D360400000000000036000000280000001000000010000000010020000000
                      000000000000C40E0000C40E00000000000000000000FF00FF004A667CFFBE95
                      96FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF006B9CC3FF1E89E8FF4B7A
                      A3FFC89693FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF004BB4FEFF51B5FFFF2089
                      E9FF4B7AA2FFC69592FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0051B7FEFF51B3
                      FFFF1D87E6FF4E7AA0FFCA9792FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0051B7
                      FEFF4EB2FFFF1F89E6FF4E7BA2FFB99497FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF0052B8FEFF4BB1FFFF2787D9FF5F6A76FFFF00FF00B0857FFFC09F94FFC09F
                      96FFBC988EFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF0055BDFFFFB5D6EDFFBF9D92FFBB9B8CFFE7DAC2FFFFFFE3FFFFFF
                      E5FFFDFADAFFD8C3B3FFB58D85FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00CEA795FFFDEEBEFFFFFFD8FFFFFFDAFFFFFF
                      DBFFFFFFE6FFFFFFFBFFEADDDCFFAE837FFFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00C1A091FFFBDCA8FFFEF7D0FFFFFFDBFFFFFF
                      E3FFFFFFF8FFFFFFFDFFFFFFFDFFC6A99CFFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00C1A091FFFEE3ACFFF1C491FFFCF2CAFFFFFFDDFFFFFF
                      E4FFFFFFF7FFFFFFF7FFFFFFE9FFEEE5CBFFB9948CFFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00C2A191FFFFE6AEFFEEB581FFF7DCAEFFFEFDD8FFFFFF
                      DFFFFFFFE3FFFFFFE4FFFFFFE0FFF3ECD2FFBB968EFFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00BC978CFFFBE7B7FFF4C791FFF2C994FFF8E5B9FFFEFC
                      D8FFFFFFDDFFFFFFDCFFFFFFE0FFE2D2BAFFB68E86FFFF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00D9C3A9FFFFFEE5FFF7DCB8FFF2C994FFF5D4
                      A5FFFAE8BDFFFDF4C9FFFDFBD6FFB69089FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00B58D85FFE8DEDDFFFFFEF2FFF9D8A3FFF4C4
                      8CFFF9D49FFFFDEAB8FFD0B49FFFB89086FFFF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00AD827FFFC9AA9EFFEFE0B7FFEFDF
                      B2FFE7CEACFFB89086FFB89086FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00BA968AFFBB98
                      8CFFB79188FFFF00FF00FF00FF00FF00FF00FF00FF00}
                    Kind = bkGlyph
                  end
                  item
                    Action = actIncluirCFOP
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      424D360400000000000036000000280000001000000010000000010020000000
                      000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00035D05FF035D05FFFF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF058C0DFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF05950EFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF05920DFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF06950FFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00035D
                      05FF035D05FF035D05FF035D05FF035D05FF5BF791FF0C9C18FF035D05FF035D
                      05FF035D05FF035D05FF035D05FFFF00FF00FF00FF00FF00FF00035D05FF5BF7
                      91FF3BDA69FF30CF57FF2AC64DFF21B83CFF17A62BFF119F21FF0D9E1CFF0A9A
                      15FF06920EFF05930DFF058B0DFF035D05FFFF00FF00FF00FF00035D05FF5BF7
                      91FF5BF791FF5BF791FF5BF791FF5BF791FF5BF791FF18A92FFF5BF791FF5BF7
                      91FF5BF791FF5BF791FF5BF791FF035D05FFFF00FF00FF00FF00FF00FF00035D
                      05FF035D05FF035D05FF035D05FF035D05FF5BF791FF25BC42FF035D05FF035D
                      05FF035D05FF035D05FF035D05FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF30CE57FF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF3BD968FF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF48EB7FFF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00035D05FF5BF791FF5BF791FF035D05FFFF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00035D05FF035D05FFFF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
                    Kind = bkGlyph
                  end
                  item
                    Action = actAlterarCFOP
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      424D360400000000000036000000280000001000000010000000010020000000
                      000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                      FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00B78183FFB78183FFB781
                      83FFB78183FFB78183FFB78183FFB78183FFB78183FFB78183FFB78183FFB781
                      83FFB78183FFB78183FFFF00FF00FF00FF00FF00FF00B78183FFFDEFD9FFF4E1
                      C9FFE4CFB4FFD1BCA0FFCDB798FFDAC09AFFE4C599FFE9C896FFEDCB96FFEECC
                      97FFF3D199FFB78183FFFF00FF00FF00FF00FF00FF00B48176FFFEF3E3FFF8E7
                      D3FF494645FF373C3EFF516061FFAE9C82FFBFA889FFD0B48DFFE4C393FFEDCB
                      96FFF3D199FFB78183FFFF00FF00FF00FF00FF00FF00B48176FFFFF7EBFFF9EB
                      DAFFB0A598FF1B617DFF097CA8FF18556FFF66625BFFA79479FFC5AC86FFDCBD
                      8DFFEECD95FFB78183FFFF00FF00FF00FF00FF00FF00BA8E85FFFFFCF4FFFAEF
                      E4FFF2E5D6FF387286FF29799AFF8D787FFF956D6FFF795953FF9D8B73FFBAA3
                      80FFD9BC8CFFB47F81FFFF00FF00FF00FF00FF00FF00BA8E85FFFFFFFDFFFBF4
                      ECFFFAEFE3FFA5B3B1FF7C7078FFE5A6A3FFC89292FFA47272FF765751FF9585
                      6CFFAF9978FFA87779FFFF00FF00FF00FF00FF00FF00CB9A82FFFFFFFFFFFEF9
                      F5FFFBF3ECFFF4EBDFFF85787CFFEEB7B5FFDAA6A6FFC38E8EFF9E6E6EFF7356
                      4FFF93836BFF996E6FFFFF00FF00FF00FF00FF00FF00CB9A82FFFFFFFFFFFFFE
                      FDFFFDF8F4FFFBF3ECFFF0E4D9FFA37978FFE9B5B5FFD9A5A5FFC48F8FFF9D6D
                      6DFF775952FF8F6769FFFF00FF00FF00FF00FF00FF00DCA887FFFFFFFFFFFFFF
                      FFFFFFFEFDFFFEF9F4FFFBF3EBFFE8D9CEFF9E7473FFE8B5B5FFD8A4A4FFC18D
                      8DFF9D6C6CFF7D5556FFFF00FF00FF00FF00FF00FF00DCA887FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFEFDFFFDF9F4FFFBF3EBFFE0CFC5FFA17676FFECB9B9FFD6A2
                      A2FFC68E8EFF965F5DFF585C60FFFF00FF00FF00FF00E3B18EFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFEFDFFFDF8F3FFFDF6ECFFDAC5BCFFAC8080FFF3BC
                      BBFFA3878CFF3392B3FF19ADCCFF19ADCCFFFF00FF00E3B18EFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFCFFFFFEF9FFE3CFC9FFAA7A71FFB278
                      73FF469CBAFF0FCAF4FF00A4E6FF021EAAFF000099FFEDBD92FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4D4D2FFB8857AFFDCA7
                      6AFF10A5CFFF04A8E6FF0936C9FF092CC3FF0318AEFFEDBD92FFFCF7F4FFFCF7
                      F3FFFBF6F3FFFBF6F3FFFAF5F3FFF9F5F3FFF9F5F3FFE1D0CEFFB8857AFFCF9B
                      86FFFF00FF00077DCDFF4860F1FF204ADDFF0416AAFFEDBD92FFDCA887FFDCA8
                      87FFDCA887FFDCA887FFDCA887FFDCA887FFDCA887FFDCA887FFB8857AFFFF00
                      FF00FF00FF00FF00FF003E4BDBFF192DC4FFFF00FF00}
                    Kind = bkGlyph
                  end>
                Options.ShowEditButtons = isebAlways
                Width = 94
              end
              object cxgrdbtblvwItensITEM_CFOP_XML: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_CFOP_XML'
                Options.Editing = False
                Width = 101
              end
              object cxgrdbtblvwItensITEM_NCM: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_NCM'
                Options.Editing = False
                Width = 93
              end
              object cxgrdbtblvwItensITEM_NCM_XML: TcxGridDBColumn
                Caption = 'NCM Xml'
                DataBinding.FieldName = 'ITEM_NCM_XML'
                OnCustomDrawCell = cxgrdbtblvwItensITEM_NCM_XMLCustomDrawCell
                Options.Editing = False
              end
              object cxgrdbtblvwItensITEM_ICMS_ORIGEM: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_ORIGEM'
                Options.Editing = False
                Width = 62
              end
              object cxgrdbtblvwItensITEM_CSOSN_XML: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_CSOSN_XML'
                Options.Editing = False
                Width = 76
              end
              object cxgrdbtblvwItensITEM_ICMS_CSOSN: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_CSOSN'
                OnCustomDrawCell = cxgrdbtblvwItensITEM_ICMS_CSOSNCustomDrawCell
                Options.Editing = False
                Width = 83
              end
              object cxgrdbtblvwItensITEM_CST_XML: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_CST_XML'
                Options.Editing = False
                Width = 75
              end
              object cxgrdbtblvwItensITEM_ICMS_CST: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_CST'
                OnCustomDrawCell = cxgrdbtblvwItensITEM_ICMS_CSTCustomDrawCell
                Options.Editing = False
                Width = 75
              end
              object cxgrdbtblvwItensITEM_ICMS_BC: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_BC'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_ICMS_RED_BC: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_RED_BC'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_ICMS_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_VALOR'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_ICMS_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_ALIQ'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_ICMS_CRED_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_CRED_ALIQ'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_ICMS_CRED_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_CRED_VALOR'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_ICMS_ST_BC: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_ST_BC'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_ICMS_ST_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_ST_VALOR'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_ICMS_ST_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_ST_ALIQ'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_IPI_CST: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_IPI_CST'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_IPI_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_IPI_VALOR'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_IPI_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_IPI_ALIQ'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_PROD_CST_PIS: TcxGridDBColumn
                Caption = 'CST PIS Prod.'
                DataBinding.FieldName = 'ITEM_PROD_CST_PIS'
                Width = 100
              end
              object cxgrdbtblvwItensITEM_PIS_CST: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_PIS_CST'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_PIS_BC: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_PIS_BC'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_PIS_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_PIS_ALIQ'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_PIS_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_PIS_VALOR'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_PROD_CST_COFINS: TcxGridDBColumn
                Caption = 'CST COFINS Prod.'
                DataBinding.FieldName = 'ITEM_PROD_CST_PIS'
                Width = 100
              end
              object cxgrdbtblvwItensITEM_COFINS_CST: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_COFINS_CST'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_COFINS_BC: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_COFINS_BC'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_COFINS_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_COFINS_ALIQ'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_COFINS_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_COFINS_VALOR'
                Options.Editing = False
                Width = 100
              end
              object cxgrdbtblvwItensITEM_CEST: TcxGridDBColumn
                Caption = 'CEST'
                DataBinding.FieldName = 'ITEM_CEST'
              end
              object cxgrdbtblvwItensITEM_PROD_COD_BARRAS: TcxGridDBColumn
                Caption = 'C'#243'd. Barras Produto'
                DataBinding.FieldName = 'ITEM_PROD_BARRAS'
                Options.Editing = False
                VisibleForEditForm = bTrue
              end
              object cxgrdbclmnItensPRD_TIPO_PRODUTO: TcxGridDBColumn
                Caption = 'Tipo Produto'
                DataBinding.FieldName = 'ITEM_TIPO_PRODUTO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'VEICULO'
                    Value = 'V'
                  end
                  item
                    Description = 'ARMAMENTO'
                    Value = 'O'
                  end
                  item
                    Description = 'BALAN'#199'A'
                    Value = 'B'
                  end
                  item
                    Description = 'COMBUSTIVEL GAS'
                    Value = 'C'
                  end
                  item
                    Description = 'DESMEMBRAVEL'
                    Value = 'D'
                  end
                  item
                    Description = 'EMBALAGEM'
                    Value = 'E'
                  end
                  item
                    Description = 'GRADE'
                    Value = 'G'
                  end
                  item
                    Description = 'KIT'
                    Value = 'K'
                  end
                  item
                    Description = 'MAT PRIMA'
                    Value = 'M'
                  end
                  item
                    Description = 'MEDICAMENTO'
                    Value = 'I'
                  end
                  item
                    Description = 'PRODUTO ACAB'
                    Value = 'P'
                  end
                  item
                    Description = 'RESTAURANTE'
                    Value = 'R'
                  end
                  item
                    Description = 'REVENDA'
                    ImageIndex = 0
                    Value = 'N'
                  end
                  item
                    Description = 'SERVI'#199'O'
                    ImageIndex = 0
                    Value = 'S'
                  end
                  item
                    Description = 'USO CONSUMO'
                    Value = 'U'
                  end>
                Properties.ReadOnly = True
                Width = 70
              end
              object cxgrdbtblvwItensPRD_COD_BARRAS: TcxGridDBColumn
                Caption = 'Barras iMendes'
                DataBinding.FieldName = 'PRD_COD_BARRAS'
                Visible = False
              end
              object cxgrdbtblvwItensPRD_DESCRICAO: TcxGridDBColumn
                Caption = 'Descri'#231#227'o iMendes'
                DataBinding.FieldName = 'PRD_DESCRICAO'
                Visible = False
              end
              object cxgrdbtblvwItensPRD_ID: TcxGridDBColumn
                Caption = 'Produto iMendes'
                DataBinding.FieldName = 'PRD_ID'
                Visible = False
              end
              object cxgrdbclmnItensPRD_REFERENCIA: TcxGridDBColumn
                Caption = 'Refer'#234'ncia'
                DataBinding.FieldName = 'PRD_REFERENCIA'
                Options.Editing = False
              end
              object cxgrdbtblvwItensITEM_VALOR_UNITARIO_CONV: TcxGridDBColumn
                Caption = 'Valor Unit'#225'rio Conv.'
                DataBinding.FieldName = 'ITEM_VALOR_UNITARIO_CONV'
                Options.Editing = False
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxgrdbtblvwItens
            end
          end
          object pnl2: TPanel
            Tag = 50
            Left = 2
            Top = 2
            Width = 1708
            Height = 33
            Align = alTop
            Alignment = taLeftJustify
            BevelInner = bvLowered
            Caption = '  Visualizando:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object lblLayout: TLabel
              AlignWithMargins = True
              Left = 1364
              Top = 5
              Width = 65
              Height = 23
              Align = alRight
              Caption = 'Layout Grid'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 13
            end
            object dbedtITEM_PROD_ID: TcxDBTextEdit
              Left = 129
              Top = 7
              DataBinding.DataField = 'ITEM_PROD_ID'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_ITENS
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 111
            end
            object dbedtITEM_PROD_DESCRICAO: TcxDBTextEdit
              Left = 246
              Top = 7
              DataBinding.DataField = 'ITEM_PROD_DESCRICAO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_ITENS
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 442
            end
            object btnLayouts: TcxButton
              AlignWithMargins = True
              Left = 1680
              Top = 5
              Width = 23
              Height = 23
              Hint = 'Configurar Grid'
              Margins.Left = 0
              Align = alRight
              Caption = 'Configurar Grid'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D360400000000000036000000280000001000000010000000010020000000
                000000000000C40E0000C40E0000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000010000
                000A0D0A0865251A17EC5A4238EC1A13105C0000000700000000000000000000
                000000000000000000000000000000000000000000000000000100000009130E
                0C6968554CFEC9AA97FFC8AA97FF584037EA0000000E00000000000000000000
                00000000000000000001000000060000000B0000000D00000010181210697763
                58FED8BBAAFFD8BBA8FFDCC9BCFF5C433AEC0000000D00000002000000060000
                000A0000000D01010119271C1788422D25D84B332BFF3D2921E6836E63FEDCC1
                B2FFDCC2B0FFEAD7CCFF917B71FE1F16145F0000000500000006806054BDC3A3
                96FFCCB5ADFF7A6057FF937A6FFFBFA99CFFDEC8BAFFC7B0A2FFE0C8B8FFDFC7
                B7FFE9DACFFF9B857BFF95827AEC000000100000000100000008B78A79FFF6F0
                ECFFAB9991FFA08A80FFEEE1D9FFF5EDE7FFF0E4DBFFE9D6C8FFE2CCBDFFE2CE
                BFFFA08A80FFBDAFA7FFCDB7AEFF0000000D0000000000000008B98F7EFFF5EF
                EBFF8D7368FFC8B6ADFFB4A098FF8F766AFFB09C93FFD8C8BFFFE5CEBFFFD1B9
                ABFF82675DFFEDE6E0FFB89182FF0000000C0000000000000007BE9381FFD3B6
                A9FF8B6F63FFB7A299FFAE9286FFCDAFA2FFAA8E82FFAF9B92FFE6D1C3FFE6D2
                C7FF7E6459FFF1E9E4FFAE806FFF0000000B0000000000000007C19786FFF7F3
                F0FF9D857AFFC7B8B0FFD5B8ABFFF8F1EDFFEAE2DDFF71574DFFE7D4C6FFD2C0
                B8FF8C746AFFF4ECE8FFB18473FF0000000B0000000000000006C59C8BFFFBF7
                F5FFF8F2EEFFF9F2EEFFD9BCAFFFF6F0ECFFA99891FF937C72FFEEE0D8FFB09C
                92FFB9A9A2FFF7F0ECFFB58877FF0000000A0000000000000006C9A08FFFDCC1
                B5FFDCC0B3FFDCC0B3FFDABEB2FF9D8175FF8F7A72FFCABAB2FFB6A297FF9C80
                73FFD6B8AEFFDABCB1FFB88D7BFF0000000A0000000000000005CCA493FFFDF9
                F8FFFBF6F4FFFBF7F4FFDBC0B5FFAC958AFF987D6FFFA58E85FFB79C90FFF6F0
                EDFFFAF5F2FFFBF6F3FFBC907FFF000000090000000000000005CFA897FFFDFA
                F9FFFBF7F5FFFCF7F5FFDFC5B8FFFAF6F3FFFAF5F3FFF9F5F3FFDDC3B6FFFCF7
                F5FFFBF7F4FFFBF7F4FFC09584FF000000080000000000000004C38A5BFFE6C7
                9EFFD6A771FFD6A56FFFB67948FFD5A26AFFD49F69FFD49E65FFB47443FFD399
                61FFD2985FFFD1965EFFB37240FF000000080000000000000004C58E5EFFF2DB
                B5FFF2DAB3FFF0D7B0FFC6966BFFEFD4AAFFEFD2A7FFEECFA4FFBE895BFFEBCB
                9CFFEAC99AFFEAC696FFB67744FF000000070000000000000002936A48BFC68E
                60FFC58D5FFFC48C5CFFC38A5BFFC28958FFC08756FFC08554FFBE8352FFBD81
                50FFBB7F4DFFBA7E4CFF895C36C10000000400000000}
              PaintStyle = bpsGlyph
              ParentShowHint = False
              ShowHint = True
              TabOrder = 4
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnLayoutsClick
            end
            object cbbLayout: TcxLookupComboBox
              AlignWithMargins = True
              Left = 1435
              Top = 5
              Align = alRight
              ParentFont = False
              Properties.KeyFieldNames = 'LAY_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'LAY_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListOptions.SyncMode = True
              Properties.ListSource = DMLayoutGrid.dsLISTA_LAYOUT
              Properties.OnEditValueChanged = cbbLayoutPropertiesEditValueChanged
              TabOrder = 2
              Width = 216
            end
            object btnSalvarLayout: TcxButton
              AlignWithMargins = True
              Left = 1654
              Top = 5
              Width = 23
              Height = 23
              Hint = 'Configurar Grid'
              Margins.Left = 0
              Align = alRight
              Caption = 'Configurar Grid'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D360400000000000036000000280000001000000010000000010020000000
                000000000000C40E0000C40E0000000000000000000000000004000000130000
                001E000000200000002000000020000000210000002100000021000000220000
                0022000000220000002300000021000000160000000500000012281E16CB3729
                1EFF463A31FFBD8150FFBC7E4DFFB97949FFB67646FFB37141FFB06D3DFFAD68
                39FFAB6535FF42362EFF3D3026FF241A13CE00000015000000193B2C21FF685C
                54FF483C34FFE8C28BFFE7C088FFE6BD85FFE5BB81FFE4B87CFFE3B579FFE2B2
                76FFE2B273FF443931FF51433AFF34261DFF0000001E000000183E2F24FF6C60
                57FF4A3F37FFD9B27DFFD8B07BFFD7AE77FFD7AB74FFD6A970FFD5A66DFFD4A5
                6AFFD4A268FF473B33FF5B4F47FF37291EFF0000001D00000016403126FF6F64
                5CFF4C4038FFFFFFFFFFF7F1EBFFF7F0EBFFF7F0EBFFF7EFEBFFF6EFEAFFF6EF
                EAFFF6EFE9FF463B34FF5D5249FF3A2C21FF0000001B00000014443429FF7367
                5FFF4F443CFFFFFFFFFFF8F2EDFFF8F1EDFFF7F1EDFFF7F0EDFFF8F1EBFFF7F0
                EBFFF7F0ECFF4A4037FF5F534BFF3D2E23FF000000190000001246372CFF776B
                63FF50453DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFF4E433BFF61544CFF403126FF0000001700000010493A2FFF796E
                66FF50453DFF61564EFF60564EFF60554DFF5F544CFF5E544CFF5E534BFF5D52
                4AFF5C5249FF5B5149FF61554DFF433429FF000000150000000E4C3D32FF7C70
                6AFF674E44FF654B42FF634A41FF61473FFF5F473EFF5C443CFF5B433AFF5941
                39FF584038FF573F37FF63574FFF46362DFF000000130000000D4E3F35FF8074
                6DFF6B5248FFF4ECE6FFE9DACEFFE9D8CDFFE9D8CCFFE9D8CBFFE8D7CAFFF3EA
                E2FFF3E9E2FF5A4139FF645850FF483A2FFF000000110000000B514236FF8277
                70FF70564DFFF9F5F2FFF4EAE4FFF1E6DEFFEBDCD2FFE9D9CCFF4E413DFF6053
                4CFFF3EAE3FF5D453CFF655951FF4C3D32FF0000000F00000009534439FF857A
                73FF755A50FFFAF6F3FFF5EDE7FFF4EDE6FFF4ECE6FFEFE2DAFF493D38FF5A4D
                46FFF4EBE4FF60483FFF655A52FF4F3F34FF0000000D0000000755453AFF887D
                76FF795E54FFFAF6F4FFF5EEE9FFF5EDE7FFF4EDE7FFF4ECE6FF473A36FF483D
                36FFE9D9CDFF644C43FF675A52FF514137FF0000000B0000000657483DFF8980
                79FF7C6157FFFAF7F4FFFAF6F4FFFAF6F4FFFAF6F3FFFAF6F3FFFAF5F2FFF5EE
                E9FFF4ECE6FF695046FF82776FFF534439FF000000090000000342352EC05849
                3DFF7F645AFF998178FF967F75FF937A72FF8E786DFF8B7269FF866E64FF8269
                5FFF7D645BFF6E544AFF56453BFF3F332BC20000000500000000000000020000
                0003000000040000000400000004000000040000000500000005000000050000
                00050000000500000006000000060000000400000001}
              OptionsImage.ImageIndex = 4
              PaintStyle = bpsGlyph
              ParentShowHint = False
              ShowHint = True
              TabOrder = 3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnSalvarLayoutClick
            end
          end
          object dbchkXML_ICMS_DESON_TOTAL: TcxDBCheckBox
            AlignWithMargins = True
            Left = 5
            Top = 481
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alBottom
            Caption = 'ICMS Desonerado subtrair do total'
            DataBinding.DataField = 'XML_ICMS_DESON_TOTAL'
            DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
            ParentFont = False
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'S'
            Properties.ValueUnchecked = 'N'
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.BorderColor = clWindowText
            StyleDisabled.TextColor = clBtnText
            TabOrder = 2
          end
        end
      end
      object tsFinceiro: TTabSheet
        Caption = 'Financeiro'
        ImageIndex = 2
        object pnlFinanceiro: TPanel
          Left = 0
          Top = 0
          Width = 1712
          Height = 503
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlFinanceiro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object pnl1: TPanel
            Tag = 50
            Left = 5
            Top = 2
            Width = 1702
            Height = 52
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Duplicatas da Nota Fiscal'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object cxgrdDuplicatas: TcxGrid
            Left = 5
            Top = 54
            Width = 1702
            Height = 444
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvwDuplicatas: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMNotaFiscalRecebida.dsXML_DUPLICATAS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'NFI_SEQUENCIA'
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmnDuplicatasXML_DUP: TcxGridDBColumn
                DataBinding.FieldName = 'XML_DUP'
              end
              object cxgrdbclmnDuplicatasXML_VENCIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'XML_VENCIMENTO'
                Width = 97
              end
              object cxgrdbclmnDuplicatasXML_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'XML_VALOR'
                Styles.Content = cxstylCor3
                Width = 91
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = cxgrdbtblvwDuplicatas
            end
          end
        end
      end
      object tsLotes: TTabSheet
        Caption = 'Lotes'
        ImageIndex = 5
        object cxGrid1: TcxGrid
          Left = 0
          Top = 0
          Width = 1712
          Height = 503
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = '3'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxGridDBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnFocusedRecordChanged = cxGridDBTableView1FocusedRecordChanged
            DataController.DataSource = DMNotaFiscalRecebida.dsXML_ITENS_LOTE
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                FieldName = 'NFI_SEQUENCIA'
              end>
            DataController.Summary.SummaryGroups = <>
            FilterRow.Visible = True
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            Styles.Content = cxstylCor1
            Styles.ContentEven = cxstylCor2
            object cxGridDBTableView1Seq: TcxGridDBColumn
              Caption = 'Seq. XML'
              DataBinding.FieldName = 'Seq'
              Width = 64
            end
            object cxGridDBTableView1descricao_xml: TcxGridDBColumn
              Caption = 'Produto'
              DataBinding.FieldName = 'descricao_xml'
              Width = 400
            end
            object cxGridDBTableView1nLote: TcxGridDBColumn
              Caption = 'N'#250'mero Lote'
              DataBinding.FieldName = 'nLote'
            end
            object cxGridDBTableView1qLote: TcxGridDBColumn
              Caption = 'Quantidade'
              DataBinding.FieldName = 'qLote'
            end
            object cxGridDBTableView1dFab: TcxGridDBColumn
              Caption = 'Fabrica'#231#227'o'
              DataBinding.FieldName = 'dFab'
            end
            object cxGridDBTableView1dVal: TcxGridDBColumn
              Caption = 'Validade'
              DataBinding.FieldName = 'dVal'
            end
            object cxGridDBTableView1vAnoFab: TcxGridDBColumn
              Caption = 'Ano Fab.'
              DataBinding.FieldName = 'vAnoFab'
              Width = 64
            end
            object cxGridDBTableView1vAnoMod: TcxGridDBColumn
              Caption = 'Ano Mod.'
              DataBinding.FieldName = 'vAnoMod'
              Width = 64
            end
            object cxGridDBTableView1id_produto: TcxGridDBColumn
              Caption = 'Id Produto'
              DataBinding.FieldName = 'id_produto'
              Width = 68
            end
          end
          object cxGridLevel3: TcxGridLevel
            GridView = cxGridDBTableView1
          end
        end
      end
    end
    inherited pnlControles: TPanel
      Left = 5
      Top = 597
      Width = 1720
      StyleElements = [seFont, seClient, seBorder]
      ExplicitLeft = 5
      ExplicitTop = 597
      ExplicitWidth = 1720
      inherited btnCancelar: TcxButton
        Left = 1471
        Width = 123
        LookAndFeel.SkinName = ''
        TabOrder = 5
        ExplicitLeft = 1471
        ExplicitWidth = 123
      end
      inherited btnSalvar: TcxButton
        Left = 601
        LookAndFeel.SkinName = ''
        TabOrder = 0
        ExplicitLeft = 601
      end
      inherited btnConfirmar: TcxButton
        Left = 1594
        Width = 123
        Caption = 'Importar [F12]'
        LookAndFeel.SkinName = ''
        OptionsImage.Glyph.Data = {
          424D361200000000000036000000280000003000000018000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00B5763FFFB5763FFFB5763FFFB5763FFFB5763FFFB576
          3FFFB5763FFFB5763FFFB5763FFFB5763FFFB5763FFFB5763FFFB5763FFFB576
          3FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF009E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E
          9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E
          9EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00D4B493FFECE0D3FFF4EAE4FFE9DDCEFFF0E5DCFFECE0D3FFEEE4
          D9FFEEE1D5FFEFE2D7FFEEE3D8FFEDE1D4FFF0E7DBFFF3EAE2FFEBDDCEFFE9D9
          C9FFD7B99BFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00B2B2B2FFB7B7B7FFBABABAFFB7B7B7FFB9B9B9FFB7B7B7FFB8B8
          B8FFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFB9B9B9FFBABABAFFB7B7B7FFB6B6
          B6FFC2C2C2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFEFEFFFFFF
          FF00E5D4C3FFE8D8C6FFF4EDE6FFFAF6F4FFEEE3D7FFF8F3EFFFF1E7DCFFF6EF
          E7FFF2ECE2FFF3EAE2FFF5EEE8FFF0E7DDFFF7F1ECFFF6EFE8FFF2E9DFFFF6F1
          EBFFDDC5AAFFFCFAF9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFEFEFFFFFF
          FF00E6E6E6FFB5B5B5FFBBBBBBFFBDBDBDFFB8B8B8FFBCBCBCFFB9B9B9FFBBBB
          BBFFBABABAFFBABABAFFBBBBBBFFB9B9B9FFBCBCBCFFBBBBBBFFBABABAFFBCBC
          BCFFB1B1B1FFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00DBC0A0FFF7F3ECFFDBC2A5FFFFFFFF00D2B48FFFFDFBFAFFDAC0A4FFF1E8
          DDFFE6D6C3FFE4D4BDFFF2EAE2FFD9BFA1FFF9F8F5FFDCC2A7FFFAFAF7FFD7BB
          9BFFF1E7DCFFE0C6A8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00C1C1C1FFBCBCBCFFB0B0B0FFBFBFBFFFACACACFFBEBEBEFFAFAFAFFFB9B9
          B9FFB5B5B5FFB4B4B4FFBABABAFFAFAFAFFFBDBDBDFFB0B0B0FFBEBEBEFFB0B0
          B0FFB9B9B9FFD1D1D1FFFFFFFF00FFFFFF00FFFFFF00FFFFFEFFFFFFFF00FCFA
          F7FFDEC8ABFFFFFFFF00F8F5F0FFFFFFFF00F0E7DAFFFFFFFF00F2E8DFFFFDFC
          FBFFF7F3EEFFF5F0E8FFFFFFFF00F1E8DDFFFFFFFF00F3EBE3FFFFFFFF00F5EE
          E5FFFDFCFAFFDAC09FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
          FBFFB1B1B1FFBFBFBFFFBDBDBDFFC0C0C0FFB9B9B9FFBFBFBFFFBABABAFFBFBF
          BFFFBCBCBCFFBBBBBBFFBFBFBFFFB9B9B9FFBFBFBFFFBABABAFFC0C0C0FFBDBD
          BDFFBEBEBEFFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFEFEFFFFFFFF00DEC7
          A9FFF4ECE2FFDEC7AAFFEDE1D2FFECE2D3FFD3B28CFFFFFFFF00CCA97CFFF8F4
          EEFFE2CEB5FFDCC3A6FFFCFBF9FFCBA577FFFFFFFEFFD8BD9BFFF5EEE5FFE2CF
          B7FFE1CCB2FFECE0D0FFE7D5BFFFFFFFFF00FFFFFF00FEFEFEFFFFFFFF00D1D1
          D1FFBABABAFFB1B1B1FFB8B8B8FFB8B8B8FFACACACFFBFBFBFFFA9A9A9FFBCBC
          BCFFB3B3B3FFB0B0B0FFBEBEBEFFA8A8A8FFBFBFBFFFAEAEAEFFBBBBBBFFB4B4
          B4FFB3B3B3FFB7B7B7FFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D7BA
          95FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFEFEFFFFFFFF00FEFEFDFFFFFF
          FF00FFFFFF00FEFEFEFFFFFFFF00FEFEFDFFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFEFFFEFDFDFFD8BB97FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B1B1
          B1FFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBF
          BFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBF
          BFFFC0C0C0FFBFBFBFFFBABABAFFFFFFFF00FFFFFF00FFFFFF00EEE0D0FFE9D8
          C4FFEDE0D1FFD0B087FFFFFFFF00CAA473FFE8D8C3FFF5EFE7FFC39964FFFDFD
          FEFFDBC1A1FFD2B38CFFFFFFFF00C59D6AFFEEE2D4FFEEE2D5FFD1AF86FFFFFF
          FF00C9A270FFEDE1D1FFE1CEB4FFFAF6F1FFFFFFFF00FFFFFF00E8E8E8FFB5B5
          B5FFB7B7B7FFABABABFFC0C0C0FFA8A8A8FFB5B5B5FFBBBBBBFFA5A5A5FFBFBF
          BFFFAFAFAFFFACACACFFBFBFBFFFA6A6A6FFB8B8B8FFB8B8B8FFABABABFFC0C0
          C0FFA8A8A8FFB7B7B7FFB2B2B2FFF8F8F8FFFFFFFF00FFFFFF00DEC6A7FFFFFF
          FF00FFFFFF00FBF9F7FFFFFFFF00F6EFE7FFFFFFFF00FFFFFF00F2EBE1FFFFFF
          FF00FBFBF9FFF6F3F0FFFFFFFF00F5EFE7FFFFFFFF00FFFFFF00F8F1EAFFFFFF
          FF00F8F4EEFFFFFFFF00FDFAF8FFDEC7A9FFFFFFFF00FFFFFF00C3C3C3FFBFBF
          BFFFBFBFBFFFBEBEBEFFC0C0C0FFBCBCBCFFBFBFBFFFC0C0C0FFBABABAFFBFBF
          BFFFBEBEBEFFBCBCBCFFBFBFBFFFBBBBBBFFC0C0C0FFBFBFBFFFBDBDBDFFC0C0
          C0FFBCBCBCFFC1C1C1FFBEBEBEFFCACACAFFFFFFFF00EFE4D2FFDFCCABFFFEFF
          F9FFFEFFFBFFFCFDF8FFFBFCF4FFFEFEFAFFF7F1E9FFF9F4EEFFFDFEF9FFFCF9
          F1FFFFFFFCFFFFFFFAFFFFFBF4FFFFFFFCFFFAF4EDFFF7F3EBFFFCFAF5FFFAF9
          F1FFFEFFFBFFFEFFF8FFFCFDF5FFDECAA5FFFFFFFF00E1E1E1FFB1B1B1FFBFBF
          BFFFBFBFBFFFBEBEBEFFBEBEBEFFBFBFBFFFBCBCBCFFBCBCBCFFBFBFBFFFBDBD
          BDFFBFBFBFFFBFBFBFFFBEBEBEFFBFBFBFFFBCBCBCFFBCBCBCFFBEBEBEFFBDBD
          BDFFBFBFBFFFBFBFBFFFBEBEBEFFB2B2B2FFFFFFFF00B5763FFFB5763FFFB576
          3FFFB5763FFFB5763FFFB5763FFFB5763FFFDAB087FFDAB086FFB5763FFFB576
          3FFFB5763FFFB5763FFFB5763FFFB5763FFFDAB086FFDAB087FFB5763FFFB576
          3FFFB5763FFFB5763FFFB5763FFFB5763FFFB5763FFF9E9E9EFF9E9E9EFF9E9E
          9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFACACACFFACACACFF9E9E9EFF9E9E
          9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFACACACFFACACACFF9E9E9EFF9E9E
          9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFFFFFFF00C59671FFBD8E
          5DFFBD8D5DFFBD8D5DFFBD8D5CFFBE8F5FFFDAB289FFDAB087FFBE8A58FF7751
          18FF126716FF126716FF7D5118FFBF8A58FFDAB087FFDAB289FFBE8E5DFFBC8A
          59FFBD8D5DFFBD8D5CFFC29768FFB47749FFFFFFFF00FFFFFF00BBBBBBFFA3A3
          A3FFA3A3A3FFA3A3A3FFA3A3A3FFA3A3A3FFACACACFFACACACFFA2A2A2FF9292
          92FF8B8B8BFF8B8B8BFF939393FFA2A2A2FFACACACFFACACACFFA3A3A3FFA2A2
          A2FFA3A3A3FFA3A3A3FFA5A5A5FFA8A8A8FFFFFFFF00FFFFFF00FFFFFF00BB88
          57FFB5763FFFB57841FFB37942FFBA854FFFDAB28AFFDBB289FFA4804FFF196D
          1FFF47CD92FF46CD92FF196D1FFFA7824FFFDCB289FFDAB289FFB9804DFFC394
          69FFB07C43FFB17941FFB37C43FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A9A9
          A9FF9E9E9EFF9E9E9EFF9E9E9EFFA2A2A2FFACACACFFACACACFF9F9F9FFF8D8D
          8DFFA3A3A3FFA3A3A3FF8D8D8DFFA0A0A0FFACACACFFACACACFFA3A3A3FFA8A8
          A8FF9E9E9EFF9E9E9EFF9F9F9FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DCB28AFFDBB188FFDCB2
          89FFDCB289FFDDB289FFDCB289FFDBB188FFDBB189FFFFFFFF00FCF9F6FFFFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ACACACFFACACACFFACAC
          ACFFACACACFFACACACFFACACACFFACACACFFACACACFFFFFFFF00FBFBFBFFFFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001E7127FFDCB28AFFDCB2
          8AFFDCB28AFFDCB28AFFDCB28AFFDCB28AFF1E7127FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008F8F8FFFACACACFFACAC
          ACFFACACACFFACACACFFACACACFFACACACFF8F8F8FFFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FEFFFEFFFFFFFF00FFFFFF0023752DFF81E0BEFF7FDCB7FF76D4
          AEFF75D4ADFF73D4ACFF72D3ACFF7CD8B2FF7EDBB7FF23752DFFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00909090FFADADADFFACACACFFAAAA
          AAFFAAAAAAFFAAAAAAFFAAAAAAFFABABABFFACACACFF909090FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00F4FAF7FF287A34FF8AD5B8FF91D4B6FF9DD8BBFFA5DD
          C1FF9CD6B9FF9BD6B8FFA0D9BBFF97D3B2FF8ECEACFF84CFAEFF287A34FFFFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FAFAFAFF919191FFACACACFFACACACFFAEAEAEFFB0B0
          B0FFAEAEAEFFAEAEAEFFAFAFAFFFADADADFFABABABFFAAAAAAFF919191FFFFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00328340FF328340FF328340FF328340FFBDE3
          D0FFABDBC3FFA8D9C1FFB8E1CDFF328340FF328340FF328340FF328340FFFFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00949494FF949494FF949494FF949494FFB4B4
          B4FFB1B1B1FFB0B0B0FFB3B3B3FF949494FF949494FF949494FF949494FFFFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00429155FFD1EC
          E0FFBBE1D0FFB7DFCDFFCAE8D9FF429155FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00989898FFB7B7
          B7FFB5B5B5FFB3B3B3FFB7B7B7FF989898FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFFFF00FFFFFF0049975FFFC4E4
          D9FFC9E6DDFFC4E4D9FFC3E3D8FF49975FFFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFB5B5
          B5FFB7B7B7FFB6B6B6FFB5B5B5FF9A9A9AFFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004C9A63FFD7ED
          E8FFD7EDE8FFD2EAE4FFD6ECE7FF4C9A63FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009B9B9BFFB9B9
          B9FFB9B9B9FFB8B8B8FFB8B8B8FF9B9B9BFFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FEFFFFFFFFFFFF00FFFFFF005EAA7BFFFFFF
          FF00FFFBFFFFFFFAFFFFFFFFFF005EAA7BFFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A0A0A0FFBFBF
          BFFFBFBFBFFFBFBFBFFFC0C0C0FFA0A0A0FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0071BC94FFFEFF
          FFFFF2F9F6FFF2F9F6FFF3FAF7FF71BC94FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFBFBF
          BFFFBDBDBDFFBDBDBDFFBDBDBDFFA5A5A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0081C9A8FF81C9
          A8FF81C9A8FF81C9A8FF81C9A8FF81C9A8FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A9A9A9FFA9A9
          A9FFA9A9A9FFA9A9A9FFA9A9A9FFA9A9A9FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        TabOrder = 6
        OnExit = btnConfirmarExit
        ExplicitLeft = 1594
        ExplicitWidth = 123
      end
      inherited btnFechar: TcxButton
        Left = 725
        LookAndFeel.SkinName = ''
        TabOrder = 1
        ExplicitLeft = 725
      end
      inherited btnProximo: TcxButton
        Left = 849
        LookAndFeel.SkinName = ''
        TabOrder = 2
        ExplicitLeft = 849
      end
      object btnAbrirXML: TcxButton
        Left = 973
        Top = 3
        Width = 124
        Height = 30
        Align = alRight
        Caption = 'Abrir XML [F1]'
        LookAndFeel.NativeStyle = True
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D361200000000000036000000280000003000000018000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00148BD2FF148B
          D2FF148BD2FF5FB0E1FFABD6EFFFEFF7FCFFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E
          9EFF9E9E9EFFBDBDBDFFDDDDDDFFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00148BD2FF8CE4
          F6FF98EEFBFF73D5F1FF50BBE6FF32A3DCFF148BD2FF148BD2FF47A5DCFF8AC6
          E9FFCDE6F6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFB3B3
          B3FFB5B5B5FFAFAFAFFFA9A9A9FFA4A4A4FF9E9E9EFF9E9E9EFFB3B3B3FFCFCF
          CFFFEBEBEBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00158CD3FF85DC
          F3FFA4F7FEFF8CF1FFFF81EFFFFF73EBFFFF69E8FFFF6DD6F3FF4DBDE9FF32A7
          DFFF1990D4FF148BD2FF148BD2FF2E98D7FF73BAE5FFB4DAF1FFF3F9FDFFFFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFB1B1
          B1FFB7B7B7FFB5B5B5FFB3B3B3FFB2B2B2FFB1B1B1FFAFAFAFFFA9A9A9FFA4A4
          A4FF9F9F9FFF9E9E9EFF9E9E9EFFA9A9A9FFC6C6C6FFE0E0E0FFFAFAFAFFFFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00198FD4FF57BB
          E5FFA5F7FEFF95F4FFFF87F0FFFF7CEDFFFF70EAFFFF63E6FFFF58E3FFFF4DE0
          FFFF46DDFFFF40DCFFFF46C7F0FF31AAE1FF1C94D6FF148BD2FF148BD2FFFAFD
          FEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFA9A9
          A9FFB7B7B7FFB6B6B6FFB4B4B4FFB3B3B3FFB2B2B2FFB0B0B0FFAFAFAFFFAEAE
          AEFFADADADFFACACACFFAAAAAAFFA5A5A5FFA0A0A0FF9E9E9EFF9E9E9EFFFDFD
          FDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00148BD2FF2698
          D7FFA7F7FEFF9FF6FFFF8DF2FFFF82EFFFFF76EBFFFF6AE8FFFF5FE5FFFF53E1
          FFFF49DFFFFF41DCFFFF3FDCFFFF3FDCFFFF3FDCFFFF3FDCFFFF239DDBFF44A3
          DCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA1A1
          A1FFB7B7B7FFB7B7B7FFB5B5B5FFB4B4B4FFB2B2B2FFB1B1B1FFB0B0B0FFAEAE
          AEFFADADADFFADADADFFACACACFFACACACFFACACACFFACACACFFA2A2A2FFB2B2
          B2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00148BD2FF148B
          D2FF8BDFF4FFAAF7FEFF92F3FFFF88F0FFFF7EEEFFFF71EAFFFF66E7FFFF59E3
          FFFF4FE1FFFF46DEFFFF3FDCFFFF3FDCFFFF3FDCFFFF3FDCFFFF4CCBF1FF148B
          D2FFFBFDFFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E
          9EFFB2B2B2FFB7B7B7FFB5B5B5FFB4B4B4FFB3B3B3FFB2B2B2FFB1B1B1FFAFAF
          AFFFAEAEAEFFADADADFFACACACFFACACACFFACACACFFACACACFFABABABFF9E9E
          9EFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00148BD2FF36B5
          E6FF59BBE5FFABF8FEFF9BF5FFFF8EF2FFFF84F0FFFF79EDFFFF6CE9FFFF60E6
          FFFF55E2FFFF4BDFFFFF43DCFFFF3FDCFFFF3FDCFFFF3FDCFFFF3FDCFFFF259E
          DBFF43A3DBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA6A6
          A6FFAAAAAAFFB8B8B8FFB6B6B6FFB5B5B5FFB4B4B4FFB3B3B3FFB1B1B1FFB0B0
          B0FFAFAFAFFFAEAEAEFFADADADFFACACACFFACACACFFACACACFFACACACFFA2A2
          A2FFB2B2B2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00148BD2FF5CE3
          FCFF2798D7FFA6F8FFFFA5F8FEFF93F4FFFF8AF2FFFF7FEEFFFF73EBFFFF67E7
          FFFF5BE3FFFF50E0FFFF47DEFFFF40DDFFFF3FDCFFFF3FDCFFFF3FDCFFFF50CC
          F1FF148BD2FFF5FAFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFAFAF
          AFFFA1A1A1FFB7B7B7FFB7B7B7FFB5B5B5FFB4B4B4FFB3B3B3FFB2B2B2FFB1B1
          B1FFAFAFAFFFAEAEAEFFADADADFFADADADFFACACACFFACACACFFACACACFFABAB
          ABFF9E9E9EFFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00148BD2FF61E9
          FFFF148BD2FF8EE0F4FFABF9FEFF9AF5FFFF90F3FFFF85EFFFFF7AEDFFFF6EEA
          FFFF62E6FFFF56E3FFFF4CE0FFFF43DEFFFF3FDCFFFF3FDCFFFF3FDCFFFF3FDC
          FFFF269EDCFF379CD9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFB0B0
          B0FF9E9E9EFFB2B2B2FFB8B8B8FFB6B6B6FFB5B5B5FFB4B4B4FFB3B3B3FFB1B1
          B1FFB0B0B0FFAFAFAFFFAEAEAEFFADADADFFACACACFFACACACFFACACACFFACAC
          ACFFA2A2A2FFADADADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00148BD2FF50E5
          FFFF0D9FE0FF59BBE5FFA9F8FEFFA3F7FFFF94F4FFFF8CF2FFFF81EEFFFF75EB
          FFFF68E8FFFF5CE4FFFF52E1FFFF48DFFFFF40DCFFFF3FDCFFFF3FDCFFFF3FDC
          FFFF54CEF2FF148BD2FFEEF7FCFFFFFFFF00FFFFFF00FFFFFF009E9E9EFFAFAF
          AFFFA1A1A1FFAAAAAAFFB7B7B7FFB7B7B7FFB5B5B5FFB5B5B5FFB3B3B3FFB2B2
          B2FFB1B1B1FFAFAFAFFFAEAEAEFFADADADFFACACACFFACACACFFACACACFFACAC
          ACFFACACACFF9E9E9EFFF8F8F8FFFFFFFF00FFFFFF00FFFFFF00148BD2FF3FE0
          FFFF03BEF6FF2999D8FFA5F8FFFFABF9FEFF99F6FFFF98F4FFFFA0F5FEFF97F3
          FEFF88F0FFFF75EBFFFF63E6FFFF50E1FFFF45DDFFFF3FDCFFFF3FDCFFFF3FDC
          FFFF3FDCFFFF279FDCFF2C97D7FFFFFFFF00FFFFFF00FFFFFF009E9E9EFFADAD
          ADFFA4A4A4FFA2A2A2FFB7B7B7FFB8B8B8FFB6B6B6FFB6B6B6FFB6B6B6FFB6B6
          B6FFB4B4B4FFB2B2B2FFB0B0B0FFAEAEAEFFADADADFFACACACFFACACACFFACAC
          ACFFACACACFFA2A2A2FFA8A8A8FFFFFFFF00FFFFFF00FFFFFF00148BD2FF2EDC
          FFFF00C8FDFF148BD2FF148BD2FF34A1DBFF4EB3E2FF67C6E9FF7CD5F0FF92E6
          F7FF9EF6FEFF9DF5FEFF96F3FFFF8CF1FEFF72E9FEFF41DDFFFF3FDCFFFF3FDC
          FFFF3FDCFFFF57CFF2FF148BD2FFD7EBF8FFFFFFFF00FFFFFF009E9E9EFFABAB
          ABFFA5A5A5FF9E9E9EFF9E9E9EFFA4A4A4FFA8A8A8FFACACACFFB0B0B0FFB3B3
          B3FFB6B6B6FFB6B6B6FFB6B6B6FFB4B4B4FFB2B2B2FFADADADFFACACACFFACAC
          ACFFACACACFFACACACFF9E9E9EFFEFEFEFFFFFFFFF00FFFFFF00148BD2FF2CDC
          FFFF00CBFFFF01C6FCFF08B0ECFF0DA3E3FF1196DAFF148BD2FF148BD2FF148B
          D2FF148BD2FF31A0DBFF47B2E2FF5BC3E9FF6BD2F0FF7BE1F7FF89F0FFFF83EE
          FEFF7CECFEFF76EBFFFF279FDCFF148BD2FFFFFFFF00FFFFFF009E9E9EFFABAB
          ABFFA6A6A6FFA5A5A5FFA3A3A3FFA1A1A1FFA0A0A0FF9E9E9EFF9E9E9EFF9E9E
          9EFF9E9E9EFFA3A3A3FFA7A7A7FFABABABFFAEAEAEFFB1B1B1FFB4B4B4FFB3B3
          B3FFB3B3B3FFB2B2B2FFA2A2A2FF9E9E9EFFFFFFFF00FFFFFF00148BD2FF2DDB
          FFFF00CBFFFF00CBFFFF00CBFFFF00CBFFFF00CBFFFF00CBFFFF00CBFFFF00CA
          FEFF05BCF4FF09ADEAFF0E9FE0FF138DD3FF148BD2FF148BD2FF148BD2FF2B9F
          DBFF3CAFE2FF4BBEE9FF3DB4E5FF148BD2FFEAF5FBFFFFFFFF009E9E9EFFABAB
          ABFFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6
          A6FFA4A4A4FFA2A2A2FFA1A1A1FF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFA3A3
          A3FFA6A6A6FFA9A9A9FFA7A7A7FF9E9E9EFFF7F7F7FFFFFFFF00148BD2FF2EDA
          FFFF00CBFFFF00CBFFFF00CBFFFF00CBFFFF00CBFFFF00CBFFFF00CBFFFF00CB
          FFFF00CBFFFF00CBFFFF00CBFFFF00CBFFFF00CBFFFF00CBFFFF03C2F8FF5FCD
          EEFF148BD2FF178DD3FF148BD2FF148BD2FFDDEFF9FFFFFFFF009E9E9EFFABAB
          ABFFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6
          A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA5A5A5FFACAC
          ACFF9E9E9EFFA0A0A0FF9E9E9EFF9E9E9EFFF1F1F1FFFFFFFF00148BD2FF2EDA
          FFFF00CBFFFF01CCFFFF01CCFFFF01CCFFFF01CCFFFF01CCFFFF00CAFFFF4CE3
          FFFF95F7FFFF90F5FFFF90F5FFFF8FF5FFFF8FF5FFFF8FF5FFFF8DF5FFFF8DF5
          FFFF148BD2FFEEF7FCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFABAB
          ABFFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFAEAE
          AEFFB6B6B6FFB5B5B5FFB5B5B5FFB5B5B5FFB5B5B5FFB5B5B5FFB5B5B5FFB5B5
          B5FF9E9E9EFFF4F4F4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00148BD2FF2FDA
          FFFF00C9FFFF00CAFFFF00CAFFFF00CAFFFF00CAFFFF00CAFFFF00CCFFFF24A1
          DFFF54AADDFF148BD2FF148BD2FF148BD2FF148BD2FF289E45FF22973CFF1C8F
          33FF17872AFF128122FF0F7B1BFF429548FFFFFFFF00FFFFFF009E9E9EFFABAB
          ABFFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FFAAAA
          AAFFAFAFAFFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF969696FF949494FF9292
          92FF909090FF8F8F8FFF8D8D8DFFA5A5A5FFFFFFFF00FFFFFF00148BD2FFAFFD
          FFFF7AEFFFFF7CEFFFFF7CEFFFFF7CEFFFFF7CEFFFFF7CEFFFFF7EF3FFFF58B2
          E2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF005AB46CFF39B45EFF5AD9
          84FF42BE69FF3AB55FFF35AF58FF0C7716FFFFFFFF00FFFFFF009E9E9EFFB8B8
          B8FFB3B3B3FFB3B3B3FFB3B3B3FFB3B3B3FFB3B3B3FFB3B3B3FFB4B4B4FFB8B8
          B8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ADADADFF9B9B9BFFA4A4
          A4FF9E9E9EFF9B9B9BFF9A9A9AFF8C8C8CFFFFFFFF00FFFFFF001F91D4FF2497
          D6FF148BD2FF148BD2FF148BD2FF148BD2FF148BD2FF148BD2FF2295D5FFB7DB
          F1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0055AE65FF32AC
          55FF5AD984FF3AB55FFF35AF58FF0C7716FFFFFFFF00FFFFFF00A4A4A4FFA1A1
          A1FF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFA1A1A1FFDDDD
          DDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ACACACFF9999
          99FFA4A4A4FF9B9B9BFF9A9A9AFF8C8C8CFFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF0097D4A1FFFFFFFF00FFFFFF00FFFFFF0022973CFF5AD9
          84FF42BE69FF3AB55FFF35AF58FF0C7716FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00C8C8C8FFFFFFFF00FFFFFF00FFFFFF00949494FFA4A4
          A4FF9E9E9EFF9B9B9BFF9A9A9AFF8C8C8CFFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF0035AF58FF63BE76FFC7E6CAFF289E45FF5AD984FF4BCA
          74FF42BE69FF259B41FF35AF58FF0C7716FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF009A9A9AFFAFAFAFFFE2E2E2FF969696FFA4A4A4FFA0A0
          A0FF9E9E9EFF959595FF9A9A9AFF8C8C8CFFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF0065C17AFF44C16CFF37B25BFF5AD984FF54D37DFF4BCA
          74FF17872AFF489D51FF21953AFF0C7716FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00B0B0B0FF9E9E9EFF9B9B9BFFA4A4A4FFA3A3A3FFA0A0
          A0FF909090FFA8A8A8FF949494FF8C8C8CFFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00CAE9CDFF31AB53FF4DCC77FF5AD984FF54D37DFF1C8F
          33FFBFDDC1FFFFFFFF0045984CFF0C7716FFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00E3E3E3FF999999FFA1A1A1FFA4A4A4FFA3A3A3FF9292
          92FFE0E0E0FFFFFFFF00A6A6A6FF8C8C8CFFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00C9E8CCFF2DA54CFF289E45FF22973CFFC1E0
          C3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00E2E2E2FF979797FF969696FF949494FFE0E0
          E0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        OptionsImage.NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnAbrirXMLClick
      end
      object btnAbrirProdutos: TcxButton
        Left = 1347
        Top = 3
        Width = 124
        Height = 30
        Hint = 'F9 - Pr'#243'xima Aba'
        Align = alRight
        Caption = 'Produtos [F2]'
        LookAndFeel.NativeStyle = True
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D360900000000000036000000280000001800000018000000010020000000
          000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000094C3FF0066
          90FF006690FF006690FF006690FF006690FF006690FF006690FF006690FF0066
          90FF006690FF006690FF006690FF006690FF006690FF006690FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000094C3FF1FA2
          DCFF6DC6EFFF67C4EDFF61C1ECFF5BBEECFF55BCEBFF4EB9E9FF47B6E8FF40B3
          E6FF39B0E5FF33AEE4FF33AEE4FF33AEE4FF008DBBFF00628BFF00658FFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000094C3FF7ACC
          F1FF74C9F0FF6DC6EFFF67C4EDFF61C1ECFF5BBEECFF55BCEBFF4EB9E9FF47B6
          E8FF40B3E6FF3DB2E6FF36AFE4FF33AEE4FF30A9DEFF005C84FF006993FF0066
          90FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000094C3FF81CF
          F3FF7ACCF1FF74C9F0FF6DC6EFFF67C4EDFF61C1ECFF5BBEECFF58BDEBFF51BA
          EAFF4AB7E8FF44B5E7FF3DB2E6FF36AFE4FF33AEE4FF006189FF006089FF0073
          9FFF006690FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF000094C3FF87D1
          F4FF81CFF3FF7ACCF1FF74C9F0FF71C8EFFF6AC5EEFF64C2EDFF5EC0ECFF58BD
          EBFF51BAEAFF4AB7E8FF44B5E7FF3DB2E6FF36AFE4FF00658EFF005E87FF0070
          9BFF007CA8FF006690FFFF00FF00FF00FF00FF00FF00FF00FF000094C3FF8AD2
          F4FF8AD2F4FF84D0F3FF7DCDF2FF77CAF1FF71C8EFFF6AC5EEFF64C2EDFF5EC0
          ECFF58BDEBFF51BAEAFF4AB7E8FF44B5E7FF3DB2E6FF006690FF006790FF0068
          91FF0080ADFF0084B1FF006690FFFF00FF00FF00FF00FF00FF000094C3FF8AD2
          F4FF8AD2F4FF8AD2F4FF84D0F3FF7DCDF2FF77CAF1FF71C8EFFF6AC5EEFF64C2
          EDFF5EC0ECFF58BDEBFF51BAEAFF4AB7E8FF44B5E7FF006690FF0076A1FF0060
          89FF007EAAFF0086B5FF006690FF006690FFFF00FF00FF00FF000094C3FF8AD2
          F4FF8AD2F4FF8AD2F4FF8AD2F4FF84D0F3FF7DCDF2FF77CAF1FF71C8EFFF6AC5
          EEFF64C2EDFF5EC0ECFF58BDEBFF51BAEAFF4AB7E8FF006690FF007FACFF0068
          91FF00729DFF006690FF008FBFFF006690FFFF00FF00FF00FF000094C3FF8AD2
          F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF84D0F3FF7DCDF2FF77CAF1FF71C8
          EFFF6AC5EEFF64C2EDFF5EC0ECFF58BDEBFF51BAEAFF006690FF0084B1FF007B
          A8FF005F87FF008DBDFF0093C3FF006690FFFF00FF00FF00FF000094C3FF8AD2
          F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF84D0F3FF7DCDF2FF77CA
          F1FF71C8EFFF6AC5EEFF64C2EDFF5EC0ECFF58BDEBFF006690FF0086B5FF008A
          B9FF006690FF0093C3FF0096C7FF006690FFFF00FF00FF00FF000094C3FF8AD2
          F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF84D0F3FF7DCD
          F2FF77CAF1FF71C8EFFF6AC5EEFF64C2EDFF5EC0ECFF006690FF008AB9FF008F
          BFFF006690FF0096C7FF0098C8FF006690FFFF00FF00FF00FF000094C3FF8AD2
          F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF84D0
          F3FF7DCDF2FF77CAF1FF74C9F0FF6DC6EFFF67C4EDFF006690FF008FBFFF0093
          C3FF006690FF0098C8FF0098C8FF006690FFFF00FF00FF00FF000094C3FF1FA2
          DCFF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2
          F4FF87D1F4FF81CFF3FF7ACCF1FF74C9F0FF1FA2DCFF006690FF0093C3FF0096
          C7FF006690FF0098C8FF0098C8FF006690FFFF00FF00FF00FF000094C3FF0094
          C3FF0094C3FF0094C3FF0094C3FF0094C3FF0094C3FF0094C3FF0094C3FF0094
          C3FF0094C3FF0094C3FF0094C3FF0094C3FF0094C3FF006690FF0096C7FF0098
          C8FF006690FF0098C8FF0098C8FF006690FFFF00FF00FF00FF000094C3FF8AD2
          F4FF33AEE4FF33AEE4FF33AEE4FF33AEE4FF33AEE4FF33AEE4FF33AEE4FF33AE
          E4FF33AEE4FF33AEE4FF58BDEBFF51BAEAFF4AB7E8FF44B5E7FF006690FF0098
          C8FF006690FF0098C8FF0098C8FF006690FFFF00FF00FF00FF00FF00FF000094
          C3FF8AD2F4FFFFFFFFFFFFFFFFFFE4AE88FFE4AE88FFE4AE88FFE4AE88FFE4AE
          88FFFFFFFFFFFFFFFFFF0080AEFF58BDEBFF51BAEAFF4AB7E8FF44B5E7FF0066
          90FF006690FF0098C8FF0098C8FF006690FFFF00FF00FF00FF00FF00FF00FF00
          FF000094C3FF8AD2F4FFFFFFFFFFFFFFFFFFE4AE88FFE4AE88FFE4AE88FFE4AE
          88FFE4AE88FFFFFFFFFFFFFFFFFF0080AEFF58BDEBFF51BAEAFF4AB7E8FF44B5
          E7FF006690FF0098C8FF0098C8FF006690FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000094C3FF8AD2F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF33AEE4FF30C860FF009000FF0090
          00FF44B5E7FF006690FF0098C8FF006690FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000094C3FF8AD2F4FF33AEE4FF33AEE4FF33AEE4FF33AE
          E4FF33AEE4FF33AEE4FF33AEE4FF33AEE4FF33AEE4FF5EC0ECFF60F890FF30C8
          60FF009000FF44B5E7FF006690FF006690FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000094C3FF33AEE4FF8AD2F4FF8AD2F4FF8AD2
          F4FF84D0F3FF7DCDF2FF77CAF1FF71C8EFFF6AC5EEFF64C2EDFF5EC0ECFF58BD
          EBFF51BAEAFF4AB7E8FF33AEE4FF006690FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000094C3FF006690FF006690FF0066
          90FF006690FF006690FF006690FF006690FF006690FF006690FF006690FF0066
          90FF006690FF006690FF006690FF006690FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnAbrirProdutosClick
      end
      object btnIncluirProdutos: TcxButton
        Left = 1220
        Top = 3
        Width = 127
        Height = 30
        Hint = 'Incluir Produtos n'#227'o relacionados'
        Align = alRight
        Caption = 'Incluir Prod. [F3]'
        LookAndFeel.NativeStyle = True
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D360900000000000036000000280000001800000018000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
          71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FF85BD9DFF85BD
          9DFF85BD9DFF85BD9DFF85BD9DFF85BD9DFF56A26EFFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF84D5B1FF5ED0
          9DFF5ED09DFF5ED09DFF5ED09DFF70C79CFF53A06AFFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF8CD8B6FF62D1
          9FFF62D19FFF62D19FFF62D19FFF73C89EFF509E67FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF92DBBAFF67D2
          A2FF67D2A2FF67D2A2FF67D2A2FF75C9A0FF4D9B63FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF97DDBEFF6CD3
          A5FF6CD3A5FF6CD3A5FF6CD3A5FF7ACBA2FF4A985EFFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF99DEC0FF72D5
          A8FF72D5A8FF72D5A8FF72D5A8FF7FCBA5FF46955AFFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF9ADFC0FF78D6
          ACFF78D6ACFF78D6ACFF78D6ACFF84CDA9FF429155FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A370FF56A2
          6CFF53A069FF509D65FF4D9A60FF49975CFF459357FF3E8E50FF98DEBFFF7ED8
          B0FF7ED8B0FF7ED8B0FF7ED8B0FF8ACFABFF3E8E50FF429155FF46955AFF4A98
          5EFF4D9B63FF509E67FF53A06AFF56A26EFF58A471FF58A471FFA7E6CAFF74CA
          A0FF72C89DFF74C99FFF78CBA1FF7ECBA4FF82CCA8FF88CFAAFF8ED0ADFF85DA
          B4FF85DAB4FF85DAB4FF85DAB4FF77C9A0FF72C89DFF74C99FFF78CBA1FF7ECB
          A4FF82CCA8FF88CFAAFF8ED0ADFF85BD9DFF58A471FF58A471FFA7E6CAFF8CDC
          B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
          B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
          B8FF8CDCB8FF8CDCB8FF8CDCB8FF85BD9DFF58A471FF58A471FFA7E6CAFF93DD
          BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
          BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
          BCFF93DDBCFF93DDBCFF93DDBCFF85BD9DFF58A471FF58A471FFA7E6CAFF99DF
          C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
          C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
          C0FF99DFC0FF99DFC0FF99DFC0FF85BD9DFF58A471FF58A471FFA7E6CAFFA0E1
          C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
          C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
          C4FFA0E1C4FFA0E1C4FFA0E1C4FF85BD9DFF58A471FF58A471FFA7E6CAFF94DD
          BDFF98DEBFFF9ADFC0FF99DEC0FF97DDBEFF92DBBAFF8CD8B6FF84D5B1FFA7E3
          C8FFA7E3C8FFA7E3C8FFA7E3C8FF7AD0A6FF9ADFC0FF9ADFC0FF99DEC0FF97DD
          BEFF92DBBAFF8CD8B6FF84D5B1FF85BD9DFF58A471FF58A471FF56A26EFF53A0
          6AFF509E67FF4D9B63FF4A985EFF46955AFF429155FF3E8E50FF8CD8B6FFADE5
          CCFFADE5CCFFADE5CCFFADE5CCFF80D1A9FF3E8E50FF459357FF49975CFF4D9A
          60FF509D65FF53A069FF56A26CFF58A370FF58A471FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF92DBBAFFB3E6
          D0FFB3E6D0FFB3E6D0FFB3E6D0FF87D1ACFF429155FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF97DDBEFFB9E8
          D3FFB9E8D3FFB9E8D3FFB9E8D3FF8CD2AEFF46955AFFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF99DEC0FFBEE9
          D6FFBEE9D6FFBEE9D6FFBEE9D6FF91D3B1FF4A985EFFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF9ADFC0FFC3EA
          D9FFC3EAD9FFC3EAD9FFC3EAD9FF96D3B2FF4D9B63FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF98DEBFFFC7EB
          DBFFC7EBDBFFC7EBDBFFC7EBDBFF9BD4B5FF509E67FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF94DDBDFFCAEC
          DDFFCAECDDFFCAECDDFFCAECDDFF9ED5B7FF53A06AFFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FFA7E6CAFFA7E6
          CAFFA7E6CAFFA7E6CAFFA7E6CAFFA7E6CAFF56A26EFFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
          71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        ParentShowHint = False
        ShowHint = True
        TabOrder = 7
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnIncluirProdutosClick
      end
      object btnLimparProdutos: TcxButton
        Left = 1097
        Top = 3
        Width = 123
        Height = 30
        Align = alRight
        Caption = 'Limpar [F7]'
        LookAndFeel.NativeStyle = True
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D361200000000000036000000280000003000000018000000010020000000
          000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001878
          EBFF1877E9FF1674E1FF1372DAFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00ACAC
          ACFFAAAAAAFFA6A6A6FFA2A2A2FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001877E3FF1878
          EBFF1776E6FF1573DEFF1370D8FF116ED1FF0F6BCBFFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00A8A8A8FFACAC
          ACFFA9A9A9FFA4A4A4FFA1A1A1FF9D9D9DFF999999FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001574C9FF1C7DE2FF1877
          EAFF1675E3FF1473DDFF136FD5FF116DCFFF0F6AC9FF0D68C2FF0C65BCFF0A63
          B6FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF009C9C9CFFAAAAAAFFABAB
          ABFFA7A7A7FFA3A3A3FF9F9F9FFF9B9B9BFF979797FF949494FF909090FF8C8C
          8CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00116EC5FF1F82D3FF2E97E2FF3AA6
          EEFF37A3F2FF37A3F2FF2286E1FF106CCCFF0E69C6FF0D67C0FF0B64BAFF0A62
          B4FF085EADFF065CA7FF0559A0FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00989898FFA6A6A6FFB6B6B6FFC1C1
          C1FFC1C1C1FFC1C1C1FFAEAEAEFF9A9A9AFF969696FF929292FF8E8E8EFF8B8B
          8BFF878787FF838383FF7F7F7FFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00197ACEFF2991DEFF37A3EBFF41B0
          F4FF45B4F8FF4CBDFEFF4DBFFFFF3AA6F2FF2184D9FF0F6AC1FF0A63B7FF0960
          B1FF075DABFF065BA5FF05599EFF035698FF035493FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00A1A1A1FFB1B1B1FFBEBEBEFFC7C7
          C7FFCBCBCBFFD0D0D0FFD1D1D1FFC2C2C2FFAAAAAAFF949494FF8D8D8DFF8989
          89FF858585FF818181FF7D7D7DFF797979FF767676FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF001473C7FF248AD9FF339EE7FF3EACF2FF3BA6
          EFFF2C8EDEFF41ACF2FF4CBDFFFF48B7FEFF3EA9F4FF43B1FFFF2990E2FF0B64
          B4FF075DA9FF055AA3FF04589CFF035596FF035493FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF009B9B9BFFACACACFFBABABAFFC4C4C4FFC2C2
          C2FFB3B3B3FFC6C6C6FFD1D1D1FFCECECEFFC5C5C5FFCCCCCCFFB3B3B3FF8C8C
          8CFF848484FF808080FF7C7C7CFF787878FF767676FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000B6478FF01500AFF1370CAFF36A0FAFF2F96E6FF2483
          DAFF1B6DC4FF4DBFFFFF43B1F8FF2E95E5FF3AA4F2FF41AFFFFF3EAAFEFF38A1
          F6FF39A3FFFF3097F3FF116CB8FF035495FF035493FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00727272FF555555FF9B9B9BFFC3C3C3FFB8B8B8FFADAD
          ADFF9E9E9EFFD1D1D1FFCACACAFFB7B7B7FFC2C2C2FFCBCBCBFFC9C9C9FFC3C3
          C3FFC7C7C7FFBDBDBDFF929292FF777777FF767676FFFF00FF00FF00FF00FF00
          FF00FF00FF0001500AFF0F6C65FF2D659DFF01500AFF0A4BAAFF1978E1FF166A
          D4FF3DAAFCFF43B1F8FF2687DDFF2582D7FF42B0FFFF3EAAFCFF3097E9FF38A3
          FCFF37A0FFFF37A0FFFF37A0FFFF2386D9FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF007D7D7DFF707070FF999999FF555555FF878787FFA8A8A8FFA1A1
          A1FFC8C8C8FFCACACAFFAFAFAFFFACACACFFCCCCCCFFC8C8C8FFB9B9B9FFC5C5
          C5FFC6C6C6FFC6C6C6FFC6C6C6FFABABABFFFF00FF00FF00FF00FF00FF00FF00
          FF00004D00FF096C10FF188940FF339EEBFF2784DDFF2482E6FF01500AFF0150
          0AFF1357B5FF1B79E1FF1160C0FF379FF2FF349AF6FF2486DDFF3096EDFF38A1
          FFFF37A0FFFF37A0FFFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF007B7B7BFF939393FF838383FFBCBCBCFFAFAFAFFFC2C2C2FF7D7D7DFF7D7D
          7DFF929292FFBCBCBCFF969696FFC1C1C1FFC0C0C0FFAEAEAEFFBBBBBBFFC6C6
          C6FFC6C6C6FFC6C6C6FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0008680DFF20A438FF3CDE67FF45F678FF21AA41FF198366FF288BC2FF1C6D
          C9FF3092F2FF01500AFF01500AFF165CAFFF176DC4FF1C77D3FF349AF4FF37A0
          FEFF37A0FFFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00909090FF949494FFBCBCBCFFCACACAFF979797FF9F9F9FFFBABABAFFA1A1
          A1FFBDBDBDFF7D7D7DFF7D7D7DFF929292FF9B9B9BFFA4A4A4FFC0C0C0FFC5C5
          C5FFC6C6C6FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000664
          0CFF1F9F35FF3ADA65FF46F679FF39E563FF2ACF48FF1BB82EFF0D9C16FF067B
          15FF167D73FF3397DEFF267FDAFF2F95F4FF2886E3FF01500AFF2C8FEEFFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008D8D
          8DFF919191FFB9B9B9FFCACACAFFBDBDBDFFACACACFF999999FF8F8F8FFF9292
          92FFA0A0A0FFC7C7C7FFC0C0C0FFBDBDBDFFB2B2B2FF7D7D7DFFB9B9B9FFFF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001C9A
          31FF36D45EFF46F679FF3AE765FF2BD14AFF1CBA31FF0FA41AFF048E07FF0082
          00FF008200FF017803FF0C8129FF219599FF60A7D3FF1E7AD9FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008E8E
          8EFFB5B5B5FFCACACAFFBEBEBEFFADADADFF9B9B9BFF8F8F8FFF919191FF9393
          93FF939393FF8F8F8FFF777777FF909090FFCACACAFFA8A8A8FFFF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001890
          29FF0C7213FF21AA39FF2DD34DFF1EBC33FF10A61CFF059008FF008200FF0082
          00FF018704FF099715FF18B43FFF1BB445FF0F8B26FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008686
          86FF919191FFAFAFAFFFC1C1C1FF9D9D9DFF8F8F8FFF919191FF939393FF9393
          93FF929292FF919191FF969696FF979797FF7E7E7EFFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00004B00FF1AA62DFF11A71EFF06910AFF008200FF008100FF0187
          03FF079513FF13AB32FF18AB3EFF0F8B26FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00797979FF919191FF8C8C8CFF919191FF939393FF939393FF9292
          92FF919191FF8F8F8FFF929292FF7E7E7EFFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00004B00FF23AB3DFF32DA56FF0FA41AFF008001FF005E00FF005C00FF026B
          04FF067611FF015503FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00797979FFBCBCBCFFB5B5B5FF888888FF939393FF828282FF6F6F6FFF8282
          82FF6D6D6DFF585858FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00004B
          00FF1A962DFF35DE5AFF13AA20FF018101FF005500FFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF007979
          79FF8A8A8AFFB8B8B8FF8E8E8EFF6C6C6CFF7E7E7EFFFF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00004B00FF1384
          20FF36E15EFF15AD23FF018202FF005500FFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00797979FF7E7E
          7EFFBABABAFF919191FF6D6D6DFF7E7E7EFFFF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0008680DFF38E3
          62FF17B128FF028803FF005500FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008D8D8DFFBCBC
          BCFF949494FF707070FF7E7E7EFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00025503FF35DA5BFF19B5
          2BFF028904FF005F00FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF007F7F7FFFB7B7B7FF9797
          97FF717171FF838383FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00035C06FF1BB82FFF038B
          05FF005E00FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00868686FF999999FF9B9B
          9BFF828282FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000F8B19FF037F06FF0051
          00FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF007E7E7EFF959595FF7C7C
          7CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        OptionsImage.NumGlyphs = 2
        TabOrder = 8
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnLimparProdutosClick
      end
      object btnGrade: TcxButton
        Left = 353
        Top = 3
        Width = 124
        Height = 30
        Align = alRight
        Caption = 'Grade [F8]'
        LookAndFeel.NativeStyle = True
        OptionsImage.ImageIndex = 34
        OptionsImage.Images = DMBase.ilOpcoes
        ParentShowHint = False
        ShowHint = True
        TabOrder = 9
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnGradeClick
      end
      object btniMendes: TcxButton
        Left = 477
        Top = 3
        Width = 124
        Height = 30
        Hint = 'Consultar Tributa'#231#227'o iMendes'
        Align = alRight
        Caption = 'iMendes [F10]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 107
        OptionsImage.Images = DMBase.ilOpcoes
        ParentShowHint = False
        ShowHint = True
        TabOrder = 10
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btniMendesClick
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 112
    Top = 312
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 40
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 288
    PixelsPerInch = 96
  end
  inherited fdqryCAMPOS: TFDQuery
    Left = 288
    Top = 384
  end
  inherited dxlytlkndflstCamposPersonalizados: TdxLayoutLookAndFeelList
    inherited dxlytstndrdlkndflCamposPersonalizados: TdxLayoutStandardLookAndFeel
      PixelsPerInch = 96
    end
  end
  inherited flsvdlgLayoutCampos: TFileSaveDialog
    Left = 120
    Top = 384
  end
  object dlgOpen: TOpenDialog
    Left = 40
    Top = 344
  end
  object actlstProduto: TActionList
    Left = 848
    Top = 256
    object actPesquisarProduto: TAction
      Caption = 'actPesquisarProduto'
      OnExecute = actPesquisarProdutoExecute
    end
    object actIncluirProduto: TAction
      Caption = 'actIncluirProduto'
      OnExecute = actIncluirProdutoExecute
    end
    object actAlterarProduto: TAction
      Caption = 'actAlterarProduto'
      OnExecute = actAlterarProdutoExecute
    end
    object actPesquisarUN: TAction
      Caption = 'actPesquisarUN'
      OnExecute = actPesquisarUNExecute
    end
    object actIncluirConvUN: TAction
      Caption = 'actIncluirConvUN'
      OnExecute = actIncluirConvUNExecute
    end
    object actAlterarConvUN: TAction
      Caption = 'actAlterarConvUN'
      OnExecute = actAlterarConvUNExecute
    end
    object actPesqCFOP: TAction
      Caption = 'actPesqCFOP'
      OnExecute = actPesqCFOPExecute
    end
    object actIncluirCFOP: TAction
      Caption = 'actIncluirCFOP'
      OnExecute = actIncluirCFOPExecute
    end
    object actAlterarCFOP: TAction
      Caption = 'actAlterarCFOP'
      OnExecute = actAlterarCFOPExecute
    end
    object actIncluirCB: TAction
      Caption = 'actIncluirCB'
      ShortCut = 118
      OnExecute = actIncluirCBExecute
    end
    object actPesquisarVariacao: TAction
      Caption = 'actPesquisarVariacao'
      OnExecute = actPesquisarVariacaoExecute
    end
  end
  object MenuItem: TPopupMenu
    Left = 353
    Top = 234
    object IncluirCdigodeBarrasparaoProdutoSelecionado1: TMenuItem
      Action = actIncluirCB
      Caption = 'Incluir C'#243'digo de Barras para o Produto Selecionado'
      ShortCut = 116
    end
    object CadastrarConversoMultiplicandoporX1: TMenuItem
      Caption = 'Cadastrar Convers'#227'o Multiplicando por X - F4'
      ShortCut = 115
      OnClick = CadastrarConversoMultiplicandoporX1Click
    end
  end
end
