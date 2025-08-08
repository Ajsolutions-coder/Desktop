inherited FrmManNotaFiscalEmitidaItem: TFrmManNotaFiscalEmitidaItem
  Caption = 'Manuten'#231#227'o de Item de Nota Fiscal Emitida'
  ClientHeight = 501
  ClientWidth = 673
  ExplicitWidth = 679
  ExplicitHeight = 530
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 455
    Width = 673
    ExplicitTop = 455
    ExplicitWidth = 673
    inherited btnFechar: TBitBtn
      Left = 541
      ExplicitLeft = 541
    end
    inherited btnCancelar: TBitBtn
      Left = 412
      ExplicitLeft = 412
    end
    inherited btnConfirmar: TBitBtn
      Left = 540
      ExplicitLeft = 540
    end
  end
  inherited pnlDados: TPanel
    Width = 673
    Height = 455
    ParentFont = False
    ExplicitWidth = 673
    ExplicitHeight = 455
    inherited pgcManutencao: TPageControl
      Width = 669
      Height = 451
      ParentFont = False
      ExplicitWidth = 669
      ExplicitHeight = 451
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 661
        ExplicitHeight = 423
        inherited pnlDadosPrincipais: TPanel
          Width = 661
          Height = 423
          Padding.Left = 5
          Padding.Right = 5
          Padding.Bottom = 5
          ParentFont = False
          ExplicitWidth = 661
          ExplicitHeight = 423
          object grpImpostos: TGroupBox
            Left = 7
            Top = 152
            Width = 647
            Height = 198
            Align = alClient
            Caption = '| Impostos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 1
            object pgcTributacao: TPageControl
              Left = 5
              Top = 15
              Width = 637
              Height = 178
              ActivePage = tsICMS
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object tsICMS: TTabSheet
                Caption = 'ICMS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                object pnlICMS: TPanel
                  Left = 0
                  Top = 0
                  Width = 629
                  Height = 150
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
                    Left = 14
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
                  object Label96: TLabel
                    Left = 509
                    Top = 5
                    Width = 108
                    Height = 13
                    Caption = 'C'#243'digo Beneficio Fiscal'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object pgcICMS: TPageControl
                    Left = 2
                    Top = 44
                    Width = 625
                    Height = 104
                    ActivePage = tsRegimeNormal
                    Align = alBottom
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    MultiLine = True
                    ParentFont = False
                    TabOrder = 2
                    object tsSimplesNacional: TTabSheet
                      Caption = 'tsSimplesNacional'
                      ImageIndex = 1
                      TabVisible = False
                      ExplicitLeft = 0
                      ExplicitTop = 0
                      ExplicitWidth = 0
                      ExplicitHeight = 0
                      object Panel2: TPanel
                        Left = 0
                        Top = 0
                        Width = 617
                        Height = 94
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
                        object lbl5: TLabel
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
                        object lbl6: TLabel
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
                        object lbl7: TLabel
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
                        object lbl8: TLabel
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
                        object lbl10: TLabel
                          Left = 513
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
                        object dbedtNFI_ICMS_CRED_VALOR: TJvDBCalcEdit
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
                          DataField = 'NFI_ICMS_CRED_VALOR'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                        end
                        object dbedtNFI_ICMS_CRED_ALIQ: TJvDBCalcEdit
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
                          OnExit = dbedtNFI_ICMS_ALIQExit
                          DataField = 'NFI_ICMS_CRED_ALIQ'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                        end
                        object dbcbbNFI_ICMS_CSOSN: TJvDBComboBox
                          Left = 8
                          Top = 19
                          Width = 499
                          Height = 21
                          Style = csOwnerDrawFixed
                          DataField = 'NFI_ICMS_CSOSN'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
                          OnExit = dbcbbNFI_ICMS_CSOSNExit
                        end
                        object dbedtNFI_ICMS_BC1: TJvDBCalcEdit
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
                          DataField = 'NFI_ICMS_BC'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                        end
                        object dbedtNFI_ICMS_VALOR1: TJvDBCalcEdit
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
                          DataField = 'NFI_ICMS_VALOR'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                        end
                        object dbedtNFI_ICMS_ALIQ1: TJvDBCalcEdit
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
                          OnExit = dbedtNFI_ICMS_ALIQExit
                          DataField = 'NFI_ICMS_ALIQ'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                        end
                        object dbedtNFI_ICMS_RED_BC1: TJvDBCalcEdit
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
                          OnExit = dbedtNFI_ICMS_RED_BCExit
                          DataField = 'NFI_ICMS_RED_BC'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                        end
                        object dbedtNFI_CEST_2: TJvDBComboEdit
                          Left = 513
                          Top = 19
                          Width = 94
                          Height = 21
                          DataField = 'NFI_CEST'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
                          OnButtonClick = dbedtNFI_CEST_2ButtonClick
                          OnExit = dbedtNFI_CEST_2Exit
                        end
                      end
                    end
                    object tsRegimeNormal: TTabSheet
                      Caption = 'tsRegimeNormal'
                      TabVisible = False
                      ExplicitLeft = 0
                      ExplicitTop = 0
                      ExplicitWidth = 0
                      ExplicitHeight = 0
                      object pnlTributacaoNormal: TPanel
                        Left = 0
                        Top = 0
                        Width = 617
                        Height = 94
                        Align = alClient
                        BevelInner = bvRaised
                        BevelOuter = bvLowered
                        Caption = 'pnlTributacaoNormal'
                        ParentBackground = False
                        ShowCaption = False
                        TabOrder = 0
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
                        object lbl9: TLabel
                          Left = 513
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
                        object Label13: TLabel
                          Left = 120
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
                          Left = 224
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
                        object Label6: TLabel
                          Left = 336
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
                        object Label97: TLabel
                          Left = 513
                          Top = 45
                          Width = 89
                          Height = 13
                          Caption = 'Valor ICMS Deson.'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                        end
                        object Label98: TLabel
                          Left = 440
                          Top = 45
                          Width = 69
                          Height = 13
                          Caption = 'Motivo Deson.'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                        end
                        object dbcbbNFI_ICMS_CST: TJvDBComboBox
                          Left = 7
                          Top = 19
                          Width = 500
                          Height = 21
                          Style = csOwnerDrawFixed
                          DataField = 'NFI_ICMS_CST'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
                          OnExit = dbcbbNFI_ICMS_CSTExit
                        end
                        object dbedtNFI_CEST: TJvDBComboEdit
                          Left = 513
                          Top = 19
                          Width = 94
                          Height = 21
                          DataField = 'NFI_CEST'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
                          OnButtonClick = dbedtNFI_CESTButtonClick
                          OnExit = dbedtNFI_CESTExit
                        end
                        object dbedtNFI_ICMS_BC: TJvDBCalcEdit
                          Left = 8
                          Top = 60
                          Width = 106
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
                          DataField = 'NFI_ICMS_BC'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                        end
                        object dbedtNFI_ICMS_VALOR: TJvDBCalcEdit
                          Left = 224
                          Top = 60
                          Width = 106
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
                          DataField = 'NFI_ICMS_VALOR'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                        end
                        object dbedtNFI_ICMS_ALIQ: TJvDBCalcEdit
                          Left = 120
                          Top = 60
                          Width = 98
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
                          OnExit = dbedtNFI_ICMS_ALIQExit
                          DataField = 'NFI_ICMS_ALIQ'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                        end
                        object dbedtNFI_ICMS_RED_BC: TJvDBCalcEdit
                          Left = 336
                          Top = 60
                          Width = 98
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
                          OnExit = dbedtNFI_ICMS_RED_BCExit
                          DataField = 'NFI_ICMS_RED_BC'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                        end
                        object dbedtNFI_ICMS_DESON_VALOR: TJvDBCalcEdit
                          Left = 513
                          Top = 60
                          Width = 94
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
                          TabOrder = 7
                          DisabledTextColor = clBlack
                          DecimalPlacesAlwaysShown = True
                          DataField = 'NFI_ICMS_DESON_VALOR'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                        end
                        object dbcbbNFI_MOT_DESON: TJvDBComboBox
                          Left = 440
                          Top = 60
                          Width = 67
                          Height = 21
                          Style = csOwnerDrawVariable
                          DataField = 'NFI_MOT_DESON'
                          DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                          Enabled = False
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clWindowText
                          Font.Height = -11
                          Font.Name = '2'
                          Font.Style = []
                          ItemHeight = 15
                          Items.Strings = (
                            '0'
                            '1'
                            '2'
                            '3'
                            '4'
                            '5'
                            '6'
                            '7'
                            '8'
                            '9'
                            '10'
                            '11'
                            '12'
                            '90')
                          ParentFont = False
                          TabOrder = 6
                          UpdateFieldImmediatelly = True
                          Values.Strings = (
                            '0'
                            '1'
                            '2'
                            '3'
                            '4'
                            '5'
                            '6'
                            '7'
                            '8'
                            '9'
                            '10'
                            '11'
                            '12'
                            '90')
                          ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                          ListSettings.OutfilteredValueFont.Color = clRed
                          ListSettings.OutfilteredValueFont.Height = -11
                          ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                          ListSettings.OutfilteredValueFont.Style = []
                        end
                      end
                    end
                  end
                  object dbcbbNFI_ICMS_ORIGEM: TJvDBComboBox
                    Left = 14
                    Top = 20
                    Width = 489
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'NFI_ICMS_ORIGEM'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
                  object dbedtNFI_COD_BENEF: TcxDBTextEdit
                    Left = 509
                    Top = 20
                    DataBinding.DataField = 'NFI_COD_BENEF'
                    DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
                    Properties.CharCase = ecUpperCase
                    Properties.MaxLength = 14
                    Properties.ReadOnly = False
                    TabOrder = 1
                    Width = 110
                  end
                end
              end
              object tsICMSST: TTabSheet
                Caption = 'ICMS ST'
                ImageIndex = 4
                object pnlICMSST: TPanel
                  Left = 0
                  Top = 0
                  Width = 629
                  Height = 150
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
                  object lbl20: TLabel
                    Left = 123
                    Top = 10
                    Width = 82
                    Height = 13
                    Caption = 'Al'#237'quota ICMS ST'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl21: TLabel
                    Left = 349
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
                  object lbl4: TLabel
                    Left = 236
                    Top = 10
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
                  object Label7: TLabel
                    Left = 462
                    Top = 10
                    Width = 80
                    Height = 13
                    Caption = 'Red. BC. ST (%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label88: TLabel
                    Left = 123
                    Top = 52
                    Width = 73
                    Height = 13
                    Caption = 'Valor ST Retido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label89: TLabel
                    Left = 10
                    Top = 52
                    Width = 62
                    Height = 13
                    Caption = 'BC ST Retido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label90: TLabel
                    Left = 236
                    Top = 52
                    Width = 77
                    Height = 13
                    Caption = 'ICMS Substituto'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtNFI_ICMS_ST_BC: TJvDBCalcEdit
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
                    DataField = 'NFI_ICMS_ST_BC'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_ST_VALOR: TJvDBCalcEdit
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
                    DataField = 'NFI_ICMS_ST_VALOR'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_ST_ALIQ: TJvDBCalcEdit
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
                    OnExit = dbedtNFI_ICMS_ST_ALIQExit
                    DataField = 'NFI_ICMS_ST_ALIQ'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_MVA: TJvDBCalcEdit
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
                    OnExit = dbedtNFI_ICMS_MVAExit
                    DataField = 'NFI_ICMS_MVA'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_ST_RED_BC: TJvDBCalcEdit
                    Left = 462
                    Top = 26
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
                    OnExit = dbedtNFI_ICMS_ST_RED_BCExit
                    DataField = 'NFI_ICMS_ST_RED_BC'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_ST_VALOR_RET: TJvDBCalcEdit
                    Left = 123
                    Top = 68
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
                    TabOrder = 5
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    DataField = 'NFI_ICMS_ST_VALOR_RET'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_ST_BC_RET: TJvDBCalcEdit
                    Left = 10
                    Top = 68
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
                    TabOrder = 6
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    DataField = 'NFI_ICMS_ST_BC_RET'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_SUBSTITUO: TJvDBCalcEdit
                    Left = 236
                    Top = 68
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
                    TabOrder = 7
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    DataField = 'NFI_ICMS_SUBSTITUO'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                end
              end
              object tsFCP: TTabSheet
                Caption = 'FCP'
                ImageIndex = 7
                object pnlFCP: TPanel
                  Left = 0
                  Top = 0
                  Width = 629
                  Height = 150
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
                    Left = 123
                    Top = 52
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
                    Left = 236
                    Top = 52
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
                    Left = 10
                    Top = 52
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
                    Left = 123
                    Top = 94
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
                    Left = 236
                    Top = 94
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
                    Left = 10
                    Top = 94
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
                    Left = 349
                    Top = 94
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
                  object dbedtNFI_FCP_ICMS_BC: TJvDBCalcEdit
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
                    DataField = 'NFI_FCP_ICMS_BC'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_FCP_ICMS_VALOR: TJvDBCalcEdit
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
                    DataField = 'NFI_FCP_ICMS_VALOR'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_FCP_ICMS_ALIQ: TJvDBCalcEdit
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
                    OnExit = dbedtNFI_ICMS_ST_ALIQExit
                    DataField = 'NFI_FCP_ICMS_ALIQ'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_FCP_ST_BC: TJvDBCalcEdit
                    Left = 10
                    Top = 68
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
                    DataField = 'NFI_FCP_ST_BC'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_FCP_ST_VALOR: TJvDBCalcEdit
                    Left = 236
                    Top = 68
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
                    DataField = 'NFI_FCP_ST_VALOR'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_FCP_ST_ALIQ: TJvDBCalcEdit
                    Left = 123
                    Top = 68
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
                    OnExit = dbedtNFI_ICMS_ST_ALIQExit
                    DataField = 'NFI_FCP_ST_ALIQ'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_FCP_ST_RET_BC: TJvDBCalcEdit
                    Left = 10
                    Top = 110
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
                    TabOrder = 6
                    DecimalPlacesAlwaysShown = True
                    DataField = 'NFI_FCP_ST_RET_BC'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_FCP_ST_RET_VALOR: TJvDBCalcEdit
                    Left = 236
                    Top = 110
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
                    TabOrder = 8
                    DecimalPlacesAlwaysShown = True
                    DataField = 'NFI_FCP_ST_RET_VALOR'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_FCP_ST_RET_ALIQ: TJvDBCalcEdit
                    Left = 123
                    Top = 110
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
                    TabOrder = 7
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNFI_ICMS_ST_ALIQExit
                    DataField = 'NFI_FCP_ST_RET_ALIQ'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_PERC_ST: TJvDBCalcEdit
                    Left = 349
                    Top = 110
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
                    DataField = 'NFI_PERC_ST'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                end
              end
              object tsIPI: TTabSheet
                Caption = 'IPI'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ImageIndex = 1
                ParentFont = False
                object pnlIPI: TPanel
                  Left = 0
                  Top = 0
                  Width = 629
                  Height = 150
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
                  object Label17: TLabel
                    Left = 10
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
                  object Label16: TLabel
                    Left = 130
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
                  object Label20: TLabel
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
                  object dbedtNFI_IPI_ALIQ: TJvDBCalcEdit
                    Left = 10
                    Top = 68
                    Width = 114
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
                    OnExit = dbedtNFI_IPI_ALIQExit
                    DataField = 'NFI_IPI_ALIQ'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_IPI_VALOR: TJvDBCalcEdit
                    Left = 130
                    Top = 68
                    Width = 114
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
                    DataField = 'NFI_IPI_VALOR'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbcbbNFI_IPI_CST: TJvDBComboBox
                    Left = 10
                    Top = 26
                    Width = 600
                    Height = 22
                    Style = csOwnerDrawVariable
                    DataField = 'NFI_IPI_CST'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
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
                end
              end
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
                  Width = 629
                  Height = 150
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
                  object Label18: TLabel
                    Left = 10
                    Top = 10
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
                    Left = 137
                    Top = 52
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
                    Left = 264
                    Top = 52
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
                    Left = 10
                    Top = 52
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
                  object lbl12: TLabel
                    Left = 391
                    Top = 52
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
                  object dbcbbNFI_PIS_CST: TJvDBComboBox
                    Left = 10
                    Top = 26
                    Width = 612
                    Height = 22
                    Style = csOwnerDrawFixed
                    DataField = 'NFI_PIS_CST'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
                  object dbedtNFI_PIS_BC: TJvDBCalcEdit
                    Left = 10
                    Top = 68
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
                    DataField = 'NFI_PIS_BC'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_PIS_VALOR: TJvDBCalcEdit
                    Left = 264
                    Top = 68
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
                    DataField = 'NFI_PIS_VALOR'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_PIS_ALIQ: TJvDBCalcEdit
                    Left = 137
                    Top = 68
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
                    OnExit = dbedtNFI_ICMS_ALIQExit
                    DataField = 'NFI_PIS_ALIQ'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_PIS_NAT_REC: TcxDBTextEdit
                    Left = 391
                    Top = 68
                    DataBinding.DataField = 'NFI_PIS_NAT_REC'
                    DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
                  Width = 629
                  Height = 150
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
                  object Label21: TLabel
                    Left = 10
                    Top = 10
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
                    Left = 137
                    Top = 52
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
                    Left = 264
                    Top = 52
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
                    Left = 10
                    Top = 52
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
                  object lbl11: TLabel
                    Left = 391
                    Top = 52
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
                  object dbedtNFI_CONFINS_BC: TJvDBCalcEdit
                    Left = 10
                    Top = 68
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
                    DataField = 'NFI_CONFINS_BC'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_CONFINS_VALOR: TJvDBCalcEdit
                    Left = 264
                    Top = 68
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
                    DataField = 'NFI_CONFINS_VALOR'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_CONFINS_ALIQ: TJvDBCalcEdit
                    Left = 137
                    Top = 68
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
                    OnExit = dbedtNFI_ICMS_ALIQExit
                    DataField = 'NFI_CONFINS_ALIQ'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbcbbNFI_CONFINS_CST: TJvDBComboBox
                    Left = 10
                    Top = 25
                    Width = 612
                    Height = 22
                    Style = csOwnerDrawFixed
                    DataField = 'NFI_CONFINS_CST'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
                  object dbedtNFI_CONFINS_NAT_REC: TcxDBTextEdit
                    Left = 391
                    Top = 68
                    DataBinding.DataField = 'NFI_CONFINS_NAT_REC'
                    DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
                object pnlPartICMS: TPanel
                  Left = 0
                  Top = 0
                  Width = 629
                  Height = 150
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
                  object Label8: TLabel
                    Left = 123
                    Top = 10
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
                  object Label10: TLabel
                    Left = 349
                    Top = 10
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
                  object Label22: TLabel
                    Left = 10
                    Top = 10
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
                    Top = 10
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
                    Top = 10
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
                    Top = 57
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
                    Top = 57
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
                    Top = 57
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
                    Top = 57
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
                  object dbedtNFI_ICMS_BC_UF_DEST: TJvDBCalcEdit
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
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    DataField = 'NFI_ICMS_BC_UF_DEST'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_VALOR_DIFAL: TJvDBCalcEdit
                    Left = 349
                    Top = 26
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
                    OnExit = dbedtNFI_ICMS_VALOR_DIFALExit
                    DataField = 'NFI_ICMS_VALOR_DIFAL'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_ALIQ_INTER: TJvDBCalcEdit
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
                    OnExit = dbedtNFI_ICMS_ST_ALIQExit
                    DataField = 'NFI_ICMS_ALIQ_INTER'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_ALIQ_UF_DEST: TJvDBCalcEdit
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
                    OnExit = dbedtNFI_ICMS_ALIQ_UF_DESTExit
                    DataField = 'NFI_ICMS_ALIQ_UF_DEST'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_PARTILHA: TJvDBCalcEdit
                    Left = 462
                    Top = 26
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
                    OnExit = dbedtNFI_ICMS_PARTILHAExit
                    DataField = 'NFI_ICMS_PARTILHA'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_FCP_ALIQ: TJvDBCalcEdit
                    Left = 236
                    Top = 73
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
                    OnExit = dbedtNFI_FCP_ALIQExit
                    DataField = 'NFI_FCP_ALIQ'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_FCP_VALOR: TJvDBCalcEdit
                    Left = 349
                    Top = 73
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
                    OnExit = dbedtNFI_ICMS_ST_RED_BCExit
                    DataField = 'NFI_FCP_VALOR'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_VALOR_UF_ORIGEM: TJvDBCalcEdit
                    Left = 10
                    Top = 73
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
                    OnExit = dbedtNFI_ICMS_VALOR_UF_ORIGEMExit
                    DataField = 'NFI_ICMS_VALOR_UF_ORIGEM'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_ICMS_VALOR_UF_DEST: TJvDBCalcEdit
                    Left = 123
                    Top = 73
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
                    OnExit = dbedtNFI_ICMS_VALOR_UF_DESTExit
                    DataField = 'NFI_ICMS_VALOR_UF_DEST'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                end
              end
              object tsDevolucao: TTabSheet
                Caption = 'Devolu'#231#227'o'
                ImageIndex = 8
                object pnlDevolucao: TPanel
                  Left = 0
                  Top = 0
                  Width = 629
                  Height = 150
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
                  object Label84: TLabel
                    Left = 10
                    Top = 10
                    Width = 103
                    Height = 13
                    Caption = 'Total Prod. Devolvido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label85: TLabel
                    Left = 130
                    Top = 10
                    Width = 91
                    Height = 13
                    Caption = 'Percentual Devolv.'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label86: TLabel
                    Left = 250
                    Top = 10
                    Width = 91
                    Height = 13
                    Caption = 'Valor IPI Devolvido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtNFI_DEV_TOTAL: TJvDBCalcEdit
                    Left = 10
                    Top = 26
                    Width = 114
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
                    OnExit = dbedtNFI_DEV_TOTALExit
                    DataField = 'NFI_DEV_TOTAL'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_DEV_PERC: TJvDBCalcEdit
                    Left = 130
                    Top = 26
                    Width = 114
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
                    OnExit = dbedtNFI_DEV_PERCExit
                    DataField = 'NFI_DEV_PERC'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                  object dbedtNFI_DEV_VALOR_IPI: TJvDBCalcEdit
                    Left = 250
                    Top = 26
                    Width = 114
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
                    DataField = 'NFI_DEV_VALOR_IPI'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                  end
                end
              end
              object tsOutros: TTabSheet
                Caption = 'Outros'
                ImageIndex = 6
                object pnlOutros: TPanel
                  Left = 0
                  Top = 0
                  Width = 629
                  Height = 150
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
                  object Label66: TLabel
                    Left = 10
                    Top = 10
                    Width = 47
                    Height = 13
                    Caption = 'N'#186' Pedido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label67: TLabel
                    Left = 91
                    Top = 10
                    Width = 47
                    Height = 13
                    Caption = 'Seq. Item'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtNFI_PEDIDO: TDBEdit
                    Left = 10
                    Top = 25
                    Width = 75
                    Height = 21
                    DataField = 'NFI_PEDIDO'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                    TabOrder = 0
                  end
                  object dbedtNFI_PEDIDO_ITEM: TDBEdit
                    Left = 91
                    Top = 25
                    Width = 52
                    Height = 21
                    DataField = 'NFI_PEDIDO_ITEM'
                    DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                    TabOrder = 1
                  end
                  object grpObservacao: TGroupBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 52
                    Width = 619
                    Height = 93
                    Align = alBottom
                    Caption = '| Informa'#231#245'es Adicionais |'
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
                    object dbmmoNFI_INF_ADICIONAIS: TcxDBMemo
                      Left = 5
                      Top = 18
                      Align = alClient
                      DataBinding.DataField = 'NFI_INF_ADICIONAIS'
                      DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clWindowText
                      Style.Font.Height = -11
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = []
                      Style.IsFontAssigned = True
                      TabOrder = 0
                      Height = 70
                      Width = 609
                    end
                  end
                end
              end
            end
          end
          object grpItem: TGroupBox
            Left = 7
            Top = 2
            Width = 647
            Height = 150
            Align = alTop
            Caption = '| Dados Item Nota Fiscal |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label1: TLabel
              Left = 10
              Top = 19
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
            object Label3: TLabel
              Left = 77
              Top = 19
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
            object Label19: TLabel
              Left = 237
              Top = 19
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
            object Label2: TLabel
              Left = 10
              Top = 62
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
            object Label4: TLabel
              Left = 409
              Top = 62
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
            object Label5: TLabel
              Left = 518
              Top = 62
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
            object Label12: TLabel
              Left = 320
              Top = 62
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
            object Label9: TLabel
              Left = 121
              Top = 104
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
            object Label11: TLabel
              Left = 10
              Top = 104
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
            object Label23: TLabel
              Left = 518
              Top = 19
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
              Left = 207
              Top = 35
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
              Left = 181
              Top = 35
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
            object lblConvUnidades: TLabel
              Left = 320
              Top = 104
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
              Left = 518
              Top = 104
              Width = 93
              Height = 13
              Caption = 'Qtde Mov. Estoque'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtNFI_SEQUENCIA: TcxDBTextEdit
              Left = 10
              Top = 35
              DataBinding.DataField = 'NFI_SEQUENCIA'
              DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 61
            end
            object dbedtNFI_PRODUTO: TJvDBComboEdit
              Left = 77
              Top = 35
              Width = 103
              Height = 21
              DataField = 'NFI_PRODUTO'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
              OnButtonClick = dbedtNFI_PRODUTOButtonClick
              OnExit = dbedtNFI_PRODUTOExit
              OnKeyDown = dbedtNFI_PRODUTOKeyDown
            end
            object edtDescricaoProduto: TcxTextEdit
              Left = 237
              Top = 35
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 275
            end
            object dbedtNFI_QUANTIDADE: TJvDBCalcEdit
              Left = 409
              Top = 78
              Width = 103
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
              TabOrder = 6
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtNFI_QUANTIDADEExit
              DataField = 'NFI_QUANTIDADE'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
            end
            object dbedtNFI_VALOR_UNITARIO: TJvDBCalcEdit
              Left = 518
              Top = 78
              Width = 119
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 5
              DisplayFormat = ',0.00000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 7
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtNFI_VALOR_UNITARIOExit
              DataField = 'NFI_VALOR_UNITARIO'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
            end
            object dbedtNFI_CFOP: TJvDBComboEdit
              Left = 121
              Top = 120
              Width = 78
              Height = 21
              DataField = 'NFI_CFOP'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
              TabOrder = 9
              OnButtonClick = dbedtNFI_CFOPButtonClick
              OnExit = dbedtNFI_CFOPExit
              OnKeyDown = dbedtNFI_CFOPKeyDown
            end
            object dbedtNFI_NCM: TJvDBComboEdit
              Left = 10
              Top = 120
              Width = 105
              Height = 21
              DataField = 'NFI_NCM'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
              TabOrder = 8
              OnButtonClick = dbedtNFI_NCMButtonClick
              OnExit = dbedtNFI_NCMExit
              OnKeyDown = dbedtNFI_NCMKeyDown
            end
            object dbedtNFI_DESCRICAO: TcxDBTextEdit
              Left = 10
              Top = 78
              DataBinding.DataField = 'NFI_DESCRICAO'
              DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
              Width = 304
            end
            object dbcbbNFI_TIPO_PRODUTO: TJvDBComboBox
              Left = 518
              Top = 35
              Width = 119
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'NFI_TIPO_PRODUTO'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'NORMAL'
                'VE'#205'CULO'
                'SERVI'#199'O')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'N'
                'V'
                'S')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtNFI_UNIDADE: TJvDBComboEdit
              Left = 320
              Top = 78
              Width = 83
              Height = 21
              ButtonHint = 'Pesquisar unidade'
              DataField = 'NFI_UNIDADE'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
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
              TabOrder = 5
              OnButtonClick = dbedtNFI_UNIDADEButtonClick
            end
            object edtDescricaoConversao: TcxTextEdit
              Left = 320
              Top = 120
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clRed
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 11
              Width = 192
            end
            object dbedtNFI_QTDE_ESTOQUE: TJvDBCalcEdit
              Left = 518
              Top = 120
              Width = 119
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
              TabOrder = 12
              DisabledTextColor = clWindowText
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtNFI_QUANTIDADEExit
              DataField = 'NFI_QTDE_ESTOQUE'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
            end
            object dbchkNFI_CALCULA_IMPOSTO: TcxDBCheckBox
              Left = 203
              Top = 119
              Caption = 'Calcular Impostos'
              DataBinding.DataField = 'NFI_CALCULA_IMPOSTO'
              DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
              ParentFont = False
              Properties.Alignment = taLeftJustify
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
              TabOrder = 10
              Width = 111
            end
          end
          object grpTotais: TGroupBox
            Left = 7
            Top = 350
            Width = 647
            Height = 66
            Align = alBottom
            Caption = '| Totais |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object lbl1: TLabel
              Left = 505
              Top = 18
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
            object lbl2: TLabel
              Left = 106
              Top = 18
              Width = 82
              Height = 13
              Caption = 'Outras Despesas'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 8
              Top = 18
              Width = 45
              Height = 13
              Caption = 'Desconto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl24: TLabel
              Left = 402
              Top = 18
              Width = 87
              Height = 13
              Caption = 'Sub Total Item '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl25: TLabel
              Left = 303
              Top = 18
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
            object lbl27: TLabel
              Left = 206
              Top = 18
              Width = 26
              Height = 13
              Caption = 'Frete'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtNFI_VALOR_TOTAL: TcxDBCurrencyEdit
              Left = 505
              Top = 34
              DataBinding.DataField = 'NFI_VALOR_TOTAL'
              DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
              Enabled = False
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 0
              Width = 129
            end
            object dbedtNFI_VALOR_DESCONTO: TJvDBCalcEdit
              Left = 8
              Top = 34
              Width = 92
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
              OnExit = dbedtNFI_VALOR_UNITARIOExit
              DataField = 'NFI_VALOR_DESCONTO'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
            end
            object dbedtNFI_VALOR_DESPESAS: TJvDBCalcEdit
              Left = 106
              Top = 34
              Width = 93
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
              OnExit = dbedtNFI_VALOR_UNITARIOExit
              DataField = 'NFI_VALOR_DESPESAS'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
            end
            object dbedtNFI_VALOR_SUB_TOTAL: TcxDBCurrencyEdit
              Left = 402
              Top = 34
              DataBinding.DataField = 'NFI_VALOR_SUB_TOTAL'
              DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
              Enabled = False
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 97
            end
            object dbedtNFI_VALOR_FRETE: TJvDBCalcEdit
              Left = 205
              Top = 34
              Width = 92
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
              OnExit = dbedtNFI_VALOR_UNITARIOExit
              DataField = 'NFI_VALOR_FRETE'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
            end
            object dbedtNFI_VALOR_SEGURO: TJvDBCalcEdit
              Left = 303
              Top = 34
              Width = 93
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
              OnExit = dbedtNFI_VALOR_UNITARIOExit
              DataField = 'NFI_VALOR_SEGURO'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM
            end
          end
        end
      end
      object tsVeiculo: TTabSheet
        Caption = 'Dados Ve'#237'culo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 1
        ParentFont = False
        object pnlDadosVeiculo: TPanel
          Left = 0
          Top = 0
          Width = 661
          Height = 423
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlDadosVeiculo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object Label24: TLabel
            Left = 11
            Top = 16
            Width = 85
            Height = 13
            Caption = 'Tipo de Opera'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label25: TLabel
            Left = 190
            Top = 16
            Width = 95
            Height = 13
            Caption = 'Condi'#231#227'o do Ve'#237'culo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label26: TLabel
            Left = 11
            Top = 58
            Width = 71
            Height = 13
            Caption = 'N'#250'mero Chassi'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label27: TLabel
            Left = 332
            Top = 58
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
          object Label28: TLabel
            Left = 441
            Top = 252
            Width = 116
            Height = 13
            Caption = 'Capacidade Tra'#231#227'o (TN)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label29: TLabel
            Left = 235
            Top = 294
            Width = 65
            Height = 13
            Caption = 'Pot'#234'ncia (CV)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label31: TLabel
            Left = 235
            Top = 210
            Width = 81
            Height = 13
            Caption = 'Tipo Combust'#237'vel'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label32: TLabel
            Left = 171
            Top = 103
            Width = 57
            Height = 13
            Caption = 'Tipo Pintura'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label30: TLabel
            Left = 338
            Top = 252
            Width = 52
            Height = 13
            Caption = 'Peso Bruto'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label33: TLabel
            Left = 235
            Top = 252
            Width = 59
            Height = 13
            Caption = 'Peso L'#237'quido'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label34: TLabel
            Left = 423
            Top = 58
            Width = 83
            Height = 13
            Caption = 'N'#250'mero do Motor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label35: TLabel
            Left = 311
            Top = 294
            Width = 82
            Height = 13
            Caption = 'Cilindradas (cm3)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label36: TLabel
            Left = 477
            Top = 294
            Width = 71
            Height = 13
            Caption = 'Dist'#226'ncia Eixos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label38: TLabel
            Left = 285
            Top = 103
            Width = 74
            Height = 13
            Caption = 'Cor DENATRAN'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label43: TLabel
            Left = 11
            Top = 103
            Width = 74
            Height = 13
            Caption = 'Ano Fabrica'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label44: TLabel
            Left = 91
            Top = 103
            Width = 56
            Height = 13
            Caption = 'Ano Modelo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label45: TLabel
            Left = 430
            Top = 103
            Width = 72
            Height = 13
            Caption = 'Cor Montadora'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label46: TLabel
            Left = 511
            Top = 103
            Width = 84
            Height = 13
            Caption = 'Descri'#231#227'o da Cor '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label47: TLabel
            Left = 400
            Top = 294
            Width = 38
            Height = 13
            Caption = 'Lota'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label48: TLabel
            Left = 221
            Top = 58
            Width = 78
            Height = 13
            Caption = 'Condi'#231#227'o Chassi'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label40: TLabel
            Left = 438
            Top = 146
            Width = 45
            Height = 13
            Caption = 'Restri'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label49: TLabel
            Left = 343
            Top = 15
            Width = 17
            Height = 13
            Caption = 'Cor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object btnPesquisarCor: TSpeedButton
            Left = 615
            Top = 32
            Width = 26
            Height = 21
            Hint = 'Pesquisar Cliente'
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
          end
          object dbcbbNFIV_TIPO_OPERACAO: TJvDBComboBox
            Left = 11
            Top = 32
            Width = 174
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFIV_TIPO_OPERACAO'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              '1 - VENDA CONCESSION'#193'RIA'
              '2 - FATURAMENTO DIRETO'
              '3 - VENDA DIRETA'
              '0 - OUTROS')
            ParentFont = False
            TabOrder = 0
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '1'
              '2'
              '3'
              '0')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbcbbNFIV_CONDICAO_VEICULO: TJvDBComboBox
            Left = 192
            Top = 32
            Width = 143
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFIV_CONDICAO_VEICULO'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              '1 - ACABADO'
              '2 - INACABADO'
              '3 - SEMI - ACABADO')
            ParentFont = False
            TabOrder = 1
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '1'
              '2'
              '3')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtNFIV_ANO_FABRICACAO: TcxDBTextEdit
            Left = 11
            Top = 119
            DataBinding.DataField = 'NFIV_ANO_FABRICACAO'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
            Enabled = False
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.MaxLength = 4
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 7
            Width = 74
          end
          object dbedtNFIV_SERIE: TcxDBTextEdit
            Left = 332
            Top = 74
            DataBinding.DataField = 'NFIV_SERIE'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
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
            TabOrder = 5
            Width = 85
          end
          object dbedtNFIV_PESO_LIQUIDO: TJvDBCalcEdit
            Left = 235
            Top = 268
            Width = 97
            Height = 21
            DecimalPlaces = 4
            DisplayFormat = ',0.0000'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            MaxLength = 9
            ParentFont = False
            TabOrder = 16
            DisabledTextColor = clWindowText
            DecimalPlacesAlwaysShown = True
            DataField = 'NFIV_PESO_LIQUIDO'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
          end
          object dbedtNFIV_PESO_BRUTO: TJvDBCalcEdit
            Left = 338
            Top = 268
            Width = 97
            Height = 21
            DecimalPlaces = 4
            DisplayFormat = ',0.0000'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            MaxLength = 9
            ParentFont = False
            TabOrder = 17
            DisabledTextColor = clWindowText
            DecimalPlacesAlwaysShown = True
            DataField = 'NFIV_PESO_BRUTO'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
          end
          object dbedtNFIV_NUMERO_MOTOR: TcxDBTextEdit
            Left = 423
            Top = 74
            DataBinding.DataField = 'NFIV_NUMERO_MOTOR'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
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
            TabOrder = 6
            Width = 218
          end
          object dbcbbNFIV_TIPO_COMBUSTIVEL: TJvDBComboBox
            Left = 235
            Top = 226
            Width = 236
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFIV_TIPO_COMBUSTIVEL'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              '01 - ALCOOL'
              '02 - GASOLINA'
              '03 - DIESEL'
              '04 - GASOGENIO'
              '05 - GAS METANO'
              '06 - ELETRICO/FONTE INTERNA'
              '07 - ELETRICO/FONTE EXTERNA'
              '08 - GASOL/GAS NATURAL COMBUSTIVEL'
              '09 - ALCOOL/GAS NATURAL COMBUSTIVEL'
              '10 - DIESEL/GAS NATURAL COMBUSTIVEL'
              '11 - VIDE/CAMPO/OBSERVACAO'
              '12 - ALCOOL/GAS NATURAL VEICULAR'
              '13 - GASOLINA/GAS NATURAL VEICULAR'
              '14 - DIESEL/GAS NATURAL VEICULAR'
              '15 - GAS NATURAL VEICULAR'
              '16 - ALCOOL/GASOLINA'
              '17 - GASOLINA/ALCOOL/GAS NATURAL'
              '18 - GASOLINA/ELETRICO')
            ParentFont = False
            TabOrder = 15
            UpdateFieldImmediatelly = True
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
              '10'
              '11'
              '12'
              '13'
              '14'
              '15'
              '16'
              '17'
              '18')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbcbbNFIV_COR_DENATRAN: TJvDBComboBox
            Left = 285
            Top = 119
            Width = 138
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFIV_COR_DENATRAN'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              '01 - AMARELO'
              '02 - AZUL'
              '03 - BEGE'
              '04 - BRANCA'
              '05 - CINZA'
              '06 - DOURADA'
              '07 - GRENA'
              '08 - LARANJA'
              '09 - MARROM'
              '10 - PRATA'
              '11 - PRETA'
              '12 - ROSA'
              '13 - ROXA'
              '14 - VERDE'
              '15 - VERMELHA'
              '16 - FANTASIA')
            ParentFont = False
            TabOrder = 10
            UpdateFieldImmediatelly = True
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
              '10'
              '11'
              '12'
              '13'
              '14'
              '15'
              '16')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtNFIV_ANO_MODELO: TcxDBTextEdit
            Left = 91
            Top = 119
            DataBinding.DataField = 'NFIV_ANO_MODELO'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
            Enabled = False
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.MaxLength = 4
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 8
            Width = 74
          end
          object dbedtNFIV_COR_MONTADORA: TcxDBTextEdit
            Left = 430
            Top = 119
            DataBinding.DataField = 'NFIV_COR_MONTADORA'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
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
            TabOrder = 11
            Width = 72
          end
          object dbedtNFIV_COR_DESCRICAO: TcxDBTextEdit
            Left = 511
            Top = 119
            DataBinding.DataField = 'NFIV_COR_DESCRICAO'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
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
            TabOrder = 12
            Width = 130
          end
          object dbcbbNFIV_CONDICAO_CHASSI: TJvDBComboBox
            Left = 221
            Top = 74
            Width = 100
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFIV_CONDICAO_CHASSI'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'NORMAL'
              'REMARCADO')
            ParentFont = False
            TabOrder = 4
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'N'
              'R')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtNFIV_CMT: TJvDBCalcEdit
            Left = 441
            Top = 268
            Width = 116
            Height = 21
            DecimalPlaces = 4
            DisplayFormat = ',0.0000'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            MaxLength = 9
            ParentFont = False
            TabOrder = 18
            DisabledTextColor = clWindowText
            DecimalPlacesAlwaysShown = True
            DataField = 'NFIV_CMT'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
          end
          object grpRenavam: TGroupBox
            Left = 11
            Top = 210
            Width = 198
            Height = 149
            Caption = '| Consultar Tabela RENAVAM|'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 14
            object Label37: TLabel
              Left = 34
              Top = 103
              Width = 109
              Height = 13
              Caption = 'C'#243'digo Marca / Modelo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label39: TLabel
              Left = 34
              Top = 61
              Width = 87
              Height = 13
              Caption = 'Esp'#233'cie de Ve'#237'culo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label41: TLabel
              Left = 33
              Top = 19
              Width = 71
              Height = 13
              Caption = 'Tipo de Ve'#237'culo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtNFIV_MARCA_MODELO: TcxDBTextEdit
              Left = 34
              Top = 119
              DataBinding.DataField = 'NFIV_MARCA_MODELO'
              DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 109
            end
            object dbcbbNFIV_ESPECIE_VEICULO: TJvDBComboBox
              Left = 34
              Top = 77
              Width = 130
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'NFIV_ESPECIE_VEICULO'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '1 - PASSAGEIRO'
                '2 - CARGA'
                '3 - MISTO'
                '4 - CORRIDA'
                '5 - TRA'#199#195'O'
                '6 - ESPECIAL')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1'
                '2'
                '3'
                '4'
                '5'
                '6')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbNFIV_TIPO_VEICULO: TJvDBComboBox
              Left = 33
              Top = 35
              Width = 130
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'NFIV_TIPO_VEICULO'
              DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '02 - CICLOMOTO'
                '03 - MOTONETA'
                '04 - MOTOCICLO'
                '05 - TRICICLO'
                '06 - AUTOM'#211'VEL'
                '07 - MICRO'#212'NIBUS'
                '08 - '#212'NIBUS'
                '10 - REBOQUE'
                '13 - CAMINHONETA'
                '14 - CAMINH'#195'O'
                '17 - C. TRATOR'
                '22 - ESP / '#212'NIBUS'
                '23 - MISTO / CAM'
                '24 - CARGA / CAM ')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '2'
                '3'
                '4'
                '5'
                '6'
                '7'
                '8'
                '10'
                '13'
                '14'
                '17'
                '22'
                '23'
                '24')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object dbcbbNFIV_RESTRICAO: TJvDBComboBox
            Left = 434
            Top = 162
            Width = 207
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFIV_RESTRICAO'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              '0 - N'#195'O H'#193
              '1 - ALIENA'#199#195'O FIDUCI'#193'RIA'
              '2 - ARREDAMENTO'
              '3 - RESERVA DE DOM'#205'NIO'
              '4 - PENHOR DE VE'#205'CULOS'
              '9 - OUTRAS')
            ParentFont = False
            TabOrder = 13
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '0'
              '1 '
              '2 '
              '3 '
              '4 '
              '9 ')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtNFIV_POTENCIA: TJvDBCalcEdit
            Left = 235
            Top = 310
            Width = 71
            Height = 21
            DisplayFormat = '0.##'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            MaxLength = 4
            MaxValue = 9999.000000000000000000
            ParentFont = False
            TabOrder = 19
            DisabledTextColor = clWindowText
            DecimalPlacesAlwaysShown = False
            DataField = 'NFIV_POTENCIA'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
          end
          object dbedtNFIV_CILINDRADAS: TJvDBCalcEdit
            Left = 311
            Top = 310
            Width = 82
            Height = 21
            DisplayFormat = '0.##'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            MaxLength = 4
            MaxValue = 9999.000000000000000000
            ParentFont = False
            TabOrder = 20
            DisabledTextColor = clWindowText
            DecimalPlacesAlwaysShown = False
            DataField = 'NFIV_CILINDRADAS'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
          end
          object dbedtNFIV_LOTACAO: TJvDBCalcEdit
            Left = 400
            Top = 310
            Width = 72
            Height = 21
            DecimalPlaces = 0
            DisplayFormat = ',0'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            MaxLength = 4
            MaxValue = 9999.000000000000000000
            ParentFont = False
            TabOrder = 21
            DisabledTextColor = clWindowText
            DecimalPlacesAlwaysShown = True
            DataField = 'NFIV_LOTACAO'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
          end
          object dbedtNFIV_DIST_ENTRE_EIXOS: TJvDBCalcEdit
            Left = 477
            Top = 310
            Width = 72
            Height = 21
            DisplayFormat = '0.##'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            MaxLength = 4
            MaxValue = 9999.000000000000000000
            ParentFont = False
            TabOrder = 22
            DisabledTextColor = clWindowText
            DecimalPlacesAlwaysShown = False
            DataField = 'NFIV_DIST_ENTRE_EIXOS'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
          end
          object dbcbbNFIV_TIPO_PINTURA: TJvDBComboBox
            Left = 171
            Top = 119
            Width = 108
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFIV_TIPO_PINTURA'
            DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              '1 - SOLIDA'
              '2 - METALICA'
              '3 - PEROLIZADA')
            ParentFont = False
            TabOrder = 9
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '1'
              '2'
              '3')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbcbbNFIV_PROD_COR: TcxDBLookupComboBox
            Left = 343
            Top = 32
            DataBinding.DataField = 'NFIV_PROD_COR'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'PCOR_ID'
            Properties.ListColumns = <
              item
                FieldName = 'PCOR_DESCRICAO'
              end
              item
                FieldName = 'PCOR_ID'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListOptions.SyncMode = True
            Properties.ListSource = DMNotaFiscalEmitida.dsPESQUISA_COR
            TabOrder = 2
            OnExit = dbcbbNFIV_PROD_CORExit
            Width = 270
          end
          object dbcbbNFIV_CHASSI: TcxDBLookupComboBox
            Left = 11
            Top = 74
            DataBinding.DataField = 'NFIV_CHASSI'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL_ITEM_VEIC
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'PVCH_CHASSI'
            Properties.ListColumns = <
              item
                FieldName = 'PVCH_CHASSI'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListOptions.SyncMode = True
            Properties.ListSource = DMNotaFiscalEmitida.dsPESQUISA_CHASSI
            TabOrder = 3
            OnExit = dbcbbNFIV_CHASSIExit
            Width = 202
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 248
    Top = 456
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 448
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 152
    Top = 464
    PixelsPerInch = 96
  end
end
