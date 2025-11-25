inherited frmManBorderoRecebimentoPrevisao: TfrmManBorderoRecebimentoPrevisao
  Caption = 'Manuten'#231#227'o de Previs'#227'o de Border'#244's de Recebimentos '
  ClientHeight = 589
  ClientWidth = 1194
  OnClose = FormClose
  ExplicitTop = -67
  ExplicitWidth = 1200
  ExplicitHeight = 618
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 543
    Width = 1194
    ExplicitTop = 543
    ExplicitWidth = 1194
    inherited btnFechar: TBitBtn
      Left = 1061
      ExplicitLeft = 1061
    end
    inherited btnCancelar: TBitBtn
      Left = 936
      ExplicitLeft = 936
    end
    inherited btnConfirmar: TBitBtn
      Left = 1061
      ExplicitLeft = 1061
    end
  end
  inherited pnlDados: TPanel
    Width = 1194
    Height = 543
    ExplicitWidth = 1194
    ExplicitHeight = 543
    inherited pgcManutencao: TPageControl
      Width = 1190
      Height = 539
      ExplicitWidth = 1190
      ExplicitHeight = 539
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1182
        ExplicitHeight = 511
        inherited pnlDadosPrincipais: TPanel
          Width = 1182
          Height = 511
          ExplicitWidth = 1182
          ExplicitHeight = 511
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1178
            Height = 51
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 0
            DesignSize = (
              1178
              51)
            object lbl2: TLabel
              Left = 15
              Top = 7
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 138
              Top = 7
              Width = 64
              Height = 13
              Caption = 'Data Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 330
              Top = 7
              Width = 66
              Height = 13
              Caption = 'Nome Usu'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl17: TLabel
              Left = 259
              Top = 7
              Width = 36
              Height = 13
              Caption = 'Usu'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 714
              Top = 7
              Width = 62
              Height = 13
              Caption = 'Valor Cr'#233'dito'
              FocusControl = cxdbcrncydtFC_VALOR_CREDITO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 829
              Top = 7
              Width = 75
              Height = 13
              Caption = 'Valor Acr'#233'scimo'
              FocusControl = cxdbcrncydtFC_VALOR_MORA_JUROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl8: TLabel
              Left = 944
              Top = 7
              Width = 72
              Height = 13
              Caption = 'Valor Desconto'
              FocusControl = cxdbcrncydtFC_TOTAL_DESCONTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl9: TLabel
              Left = 1059
              Top = 7
              Width = 76
              Height = 13
              Caption = 'Valor '#224' Receber'
              FocusControl = cxdbcrncydtFC_TOTAL_RECEBER
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl10: TLabel
              Left = 599
              Top = 7
              Width = 84
              Height = 13
              Caption = 'Total Selecionado'
              FocusControl = cxdbcrncydtFC_VALOR_SELECIONADO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBDRP_ID: TcxDBTextEdit
              Left = 15
              Top = 22
              DataBinding.DataField = 'BDRP_ID'
              DataBinding.DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO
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
              Width = 117
            end
            object dbedtBDRP_DATA_LANCAMENTO: TJvDBDateEdit
              Left = 138
              Top = 22
              Width = 115
              Height = 21
              DataField = 'BDRP_DATA_LANCAMENTO'
              DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO
              ReadOnly = True
              CheckOnExit = True
              DefaultToday = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 1
              DisabledTextColor = clWindowText
            end
            object edtNomeUsuario: TcxTextEdit
              Left = 330
              Top = 22
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 263
            end
            object dbedtBDRP_USUARIO: TcxDBTextEdit
              Left = 259
              Top = 22
              DataBinding.DataField = 'BDRP_USUARIO'
              DataBinding.DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO
              TabOrder = 3
              Width = 65
            end
            object cxdbcrncydtFC_VALOR_CREDITO: TcxDBCurrencyEdit
              Left = 714
              Top = 22
              DataBinding.DataField = 'FC_VALOR_CREDITO'
              DataBinding.DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clOlive
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 109
            end
            object cxdbcrncydtFC_VALOR_MORA_JUROS: TcxDBCurrencyEdit
              Left = 829
              Top = 22
              DataBinding.DataField = 'FC_VALOR_MORA_JUROS'
              DataBinding.DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clMaroon
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 109
            end
            object cxdbcrncydtFC_TOTAL_DESCONTO: TcxDBCurrencyEdit
              Left = 944
              Top = 22
              DataBinding.DataField = 'FC_TOTAL_DESCONTO'
              DataBinding.DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clRed
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 6
              Width = 109
            end
            object cxdbcrncydtFC_TOTAL_RECEBER: TcxDBCurrencyEdit
              Left = 1059
              Top = 22
              DataBinding.DataField = 'FC_TOTAL_RECEBER'
              DataBinding.DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO
              ParentFont = False
              Properties.DisplayFormat = ',0.00; -,0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clGreen
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 109
            end
            object cxdbcrncydtFC_VALOR_SELECIONADO: TcxDBCurrencyEdit
              Left = 599
              Top = 22
              DataBinding.DataField = 'FC_VALOR_SELECIONADO'
              DataBinding.DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO
              ParentFont = False
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlue
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 8
              Width = 109
            end
          end
          object pgcItens: TPageControl
            Left = 2
            Top = 53
            Width = 1178
            Height = 456
            ActivePage = tsRecebimentos
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object tsRecebimentos: TTabSheet
              Caption = 'Recebimentos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              object pnlRecebimento: TPanel
                Left = 0
                Top = 0
                Width = 1170
                Height = 428
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object cxgrdRecebimentos: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1166
                  Height = 380
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  object cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    DataController.DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO_ITEM
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.Visible = True
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Editing = False
                    OptionsData.Inserting = False
                    OptionsSelection.CellSelect = False
                    OptionsView.GroupByBox = False
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    Styles.Selection = cxstylCorSel
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_STATUS: TcxGridDBColumn
                      Caption = 'Status'
                      DataBinding.FieldName = 'BDRIP_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'ABERTO'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 1
                          Value = 'CANCELADO'
                        end
                        item
                          Description = 'BAIXADO'
                          ImageIndex = 2
                          Value = 'BAIXADO'
                        end
                        item
                          Description = 'BOLETO'
                          ImageIndex = 3
                          Value = 'BOLETO'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 44
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_TIPO: TcxGridDBColumn
                      Caption = 'Tp.'
                      DataBinding.FieldName = 'BDRIP_TIPO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilBorderoRecebimento
                      Properties.Items = <
                        item
                          Description = 'DUPLICATA'
                          ImageIndex = 4
                          Value = 'DEBITO'
                        end
                        item
                          Description = 'JUROS'
                          ImageIndex = 5
                          Value = 'JUROS'
                        end
                        item
                          Description = 'CREDITO'
                          ImageIndex = 6
                          Value = 'CREDITO'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 38
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_RECEBIMENTO: TcxGridDBColumn
                      Caption = 'C'#243'd. Rec'
                      DataBinding.FieldName = 'BDRIP_RECEBIMENTO'
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_DOCUMENTO: TcxGridDBColumn
                      Caption = 'Documento'
                      DataBinding.FieldName = 'BDRIP_DOCUMENTO'
                      Width = 79
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_DT_EMISSAO: TcxGridDBColumn
                      Caption = 'Dt. Emiss'#227'o'
                      DataBinding.FieldName = 'BDRIP_DT_EMISSAO'
                      Width = 70
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_DT_VCTO: TcxGridDBColumn
                      Caption = 'Vencimento'
                      DataBinding.FieldName = 'BDRIP_DT_VCTO'
                      Width = 70
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_DOCUMENTO: TcxGridDBColumn
                      Caption = 'Vlr Dcto'
                      DataBinding.FieldName = 'BDRIP_VLR_DOCUMENTO'
                      Width = 68
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_DESCONTO: TcxGridDBColumn
                      Caption = 'Desconto'
                      DataBinding.FieldName = 'BDRIP_VLR_DESCONTO'
                      Width = 68
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRI_VLR_ACRESCIMO: TcxGridDBColumn
                      Caption = 'Acr'#233'scimo'
                      DataBinding.FieldName = 'BDRIP_VLR_ACRESCIMO'
                      Width = 68
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_MULTA: TcxGridDBColumn
                      Caption = 'Vlr Multa'
                      DataBinding.FieldName = 'BDRIP_VLR_MULTA'
                      Width = 68
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_JUROS: TcxGridDBColumn
                      Caption = 'Vlr Juros'
                      DataBinding.FieldName = 'BDRIP_VLR_JUROS'
                      Width = 68
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_TOTAL: TcxGridDBColumn
                      Caption = 'Vlr Total'
                      DataBinding.FieldName = 'BDRIP_VLR_TOTAL'
                      Width = 68
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_VLR_ABERTO: TcxGridDBColumn
                      Caption = 'Vlr Aberto'
                      DataBinding.FieldName = 'BDRIP_VLR_ABERTO'
                      Width = 68
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_CLIENTE: TcxGridDBColumn
                      Caption = 'Cliente'
                      DataBinding.FieldName = 'BDRIP_CLIENTE'
                      Width = 48
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_RAZAO_SOCIAL: TcxGridDBColumn
                      Caption = 'Raz'#227'o Social'
                      DataBinding.FieldName = 'BDRIP_RAZAO_SOCIAL'
                      Width = 213
                    end
                    object cxgrdCadastroDBTableView1RecebimentosDBTableView1BDRIP_SISTEMA: TcxGridDBColumn
                      Caption = 'Tipo'
                      DataBinding.FieldName = 'BDRIP_SISTEMA'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Items = <
                        item
                          Description = 'SIM'
                          ImageIndex = 0
                          Value = 'S'
                        end
                        item
                          Description = 'NAO'
                          Value = 'N'
                        end>
                      Width = 31
                    end
                  end
                  object cxgrdlvlRecebimentosLevel1: TcxGridLevel
                    GridView = cxgrdbtblvwRecebimentosDBTableView1
                  end
                end
                object pnlControleRecebimentos: TPanel
                  Left = 2
                  Top = 382
                  Width = 1166
                  Height = 44
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlControleRecebimentos'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 1
                  DesignSize = (
                    1166
                    44)
                  object lbl1: TLabel
                    Left = 1043
                    Top = 3
                    Width = 105
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Qtde Recebimento'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 938
                  end
                  object lbl4: TLabel
                    Left = 813
                    Top = 3
                    Width = 71
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Qtde Cr'#233'dito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 708
                  end
                  object lbl5: TLabel
                    Left = 928
                    Top = 3
                    Width = 61
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Qtde Juros'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 823
                  end
                  object dbtxtFC_QTDE_CREDITO: TDBText
                    Left = 813
                    Top = 19
                    Width = 109
                    Height = 17
                    Alignment = taRightJustify
                    Anchors = [akTop, akRight]
                    Color = clWindow
                    DataField = 'FC_QTDE_CREDITO'
                    DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clOlive
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                    ExplicitLeft = 708
                  end
                  object dbtxtFC_QTDE_JUROS: TDBText
                    Left = 928
                    Top = 19
                    Width = 109
                    Height = 17
                    Alignment = taRightJustify
                    Anchors = [akTop, akRight]
                    Color = clWindow
                    DataField = 'FC_QTDE_JUROS'
                    DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clMaroon
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                    ExplicitLeft = 823
                  end
                  object dbtxtFC_QTDE_RECEBIMENTO: TDBText
                    Left = 1043
                    Top = 19
                    Width = 105
                    Height = 17
                    Alignment = taRightJustify
                    Anchors = [akTop, akRight]
                    Color = clWindow
                    DataField = 'FC_QTDE_RECEBIMENTO'
                    DataSource = DMBorderoRecebimento.dsBORDERO_PREVISAO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clGreen
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                    ExplicitLeft = 938
                  end
                  object btnExcluir: TBitBtn
                    Left = 187
                    Top = 6
                    Width = 176
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Excluir [F9]'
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
                    OnClick = btnExcluirClick
                  end
                  object btnSelecionar: TBitBtn
                    Left = 9
                    Top = 6
                    Width = 176
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Sel. Recebimentos [F8]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FF92635DA46769A46769A46769A46769A46769A46769A46769A46769A467
                      69A46769A46769A46769A46769A46769A46769A46769A46769A46769FF00FFFF
                      00FFFF00FFFF00FFFF00FF8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
                      8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
                      8C8C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF92635DFEDCB6FEDCB6FEDCB6FE
                      D7ADFED7ADFED4A6FED4A6FED4A6FED09EFED09EFED09EFED09EFECB96FECB96
                      FECB96FECB96FECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5D5D5D5D5D5D5D5D5
                      D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF92635DFEE0BDFEDCB6FEDCB6FEDCB6FED7ADFED7ADFED7ADFED4A6FED4
                      A6FED09EFED09EFED09EFED09EFED09EFECB96FECB96FECB969F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5
                      D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE1C1FEE0BDFEE0BDFE
                      DCB6FEDCB6FED7ADFED7ADFED4A6FED4A6FED4A6FED4A6008100FED09EFED09E
                      FECB96FED09EFECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E18C
                      8C8CD5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF92635DFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED8AEFED7
                      ADFED4A6008100008100008100FED09EFED09EFECB96FECB969F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5
                      E1E1E1D5D5D5D5D5D5D5D5D58C8C8C8C8C8C8C8C8CD5D5D5D5D5D5D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE6CDFEE1C1D58127D5
                      8127D58127D58127D58127D58127FED7AD008100327725648E43008100548437
                      FED09EFED09EFED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E19A9A9A9393939A9A9A9A9A9A9A9A9A9A9A9AE1E1E18C8C8CA2A2A2B9
                      B9B98C8C8CB0B0B0D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF936560FEE9CFFEE6CDFEE1C1FEE1C1FEE0BDFEE0BDFEE0BDFEDCB6FEDC
                      B6008100F6D3A7FED7ADAFB174008100008100FED09EFED09E9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
                      E1E1E1E1E1E1E1E1E18C8C8CD5D5D5E1E1E1AEAEAE8C8C8C8C8C8CD5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF9F6F60FEEAD4FEEAD4FEE6CDFE
                      E6CDFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED7ADFED7ADEECE9E
                      008100008100FED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
                      E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5
                      D5D5E1E1E1D5D5D58C8C8C8C8C8CD5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF9F6F60FFEBD8FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEDE
                      BCFEDCB6FED8AEFEDCB6FED7ADFED7ADFED7ADFED4A6FED09E9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E1E1E1E9E9E9E1E1E1E1E1E1
                      E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFA17265FFEBD8FFEBD8FEEAD4FE
                      EAD4FEE6CDFEE6CDFEE1C1FEE6CDFEDEBCFEDEBCFEDEBC008100FEDCB6FED7AD
                      FED7ADFED7ADFED4A69F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
                      E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C
                      8C8CD5D5D5E1E1E1D5D5D5D5D5D5E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFA17265FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1
                      C1FEE1C1008100008100008100FEDCB6FED7ADFED7ADFED7AD9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E9E9E9
                      E1E1E1E1E1E1E1E1E1E1E1E18C8C8C8C8C8C8C8C8CE1E1E1E1E1E1D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFAC7969FEF2E5FEF2E5D58127D5
                      8127D58127D58127D58127D58127FEE6CD008100327A2964934C00810054893E
                      FED8AEFEDCB6FED7AD9F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1E9E9E99A9A9A9A9A9A9A9A9A9A9A9AA2A2A29A9A9AE1E1E18C8C8CA2A2A2B9
                      B9B9939393B0B0B0E1E1E1E1E1E1D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFB17E6BFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4FEEAD4FEE6
                      CD008100F6E0C0FEE1C1AFBA84008100008100FED8AEFEDCB6A07063FF00FFFF
                      00FFFF00FFFF00FFFF00FFA2A2A2E9E9E9F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9
                      E9E9E9E9E9E9E1E1E1939393E1E1E1E1E1E1E1E1E18C8C8C8C8C8CD5D5D5E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFB6816CFEF4EAFEF4EAFEF2E5FE
                      F2E5FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1C1EED9B5
                      008100008100FEDCB69F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E9
                      E9E9E1E1E1E1E1E18C8C8C8C8C8CE1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFBB846EFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5FEF2E5FFEBD8FEEFE0FEEA
                      D4FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEE0BD896A63FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEE9E9E9F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9
                      E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFC0896FFFF8EFFFF8EFFFF8EFFF
                      F8EFFEF2E5FEF2E5FEF2E5FEEFE0FFEBD8FEEAD4FEEAD4008100FEE6CDFEE6CD
                      FEE1C1FEE1C1FEE1C1806762FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E993
                      9393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFC58C70FEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF2E5FEF2E5FEF2E5FEEF
                      E0FEEFE0008100008100008100FEE6CDFEE6CDFEE6CDFEE1C1846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEF1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9
                      F1F1F1F1F1F1E9E9E9E9E9E98C8C8C8C8C8C939393E9E9E9E1E1E1E1E1E1E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFCB9173FEFDFAFEFDFAD58127D5
                      8127D58127D58127D58127D58127FEF2E5008100327A29649956008100548F47
                      FEE6CDFEE6CDFEE1C19F6F60FF00FFFF00FFFF00FFFF00FFFF00FFAEAEAEF1F1
                      F1F1F1F19A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9AF1F1F1939393AEAEAEC4
                      C4C48C8C8CB9B9B9E9E9E9E9E9E9E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFCB9173FEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF4EAFEF2
                      E5008100F7EEDAFFEBD8AFC497008100008100FEE6CDFEE6CDA46769FF00FFFF
                      00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
                      F1F1F1F1F1F1E9E9E98C8C8CE1E1E1E9E9E9E9E9E99393938C8C8CE1E1E1E1E1
                      E1939393FF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
                      FDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF4EAFEF2E5FEF2E5FEF2E5EFE6CF
                      008100008100FEE9CF846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
                      F1F1F1F1F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1F1
                      F1F1E9E9E9E1E1E18C8C8C939393E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFD49875FEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8
                      EFFEF4EAFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1
                      F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9
                      E98C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
                      FDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5
                      FEF2E5FEEFE0FFEBD8846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
                      F1F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
                      F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E98C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFCF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEB0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0
                      B0B0B0AEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AE9A9A9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 0
                    OnClick = btnSelecionarClick
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 608
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 656
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 712
    PixelsPerInch = 96
  end
  object ilBorderoRecebimento: TImageList
    ColorDepth = cd32Bit
    Left = 616
    Top = 312
    Bitmap = {
      494C01010D001800F40110001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000004000000001002000000000000040
      000000000000000000000000000000000000383838FF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF383838FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFDFD
      FEFF9B9CF1FFFFFFFFFFFFFFFEFFFEFEFEFFFEFEFEFFFFFFFEFFFFFFFFFF9B9C
      F2FFFDFDFEFFFFFFFEFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFAFAFEFFC0C0
      F9FF2E2FEDFFD8D9F8FFFFFFFFFFFEFEFEFFFEFEFEFFFFFFFFFFD8D9F9FF2E2F
      EEFFC0C0F8FFFAFAFEFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFF9D9EF1FF2829
      ECFF0000EEFF0000ECFF2728ECFFDFE0F9FFDFE0F9FF2728ECFF0000ECFF0000
      EEFF2828EDFF9D9EF2FFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFDCDC
      F8FF0000ECFF0000EFFF0000ECFF3030ECFF3030ECFF0000ECFF0000EFFF0000
      ECFFDCDCF9FFFFFFFFFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFF2C2CECFF0000EDFF0000EFFF0000ECFF0000ECFF0000EFFF0000EDFF2C2C
      ECFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFEFEFEFFFFFF
      FFFFDDDDF8FF3333EAFF0000EDFF0000EEFF0000EEFF0000EDFF3333EBFFDDDD
      F8FFFFFFFEFFFEFEFEFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFEFEFEFFFFFF
      FFFFDDDDF8FF3333EBFF0000ECFF0000EEFF0000EEFF0000EDFF3333EBFFDDDD
      F8FFFFFFFEFFFEFEFEFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFF2C2CECFF0000EDFF0000EEFF0000ECFF0000ECFF0000EEFF0000EDFF2C2C
      ECFFFFFFFFFFFFFFFEFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFDDDD
      F9FF0000EBFF0000EFFF0000ECFF3030ECFF3030ECFF0000EDFF0000EFFF0000
      EBFFDCDCF9FFFFFFFFFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFF9D9EF1FF2A29
      EDFF0000EEFF0000ECFF2827ECFFDFDFF8FFDFDFF8FF2827ECFF0000ECFF0000
      EEFF2828EDFF9D9EF2FFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFAFAFEFFC0C0
      F8FF2E2EEEFFD8D8F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD8D8F9FF2E2E
      EEFFC0C0F8FFFAFAFEFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFEFFFDFD
      FEFF9A9BF0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9A9B
      F1FFFDFDFEFFFFFFFFFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000383838FF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF383838FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FD0606FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0606FF0606FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0606FDFF3606CCFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF3606CCFF060606FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF060606FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFDCE
      CEFFFD3939FFFD7979FFFFFFFFFFFFFFFFFFFDDEDEFFFD7979FFFD7979FFFD79
      79FFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFF3939FDFF4949FDFFCECEFDFFFFFFFFFFFFFFFFFF7979FDFF7979FDFF7979
      FDFF7979FDFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFF5E39FDFF6C49FDFFD7CEFDFFFFFFFFFFE4DEFDFF9879FDFF9879FDFF9879
      FDFF9879FDFFCBBEFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF8E8E8EFF393939FF494949FFCECECEFFFFFFFFFFFFFFFFFF9E9E9EFF7979
      79FFBEBEBEFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFD09
      09FFFD4949FFFF0000FFFD7979FFFFFFFFFFFDBEBEFFFF0000FFFD1919FFFD29
      29FFFD2929FFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF7979
      FDFF4949FDFF0909FDFF0909FDFFFFFFFFFFFFFFFFFF7979FDFF5959FDFF0000
      FFFF7979FDFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF9879
      FDFF6C49FDFF3809FDFF3809FDFFFFFFFFFFE4DEFDFF2E00FFFF4519FDFF5E39
      FDFF5E39FDFFB09EFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF000000FF494949FF090909FF090909FFFFFFFFFFFFFFFFFF9E9E9EFF0000
      00FFBEBEBEFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD8E8EFFFF00
      00FFFFFFFFFFFD1919FFFD1919FFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFF0000FFFD5959FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF0909
      FDFFFFFFFFFF9E9EFDFF0000FFFF9E9EFDFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF3809
      FDFFFFFFFFFFB09EFDFF2E00FFFFB09EFDFFFFFFFFFF4519FDFF4519FDFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF191919FFFFFFFFFF9E9E9EFF000000FF9E9E9EFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD4949FFFF00
      00FFFFFFFFFFFDCECEFFFDCECEFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD1919FFFD1919FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFCECEFDFF0000
      FFFFFFFFFFFFFFFFFFFFBEBEFDFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFD7CEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFCBBEFDFFFFFFFFFFFFFFFFFFD7CEFDFF2E00FFFF4519
      FDFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFCECE
      CEFF696969FFFFFFFFFFFFFFFFFFBEBEBEFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD3939FFFF00
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD3939FFFF0000FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFCBBEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD7CEFDFF3809
      FDFFB09EFDFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFBEBE
      BEFF797979FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD3939FFFF00
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD3939FFFF0000FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFCBBEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4DE
      FDFF2E00FFFFE4DEFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFBEBE
      BEFF797979FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD7979FFFF00
      00FFFFFFFFFFFD9E9EFFFD7979FFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFF0000FFFD3939FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF0000
      FFFFFFFFFFFFDEDEFDFF7979FDFFBEBEFDFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF2E00
      FFFFFFFFFFFFE4DEFDFF9879FDFFCBBEFDFFFFFFFFFFB09EFDFFE4DEFDFFFFFF
      FFFF2E00FFFF9879FDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF494949FFFFFFFFFFDEDEDEFF797979FFBEBEBEFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFDCECEFFFF00
      00FFFDCECEFFFF0000FFFD4949FFFFFFFFFFFDBEBEFFFF0000FFFD5959FFFD9E
      9EFFFF0000FFFDAEAEFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF4949
      FDFFCECEFDFF4949FDFF0000FFFFCECEFDFFFFFFFFFFBEBEFDFF8E8EFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF6C49
      FDFFD7CEFDFF6C49FDFF2E00FFFFD7CEFDFFD7CEFDFF2E00FFFF7859FDFFFFFF
      FFFF2E00FFFFB09EFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF000000FFCECECEFF494949FF000000FFCECECEFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFDBEBEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFBEBEFDFFDEDEFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFCBBEFDFFE4DEFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCBBE
      FDFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFBEBEBEFFDEDEDEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0606FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0606FF0606FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0606FDFF3606CCFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF3606CCFF060606FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF060606FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF066606FF006000FF006000FF0060
      00FF006000FF006000FF006000FF006000FF006000FF006000FF006000FF0060
      00FF006000FF006000FF006000FF066606FFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFB9B9B9FF9C9C9CFFE0A769FFD78A
      39FFD78A39FFD78A39FFE7BA8EFFFFFFFFFFFFFFFFFFE0A769FFD78A39FFD78A
      39FFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF5959FDFFFFFFFFFFFFFFFFFF3939FDFF3939FDFFCECEFDFF7979FDFF3939
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFBED8
      E3FF398AB0FF4993B7FF9EC3D7FFFFFFFFFFFFFFFFFF9EC3D7FF398AB0FF69A7
      C3FF398AB0FF398AB0FF658A9AFFB9B9B9FF006000FFFFFFFFFFFFFFFFFFCEE0
      CEFF398A39FF79B179FFFFFFFFFFFFFFFFFFFFFFFFFF79B179FF9EC39EFFFFFF
      FFFFAECDAEFF79B179FFDEEBDEFF006000FF8D8D8DFFBDBDBDFFD78A39FFCC61
      00FFCC6100FFCC6100FFCC6100FFD38029FFFFFFFFFFD78A39FFCC6100FFCC61
      00FFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF3939FDFFFFFFFFFF0000FFFF0000FFFFAEAEFDFF0909FDFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFF9EC3D7FF0061
      99FF006199FF006199FF006199FF599DBDFFFFFFFFFF79B1CAFF006199FF398A
      B0FF006199FF006199FFA5B1B7FF8D8D8DFF006000FFFFFFFFFFFFFFFFFF0968
      09FF499349FF006100FF79B179FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF096809FF197219FFFFFFFFFF006000FF464646FFFFFFFFFFD78A39FFCC61
      00FFD78A39FFCC6100FFCC6100FFCC6100FFE7BA8EFFD78A39FFCC6100FFCC61
      00FFF0D8BEFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF4949FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFF09689DFF0061
      99FF69A7C3FF2980AAFF006199FF006199FFCEE0EAFF79B1CAFF006199FF398A
      B0FF006199FF4993B7FFFFFFFFFF464646FF006000FFFFFFFFFF8EBA8EFF0061
      00FFFFFFFFFF197219FF197219FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF006100FF9EC39EFFFFFFFFFF006000FF414141FFFFFFFFFFD78A39FFCC61
      00FFFFFFFFFFF0D8BEFFCC6100FFCC6100FFD78A39FFD78A39FFCC6100FFCC61
      00FFCC6100FFD38029FFFFFFFFFF414141FF414141FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF3939FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF414141FF414141FFBED8E3FF006199FF0061
      99FFFFFFFFFFFFFFFFFF006199FF006199FF79B1CAFF79B1CAFF006199FF398A
      B0FF006199FF599DBDFFFFFFFFFF414141FF006000FFFFFFFFFF499349FF0061
      00FFFFFFFFFFCEE0CEFFCEE0CEFFFFFFFFFFFFFFFFFF006100FF398A39FFDEEB
      DEFF298029FFFFFFFFFFFFFFFFFF006000FF414141FFFFFFFFFFD78A39FFCC61
      00FFFFFFFFFFFFFFFFFFCC6100FFCC6100FFD78A39FFD78A39FFCC6100FFCC61
      00FFCC6100FFCC6100FFE7BA8EFF414141FF414141FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5959FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF414141FF414141FFBED8E3FF006199FF0061
      99FFFFFFFFFFFFFFFFFF398AB0FF79B1CAFFBED8E3FF79B1CAFF006199FF398A
      B0FF006199FF006199FFCEE0EAFF414141FF006000FFFFFFFFFF398A39FF0061
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF006100FF096809FF1972
      19FF599D59FFFFFFFFFFFFFFFFFF006000FF464646FFFFFFFFFFD78A39FFCC61
      00FFF0D8BEFFDA9349FFCC6100FFCC6100FFDD9D59FFD78A39FFCC6100FFCC61
      00FFCC6100FFCC6100FFE3B179FF464646FF464646FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5959FDFF0909FDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFF09689DFF0061
      99FF69A7C3FF2980AAFF006199FF006199FFBED8E3FF79B1CAFF006199FF1972
      A3FF006199FF006199FFBED8E3FF464646FF006000FFFFFFFFFF398A39FF0061
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF006100FF298029FFBED8
      BEFF006100FF499349FFFFFFFFFF006000FF8D8D8DFFBDBDBDFFD78A39FFCC61
      00FFCC6100FFCC6100FFCC6100FFCD6809FFF7EBDEFFE3B179FFCC6100FFCC61
      00FFCC6100FFCC6100FFBFA78DFF8D8D8DFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFF9EC3D7FF0061
      99FF006199FF006199FF006199FF599DBDFFFFFFFFFF79B1CAFF006199FF0061
      99FF006199FF09689DFFB1B7BAFF8D8D8DFF006000FFFFFFFFFF79B179FF0061
      00FFFFFFFFFF9EC39EFF79B179FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF398A39FF006100FFFFFFFFFF006000FFB9B9B9FF9C9C9CFFD78A39FFCC61
      00FFCC6100FFCD6809FFDA9349FFF3E0CEFFFFFFFFFFFFFFFFFFE3B179FFCD68
      09FFD07219FFEAC39EFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF3939FDFF3939FDFFFFFFFFFF3939FDFF3939FDFF3939FDFF3939FDFF8E8E
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFCEE0
      EAFF398AB0FF4993B7FF9EC3D7FFFFFFFFFFFFFFFFFF9EC3D7FF398AB0FF398A
      B0FF599DBDFFCEE0EAFF9C9C9CFFB9B9B9FF006000FFFFFFFFFFCEE0CEFF0061
      00FFCEE0CEFF006100FF499349FFFFFFFFFFFFFFFFFF006100FF298029FFBED8
      BEFF006100FF398A39FFFFFFFFFF006000FFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFBED8BEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF066606FF006000FF006000FF0060
      00FF006000FF006000FF006000FF006000FF006000FF006000FF006000FF0060
      00FF006000FF006000FF006000FF066606FF0000000000000000000000000202
      02030000000000000000131313152526252D2525252D13131315000000000000
      0000030303040000000000000000000000000000000000000000000000000000
      000100000000000000000B0B0B0C1C1C1C1D2222222318181819070707080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000909090A222222234242424442424244222222230909090A0000
      0000000000000000000000000000000000000000000000000000000000000101
      0102000000000000000108080809131313141313131408080809000000010000
      0000020202030000000000000000000000000000000000000000000000010000
      000031343140475F489D3C6B3FD23C713FE9477A4AE9527A53D25065509D3034
      3040000000000000000100000000000000000000000000000000000000000000
      00001717171858585F6863638AAB52529CD05050A2DB6464A0CD6F6F879F4C4C
      4F54070707080000000000000000000000000000000000000000000000000606
      0607535252568C7C77A9915B4DDD924D3CED9A594AED9F7468DD90827FA95352
      5256060606070000000000000000000000000000000000000000000000000000
      0000323232337777747BA4A487B4B2B27BCCB3B380CCA6A68CB47878747B3232
      323300000000000000000000000000000000000000000000000000000000495A
      4A81226825FF226925FF307232FF468248FF5B915DFF6F9F71FF6E9F70FF4985
      4CFF495A4A810000000000000000000000000000000000000000000000002727
      2728606094B903039BFF02029FFF1A1AA8FF3737B3FF5050BDFF5555BFFF3636
      B0FF6868889E11111112000000000000000000000000000000000D0D0D0E887A
      779B771400FF791400FF85240CFF933C28FFA15440FFAD6A5AFFAE6756FF943F
      2BFF887B789B0D0D0D0E00000000000000000000000000000000000000006565
      6366BABA2FF1BCBC00FFC0C00AFFC7C723FFCECE3DFFD4D452FFD2D24BFFC2C2
      4AF165656366000000000000000000000000000000000000000049604B912268
      25FF226825FF216724FF2D7030FF407D42FF538C55FF609563FF629665FF5C92
      5EFF3D7B3FFF49604B91000000000000000000000000000000001E1E1E1F4747
      9DD6000099FF000098FF05059DFF1B1BA6FF2F2FAEFF3F3FB4FF4848B6FF4040
      B5FF1F1FA8FF616194B70A0A0A0B0000000000000000060606078F7C77A97816
      00FF781600FF771400FF811F08FF8D331EFF984631FF9D523EFFA25746FFA155
      43FF8D3319FF8F7C78A90606060700000000000000000000000080807A84BABA
      00FFBBBB00FFBABA00FFC0C009FFC7C720FFCCCC33FFD2D244FFD5D54DFFD3D3
      40FFCACA16FF81817A84000000000000000000000000363B3648226724FF2268
      25FF226825FF216724FF276B29FF387639FF458247FF4D874EFF4E874FFF4984
      4AFF3E7A3FFF286B2AFF363B364800000000000000000404040565658DA80000
      98FF000098FF000099FF00009AFF0B0B9FFF1F1FA6FF2727A9FF2929A9FF2929
      AAFF1A1AA5FF06069DFF5E5E6A7300000000000000005D5B5A60781500FF7714
      00FF771500FF771300FF791600FF83260FFF8D3420FF903A27FF8F3A26FF9039
      26FF8A2F1AFF7A1801FF5D5B5A6000000000000000004C4C4C4DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C800FFCECE12FFD3D323FFD5D52BFFD7D72AFFD8D8
      29FFD7D71CFFD2D201FF4C4C4C4D0000000000000000416A43C3276C2AFF266B
      29FF216925FF226926FF206925FF256D2BFF327637FF377A3DFF377B3DFF367A
      3DFF2A7432FF216F2BFF406F46C300000000000000003C3C3E4009099EFD0000
      99FF00009AFF00009AFF00009AFF00009AFF07079FFF0D0DA2FF0F0FA3FF0E0E
      A4FF0505A1FF00009CFF3434A2E41E1E1E1F1010101194695ECF801D04FF7A1B
      02FF771400FF791800FF781600FF7A1800FF832207FF87280CFF872B10FF8729
      0DFF831F02FF801C00FF986D5ECF1010101108080809B8B879CACCCC00FFCFCF
      00FFCFCF00FFD1D100FFD2D200FFD5D500FFD9D90DFFDBDB13FFDCDC12FFDEDE
      11FFDDDD05FFDDDD00FFBEBE79CA080808092F34303C267334F3348342FF2E81
      3EFF1D752EFF1E762FFF1D7731FF227C36FF25803AFF26823CFF207D37FF1E80
      36FF1C7D35FF1C8036FF25813EF32F34303C080808096767899D0909A6FF2424
      B0FF0707A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF66667A8556555559852603FE943B18FF8F34
      10FF852200FF882700FF882600FF8B2700FF8A2900FF8B2C00FF8C2B00FF8C2D
      00FF8E2D00FF8F3000FF8F3400FE5755555958585759D4D402FEDCDC17FFDCDC
      0BFFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      00FFE6E600FFE8E800FFE8E800FE58585759445A4B751E853DFE439B5DFF3A98
      56FF158537FF1B893DFF359854FF47A264FF47A365FF46A364FF349A55FF1A8E
      41FF188E40FF198F42FF1A8F44FE445D4D75181818194545A9DB2222B8FF5959
      CBFF1212B4FF0000A9FF0808B2FF1D1DBAFF2020BBFF2020BBFF1111B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF5555ACD1887E7797973B05FFA75928FFA14E
      17FF933300FF953600FF9F480DFFA7571EFFA75920FFA8591EFFA14C0DFF993F
      00FF9C4100FF9D4400FF9D4500FF8A8077979F9F87A4E2E204FFE8E832FFE8E8
      1DFFE4E400FFE7E700FFE9E906FFECEC16FFEEEE15FFEFEF14FFEFEF04FFEFEF
      00FFF1F100FFF4F400FFF4F400FFA2A287A44463507D1B9648FF279D53FF1194
      43FF219C50FF2FA35BFF50B377FF6DC08FFF70C393FF6CC190FF53B77AFF2FA8
      60FF129C4BFF149E4DFF159F4EFF4466537D1C1C1C1D2F2FB5EC1C1CC0FF1F1F
      C1FF0202B7FF0E0EBCFF2323C4FF4646CFFF5151D1FF5151D2FF3C3CCDFF1111
      C3FF0000BBFF0000BDFF0000BEFF3D3DB9E6928478A2A34E03FFA6520AFFA348
      00FFA75106FFAA590EFFB7702DFFC28A4BFFC48E51FFC58C4DFFBC7835FFAF5E
      0CFFA85100FFAB5600FFAC5700FF948678A2B3B384B9ECEC05FFEFEF15FFEFEF
      00FFF0F003FFF4F406FFF7F728FFF9F945FFFAFA48FFFBFB45FFFBFB2EFFFBFB
      08FFFBFB00FFFEFE00FFFEFE00FFB8B886B9394840521AA252F90AA14BFF34B2
      6AFF86D2A8FF7DCFA2FF68C894FF89D5ABFF9DDCB9FF8DD7AFFF63C993FF3ABC
      75FF1AB15FFF15B15DFF16AF5DF9394A4153131313145858AFCB0000BDFF0404
      BDFF6262DCFF9494E7FF5A5ADBFF6666DEFF8383E3FF7A7AE3FF5454DCFF2525
      D0FF0202C7FF0000C7FF0000C9FF6565A9BD6C696670AE5A00FFAC5700FFBC74
      23FFD3A667FFD2A262FFCE9C55FFD7AE72FFDDB886FFD9B177FFCF9A50FFC181
      22FFB96B03FFB96B03FFBA6B00FF6C6A66708C8C808EF7F700FFF8F800FFFAFA
      23FFFEFE70FFFEFE5CFFFFFF4DFFFFFF6FFFFFFF82FFFFFF74FFFFFF54FFFFFF
      2DFFFFFF13FFFFFF15FFFFFF19FF8E8E818E0808080927A262D932C177FF91DF
      B7FFA5E6C5FFBFEED6FFC3EFD9FFBEEDD5FFC3F0DAFFA4E7C6FF79DCACFF54D4
      96FF2ECB7DFF14C56DFF28AD6DD908080809020203036060757B0303CCFF7878
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7575E7FF4D4D
      E0FF2424D9FF0000D2FF0000D4FF51515A5C22222223B8843CE6C88B26FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB46AFFD49F
      40FFCD8D1DFFC78304FFBF913CE62222222335353435F6F621F6FFFF31FFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      60FFFFFF46FFFFFF37FFF6F64EF635353435000000003F6653721CCE78FF9BE9
      C4FFC3F2DCFFD5F6E7FFDDF9ECFFDAF8EBFFCAF5E1FFB3F1D4FF88E8BBFF58E0
      A2FF26D786FF09D375FF416856720000000000000000242424252626CDED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7878
      EEFF3838E4FF0000DEFF5454B6C50808090900000000827C7287D3971DFFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C678FFE0B3
      51FFD89C1CFFD49200FF837E72870000000000000000A1A189A1FFFF4EFFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF62FFFFFF50FFA1A18FA100000000000000000405040529AF71CA31E1
      93FFC8F7E2FFFDFEFEFFEDFCF5FFD0F9E6FFB7F5D9FF9CF2CBFF73EDB8FF40E7
      9FFF0BE285FF2CB77BCA040504050000000000000000000000005B5B70741010
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7272
      F1FF1616E9FF0000E8FF4141454600000000000000001919191AC29D52D9E3B0
      35FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC76BFFE6B5
      38FFE1A602FFC8A852D91919191A000000000000000025252425E8E86AE8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF6CFFE7E78CE725252425000000000000000000000000111212132DB4
      77C41FED96FF8FF8CBFFC9FBE5FFBFFAE1FF9DF8D1FF73F6C0FF35F3A4FF05F0
      8FFF2DBA7FC41112121300000000000000000000000000000000070708086161
      93991515EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7676F6FF2020
      F4FF0000F2FF5D5D7072000000000000000000000000000000002D2D2D2EC6A5
      56D6EDBD31FFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5EFFF0C12FFFEDB7
      05FFCBAF56D62D2D2D2E000000000000000000000000000000003F3F3E3FE6E6
      7FE6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFE6E69EE63E3E3D3E00000000000000000000000000000000000000000001
      01013E68566B28C882CD16EE97F31DFCA3FF17FCA0FF11F096F328C988CD3E69
      586B000101010000000000000000000000000000000000000000000000000606
      0707525260614646CCD32D2DF9FF4949FCFF4949FCFF2E2EFCFF0E0EFAFF5454
      BDC145454A4B0000000000000000000000000000000000000000000000001C1C
      1C1D7C776D7DD2B555DAF8C820FFFACE28FFF9CB1CFFF9C80BFFD4B850DA7C79
      6D7D1C1C1C1D0000000000000000000000000000000000000000000000002424
      232491918791E8E89EE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFE8E8A7E89191
      8A91242423240000000000000000000000000000000000000000000000000000
      0000000000000001010132463D463F765E763F765E7632463E46000101010000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001A1A1A1B5D5D74755656C7C73838E3E36161BBBB53535F5F0D0D
      0E0E000000000000000000000000000000000000000000000000000000000000
      0000020101021E1E1E1F64635E659892779A9993779B66645F66201F1F200202
      0102000000000000000000000000000000000000000000000000000000000000
      000004040304262625267B7B777BB0B09EB0B0B09EB07B7B777B262625260404
      030400000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000400000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
end
