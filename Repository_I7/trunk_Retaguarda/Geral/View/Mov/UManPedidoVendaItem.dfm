inherited FrmManPedidoVendaItem: TFrmManPedidoVendaItem
  Caption = 'Manuten'#231#227'o de Item de Pedido Venda '
  ClientHeight = 573
  ClientWidth = 850
  ExplicitTop = -69
  ExplicitWidth = 856
  ExplicitHeight = 602
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 527
    Width = 850
    ExplicitTop = 527
    ExplicitWidth = 850
    inherited btnFechar: TBitBtn
      Left = 718
      ExplicitLeft = 718
    end
    inherited btnCancelar: TBitBtn
      Left = 594
      ExplicitLeft = 594
    end
    inherited btnConfirmar: TBitBtn
      Left = 718
      ExplicitLeft = 718
    end
  end
  inherited pnlDados: TPanel
    Width = 850
    Height = 527
    ExplicitWidth = 850
    ExplicitHeight = 527
    inherited pgcManutencao: TPageControl
      Width = 846
      Height = 523
      OnChange = pgcManutencaoChange
      ExplicitWidth = 846
      ExplicitHeight = 523
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 838
        ExplicitHeight = 495
        inherited pnlDadosPrincipais: TPanel
          Width = 838
          Height = 495
          ExplicitWidth = 838
          ExplicitHeight = 495
          object pnlGrade: TPanel
            Left = 2
            Top = 213
            Width = 834
            Height = 212
            Align = alClient
            BevelOuter = bvNone
            Caption = 'pnlGrade'
            ShowCaption = False
            TabOrder = 4
            object grpGrade: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 0
              Width = 828
              Height = 212
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alClient
              Caption = '| Grades Produtos|'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cxgrdGrade: TcxGrid
                AlignWithMargins = True
                Left = 5
                Top = 15
                Width = 818
                Height = 158
                Margins.Top = 0
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '3'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxgrdbtblvwGrade: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  DataController.DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA_ITEM_GRADE
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'PEVG_SEQUENCIA'
                      Column = cxgrdbtblvwGradePEVG_GRADE
                    end
                    item
                      Format = ',0.0000'
                      Kind = skSum
                      FieldName = 'PEVG_QUANTIDADE'
                      Column = cxgrdbtblvwGradePEVG_QUANTIDADE
                    end>
                  DataController.Summary.SummaryGroups = <>
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Inserting = False
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxgrdbtblvwGradePEVG_GRADE: TcxGridDBColumn
                    DataBinding.FieldName = 'PEVG_GRADE'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 43
                  end
                  object cxgrdbtblvwGradeGRA_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'GRA_DESCRICAO'
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 223
                  end
                  object cxgrdbtblvwGradePEVG_QUANTIDADE: TcxGridDBColumn
                    DataBinding.FieldName = 'PEVG_QUANTIDADE'
                    PropertiesClassName = 'TcxCalcEditProperties'
                    Properties.OnEditValueChanged = cxgrdbtblvwGradePEVG_QUANTIDADEPropertiesEditValueChanged
                    Styles.Content = cxstylCor3
                    Width = 65
                  end
                  object cxgrdbtblvwGradePEVG_PRECO_VENDA: TcxGridDBColumn
                    DataBinding.FieldName = 'PEVG_PRECO_VENDA'
                    PropertiesClassName = 'TcxCalcEditProperties'
                    Properties.OnEditValueChanged = cxgrdbtblvwGradePEVG_PRECO_VENDAPropertiesEditValueChanged
                    Styles.Content = cxstylCor3
                    Width = 96
                  end
                  object cxgrdbtblvwGradePEVG_OBS: TcxGridDBColumn
                    DataBinding.FieldName = 'PEVG_OBS'
                    PropertiesClassName = 'TcxTextEditProperties'
                    Properties.OnEditValueChanged = cxgrdbtblvwGradePEVG_OBSPropertiesEditValueChanged
                    Styles.Content = cxstylCor1
                    Width = 275
                  end
                end
                object cxGridLevel2: TcxGridLevel
                  GridView = cxgrdbtblvwGrade
                end
              end
              object pnlControleGrade: TPanel
                Left = 2
                Top = 176
                Width = 824
                Height = 34
                Align = alBottom
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlControlesItens'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 1
                object btnIncluirGrade: TBitBtn
                  Left = 2
                  Top = 2
                  Width = 115
                  Height = 30
                  Align = alLeft
                  Caption = 'Grades [F2]'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    B60D0000424DB60D000000000000360000002800000030000000180000000100
                    180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0977110977110977
                    11097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770CFFFFFF0EA41B0EA5
                    1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                    FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770DFFFFFF0EA41B0EA5
                    1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                    FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FF08780EFFFFFF10A61F0EA51B0EA51B097711FF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FF686868FFFFFF838383818181818181686868FF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF08780EFFFFFF17AB2911A8
                    2111A821097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                    FFFFFF898989848484848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09771109771109771109771109
                    771109771108780EFFFFFF1DB13218AD2A18AD2A08780E097711097711097711
                    097711097711097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6868686868
                    68686868686868686868686868686868FFFFFF8F8F8F8A8A8A8A8A8A68686868
                    6868686868686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FF
                    097711FFFFFF52DD7E4CD87546D46D41CF663CCC5F36C65529BA4324B53B1FB1
                    3319AC2B1BB02F17AC2812A8210EA51C0EA51B0EA51B0EA51B097711FF00FFFF
                    00FFFF00FFFF00FF686868FFFFFFBFBFBFBABABAB5B5B5B0B0B0ACACACA6A6A6
                    9999999494949090908A8A8A8D8D8D8989898585858181818181818181818181
                    81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFF52DD7E4CD87546D46D41
                    CF663CCC5F36C65530BE4C2BBA4426B63D20B2361BB02F17AC2812A8210EA51C
                    0EA51B0EA51C0EA51C097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFBFBF
                    BFBABABAB5B5B5B0B0B0ACACACA6A6A69F9F9F9A9A9A9696969191918D8D8D89
                    8989858585818181818181818181818181686868FF00FFFF00FFFF00FFFF00FF
                    097711FFFFFF56E08551DA7C4CD67546D26D42CE663CC95E37C55631C04F2CBC
                    4827B74022B4381EB03219AC2B13A8230FA41D0EA31B0EA41B097711FF00FFFF
                    00FFFF00FFFF00FF686868FFFFFFC3C3C3BDBDBDB9B9B9B4B4B4B0B0B0AAAAAA
                    A6A6A6A0A0A09C9C9C9797979393938F8F8F8A8A8A8585858181818080808181
                    81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFF38C55833C1512EBE4AFFFFFFFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFFFFFF097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA6A6A6A2A2A29E9E9EFFFFFFFF
                    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FF
                    FF00FF09771109771109771109771109771109771108780EFFFFFF3FCC633BC9
                    5C3BC95C08780E097711097711097711097711097711097711FF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FF686868686868686868686868686868686868686868
                    FFFFFFADADADAAAAAAAAAAAA6868686868686868686868686868686868686868
                    68FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FF097711FFFFFF46D36E42D06842D068097711FF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFB4B4B4B1B1B1B1B1B1686868FF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF4DD87749D5
                    7149D571097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                    FFFFFFBABABAB7B7B7B7B7B7686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FF097711FFFFFF54DD8150DB7B50DB7B097711FF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC0C0C0BDBDBDBDBDBD686868FF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF59E28957E1
                    855EE890097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                    FFFFFFC5C5C5C4C4C4CBCBCB686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FF097711FFFFFF5AE38A5CE58C5EE890097711FF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC6C6C6C8C8C8CBCBCB686868FF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFF
                    FFFFFFFF097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                    FFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FF097711097711097711097711FF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FF686868686868686868686868FF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                  NumGlyphs = 2
                  ParentFont = False
                  Spacing = 2
                  TabOrder = 0
                  OnClick = btnIncluirGradeClick
                end
                object btnExcluirGrade: TBitBtn
                  Left = 117
                  Top = 2
                  Width = 115
                  Height = 30
                  Align = alLeft
                  Caption = 'Excluir [F10]'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    B60D0000424DB60D000000000000360000002800000030000000180000000100
                    180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAA6BF0
                    B477F0BA7FF0B77BEFB276F0AD6EEEAC6DEFAF6FEEAC6DFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FF9292929999999C9C9C9B9B9B989898959595939393959595939393FF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFF6CE97FAE2B1FAE2B1F8D7A3F4CA92F0BC81EFB073EFAF
                    6FF2B77AF3C086F4C58BF2BF84EFAF72EEAC6DFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9CBCBCBCBCBCBC5C5C5BCBCBC
                    B2B2B2AAAAAA9595959B9B9BA0A0A0A3A3A39F9F9F969696939393FF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFAE2B1FFFCD4FEF7CEFB
                    E5B6F8D7A3F3C991F7BF86F4B175F0AD6EFFBF8BFFCC9FFFD9ADFFE2B4FBE5B6
                    F3C187EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5
                    B5DBDBDBD8D8D8CECECEC5C5C5BBBBBBB8B8B8ADADAD959595A7A7A7B0B0B0B6
                    B6B6B8B8B8B8B8B8A1A1A1939393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFCF2C6FFFFD8FEF3C9FBE5B5F8D7A3F8CB95D0C284E2C18AF4C0
                    8F7EAD5558A54182B763E9E1B4FFF7CFFFF6CAF2BC82EEAC6DFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFBFBFBFDDDDDDD6D6D6CDCDCDC5C5C5BFBFBF
                    A5A5A5B1B1B1B0B0B09595958F8F8F9B9B9BB5B5B5C3C3C3C1C1C19E9E9E9393
                    93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF6D09AFFFFD9FEF7CEFA
                    E5B6F7D7A4FFCE9CA4BB6F3199283C9C2D007B000079000078001F931BD3E5B4
                    FFFFE0F8DAA9EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAAAA
                    AADDDDDDD8D8D8CDCDCDC5C5C5C4C4C4B3B3B39797978888886060605F5F5F5E
                    5E5E818181B4B4B4CACACAB1B1B1939393FF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFEEAB6CEEA969F4CA92FEF2C6FCEFC2F7DAA6FFCB97BAC07B018002007B
                    00017F010481030D890B00760033A02EFBFCE0FAD4A0EEAC6DFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FF939393919191A6A6A6D5D5D5D3D3D3C6C6C6C2C2C2
                    B8B8B86E6E6E6060606363636767677272725D5D5D898989C9C9C9AEAEAE9393
                    93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAB6CEEAA6BEDA667EFB476F6
                    D39EFAE2B1FFDEB0C9CE91068305007B000A8609B1DAABEBF6E9EEAC6D028103
                    99C174FEB781EEAC6DEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9393939292
                    92909090989898ACACACCBCBCBCDCDCDC0C0C07676766060606E6E6EB1B1B1CA
                    CACAA8A8A8666666858585A2A2A2939393939393FF00FFFF00FFFF00FFFF00FF
                    FF00FFEEAD6FEFAF72EEAD6FEEAA6BEEA969EFAF6FF8BD86D3CC930281030078
                    000079006DBD6AFBFEFAFFFFFF7DC5794A9A2FFAB57EEEAA6BEEAC6DFF00FFFF
                    00FFFF00FFFF00FFFF00FF949494969696949494929292919191959595A2A2A2
                    C1C1C17272725E5E5E5F5F5F9E9E9ED3D3D3D6D6D68989895252529F9F9F9292
                    92939393FF00FFFF00FFFF00FFFF00FFFF00FFF2B57AF3B780F2B67EF2B57BF2
                    B278F0B176F4AD72E3BC8745A74145A9424FAF4C67B760E7F3E2FFFFFFFFFFFF
                    B1CC95E5B174EEAA6BEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9B9E9E
                    9E9C9C9C9B9B9B9A9A9A989898989898C2C2C2A2A2A29090909393939A9A9AC6
                    C6C6D6D6D6D6D6D6989898939393929292939393FF00FFFF00FFFF00FFFF00FF
                    EEAC6DF6C08CF7C190F7C08EF6BF8BF6BD89F4BC87F7BB84E2C693FAF6EDFFFF
                    FFFFFFFFEEF4E9CAE6C5C0E2BCB1DCADC7D3A3F3B67DEEAB6CEEAC6DFF00FFFF
                    00FFFF00FFFF00FF939393A4A4A4A6A6A6A5A5A5A4A4A4A3A3A3A1A1A1A1A1A1
                    A0A0A0CDCDCDD6D6D6D6D6D6CECECEC3C3C3C1C1C1BBBBBBB7B7B79C9C9C9393
                    93939393FF00FFFF00FFFF00FFFF00FFF2B278FBCBA1FBCBA1FBC99EFAC99CFA
                    C699F8C598FFC698CBC48B62B65BFFFFFFFFFFFFA3D59E0D880C038003007B00
                    429D30FEC295F0B073F0B073FF00FFFF00FFFF00FFFF00FF9A9A9AAFAFAFAFAF
                    AFAEAEAEACACACABABABAAAAAAADADADB4B4B4A8A8A8D6D6D6D6D6D6B6B6B672
                    72726666666060608B8B8BABABAB979797979797FF00FFFF00FFFF00FFFF00FF
                    F4C08BFED8B2FCD4ADFCD3ABFCD0A9FCD0A9FCD0A9FFCEA6F7D5B221921A66BA
                    63FFFFFFFFFFFF83C67E007B00007B00379C2CFECCA4F4B57DF4B57DFF00FFFF
                    00FFFF00FFFF00FFA3A3A3B7B7B7B5B5B5B4B4B4B3B3B3B3B3B3B3B3B3B3B3B3
                    C2C2C2818181ABABABD6D6D6D6D6D6ABABAB606060606060898989B1B1B19D9D
                    9D9D9D9DFF00FFFF00FFFF00FFFF00FFFAD1A3FFE2BCFEDEB7FEDDB6FEDCB5FE
                    DAB4FED9B2FED7AFFFDEC28BBF7200790038A13462B75E1F951E017E01007B00
                    2F9927FCD5B4F8BD8AF8BD8AEEAC6DFF00FFFF00FFFF00FFAFAFAFBCBCBCB9B9
                    B9B9B9B9B8B8B8B8B8B8B7B7B7B6B6B6C6C6C6AEAEAE5F5F5F8D8D8D9F9F9F82
                    8282636363606060878787B7B7B7A4A4A4A4A4A4939393FF00FFFF00FFEFB274
                    FEE7BFFEEDC5FEEAC2FEE9C0FEE7BFFEE5BDFEE5BDFEE3BBFFE2BCFBE9CB39A0
                    31007300007600007B00007B000A8709269721F8DDBCFCC99AFCC99AEEAC6DFF
                    00FFFF00FF979797BCBCBCBFBFBFBEBEBEBDBDBDBCBCBCBCBCBCBCBCBCBBBBBB
                    BCBCBCC0C0C08C8C8C5C5C5C5D5D5D6060606060606F6F6F848484B9B9B9ADAD
                    ADADADAD939393FF00FFFF00FFF3BF84FFF7CFFFF7CFFFF6CCFFF2CAFFF2C9FF
                    F0C7FFEFC7FFEEC6FEEDC4FFEDCAE9E9C252AD48138B110986083FA436CADEB1
                    7EBF6CEEE2BAFFD7ABFFD7ABEEAC6DFF00FFFF00FFA0A0A0C3C3C3C3C3C3C2C2
                    C2C1C1C1C1C1C1C0C0C0C0C0C0C0C0C0BEBEBEC1C1C1C3C3C39696967777776E
                    6E6E8E8E8EBEBEBEA4A4A4B4B4B4B5B5B5B5B5B5939393FF00FFFF00FFF6D09A
                    FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFF8D1FFF8D0FFF8D0FFF7CFFFF6CCFFF8
                    D1FFF8DAF0F0CCEAEEC6FFF3D4FFF2D0FFF2D0FCEDC7FCE6BBFCE6BBEEAC6DFF
                    00FFFF00FFAAAAAAC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C4C4C4C4C4C4C4C4C4
                    C3C3C3C2C2C2C4C4C4CECECEC8C8C8C6C6C6CCCCCCC4C4C4C4C4C4BFBFBFBABA
                    BABABABA939393FF00FFFF00FFFAE2B1FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FF
                    FBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFED5FFFFD9FFFFDCFFFFD9FFFFD9FFFCD4
                    FFF8D0FFF7CFFEF3C9FEF3C9F2B77AFF00FFFF00FFB5B5B5C7C7C7C5C5C5C5C5
                    C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6C7C7C7C8C8C8C7
                    C7C7C7C7C7C5C5C5C4C4C4C3C3C3C0C0C0C0C0C09B9B9BFF00FFFF00FFFBEABD
                    FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFCD4FFFED5FFFFD9FFFFD9FCF2
                    C6F7D499F4C481F4C481F6D095FBE6B6FFF6CCFFFFD8FFFED5FFFED5F3C086FF
                    00FFFF00FFBBBBBBC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6
                    C7C7C7C7C7C7BFBFBFAAAAAA9F9F9F9F9F9FA8A8A8B8B8B8C2C2C2C7C7C7C6C6
                    C6C6C6C6A0A0A0FF00FFFF00FFF4CA92FEFBD3FFFFD9FFFFD8FFFED5FFFCD4FF
                    FBD3FEF7CEFBEBBBF8D9A1F3C07EEEA75CEB9D4EEB9D4EEB9D4EEBA159EFAF6F
                    F8C188FCD9A7FFF2C9FFF2C9F3C991FF00FFFF00FFA6A6A6C4C4C4C7C7C7C7C7
                    C7C6C6C6C5C5C5C5C5C5C2C2C2BABABAAEAEAE9D9D9D8B8B8B83838383838383
                    8383898989959595A3A3A3B2B2B2C1C1C1C1C1C1A5A5A5FF00FFFF00FFFF00FF
                    F0BA7FF6CE97F4CB95F4C68FF3C28AF2BD83EFB274EEA965EDA45CEDA058EDA1
                    55EDA154EDA154EDA359EEAA69F3B579F8BD86FABC84FBC48CF7BF86F8BD86FF
                    00FFFF00FFFF00FF9C9C9CA9A9A9A7A7A7A5A5A5A2A2A29F9F9F9797978F8F8F
                    8B8B8B8989898787878787878787878989899191919B9B9BA2A2A2A2A2A2A6A6
                    A6A2A2A2A2A2A2FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEDA355EEA762F0B073F8BC83
                    FAC089FAC088FABF87FABF87F8BD86FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8787878E
                    8E8E979797A1A1A1A4A4A4A4A4A4A3A3A3A3A3A3A2A2A2FF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFF4B67AFAC088FAC088FAC088FAC088FAC088FAC089FF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C9CA4A4A4A4A4A4A4A4A4A4A4
                    A4A4A4A4A4A4A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FAC088FAC088FAC088FAC088FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFA4A4A4A4A4A4A4A4A4A4A4A4FF00FFFF00FF}
                  NumGlyphs = 2
                  ParentFont = False
                  Spacing = 2
                  TabOrder = 1
                  OnClick = btnExcluirGradeClick
                end
              end
            end
          end
          object pnlObs: TPanel
            Left = 2
            Top = 213
            Width = 834
            Height = 212
            Align = alClient
            BevelOuter = bvNone
            Caption = 'pnlObs'
            ShowCaption = False
            TabOrder = 2
            object grpCalcularDollarNet: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 0
              Width = 828
              Height = 60
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alTop
              Caption = '| Calculo D'#243'lar Net |'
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
              TabOrder = 0
              object Label3: TLabel
                Left = 195
                Top = 15
                Width = 55
                Height = 13
                Caption = 'Dollar Atual'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label2: TLabel
                Left = 10
                Top = 15
                Width = 46
                Height = 13
                Caption = 'Unit'#225'rio $'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label4: TLabel
                Left = 103
                Top = 15
                Width = 44
                Height = 13
                Caption = 'Impostos'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label5: TLabel
                Left = 287
                Top = 15
                Width = 71
                Height = 13
                Caption = 'Total em Dollar'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtPEVI_DOLLAR_ATUAL: TJvDBCalcEdit
                Left = 195
                Top = 31
                Width = 86
                Height = 21
                Color = clCream
                DecimalPlaceRound = True
                DecimalPlaces = 4
                DisplayFormat = ',0.0000'
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                DisabledTextColor = clBlack
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPEVI_DESCONTOExit
                DataField = 'PEVI_DOLLAR_ATUAL'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              end
              object dbedtPEVI_VALOR_DOLLAR_UN: TJvDBCalcEdit
                Left = 10
                Top = 31
                Width = 87
                Height = 21
                Color = clCream
                DecimalPlaceRound = True
                DecimalPlaces = 4
                DisplayFormat = ',0.0000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                DisabledTextColor = clBlack
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPEVI_VALOR_DOLLAR_UNExit
                DataField = 'PEVI_VALOR_DOLLAR_UN'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              end
              object dbedtPEVI_TX_IMP: TJvDBCalcEdit
                Left = 103
                Top = 31
                Width = 86
                Height = 21
                Color = clCream
                DecimalPlaceRound = True
                DecimalPlaces = 4
                DisplayFormat = ',0.0000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 2
                DisabledTextColor = clBlack
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPEVI_DESCONTOExit
                DataField = 'PEVI_TX_IMP'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              end
              object dbedtPEVI_VALOR_DOLLAR: TJvDBCalcEdit
                Left = 287
                Top = 31
                Width = 87
                Height = 21
                Color = clCream
                DecimalPlaceRound = True
                DecimalPlaces = 4
                DisplayFormat = ',0.0000'
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 3
                DisabledTextColor = clBlack
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPEVI_DESCONTOExit
                DataField = 'PEVI_VALOR_DOLLAR'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              end
            end
            object grpObservacao: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 60
              Width = 828
              Height = 152
              Margins.Top = 0
              Margins.Bottom = 0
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
              TabOrder = 1
              object dbmmoPEV_OBSERVACAO: TcxDBMemo
                Left = 5
                Top = 18
                Align = alClient
                DataBinding.DataField = 'PEVI_OBSERVACAO'
                DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Height = 129
                Width = 818
              end
            end
          end
          object grpItem: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 828
            Height = 145
            Align = alTop
            Caption = '| Dados Item Pedido de Venda |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 10
              Top = 15
              Width = 49
              Height = 13
              Caption = 'Sequ'#234'ncia'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 10
              Top = 57
              Width = 38
              Height = 13
              Caption = 'Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 169
              Top = 57
              Width = 87
              Height = 13
              Caption = 'Descri'#231#227'o Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 10
              Top = 99
              Width = 121
              Height = 13
              Caption = 'Descri'#231#227'o do Item Pedido'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 515
              Top = 99
              Width = 39
              Height = 13
              Caption = 'Unidade'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl10: TLabel
              Left = 584
              Top = 56
              Width = 76
              Height = 13
              Caption = 'Tipo de Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnAlterarProduto: TSpeedButton
              Left = 140
              Top = 72
              Width = 25
              Height = 21
              Hint = 'Editar Transportador'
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
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAlterarProdutoClick
            end
            object btnIncluirProduto: TSpeedButton
              Left = 114
              Top = 72
              Width = 25
              Height = 21
              Hint = 'Incluir Transportador'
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
              ParentShowHint = False
              ShowHint = True
              OnClick = btnIncluirProdutoClick
            end
            object btnIncluirTabelaPreco: TSpeedButton
              Left = 184
              Top = 31
              Width = 25
              Height = 21
              Hint = 'Incluir Tabela de Pre'#231'o'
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
              OnClick = btnIncluirTabelaPrecoClick
            end
            object btnAlterarTabelaPreco: TSpeedButton
              Left = 210
              Top = 31
              Width = 25
              Height = 21
              Hint = 'Editar Tabela de Pre'#231'o'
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
              OnClick = btnAlterarTabelaPrecoClick
            end
            object lbl50: TLabel
              Left = 241
              Top = 15
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl49: TLabel
              Left = 80
              Top = 15
              Width = 77
              Height = 13
              Caption = 'Tabela de Pre'#231'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl21: TLabel
              Left = 737
              Top = 57
              Width = 58
              Height = 13
              Caption = 'Aplica Desc.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblConvUnidades: TLabel
              Left = 584
              Top = 99
              Width = 113
              Height = 13
              Caption = 'Convers'#227'o de unidades'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblQtdeMovEstoque: TLabel
              Left = 737
              Top = 99
              Width = 75
              Height = 13
              Caption = 'Qtd Bx Estoque'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label31: TLabel
              Left = 737
              Top = 15
              Width = 31
              Height = 13
              Caption = 'Ajuste'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl36: TLabel
              Left = 530
              Top = 15
              Width = 68
              Height = 13
              Caption = 'Pedido Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl37: TLabel
              Left = 633
              Top = 15
              Width = 81
              Height = 13
              Caption = 'Pedido Vendedor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPEVI_SEQUENCIA: TcxDBTextEdit
              Left = 10
              Top = 31
              DataBinding.DataField = 'PEVI_SEQUENCIA'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 63
            end
            object dbedtPEVI_PRODUTO: TJvDBComboEdit
              Left = 10
              Top = 72
              Width = 103
              Height = 21
              DataField = 'PEVI_PRODUTO'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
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
              TabOrder = 6
              OnButtonClick = dbedtPEVI_PRODUTOButtonClick
              OnExit = dbedtPEVI_PRODUTOExit
              OnKeyDown = dbedtPEVI_PRODUTOKeyDown
            end
            object edtDescricaoProduto: TcxTextEdit
              Left = 169
              Top = 72
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 7
              OnExit = edtDescricaoProdutoExit
              Width = 409
            end
            object dbedtPEVI_DESCRICAO: TcxDBTextEdit
              Left = 10
              Top = 115
              DataBinding.DataField = 'PEVI_DESCRICAO'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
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
              StyleDisabled.TextColor = clDefault
              TabOrder = 10
              Width = 499
            end
            object dbedtPEVI_UN_VENDA: TJvDBComboEdit
              Left = 515
              Top = 115
              Width = 63
              Height = 21
              ButtonHint = 'Pesquisar unidade'
              DataField = 'PEVI_UN_VENDA'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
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
              ReadOnly = True
              TabOrder = 11
              OnButtonClick = dbedtPEVI_UN_VENDAButtonClick
            end
            object dbedtPEVI_TABELA_PRECO: TJvDBComboEdit
              Left = 79
              Top = 31
              Width = 103
              Height = 21
              DataField = 'PEVI_TABELA_PRECO'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 1
              OnButtonClick = dbedtPEVI_TABELA_PRECOButtonClick
              OnExit = dbedtPEVI_TABELA_PRECOExit
              OnKeyDown = dbedtPEVI_TABELA_PRECOKeyDown
            end
            object edtDescricaoTabelaPreco: TcxTextEdit
              Left = 239
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 285
            end
            object dbcbbPEVI_APLICA_DESCONTO: TJvDBComboBox
              Left = 737
              Top = 73
              Width = 81
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PEVI_APLICA_DESCONTO'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'SIM'
                'N'#195'O')
              ParentFont = False
              TabOrder = 9
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object edtDescricaoConversao: TcxTextEdit
              Left = 584
              Top = 115
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clRed
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 12
              Width = 147
            end
            object dbedtPEVI_QTDE_ESTOQUE: TJvDBCalcEdit
              Left = 737
              Top = 115
              Width = 81
              Height = 21
              DecimalPlaces = 3
              DisplayFormat = ',0.000'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 13
              DisabledTextColor = clWindowText
              DecimalPlacesAlwaysShown = True
              DataField = 'PEVI_QTDE_ESTOQUE'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
            end
            object dbcbbPEVI_TIPO_PRODUTO: TJvDBComboBox
              Left = 584
              Top = 72
              Width = 147
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PEVI_TIPO_PRODUTO'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'NORMAL'
                'BALAN'#199'A'
                'GRADE'
                'VE'#205'CULO'
                'SERVI'#199'O'
                'MAT'#201'RIA PRIMA'
                'USO E CONSUMO'
                'PRODUTO ACABADO')
              ParentFont = False
              TabOrder = 8
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'N'
                'B'
                'G'
                'V'
                'S'
                'M'
                'U'
                'P')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPEVI_AJUSTE: TJvDBCalcEdit
              Left = 737
              Top = 31
              Width = 81
              Height = 21
              DecimalPlaceRound = True
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              DecimalPlacesAlwaysShown = True
              DataField = 'PEVI_AJUSTE'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
            end
            object dbedtPEVI_PEDIDO_CLIENTE: TcxDBTextEdit
              Left = 530
              Top = 31
              DataBinding.DataField = 'PEVI_PEDIDO_CLIENTE'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Color = clWhite
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 97
            end
            object dbedtPEVI_PEDIDO_VENDEDOR: TcxDBTextEdit
              Left = 633
              Top = 31
              DataBinding.DataField = 'PEVI_PEDIDO_VENDEDOR'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Color = clWhite
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 98
            end
          end
          object grpTotais: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 425
            Width = 828
            Height = 65
            Margins.Top = 0
            Align = alBottom
            Caption = '| Totais |'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object lbl13: TLabel
              Left = 586
              Top = 15
              Width = 57
              Height = 13
              Caption = 'Saldo Flex'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl8: TLabel
              Left = 6
              Top = 15
              Width = 53
              Height = 13
              Caption = 'Sub Total'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 122
              Top = 15
              Width = 59
              Height = 13
              Caption = 'Acr'#233'scimo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl16: TLabel
              Left = 238
              Top = 15
              Width = 53
              Height = 13
              Caption = 'Desconto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl20: TLabel
              Left = 354
              Top = 15
              Width = 88
              Height = 13
              Caption = 'Comiss'#227'o Vend.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label1: TLabel
              Left = 702
              Top = 15
              Width = 77
              Height = 13
              Caption = 'Total do Item'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label34: TLabel
              Left = 470
              Top = 15
              Width = 93
              Height = 13
              Caption = 'Comiss'#227'o Super.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dbedtPEVI_TOTAL_GERAL: TcxDBCurrencyEdit
              Left = 702
              Top = 31
              TabStop = False
              DataBinding.DataField = 'PEVI_TOTAL_GERAL'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 0
              Width = 116
            end
            object dbedtPEVI_SUB_TOTAL: TcxDBCurrencyEdit
              Left = 6
              Top = 31
              TabStop = False
              DataBinding.DataField = 'PEVI_SUB_TOTAL'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 1
              Width = 110
            end
            object dbedtPEVI_VALOR_ACRESCIMO: TcxDBCurrencyEdit
              Left = 122
              Top = 31
              TabStop = False
              DataBinding.DataField = 'PEVI_VALOR_ACRESCIMO'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              Width = 110
            end
            object dbedtPEVI_VALOR_DESCONTO: TcxDBCurrencyEdit
              Left = 238
              Top = 31
              TabStop = False
              DataBinding.DataField = 'PEVI_VALOR_DESCONTO'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 3
              Width = 110
            end
            object dbedtPEVI_VALOR_COMISSAO: TcxDBCurrencyEdit
              Left = 354
              Top = 31
              TabStop = False
              DataBinding.DataField = 'PEVI_VALOR_COMISSAO'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 4
              Width = 110
            end
            object dbedtPEVI_SALDO_FLEX: TcxDBCurrencyEdit
              Left = 586
              Top = 31
              TabStop = False
              DataBinding.DataField = 'PEVI_SALDO_FLEX'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Properties.OnEditValueChanged = dbedtPEVI_SALDO_FLEXPropertiesEditValueChanged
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
              TabOrder = 5
              Width = 110
            end
            object cxdbcrncydtPEVI_VALOR_COMISSAO_SUPERVISOR: TcxDBCurrencyEdit
              Left = 470
              Top = 31
              TabStop = False
              DataBinding.DataField = 'PEVI_VALOR_COMISSAO_SUPERVISOR'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 6
              Width = 110
            end
          end
          object pnlDescAcresc: TPanel
            Left = 2
            Top = 153
            Width = 834
            Height = 60
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 1
            object grpDesconto: TGroupBox
              AlignWithMargins = True
              Left = 446
              Top = 0
              Width = 189
              Height = 60
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alLeft
              Caption = '| Desconto |'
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
              TabOrder = 2
              object lbl17: TLabel
                Left = 10
                Top = 15
                Width = 20
                Height = 13
                Caption = 'Tipo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl18: TLabel
                Left = 85
                Top = 15
                Width = 24
                Height = 13
                Caption = 'Valor'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbPEVI_TIPO_DESCONTO: TJvDBComboBox
                Left = 10
                Top = 31
                Width = 69
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'PEVI_TIPO_DESCONTO'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'R$'
                  '%'
                  'TOTAL')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'V'
                  'P'
                  'T')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtPEVI_DESCONTO: TJvDBCalcEdit
                Left = 85
                Top = 31
                Width = 95
                Height = 21
                DecimalPlaceRound = True
                DecimalPlaces = 4
                DisplayFormat = ',0.0000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPEVI_DESCONTOExit
                DataField = 'PEVI_DESCONTO'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              end
            end
            object grpAcrescimo: TGroupBox
              AlignWithMargins = True
              Left = 641
              Top = 0
              Width = 190
              Height = 60
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alClient
              Caption = '| Acr'#233'scimo |'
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
              TabOrder = 3
              object lbl9: TLabel
                Left = 10
                Top = 15
                Width = 20
                Height = 13
                Caption = 'Tipo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl11: TLabel
                Left = 85
                Top = 15
                Width = 24
                Height = 13
                Caption = 'Valor'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbPEVI_TIPO_ACRESCIMO: TJvDBComboBox
                Left = 10
                Top = 31
                Width = 69
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'PEVI_TIPO_ACRESCIMO'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'R$'
                  '%'
                  'TOTAL')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'V'
                  'P'
                  'T')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtPEVI_ACRESCIMO: TJvDBCalcEdit
                Left = 85
                Top = 31
                Width = 95
                Height = 21
                DecimalPlaceRound = True
                DecimalPlaces = 4
                DisplayFormat = ',0.0000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPEVI_ACRESCIMOExit
                DataField = 'PEVI_ACRESCIMO'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              end
            end
            object grpComissao: TGroupBox
              AlignWithMargins = True
              Left = 255
              Top = 0
              Width = 185
              Height = 60
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alLeft
              Caption = '| Comiss'#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object lbl19: TLabel
                Left = 11
                Top = 15
                Width = 65
                Height = 13
                Caption = 'Vendedor(%)'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label32: TLabel
                Left = 97
                Top = 15
                Width = 70
                Height = 13
                Caption = 'Supervisor(%)'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtPEVI_COMISSAO: TJvDBCalcEdit
                Left = 9
                Top = 31
                Width = 80
                Height = 21
                DecimalPlaces = 3
                DisplayFormat = ',0.000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DisabledTextColor = clWindowText
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPEVI_COMISSAOExit
                DataField = 'PEVI_COMISSAO'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              end
              object dbedtPEVI_COMISSAO_SUPERVISOR: TJvDBCalcEdit
                Left = 95
                Top = 31
                Width = 80
                Height = 21
                DecimalPlaces = 3
                DisplayFormat = ',0.000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DisabledTextColor = clWindowText
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPEVI_COMISSAO_SUPERVISORExit
                DataField = 'PEVI_COMISSAO_SUPERVISOR'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              end
            end
            object grpValores: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 0
              Width = 246
              Height = 60
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alLeft
              Caption = '| Valores |'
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
              TabOrder = 0
              object lbl5: TLabel
                Left = 10
                Top = 15
                Width = 56
                Height = 13
                Caption = 'Quantidade'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl6: TLabel
                Left = 127
                Top = 15
                Width = 64
                Height = 13
                Caption = 'Valor Unit'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtPEVI_QUANTIDADE: TJvDBCalcEdit
                Left = 10
                Top = 31
                Width = 111
                Height = 21
                DecimalPlaceRound = True
                DecimalPlaces = 3
                DisplayFormat = ',0.000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPEVI_QUANTIDADEExit
                DataField = 'PEVI_QUANTIDADE'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              end
              object dbedtPEVI_VALOR_UNITARIO: TJvDBCalcEdit
                Left = 127
                Top = 31
                Width = 111
                Height = 21
                DecimalPlaceRound = True
                DecimalPlaces = 4
                DisplayFormat = ',0.0000'
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DisabledTextColor = clDefault
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPEVI_VALOR_UNITARIOExit
                DataField = 'PEVI_VALOR_UNITARIO'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM
              end
            end
          end
        end
      end
      object tsNotaFiscal: TTabSheet
        Caption = 'Dados Fiscais'
        ImageIndex = 1
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 838
          Height = 495
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 5
          Padding.Right = 5
          Padding.Bottom = 5
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object grpICMS: TGroupBox
            Left = 7
            Top = 67
            Width = 824
            Height = 160
            Align = alTop
            Caption = '| ICMS |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object pnlICMS: TPanel
              Left = 2
              Top = 15
              Width = 820
              Height = 143
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlICMS'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentBackground = False
              ParentFont = False
              ShowCaption = False
              TabOrder = 0
              object Label60: TLabel
                Left = 8
                Top = 5
                Width = 34
                Height = 13
                Caption = 'Origem'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object pgcICMS: TPageControl
                Left = 2
                Top = 42
                Width = 816
                Height = 99
                ActivePage = tsRegimeNormal
                Align = alBottom
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                MultiLine = True
                ParentFont = False
                TabOrder = 1
                object tsSimplesNacional: TTabSheet
                  Caption = 'tsSimplesNacional'
                  ImageIndex = 1
                  TabVisible = False
                  object Panel2: TPanel
                    Left = 0
                    Top = 0
                    Width = 808
                    Height = 89
                    Align = alClient
                    BevelInner = bvRaised
                    BevelOuter = bvLowered
                    Caption = 'pnlTributacaoNormal'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentBackground = False
                    ParentFont = False
                    ShowCaption = False
                    TabOrder = 0
                    object Label58: TLabel
                      Left = 8
                      Top = 45
                      Width = 76
                      Height = 13
                      Caption = 'Al'#237'q.Cr'#233'd.ICMS '
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label59: TLabel
                      Left = 109
                      Top = 45
                      Width = 90
                      Height = 13
                      Caption = 'Valor Cr'#233'dito ICMS'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label61: TLabel
                      Left = 8
                      Top = 4
                      Width = 245
                      Height = 13
                      Caption = 'CSOSN - C'#243'digo Situa'#231#227'o Optante Simples Nacional'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label6: TLabel
                      Left = 311
                      Top = 45
                      Width = 70
                      Height = 13
                      Caption = 'Al'#237'quota ICMS '
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label7: TLabel
                      Left = 412
                      Top = 45
                      Width = 52
                      Height = 13
                      Caption = 'Valor ICMS'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label8: TLabel
                      Left = 210
                      Top = 45
                      Width = 88
                      Height = 13
                      Caption = 'Base C'#225'lculo ICMS'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label9: TLabel
                      Left = 513
                      Top = 45
                      Width = 61
                      Height = 13
                      Caption = 'Red. BC (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object Label10: TLabel
                      Left = 616
                      Top = 4
                      Width = 25
                      Height = 13
                      Caption = 'CEST'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbedtPVNF_ICMS_CRED_VALOR: TJvDBCalcEdit
                      Left = 109
                      Top = 60
                      Width = 95
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 3
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PVNF_ICMS_CRED_VALOR'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                    end
                    object dbedtPVNF_ICMS_CRED_ALIQ: TJvDBCalcEdit
                      Left = 8
                      Top = 60
                      Width = 95
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 2
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PVNF_ICMS_CRED_ALIQ'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                    end
                    object dbcbbPVNF_ICMS_CSOSN: TJvDBComboBox
                      Left = 8
                      Top = 19
                      Width = 602
                      Height = 21
                      Style = csOwnerDrawFixed
                      DataField = 'PVNF_ICMS_CSOSN'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = '2'
                      Font.Style = []
                      ItemHeight = 15
                      Items.Strings = (
                        '101 - TRIBUTADA PELO SIMPLES NACIONAL COM PERMISS'#195'O DE CR'#201'DITO.'
                        '102 - TRIBUTADA PELO SIMPLES NACIONAL SEM PERMISS'#195'O DE CR'#201'DITO.'
                        
                          '103 - ISEN'#199#195'O DO ICMS NO SIMPLES NACIONAL PARA FAIXA DE RECEITA ' +
                          'BRUTA.'
                        
                          '201 - TRIBUTADA PELO SIMPLES NACIONAL COM PERMISS'#195'O DE CR'#201'DITO E' +
                          ' COM COBRAN'#199'A DO ICMS POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA.'
                        
                          '202 - TRIBUTADA PELO SIMPLES NACIONAL SEM PERMISS'#195'O DE CR'#201'DITO E' +
                          ' COM COBRAN'#199'A DO ICMS POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA.'
                        
                          '203 - ISEN'#199#195'O DO ICMS NO SIMPLES NACIONAL PARA FAIXA DE RECEITA ' +
                          'BRUTA E COM COBRAN'#199'A DO ICMS POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA.'
                        '300 - IMUNE.'
                        '400 - N'#195'O TRIBUTADA PELO SIMPLES NACIONAL.'
                        
                          '500 - ICMS COBRADO ANTERIORMENTE POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA (SU' +
                          'BSTITU'#205'DO) OU POR ANTECIPA'#199#195'O.'
                        '900 - OUTROS.')
                      ParentFont = False
                      TabOrder = 0
                      UpdateFieldImmediatelly = True
                      Values.Strings = (
                        '101'
                        '102'
                        '103'
                        '201'
                        '202'
                        '203'
                        '300'
                        '400'
                        '500'
                        '900')
                      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                      ListSettings.OutfilteredValueFont.Color = clRed
                      ListSettings.OutfilteredValueFont.Height = -11
                      ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                      ListSettings.OutfilteredValueFont.Style = []
                      OnExit = dbcbbPVNF_ICMS_CSOSNExit
                    end
                    object dbedtPVNF_ICMS_BC_2: TJvDBCalcEdit
                      Left = 210
                      Top = 60
                      Width = 95
                      Height = 21
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 4
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PVNF_ICMS_BC'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                    end
                    object dbedtPVNF_ICMS_VALOR_2: TJvDBCalcEdit
                      Left = 412
                      Top = 60
                      Width = 95
                      Height = 21
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 6
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PVNF_ICMS_VALOR'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                    end
                    object dbedtPVNF_ICMS_ALIQ_2: TJvDBCalcEdit
                      Left = 311
                      Top = 60
                      Width = 95
                      Height = 21
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 5
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PVNF_ICMS_ALIQ'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                    end
                    object dbedtPVNF_ICMS_RED_BC_2: TJvDBCalcEdit
                      Left = 513
                      Top = 60
                      Width = 88
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 7
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PVNF_ICMS_RED_BC'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                    end
                    object dbedtPVNF_CEST_2: TJvDBComboEdit
                      Left = 616
                      Top = 19
                      Width = 94
                      Height = 21
                      DataField = 'PVNF_CEST'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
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
                      TabOrder = 1
                    end
                  end
                end
                object tsRegimeNormal: TTabSheet
                  Caption = 'tsRegimeNormal'
                  TabVisible = False
                  object pnlTributacaoNormal: TPanel
                    Left = 0
                    Top = 0
                    Width = 808
                    Height = 89
                    Align = alClient
                    BevelInner = bvRaised
                    BevelOuter = bvLowered
                    Caption = 'pnlTributacaoNormal'
                    ParentBackground = False
                    ShowCaption = False
                    TabOrder = 0
                    object Label13: TLabel
                      Left = 135
                      Top = 45
                      Width = 70
                      Height = 13
                      Caption = 'Al'#237'quota ICMS '
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label14: TLabel
                      Left = 264
                      Top = 45
                      Width = 52
                      Height = 13
                      Caption = 'Valor ICMS'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label15: TLabel
                      Left = 8
                      Top = 45
                      Width = 88
                      Height = 13
                      Caption = 'Base C'#225'lculo ICMS'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label57: TLabel
                      Left = 8
                      Top = 3
                      Width = 155
                      Height = 13
                      Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label11: TLabel
                      Left = 391
                      Top = 45
                      Width = 61
                      Height = 13
                      Caption = 'Red. BC (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object Label12: TLabel
                      Left = 704
                      Top = 3
                      Width = 25
                      Height = 13
                      Caption = 'CEST'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbedtPVNF_ICMS_BC: TJvDBCalcEdit
                      Left = 8
                      Top = 60
                      Width = 121
                      Height = 21
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 2
                      DecimalPlacesAlwaysShown = True
                      OnExit = dbedtPVNF_ICMS_BCExit
                      DataField = 'PVNF_ICMS_BC'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                    end
                    object dbedtPVNF_ICMS_VALOR: TJvDBCalcEdit
                      Left = 264
                      Top = 60
                      Width = 121
                      Height = 21
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Enabled = False
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 4
                      DisabledTextColor = clBlack
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PVNF_ICMS_VALOR'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                    end
                    object dbedtPVNF_ICMS_ALIQ: TJvDBCalcEdit
                      Left = 135
                      Top = 60
                      Width = 121
                      Height = 21
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 3
                      DecimalPlacesAlwaysShown = True
                      OnExit = dbedtPVNF_ICMS_ALIQExit
                      DataField = 'PVNF_ICMS_ALIQ'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                    end
                    object dbcbbPVNF_ICMS_CST: TJvDBComboBox
                      Left = 7
                      Top = 19
                      Width = 691
                      Height = 21
                      Style = csOwnerDrawFixed
                      DataField = 'PVNF_ICMS_CST'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = '2'
                      Font.Style = []
                      ItemHeight = 15
                      Items.Strings = (
                        '00 - TRIBUTADA INTEGRALMENTE '
                        '10 - TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST TRIBUT'#193'RIA '
                        '20 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO '
                        '30 - ISENTA OU N'#195'O TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST '
                        '40 - ISENTA '
                        '41 - N'#195'O TRIBUTADA '
                        '50 - SUSPENS'#195'O '
                        '51 - DIFERIMENTO '
                        '60 - ICMS COBRADO ANTERIORMENTE POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA '
                        '70 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO E COBRAN'#199'A DO ICMS POR ST '
                        '90 - OUTRAS  ')
                      ParentFont = False
                      TabOrder = 0
                      UpdateFieldImmediatelly = True
                      Values.Strings = (
                        '00'
                        '10'
                        '20'
                        '30'
                        '40'
                        '41'
                        '50'
                        '51'
                        '60'
                        '70'
                        '90')
                      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                      ListSettings.OutfilteredValueFont.Color = clRed
                      ListSettings.OutfilteredValueFont.Height = -11
                      ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                      ListSettings.OutfilteredValueFont.Style = []
                      OnExit = dbcbbPVNF_ICMS_CSTExit
                    end
                    object dbedtPVNF_ICMS_RED_BC: TJvDBCalcEdit
                      Left = 391
                      Top = 60
                      Width = 121
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 5
                      DecimalPlacesAlwaysShown = True
                      OnExit = dbedtPVNF_ICMS_RED_BCExit
                      DataField = 'PVNF_ICMS_RED_BC'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                    end
                    object dbedtPVNF_CEST: TJvDBComboEdit
                      Left = 704
                      Top = 19
                      Width = 94
                      Height = 21
                      DataField = 'PVNF_CEST'
                      DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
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
                      TabOrder = 1
                    end
                  end
                end
              end
              object dbcbbPVNF_ICMS_ORIGEM: TJvDBComboBox
                Left = 8
                Top = 20
                Width = 802
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'PVNF_ICMS_ORIGEM'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  '0 - NACIONAL, EXCETO AS INDICADAS NOS C'#211'DIGOS 3, 4, 5 E 8.'
                  
                    '1 - ESTRANGEIRA - IMPORTA'#199#195'O DIRETA, EXCETO A INDICADA NO C'#211'DIGO' +
                    ' 6.'
                  
                    '2 - ESTRANGEIRA - ADQUIRIDA NO MERCADO INTERNO, EXCETO A INDICAD' +
                    'A NO C'#211'DIGO 7.'
                  
                    '3 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O SUPER' +
                    'IOR A 40% E INFERIOR OU IGUAL A 70%.'
                  
                    '4 - NACIONAL, CUJA PRODU'#199#195'O TENHA SIDO FEITA EM CONFORMIDADE COM' +
                    ' OS PROCESSOS PRODUTIVOS B'#193'SICOS DE QUE TRATAM AS LEGISLA'#199#213'ES CI' +
                    'TADAS NOS AJUSTES.'
                  
                    '5 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O INFER' +
                    'IOR OU IGUAL A 40%.'
                  
                    '6 - ESTRANGEIRA - IMPORTA'#199#195'O DIRETA, SEM SIMILAR NACIONAL, CONST' +
                    'ANTE EM LISTA DA CAMEX E G'#193'S NATURAL.'
                  
                    '7 - ESTRANGEIRA - ADQUIRIDA NO MERCADO INTERNO, SEM SIMILAR NACI' +
                    'ONAL, CONSTANTE EM LISTA DA CAMEX E G'#193'S NATURAL.'
                  
                    '8 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O SUPER' +
                    'IOR A 70%.')
                ParentFont = False
                TabOrder = 0
                Values.Strings = (
                  '0'
                  '1'
                  '2'
                  '3'
                  '4'
                  '5'
                  '6'
                  '7'
                  '8')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
          end
          object grpDadosItemNF: TGroupBox
            Left = 7
            Top = 2
            Width = 824
            Height = 65
            Align = alTop
            Caption = '| Dados Item Nota Fiscal |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label33: TLabel
              Left = 10
              Top = 20
              Width = 156
              Height = 13
              Caption = 'Descri'#231#227'o do Item da Nota Fiscal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label35: TLabel
              Left = 600
              Top = 20
              Width = 64
              Height = 13
              Caption = 'Valor Unit'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label37: TLabel
              Left = 523
              Top = 20
              Width = 27
              Height = 13
              Caption = 'CFOP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label38: TLabel
              Left = 427
              Top = 20
              Width = 22
              Height = 13
              Caption = 'NCM'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label30: TLabel
              Left = 706
              Top = 20
              Width = 51
              Height = 13
              Caption = 'Valor Total'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPVNF_VALOR_UNITARIO: TJvDBCalcEdit
              Left = 600
              Top = 36
              Width = 100
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 8
              DisplayFormat = ',0.0000####'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              DecimalPlacesAlwaysShown = False
              DataField = 'PVNF_VALOR_UNITARIO'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
            end
            object dbedtPVNF_CFOP: TJvDBComboEdit
              Left = 523
              Top = 36
              Width = 71
              Height = 21
              DataField = 'PVNF_CFOP'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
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
              TabOrder = 3
            end
            object dbedtPVNF_NCM: TJvDBComboEdit
              Left = 427
              Top = 36
              Width = 90
              Height = 21
              DataField = 'PVNF_NCM'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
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
              TabOrder = 2
            end
            object dbedtPVNF_DESCRICAO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'PVNF_DESCRICAO'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 411
            end
            object dbedtPVNF_VALOR_TOTAL: TJvDBCalcEdit
              Left = 706
              Top = 36
              Width = 104
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 8
              DisplayFormat = ',0.0000####'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
              DecimalPlacesAlwaysShown = False
              DataField = 'PVNF_VALOR_TOTAL'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
            end
          end
          object pgcTributacao: TPageControl
            Left = 7
            Top = 345
            Width = 824
            Height = 143
            ActivePage = tsPIS
            Align = alBottom
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            object tsPIS: TTabSheet
              Caption = 'PIS'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageIndex = 2
              ParentFont = False
              object pnlPIS: TPanel
                Left = 0
                Top = 0
                Width = 816
                Height = 115
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlICMS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object Label23: TLabel
                  Left = 8
                  Top = 15
                  Width = 184
                  Height = 13
                  Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - PIS '
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label51: TLabel
                  Left = 135
                  Top = 57
                  Width = 58
                  Height = 13
                  Caption = 'Al'#237'quota PIS'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label52: TLabel
                  Left = 262
                  Top = 57
                  Width = 43
                  Height = 13
                  Caption = 'Valor PIS'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label53: TLabel
                  Left = 8
                  Top = 57
                  Width = 79
                  Height = 13
                  Caption = 'Base C'#225'lculo PIS'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label24: TLabel
                  Left = 389
                  Top = 57
                  Width = 60
                  Height = 13
                  Caption = 'Nat. Receita'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbcbbPVNF_PIS_CST: TJvDBComboBox
                  Left = 8
                  Top = 29
                  Width = 798
                  Height = 22
                  Style = csOwnerDrawFixed
                  DataField = 'PVNF_PIS_CST'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Items.Strings = (
                    '01 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA B'#193'SICA'
                    '02 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA DIFERENCIADA'
                    
                      '03 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA POR UNIDADE DE MEDIDA DE P' +
                      'RODUTO'
                    '04 - OPERA'#199#195'O TRIBUT'#193'VEL MONOF'#193'SICA - REVENDA A AL'#205'QUOTA ZERO'
                    '05 - OPERA'#199#195'O TRIBUT'#193'VEL POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                    '06 - OPERA'#199#195'O TRIBUT'#193'VEL A AL'#205'QUOTA ZERO'
                    '07 - OPERA'#199#195'O ISENTA DA CONTRIBUI'#199#195'O'
                    '08 - OPERA'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                    '09 - OPERA'#199#195'O COM SUSPENS'#195'O DA CONTRIBUI'#199#195'O'
                    '49 - OUTRAS OPERA'#199#213'ES DE SA'#205'DA'
                    
                      '50 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                      ' RECEITA TRIBUTADA NO MERCADO INTERNO'
                    
                      '51 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                      ' RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                    
                      '52 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                      ' RECEITA DE EXPORTA'#199#195'O'
                    
                      '53 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                      'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                    
                      '54 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                      'TADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                    
                      '55 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS N'#195'O T' +
                      'RIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                    
                      '56 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                      'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                    
                      '60 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                      'VAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO'
                    
                      '61 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                      'VAMENTE A RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                    
                      '62 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                      'VAMENTE A RECEITA DE EXPORTA'#199#195'O'
                    
                      '63 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                      'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                    
                      '64 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                      'TAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                    
                      '65 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                      'TAS N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                    
                      '66 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                      'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199 +
                      #195'O'
                    '67 - CR'#201'DITO PRESUMIDO - OUTRAS OPERA'#199#213'ES'
                    '70 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM DIREITO A CR'#201'DITO'
                    '71 - OPERA'#199#195'O DE AQUISI'#199#195'O COM ISEN'#199#195'O'
                    '72 - OPERA'#199#195'O DE AQUISI'#199#195'O COM SUSPENS'#195'O'
                    '73 - OPERA'#199#195'O DE AQUISI'#199#195'O A AL'#205'QUOTA ZERO'
                    '74 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                    '75 - OPERA'#199#195'O DE AQUISI'#199#195'O POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                    '98 - OUTRAS OPERA'#199#213'ES DE ENTRADA'
                    '99 - OUTRAS OPERA'#199#213'ES')
                  ParentFont = False
                  TabOrder = 0
                  Values.Strings = (
                    '01'
                    '02'
                    '03'
                    '04'
                    '05'
                    '06'
                    '07'
                    '08'
                    '09'
                    '49'
                    '50'
                    '51'
                    '52'
                    '53'
                    '54'
                    '55'
                    '56'
                    '60'
                    '61'
                    '62'
                    '63'
                    '64'
                    '65'
                    '66'
                    '67'
                    '70'
                    '71'
                    '72'
                    '73'
                    '74'
                    '75'
                    '98'
                    '99')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                end
                object dbedtPVNF_PIS_BC: TJvDBCalcEdit
                  Left = 8
                  Top = 73
                  Width = 121
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPVNF_PIS_BCExit
                  DataField = 'PVNF_PIS_BC'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_PIS_VALOR: TJvDBCalcEdit
                  Left = 262
                  Top = 73
                  Width = 121
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Enabled = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 3
                  DisabledTextColor = clBlack
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_PIS_VALOR'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_PIS_ALIQ: TJvDBCalcEdit
                  Left = 135
                  Top = 73
                  Width = 121
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 2
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPVNF_PIS_ALIQExit
                  DataField = 'PVNF_PIS_ALIQ'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_PIS_NAT_REC: TcxDBTextEdit
                  Left = 389
                  Top = 73
                  DataBinding.DataField = 'PVNF_PIS_NAT_REC'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 4
                  Width = 69
                end
              end
            end
            object tsCONFINS: TTabSheet
              Caption = 'COFINS'
              ImageIndex = 3
              object pnlCOFINS: TPanel
                Left = 0
                Top = 0
                Width = 816
                Height = 115
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlICMS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object Label25: TLabel
                  Left = 8
                  Top = 15
                  Width = 206
                  Height = 13
                  Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - COFINS '
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label54: TLabel
                  Left = 135
                  Top = 57
                  Width = 80
                  Height = 13
                  Caption = 'Al'#237'quota COFINS'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label55: TLabel
                  Left = 262
                  Top = 57
                  Width = 65
                  Height = 13
                  Caption = 'Valor COFINS'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label56: TLabel
                  Left = 8
                  Top = 57
                  Width = 101
                  Height = 13
                  Caption = 'Base C'#225'lculo COFINS'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label26: TLabel
                  Left = 389
                  Top = 57
                  Width = 60
                  Height = 13
                  Caption = 'Nat. Receita'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtPVNF_CONFINS_BC: TJvDBCalcEdit
                  Left = 8
                  Top = 73
                  Width = 121
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPVNF_CONFINS_BCExit
                  DataField = 'PVNF_CONFINS_BC'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_CONFINS_VALOR: TJvDBCalcEdit
                  Left = 262
                  Top = 73
                  Width = 121
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Enabled = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 3
                  DisabledTextColor = clBlack
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_CONFINS_VALOR'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_CONFINS_ALIQ: TJvDBCalcEdit
                  Left = 135
                  Top = 73
                  Width = 121
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 2
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPVNF_CONFINS_ALIQExit
                  DataField = 'PVNF_CONFINS_ALIQ'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbcbbPVNF_CONFINS_CST: TJvDBComboBox
                  Left = 8
                  Top = 30
                  Width = 798
                  Height = 22
                  Style = csOwnerDrawFixed
                  DataField = 'PVNF_CONFINS_CST'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Items.Strings = (
                    '01 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA B'#193'SICA'
                    '02 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA DIFERENCIADA'
                    
                      '03 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA POR UNIDADE DE MEDIDA DE P' +
                      'RODUTO'
                    '04 - OPERA'#199#195'O TRIBUT'#193'VEL MONOF'#193'SICA - REVENDA A AL'#205'QUOTA ZERO'
                    '05 - OPERA'#199#195'O TRIBUT'#193'VEL POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                    '06 - OPERA'#199#195'O TRIBUT'#193'VEL A AL'#205'QUOTA ZERO'
                    '07 - OPERA'#199#195'O ISENTA DA CONTRIBUI'#199#195'O'
                    '08 - OPERA'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                    '09 - OPERA'#199#195'O COM SUSPENS'#195'O DA CONTRIBUI'#199#195'O'
                    '49 - OUTRAS OPERA'#199#213'ES DE SA'#205'DA'
                    
                      '50 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                      ' RECEITA TRIBUTADA NO MERCADO INTERNO'
                    
                      '51 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                      ' RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                    
                      '52 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                      ' RECEITA DE EXPORTA'#199#195'O'
                    
                      '53 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                      'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                    
                      '54 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                      'TADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                    
                      '55 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS N'#195'O T' +
                      'RIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                    
                      '56 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                      'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                    
                      '60 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                      'VAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO'
                    
                      '61 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                      'VAMENTE A RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                    
                      '62 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                      'VAMENTE A RECEITA DE EXPORTA'#199#195'O'
                    
                      '63 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                      'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                    
                      '64 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                      'TAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                    
                      '65 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                      'TAS N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                    
                      '66 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                      'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199 +
                      #195'O'
                    '67 - CR'#201'DITO PRESUMIDO - OUTRAS OPERA'#199#213'ES'
                    '70 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM DIREITO A CR'#201'DITO'
                    '71 - OPERA'#199#195'O DE AQUISI'#199#195'O COM ISEN'#199#195'O'
                    '72 - OPERA'#199#195'O DE AQUISI'#199#195'O COM SUSPENS'#195'O'
                    '73 - OPERA'#199#195'O DE AQUISI'#199#195'O A AL'#205'QUOTA ZERO'
                    '74 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                    '75 - OPERA'#199#195'O DE AQUISI'#199#195'O POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                    '98 - OUTRAS OPERA'#199#213'ES DE ENTRADA'
                    '99 - OUTRAS OPERA'#199#213'ES')
                  ParentFont = False
                  TabOrder = 0
                  Values.Strings = (
                    '01'
                    '02'
                    '03'
                    '04'
                    '05'
                    '06'
                    '07'
                    '08'
                    '09'
                    '49'
                    '50'
                    '51'
                    '52'
                    '53'
                    '54'
                    '55'
                    '56'
                    '60'
                    '61'
                    '62'
                    '63'
                    '64'
                    '65'
                    '66'
                    '67'
                    '70'
                    '71'
                    '72'
                    '73'
                    '74'
                    '75'
                    '98'
                    '99')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                end
                object dbedtPVNF_CONFINS_NAT_REC: TcxDBTextEdit
                  Left = 389
                  Top = 73
                  DataBinding.DataField = 'PVNF_CONFINS_NAT_REC'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 4
                  Width = 69
                end
              end
            end
            object tsPartIcms: TTabSheet
              Caption = 'Partilha ICMS'
              ImageIndex = 5
              object pnlPartilhaICMS: TPanel
                Left = 0
                Top = 0
                Width = 816
                Height = 115
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlICMS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object Label27: TLabel
                  Left = 123
                  Top = 14
                  Width = 80
                  Height = 13
                  Caption = 'Al'#237'q. ICMS Inter.'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label28: TLabel
                  Left = 349
                  Top = 14
                  Width = 48
                  Height = 13
                  Caption = 'Valor Difal'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label29: TLabel
                  Left = 10
                  Top = 14
                  Width = 70
                  Height = 13
                  Caption = 'BC ICMS Dest.'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label42: TLabel
                  Left = 236
                  Top = 14
                  Width = 94
                  Height = 13
                  Caption = 'Aliq. ICMS UF Dest.'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label50: TLabel
                  Left = 462
                  Top = 14
                  Width = 100
                  Height = 13
                  Caption = 'Part. ICMS Dest.(%)'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label62: TLabel
                  Left = 236
                  Top = 61
                  Width = 43
                  Height = 13
                  Caption = 'Aliq. FCP'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label63: TLabel
                  Left = 349
                  Top = 61
                  Width = 46
                  Height = 13
                  Caption = 'Valor FCP'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label64: TLabel
                  Left = 10
                  Top = 61
                  Width = 105
                  Height = 13
                  Caption = 'Valor ICMS UF Origem'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label65: TLabel
                  Left = 123
                  Top = 61
                  Width = 93
                  Height = 13
                  Caption = 'Valor ICMS UF Dest'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object dbedtPVNF_ICMS_BC_UF_DEST: TJvDBCalcEdit
                  Left = 10
                  Top = 30
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  DisabledTextColor = clBtnText
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPVNF_ICMS_BC_UF_DESTExit
                  DataField = 'PVNF_ICMS_BC_UF_DEST'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_ICMS_VALOR_DIFAL: TJvDBCalcEdit
                  Left = 349
                  Top = 30
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Enabled = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 3
                  DisabledTextColor = clBtnText
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_ICMS_VALOR_DIFAL'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_ICMS_ALIQ_INTER: TJvDBCalcEdit
                  Left = 123
                  Top = 30
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPVNF_ICMS_BC_UF_DESTExit
                  DataField = 'PVNF_ICMS_ALIQ_INTER'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_ICMS_ALIQ_UF_DEST: TJvDBCalcEdit
                  Left = 236
                  Top = 30
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 2
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPVNF_ICMS_BC_UF_DESTExit
                  DataField = 'PVNF_ICMS_ALIQ_UF_DEST'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_ICMS_PARTILHA: TJvDBCalcEdit
                  Left = 462
                  Top = 30
                  Width = 107
                  Height = 21
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 4
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPVNF_ICMS_PARTILHAExit
                  DataField = 'PVNF_ICMS_PARTILHA'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_FCP_ALIQ: TJvDBCalcEdit
                  Left = 236
                  Top = 77
                  Width = 107
                  Height = 21
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 7
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPVNF_FCP_ALIQExit
                  DataField = 'PVNF_FCP_ALIQ'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_FCP_VALOR: TJvDBCalcEdit
                  Left = 349
                  Top = 77
                  Width = 107
                  Height = 21
                  DisplayFormat = ',0.00'
                  Enabled = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 8
                  DisabledTextColor = clBtnText
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_FCP_VALOR'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_ICMS_VALOR_UF_ORIGEM: TJvDBCalcEdit
                  Left = 10
                  Top = 77
                  Width = 107
                  Height = 21
                  DisplayFormat = ',0.00'
                  Enabled = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 5
                  DisabledTextColor = clBtnText
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_ICMS_VALOR_UF_ORIGEM'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_ICMS_VALOR_UF_DEST: TJvDBCalcEdit
                  Left = 123
                  Top = 77
                  Width = 107
                  Height = 21
                  DisplayFormat = ',0.00'
                  Enabled = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 6
                  DisabledTextColor = clBtnText
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_ICMS_VALOR_UF_DEST'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
              end
            end
            object tsFCP: TTabSheet
              Caption = 'FCP'
              Highlighted = True
              ImageIndex = 4
              object pnlFCP: TPanel
                Left = 0
                Top = 0
                Width = 816
                Height = 115
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlICMS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object Label68: TLabel
                  Left = 123
                  Top = 10
                  Width = 61
                  Height = 13
                  Caption = 'Al'#237'quota FCP'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label69: TLabel
                  Left = 236
                  Top = 10
                  Width = 46
                  Height = 13
                  Caption = 'Valor FCP'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label70: TLabel
                  Left = 10
                  Top = 10
                  Width = 82
                  Height = 13
                  Caption = 'Base C'#225'lculo FCP'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label71: TLabel
                  Left = 462
                  Top = 10
                  Width = 76
                  Height = 13
                  Caption = 'Al'#237'quota FCP ST'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label72: TLabel
                  Left = 575
                  Top = 10
                  Width = 61
                  Height = 13
                  Caption = 'Valor FCP ST'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label73: TLabel
                  Left = 349
                  Top = 10
                  Width = 97
                  Height = 13
                  Caption = 'Base C'#225'lculo FCP ST'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label74: TLabel
                  Left = 124
                  Top = 55
                  Width = 92
                  Height = 13
                  Caption = 'Al'#237'q. FCP ST Retido'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label75: TLabel
                  Left = 237
                  Top = 55
                  Width = 95
                  Height = 13
                  Caption = 'Valor FCP ST Retido'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label76: TLabel
                  Left = 11
                  Top = 55
                  Width = 84
                  Height = 13
                  Caption = 'BC FCP ST Retido'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label77: TLabel
                  Left = 350
                  Top = 55
                  Width = 93
                  Height = 13
                  Caption = 'ST Consumidor (%)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtPNNF_FCP_ICMS_BC: TJvDBCalcEdit
                  Left = 10
                  Top = 26
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PNNF_FCP_ICMS_BC'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_FCP_ICMS_VALOR: TJvDBCalcEdit
                  Left = 236
                  Top = 26
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 2
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_FCP_ICMS_VALOR'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_FCP_ICMS_ALIQ: TJvDBCalcEdit
                  Left = 123
                  Top = 26
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_FCP_ICMS_ALIQ'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_FCP_ST_BC: TJvDBCalcEdit
                  Left = 349
                  Top = 26
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 3
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_FCP_ST_BC'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_FCP_ST_VALOR: TJvDBCalcEdit
                  Left = 575
                  Top = 26
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 5
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_FCP_ST_VALOR'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_FCP_ST_ALIQ: TJvDBCalcEdit
                  Left = 462
                  Top = 26
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 4
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_FCP_ST_ALIQ'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_FCP_ST_RET_BC: TJvDBCalcEdit
                  Left = 10
                  Top = 70
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 6
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_FCP_ST_RET_BC'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_FCP_ST_RET_VALOR: TJvDBCalcEdit
                  Left = 236
                  Top = 70
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 8
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_FCP_ST_RET_VALOR'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_FCP_ST_RET_ALIQ: TJvDBCalcEdit
                  Left = 123
                  Top = 70
                  Width = 107
                  Height = 21
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 7
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_FCP_ST_RET_ALIQ'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_PERC_ST: TJvDBCalcEdit
                  Left = 349
                  Top = 70
                  Width = 107
                  Height = 21
                  Hint = 
                    'informar o percentual do ICMS-ST que foi suportado pelo consumid' +
                    'or nas opera'#231#245'es que tiverem o ICMS retido anteriormente por Sub' +
                    'stitui'#231#227'o Tribut'#225'ria'
                  DecimalPlaceRound = True
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 9
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_PERC_ST'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
              end
            end
            object tsFCI: TTabSheet
              Caption = 'FCI '
              ImageIndex = 7
              object pnlFCI: TPanel
                Left = 0
                Top = 0
                Width = 816
                Height = 115
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlTributacaoNormal'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object Label46: TLabel
                  Left = 321
                  Top = 15
                  Width = 33
                  Height = 13
                  Caption = 'CI (%)'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label47: TLabel
                  Left = 10
                  Top = 15
                  Width = 53
                  Height = 13
                  Caption = 'C'#243'digo FCI'
                  Color = clBtnFace
                  FocusControl = dbedtPVNF_CODIGO_FCI
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object dbedtPVNF_CONTEUDO_IMPORTACAO: TJvDBCalcEdit
                  Left = 321
                  Top = 31
                  Width = 75
                  Height = 21
                  DisplayFormat = ',0.00'
                  Enabled = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  DisabledTextColor = clBlack
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PVNF_CONTEUDO_IMPORTACAO'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                end
                object dbedtPVNF_CODIGO_FCI: TcxDBTextEdit
                  Left = 10
                  Top = 31
                  DataBinding.DataField = 'PVNF_CODIGO_FCI'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                  Enabled = False
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  StyleDisabled.TextColor = clBlack
                  TabOrder = 0
                  Width = 305
                end
              end
            end
          end
          object grpICMSST: TGroupBox
            Left = 7
            Top = 227
            Width = 242
            Height = 118
            Align = alLeft
            Caption = '| ICMS ST |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object pnlICMSST: TPanel
              Left = 2
              Top = 15
              Width = 238
              Height = 101
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlICMS'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentBackground = False
              ParentFont = False
              ShowCaption = False
              TabOrder = 0
              object Label16: TLabel
                Left = 10
                Top = 52
                Width = 42
                Height = 13
                Caption = 'Al'#237'quota '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label17: TLabel
                Left = 123
                Top = 10
                Width = 67
                Height = 13
                Caption = 'Valor ICMS ST'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl22: TLabel
                Left = 10
                Top = 10
                Width = 103
                Height = 13
                Caption = 'Base C'#225'lculo ICMS ST'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label18: TLabel
                Left = 83
                Top = 52
                Width = 43
                Height = 13
                Caption = 'MVA (%)'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label19: TLabel
                Left = 156
                Top = 52
                Width = 61
                Height = 13
                Caption = 'Red. BC (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object dbedtPVNF_ICMS_ST_BC: TJvDBCalcEdit
                Left = 10
                Top = 26
                Width = 107
                Height = 21
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPVNF_ICMS_ST_BCExit
                DataField = 'PVNF_ICMS_ST_BC'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
              end
              object dbedtPVNF_ICMS_ST_VALOR: TJvDBCalcEdit
                Left = 123
                Top = 26
                Width = 100
                Height = 21
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 3
                DisabledTextColor = clBlack
                DecimalPlacesAlwaysShown = True
                DataField = 'PVNF_ICMS_ST_VALOR'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
              end
              object dbedtPVNF_ICMS_ST_ALIQ: TJvDBCalcEdit
                Left = 10
                Top = 68
                Width = 67
                Height = 21
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPVNF_ICMS_ST_ALIQExit
                DataField = 'PVNF_ICMS_ST_ALIQ'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
              end
              object dbedtPVNF_ICMS_MVA: TJvDBCalcEdit
                Left = 83
                Top = 68
                Width = 67
                Height = 21
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPVNF_ICMS_MVAExit
                DataField = 'PVNF_ICMS_MVA'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
              end
              object dbedtPVNF_ICMS_ST_RED_BC: TJvDBCalcEdit
                Left = 156
                Top = 68
                Width = 67
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 4
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPVNF_ICMS_ST_RED_BCExit
                DataField = 'PVNF_ICMS_ST_RED_BC'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
              end
            end
          end
          object grpIPI: TGroupBox
            Left = 249
            Top = 227
            Width = 582
            Height = 118
            Align = alClient
            Caption = '| IPI |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object pnlIPI: TPanel
              Left = 2
              Top = 15
              Width = 578
              Height = 101
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlICMS'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentBackground = False
              ParentFont = False
              ShowCaption = False
              TabOrder = 0
              object Label20: TLabel
                Left = 292
                Top = 52
                Width = 56
                Height = 13
                Caption = 'Al'#237'quota IPI'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label21: TLabel
                Left = 433
                Top = 52
                Width = 44
                Height = 13
                Caption = 'Valor IPI '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label22: TLabel
                Left = 10
                Top = 10
                Width = 155
                Height = 13
                Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label45: TLabel
                Left = 151
                Top = 52
                Width = 77
                Height = 13
                Caption = 'Base C'#225'lculo IPI'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label48: TLabel
                Left = 10
                Top = 52
                Width = 76
                Height = 13
                Caption = 'Enquadramento'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object dbedtPVNF_IPI_ALIQ: TJvDBCalcEdit
                Left = 292
                Top = 68
                Width = 135
                Height = 21
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 3
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPVNF_IPI_ALIQExit
                DataField = 'PVNF_IPI_ALIQ'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
              end
              object dbedtPVNF_IPI_VALOR: TJvDBCalcEdit
                Left = 433
                Top = 68
                Width = 133
                Height = 21
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 4
                DisabledTextColor = clBlack
                DecimalPlacesAlwaysShown = True
                DataField = 'PVNF_IPI_VALOR'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
              end
              object dbcbbPVNF_IPI_CST: TJvDBComboBox
                Left = 10
                Top = 26
                Width = 556
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'PVNF_IPI_CST'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  '00 - ENTRADA COM RECUPERA'#199#195'O DE CR'#201'DITO'
                  '01 - ENTRADA TRIBUT'#193'VEL COM AL'#205'QUOTA ZERO'
                  '02 - ENTRADA ISENTA'
                  '03 - ENTRADA N'#195'O-TRIBUTADA'
                  '04 - ENTRADA IMUNE'
                  '05 - ENTRADA COM SUSPENS'#195'O'
                  '49 - OUTRAS ENTRADAS'
                  '50 - SA'#205'DA TRIBUTADA'
                  '51 - SA'#205'DA TRIBUT'#193'VEL COM AL'#205'QUOTA ZERO'
                  '52 - SA'#205'DA ISENTA'
                  '53 - SA'#205'DA N'#195'O-TRIBUTADA'
                  '54 - SA'#205'DA IMUNE'
                  '55 - SA'#205'DA COM SUSPENS'#195'O'
                  '99 - OUTRAS SA'#205'DAS')
                ParentFont = False
                TabOrder = 0
                Values.Strings = (
                  '00'
                  '01'
                  '02'
                  '03'
                  '04'
                  '05'
                  '49'
                  '50'
                  '51'
                  '52'
                  '53'
                  '54'
                  '55'
                  '99')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtPVNF_IPI_BC: TJvDBCalcEdit
                Left = 151
                Top = 68
                Width = 135
                Height = 21
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPVNF_IPI_BCExit
                DataField = 'PVNF_IPI_BC'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
              end
              object dbedtPVNF_IPI_ENQ: TcxDBTextEdit
                Left = 10
                Top = 68
                DataBinding.DataField = 'PVNF_IPI_ENQ'
                DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA_ITEM_NF
                ParentFont = False
                TabOrder = 1
                Width = 135
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 24
    Top = 528
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 40
    Top = 528
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 64
    Top = 552
    PixelsPerInch = 96
  end
end
