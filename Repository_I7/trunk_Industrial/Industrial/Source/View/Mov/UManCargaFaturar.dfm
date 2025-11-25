inherited FrmManCargaFaturar: TFrmManCargaFaturar
  Align = alClient
  Caption = 'Faturamento Carga'
  ClientHeight = 581
  ClientWidth = 1454
  ExplicitLeft = -175
  ExplicitWidth = 1460
  ExplicitHeight = 610
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 541
    Width = 1454
    Height = 40
    ExplicitTop = 541
    ExplicitWidth = 1454
    ExplicitHeight = 40
    inherited btnFechar: TBitBtn
      AlignWithMargins = True
      Left = 1327
      Top = 5
      Align = alRight
      ExplicitLeft = 1327
      ExplicitTop = 5
    end
    inherited btnCancelar: TBitBtn
      AlignWithMargins = True
      Left = 1071
      Top = 5
      Align = alRight
      ExplicitLeft = 1071
      ExplicitTop = 5
    end
    inherited btnConfirmar: TBitBtn
      AlignWithMargins = True
      Left = 1199
      Top = 5
      Align = alRight
      ExplicitLeft = 1199
      ExplicitTop = 5
    end
  end
  inherited pnlDados: TPanel
    Width = 1454
    Height = 541
    ExplicitWidth = 1454
    ExplicitHeight = 541
    inherited pgcManutencao: TPageControl
      Width = 1450
      Height = 537
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitWidth = 1450
      ExplicitHeight = 537
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1442
        ExplicitHeight = 509
        inherited pnlDadosPrincipais: TPanel
          Width = 1442
          Height = 509
          ExplicitWidth = 1442
          ExplicitHeight = 509
          object grpCabecalho: TGroupBox
            Left = 2
            Top = 2
            Width = 1438
            Height = 73
            Align = alTop
            Caption = '| Cabe'#231'alho |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            DesignSize = (
              1438
              73)
            object lbl10: TLabel
              Left = 10
              Top = 20
              Width = 39
              Height = 16
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 1206
              Top = 20
              Width = 62
              Height = 16
              Anchors = [akTop, akRight]
              Caption = 'Data Sa'#237'da'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 1085
            end
            object lbl3: TLabel
              Left = 227
              Top = 20
              Width = 119
              Height = 16
              Caption = 'Nome / Raz'#227'o Social'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl17: TLabel
              Left = 126
              Top = 20
              Width = 82
              Height = 16
              Caption = 'Transportador'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 1326
              Top = 20
              Width = 63
              Height = 16
              Anchors = [akTop, akRight]
              Caption = 'Hora Sa'#237'da'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 1205
            end
            object lbl7: TLabel
              Left = 1065
              Top = 20
              Width = 30
              Height = 16
              Anchors = [akTop, akRight]
              Caption = 'Placa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 944
            end
            object lbl8: TLabel
              Left = 1166
              Top = 20
              Width = 15
              Height = 16
              Anchors = [akTop, akRight]
              Caption = 'UF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 1045
            end
            object Label12: TLabel
              Left = 595
              Top = 20
              Width = 118
              Height = 16
              Caption = 'Descri'#231#227'o do Ve'#237'culo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label13: TLabel
              Left = 511
              Top = 20
              Width = 41
              Height = 16
              Caption = 'Ve'#237'culo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label28: TLabel
              Left = 963
              Top = 20
              Width = 40
              Height = 16
              Anchors = [akTop, akRight]
              Caption = 'RNTRC'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 842
            end
            object dbedtPDC_ID: TcxDBTextEdit
              Left = 10
              Top = 39
              DataBinding.DataField = 'CARG_ID'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 110
            end
            object dbedtCARG_DT_SAIDA: TJvDBDateEdit
              Left = 1205
              Top = 39
              Width = 115
              Height = 24
              DataField = 'CARG_DT_SAIDA'
              DataSource = DMCarga.dsTB_CARGA
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akTop, akRight]
              ParentFont = False
              ShowNullDate = False
              TabOrder = 7
              DisabledTextColor = clWindowText
            end
            object edtNomeTransportador: TcxTextEdit
              Left = 227
              Top = 39
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBlack
              TabOrder = 2
              Width = 278
            end
            object dbtmrCARG_HORA_SAIDA: TcxDBTimeEdit
              Left = 1325
              Top = 39
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'CARG_HORA_SAIDA'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              ParentFont = False
              Properties.TimeFormat = tfHourMin
              Properties.ValidateOnEnter = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 8
              Width = 105
            end
            object dbedtCARG_PLACA: TcxDBTextEdit
              Left = 1064
              Top = 39
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'CARG_PLACA'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 5
              Width = 95
            end
            object dbedtCARG_UF: TcxDBTextEdit
              Left = 1165
              Top = 39
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'CARG_UF'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 6
              Width = 34
            end
            object dbedtCARG_TRANSPORTADOR: TcxDBTextEdit
              Left = 126
              Top = 39
              DataBinding.DataField = 'CARG_TRANSPORTADOR'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 1
              Width = 95
            end
            object edtDescricaoVeiculo: TcxTextEdit
              Left = 595
              Top = 39
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBlack
              TabOrder = 4
              Width = 362
            end
            object dbedtCARG_VEICULO: TcxDBTextEdit
              Left = 511
              Top = 39
              DataBinding.DataField = 'CARG_VEICULO'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 3
              Width = 78
            end
            object dbedtCARG_RNTRC: TcxDBTextEdit
              Left = 963
              Top = 39
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'CARG_RNTRC'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 9
              Width = 95
            end
          end
          object pgcCarga: TPageControl
            Left = 2
            Top = 75
            Width = 1438
            Height = 432
            ActivePage = tsPedidosVenda
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnChange = pgcCargaChange
            object tsPedidosVenda: TTabSheet
              Caption = 'Pedidos da Carga'
              object pnlPedidosVenda: TPanel
                Left = 0
                Top = 0
                Width = 1430
                Height = 404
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
                TabOrder = 0
                object cxgrdItens: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 988
                  Height = 348
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = '3'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  object cxgrdbtblvwItens: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    OnFocusedRecordChanged = cxgrdbtblvwItensFocusedRecordChanged
                    DataController.DataSource = DMCarga.dsLISTA_CARGA_ITEM
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'CARGI_SEQUENCIA'
                        Column = cxgrdbclmnItensPEV_STATUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_VALOR_TOTAL'
                        Column = cxgrdbclmnItensPEV_VALOR_TOTAL
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_TOTAL_GERAL'
                        Column = cxgrdbtblvwItensPEV_TOTAL_GERAL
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
                    object cxgrdbclmnItensPEV_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'A'
                        end
                        item
                          Description = 'FATURADO'
                          ImageIndex = 1
                          Value = 'F'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 2
                          Value = 'C'
                        end
                        item
                          Description = 'EM CARGA'
                          ImageIndex = 3
                          Value = 'G'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 41
                    end
                    object cxgrdbclmnItensCARGI_SEQUENCIA: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGI_SEQUENCIA'
                      Width = 36
                    end
                    object cxgrdbclmnItensCARGI_PEDIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGI_PEDIDO'
                      Width = 76
                    end
                    object cxgrdbclmnItensPEV_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DT_EMISSAO'
                      Width = 78
                    end
                    object cxgrdbtblvwItensPEV_DT_ENTREGA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DT_ENTREGA'
                      Width = 77
                    end
                    object cxgrdbclmnItensPEV_VALOR_TOTAL: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_TOTAL'
                      Styles.Content = cxstylCor3
                      Width = 103
                    end
                    object cxgrdbtblvwItensPEV_TOTAL_GERAL: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_TOTAL_GERAL'
                      Styles.Content = cxstylCor3
                      Width = 97
                    end
                    object cxgrdbclmnItensPEV_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_CLIENTE'
                      Width = 75
                    end
                    object cxgrdbclmnItensCLI_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                      Width = 333
                    end
                    object cxgrdbclmnItensPEV_AJUSTE: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_AJUSTE'
                      Width = 69
                    end
                    object cxgrdbtblvwItensFPG_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'FPG_DESCRICAO'
                      Width = 205
                    end
                  end
                  object cxgrdlvl1: TcxGridLevel
                    GridView = cxgrdbtblvwItens
                  end
                end
                object pnlTotais: TPanel
                  Left = 2
                  Top = 350
                  Width = 1426
                  Height = 52
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlTotais'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Padding.Left = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 1
                  DesignSize = (
                    1426
                    52)
                  object Label7: TLabel
                    Left = 1071
                    Top = 4
                    Width = 61
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Peso Bruto'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 959
                  end
                  object Label9: TLabel
                    Left = 958
                    Top = 4
                    Width = 99
                    Height = 13
                    Alignment = taCenter
                    Anchors = [akTop, akRight]
                    Caption = 'Metragem C'#250'bica'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 846
                  end
                  object lbl12: TLabel
                    Left = 859
                    Top = 4
                    Width = 48
                    Height = 13
                    Alignment = taCenter
                    Anchors = [akTop, akRight]
                    Caption = 'Volumes'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 747
                  end
                  object lbl15: TLabel
                    Left = 1297
                    Top = 4
                    Width = 82
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Total da Carga'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 1185
                  end
                  object Label8: TLabel
                    Left = 1184
                    Top = 4
                    Width = 70
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Peso L'#237'quido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 1063
                  end
                  object dbedtCARG_PESO_BRUTO: TcxDBCurrencyEdit
                    Left = 1071
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_PESO_BRUTO'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 7
                    Width = 107
                  end
                  object dbedtCARG_METRAGEM: TcxDBCurrencyEdit
                    Left = 958
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_METRAGEM'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 9
                    Width = 107
                  end
                  object dbedtCARG_VOLUMES: TcxDBCurrencyEdit
                    Left = 859
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_VOLUMES'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    Width = 93
                  end
                  object btnFaturar: TBitBtn
                    Left = 5
                    Top = 2
                    Width = 115
                    Height = 45
                    Align = alLeft
                    Caption = ' Faturar [F9]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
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
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF035C08035C08035807025206024D0502
                      4804014303014103014103014103014103014103014103014103014103014103
                      014103014103013802013802FF00FFFF00FFFF00FFFF00FF9090909090908F8F
                      8F8C8C8C8A8A8A88888886868685858585858585858585858585858585858585
                      8585858585858585858585848484828282828282FF00FFFF00FFFF00FF05750E
                      056B0C06781205750F04700D036C0B0368080264060263060263060263060263
                      06026306026306026306026306026306026406026406014E04013402013802FF
                      00FFFF00FF9A9A9A9797979B9B9B9A9A9A989898969696949494929292919191
                      9191919191919191919191919191919191919191919191919292929292928A8A
                      8A7F7F7F828282FF00FFFF00FF05750E0DA0280EAC2B0CA9230AA61E08A51A07
                      A31505A11103A10D03A00C03A00C03A00C03A00C03A00C03A00C03A00C03A00C
                      03A00C03A40C03970B024E04013802FF00FFFF00FF9A9A9AACACACB0B0B0AEAE
                      AEACACACAAAAAAA9A9A9A7A7A7A6A6A6A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5
                      A5A5A5A5A5A5A5A5A5A5A5A7A7A7A3A3A38A8A8A828282FF00FFFF00FF098817
                      12AD3611AF330EAB2B0CAA260AA92109A71C07A51705A31304A10FFFFFFF03A0
                      0C03A00C03A00C03A00C03A00C03A00C03A00C03A40C03A40C026406014103FF
                      00FFFF00FFA2A2A2B3B3B3B3B3B3B0B0B0AEAEAEADADADACACACAAAAAAA8A8A8
                      A7A7A7FFFFFFA5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A7A7A7A7A7
                      A7929292848484FF00FFFF00FF0A8F1A16AD3D13AF3911AB320FAA2C0DA7270C
                      A62209A41D08A31906A113FFFFFF039E0C039E0C039E0C039E0C039E0C039E0C
                      039E0C03A00C03A00C026406014103FF00FFFF00FFA5A5A5B4B4B4B3B3B3B1B1
                      B1B0B0B0AEAEAEADADADABABABAAAAAAA8A8A8FFFFFFA5A5A5A5A5A5A5A5A5A5
                      A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5929292858585FF00FFFF00FF0B961E
                      1AB04718B04316AC3B13AB3511AA3084D897B6E7C0FFFFFFFFFFFFFFFFFFC5ED
                      C98CD99516AA20039E0C039E0C039E0C039E0C03A00C03A00C026306014103FF
                      00FFFF00FFA7A7A7B7B7B7B6B6B6B4B4B4B3B3B3B1B1B1E9E9E9FCFCFCFFFFFF
                      FFFFFFFFFFFFFFFFFFECECECB3B3B3A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5
                      A5919191858585FF00FFFF00FF0C981F20B45220B4521CB14618AD3E14AC37FF
                      FFFFEDFAEF48C25F0BA621FFFFFF41BF53EBF8EDFFFFFF2EB539039E0B039E0C
                      039E0C03A00C03A00C026306014103FF00FFFF00FFA9A9A9BBBBBBBBBBBBB8B8
                      B8B5B5B5B3B3B3FFFFFFFFFFFFCFCFCFACACACFFFFFFCBCBCBFFFFFFFFFFFFC1
                      C1C1A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5919191858585FF00FFFF00FF0C981F
                      29B85A2ABA5D24B6541EB24A19B142FFFFFF88D99D0FA92E0DA728FFFFFF0AA5
                      1F7FD58CFFFFFFD8F2DA039E0D039E0C039E0C03A00C03A00C026306014103FF
                      00FFFF00FFA9A9A9C0C0C0C1C1C1BDBDBDBABABAB7B7B7FFFFFFEAEAEAB0B0B0
                      AEAEAEFFFFFFACACACE7E7E7FFFFFFFFFFFFA5A5A5A5A5A5A5A5A5A5A5A5A5A5
                      A5919191858585FF00FFFF00FF0C981F35BD6636BF682DBA5E24B7561FB44DFF
                      FFFF43C06713AB3510AA30FFFFFF0CA72581D791FFFFFFFFFFFF06A113039E0F
                      039E0C03A00C03A00C026306014103FF00FFFF00FFA9A9A9C6C6C6C7C7C7C2C2
                      C2BEBEBEBABABAFFFFFFCDCDCDB3B3B3B1B1B1FFFFFFAEAEAEE7E7E7FFFFFFFF
                      FFFFA8A8A8A5A5A5A5A5A5A5A5A5A5A5A5919191858585FF00FFFF00FF0C981F
                      47C57448C57635BD6625B75825B7584BC77623B55016AD3E13AC37FFFFFF3DBD
                      59EDFAEFFFFFFFFFFFFF08A31906A015059F1003A10D03A00C026306014103FF
                      00FFFF00FFA9A9A9CFCFCFCFCFCFC6C6C6BEBEBEBEBEBED2D2D2BCBCBCB4B4B4
                      B3B3B3FFFFFFC9C9C9FFFFFFFFFFFFFFFFFFAAAAAAA8A8A8A7A7A7A6A6A6A5A5
                      A5919191858585FF00FFFF00FF0C981F58CB8259CB8441C16E29B85A29B85A22
                      B5541CB24E54C77999E0B0FFFFFFFFFFFFFFFFFFFFFFFFEDFAEF0AA52009A41B
                      07A31605A31304A10D026406014203FF00FFFF00FFA9A9A9D7D7D7D7D7D7CCCC
                      CCC0C0C0C0C0C0BCBCBCB9B9B9D4D4D4F1F1F1FFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFACACACAAAAAAA9A9A9A8A8A8A7A7A7929292858585FF00FFFF00FF0C981F
                      64CE8B66D08E47C5742DBA5E2DBA5D45C573CEF0DAFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFEDFAF04AC2650DA7270BA62109A41D07A51806A113036909024804FF
                      00FFFF00FFA9A9A9DBDBDBDDDDDDCFCFCFC2C2C2C2C2C2CFCFCFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCFAEAEAEACACACABABABAAAAAAA8A8
                      A8949494888888FF00FFFF00FF0C981F6BD0906DD3954DC67830BB602EBA5FC0
                      EDD1FFFFFFFFFFFFFFFFFFFFFFFFBBEACB6CD08B1EB14311AA330FA92E0DA728
                      0BA6230AA71F08A51A046E0C025005FF00FFFF00FFA9A9A9DFDFDFE0E0E0D2D2
                      D2C4C4C4C3C3C3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEDFDFDFB9B9B9B1
                      B1B1B0B0B0AEAEAEACACACACACACAAAAAA9797978B8B8BFF00FFFF00FF0C981F
                      6FD39573D49852C77D34BC6434BC64FFFFFFFFFFFFEFFAF365CF8CFFFFFF1CB2
                      4E18B14716B04114AD3B12AD3510AA300EA92A0CAA260AA92105740F035807FF
                      00FFFF00FFA9A9A9E1E1E1E2E2E2D4D4D4C6C6C6C6C6C6FFFFFFFFFFFFFFFFFF
                      DCDCDCFFFFFFB9B9B9B7B7B7B5B5B5B3B3B3B3B3B3B1B1B1AFAFAFAEAEAEADAD
                      AD9999998F8F8FFF00FFFF00FF0C981F73D39678D59D58CB8238BF683CC06BFF
                      FFFFFFFFFF92DEAF20B452FFFFFF1FB2501DB250FFFFFF38BF6216AD3E13AC38
                      11AB320FAC2D0DA728067A11035F09FF00FFFF00FFA9A9A9E2E2E2E5E5E5D7D7
                      D7C8C8C8CACACAFFFFFFFFFFFFEFEFEFBBBBBBFFFFFFBABABAB9B9B9FFFFFFC8
                      C8C8B4B4B4B3B3B3B1B1B1B1B1B1AEAEAE9C9C9C929292FF00FFFF00FF0C981F
                      76D49980D8A163CE8A3EC06C48C575CAEFD8FFFFFFA6E5BF29B85AFFFFFF23B5
                      555ACB83FFFFFF4AC4751AB04716AF4014AD3B12AD3510AA3008801604680AFF
                      00FFFF00FFA9A9A9E3E3E3E7E7E7DBDBDBCBCBCBCFCFCFFFFFFFFFFFFFF7F7F7
                      C0C0C0FFFFFFBCBCBCD8D8D8FFFFFFD0D0D0B7B7B7B5B5B5B3B3B3B3B3B3B1B1
                      B19F9F9F959595FF00FFFF00FF0C981F79D59C87DAA772D39541C16E48C57556
                      CA81D5F3E1FFFFFF9AE1B5FFFFFF8CDCAAEFFAF3FFFFFF74D3971DB2501AB049
                      17AF4215AF3E13AC370A871A056F0CFF00FFFF00FFA9A9A9E5E5E5EAEAEAE2E2
                      E2CCCCCCCFCFCFD6D6D6FFFFFFFFFFFFF2F2F2FFFFFFECECECFFFFFFFFFFFFE2
                      E2E2B9B9B9B7B7B7B5B5B5B4B4B4B3B3B3A3A3A3989898FF00FFFF00FF0C981F
                      78D5998CDCAA87DAA558CB8252C77D4BC57742C2707FD7A092DEAFFFFFFF92DE
                      AF8CDCAA6BD1922BBA5C1FB2501DB2501AB24B18B14616AF400A8B1D05780DFF
                      00FFFF00FFA9A9A9E5E5E5ECECECEAEAEAD7D7D7D4D4D4D1D1D1CDCDCDE7E7E7
                      EFEFEFFFFFFFEFEFEFECECECDFDFDFC1C1C1BABABAB9B9B9B8B8B8B7B7B7B5B5
                      B5A4A4A49B9B9BFF00FFFF00FF0C981F6FD39589DCA993DEAF8CDCAA86DAA57F
                      D7A075D4986BD0905ECC87FFFFFF46C47337BD662BBA5C23B5551FB2501DB250
                      1CB44E1CB44E19B1490C932206810FFF00FFFF00FFA9A9A9E1E1E1ECECECEFEF
                      EFECECECEAEAEAE7E7E7E3E3E3DFDFDFD9D9D9FFFFFFCFCFCFC7C7C7C1C1C1BC
                      BCBCBABABAB9B9B9B9B9B9B9B9B9B7B7B7A7A7A79E9E9EFF00FFFF00FF0C991F
                      62CE8B7AD79F89DCA990DDAD90DDAD8CDCAA86DAA57AD79F6FD39560CE894FC7
                      7B3FC16E2FBB6325B8591FB6551EB5531CB4511EB5531CB5520E9826078911FF
                      00FFFF00FFAAAAAADBDBDBE5E5E5ECECECEEEEEEEEEEEEECECECEAEAEAE5E5E5
                      E1E1E1DBDBDBD3D3D3CBCBCBC4C4C4BFBFBFBBBBBBBABABAB9B9B9BABABABABA
                      BAAAAAAAA1A1A1FF00FFFF00FF0C991F17AB4060CE896ED19278D59979D59C79
                      D59C74D3976DD19263CE8A56C98048C5753ABF682DBA5D24B7561FB5521DB250
                      1CB44E1CB45118AD44099518078911FF00FFFF00FFAAAAAAB4B4B4DBDBDBE0E0
                      E0E5E5E5E5E5E5E5E5E5E2E2E2E0E0E0DBDBDBD6D6D6CFCFCFC8C8C8C2C2C2BE
                      BEBEBABABAB9B9B9B9B9B9B9B9B9B5B5B5A6A6A6A1A1A1FF00FFFF00FFFF00FF
                      0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C98
                      1F0C981F0C981F0C981F0C981F0D98200C981F0C981F089215089215FF00FFFF
                      00FFFF00FFFF00FFA9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9
                      A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9AAAAAAA9A9A9A9A9A9A5A5
                      A5A5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 0
                    OnClick = btnFaturarClick
                  end
                  object btnCancelarFat: TBitBtn
                    Left = 120
                    Top = 2
                    Width = 115
                    Height = 45
                    Align = alLeft
                    Caption = 'Canc. Fat. [F11]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      DE010000424DDE01000000000000760000002800000024000000120000000100
                      0400000000006801000000000000000000001000000000000000000000000000
                      80000080000000808000800000008000800080800000C0C0C000808080000000
                      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                      333333333333333333333333000033338833333333333333333F333333333333
                      0000333911833333983333333388F333333F3333000033391118333911833333
                      38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
                      911118111118333338F3338F833338F3000033333911111111833333338F3338
                      3333F8330000333333911111183333333338F333333F83330000333333311111
                      8333333333338F3333383333000033333339111183333333333338F333833333
                      00003333339111118333333333333833338F3333000033333911181118333333
                      33338333338F333300003333911183911183333333383338F338F33300003333
                      9118333911183333338F33838F338F33000033333913333391113333338FF833
                      38F338F300003333333333333919333333388333338FFF830000333333333333
                      3333333333333333333888330000333333333333333333333333333333333333
                      0000}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 1
                    OnClick = btnCancelarFatClick
                  end
                  object btnAlterarPedido: TBitBtn
                    Left = 235
                    Top = 2
                    Width = 115
                    Height = 45
                    Align = alLeft
                    Caption = 'Alterar [F3]'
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
                      FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                      6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                      A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                      F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                      7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                      C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                      A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                      D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                      C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                      F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                      75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                      A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                      2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                      DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                      BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                      FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                      53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                      8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                      6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                      9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                      E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                      A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                      FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                      3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                      00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                      A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                      FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                      41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                      865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                      EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                      73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                      FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                      6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                      00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                      BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                      FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                      E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                      62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                      F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                      6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                      FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                      8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                      00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                      CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                      FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                      EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                      533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                      FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                      A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                      FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                      A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                      00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                      BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                      F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                      8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                      BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                      96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                      00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                      F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                      6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                      028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                      D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                      B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                      00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                      F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                      856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                      00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                      94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                      C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                      0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                      89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                      0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                      9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                      CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                      00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                      C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 2
                    OnClick = btnAlterarPedidoClick
                  end
                  object btnBoleto: TBitBtn
                    Left = 469
                    Top = 2
                    Width = 119
                    Height = 45
                    Align = alLeft
                    Caption = 'Todos [F8]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000F7F7F7EEEEEE
                      EBEBEBECECECECECECECECECECECECECECECECECECECECECECECECECECECECEC
                      ECECECECECECECECECECECECECECECECECECECECECECECECECECECECEDEDEDF6
                      F6F6F8F8F8EEEEEEEAEAEAEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEB
                      EBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEB
                      EBEBEBEBEDEDEDF6F6F6F1F1F1F1F1F1F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F3F3F3F2F2F2EDEDEDF0F0F0EFEFEFF2F2F2F2F2F2F2F2
                      F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2
                      F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F1F1F1ECECECEBEBEBFBFBFB
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEEB
                      EBEBEBEBEBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFEFEFEEAEAEAECECECFAFAFAFFFFFFFBFBFBF6F6F6FEFEFEFFFFFFFE
                      FEFEF1F1F1FDFDFDFEFEFEFCFCFCFFFFFFF5F5F5F5F5F5FFFFFFFCFCFCF8F8F8
                      FFFFFFF1F1F1FFFFFFFFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFFF7F7F7EEEE
                      EEFAFAFAFFFFFFFEFEFEEAEAEAFBFBFBFEFEFEF9F9F9FFFFFFEFEFEFF0F0F0FF
                      FFFFFBFBFBF4F4F4FFFFFFE3E3E3DFDFDFFFFFFFFCFCFCEBEBEBECECECF9F9F9
                      FFFFFF898989212121545454EDEDEDD1D1D1333333919191F3F3F3959595EAEA
                      EA626262414141EDEDEDA6A6A68C8C8CDBDBDB3E3E3E848484FFFFFFFDFDFDEB
                      EBEBECECECF9F9F9FFFFFFB3B3B36161615F5F5FD2D2D2D5D5D58E8E8EBEBEBE
                      E8E8E8A6A6A6E5E5E5919191969696CACACABEBEBEC5C5C5CACACA8E8E8EB0B0
                      B0FFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFF808080C5C5C58A8A8AA8A8A893
                      9393BBBBBB8B8B8BC3C3C3999999BCBCBC8C8C8CB4B4B4C9C9C99A9A9AC9C9C9
                      8E8E8EB7B7B77F7F7FDDDDDDFFFFFFEBEBEBECECECF9F9F9FFFFFFB3B3B3CDCD
                      CD949494B5B5B5C2C2C2B9B9B97F7F7FC0C0C0B0B0B0D8D8D8BEBEBE9F9F9FC9
                      C9C9989898BCBCBCC7C7C7C7C7C7979797D8D8D8FFFFFFEBEBEBECECECF9F9F9
                      FFFFFF838383DADADAA0A0A0A6A6A6959595E7E7E79E9E9EB3B3B3A2A2A2C2C2
                      C2313131525252C8C8C8A6A6A6D4D4D4979797D5D5D5959595C6C6C6FFFFFFEB
                      EBEBECECECF9F9F9FFFFFFB3B3B3DEDEDEBEBEBECCCCCCBBBBBBEFEFEF9C9C9C
                      ADADADB3B3B3DADADA939393959595CFCFCFA5A5A5CCCCCCC0C0C0E2E2E28F8F
                      8FC3C3C3FFFFFFEBEBEBECECECF9F9F9FFFFFF7E7E7E202020393939EBEBEB8A
                      8A8ABEBEBE8B8B8BC2C2C29D9D9DC1C1C17A7A7A8A8A8ABDBDBDA0A0A0D0D0D0
                      8C8C8CBABABA808080DBDBDBFFFFFFEBEBEBECECECF9F9F9FFFFFFB4B4B45F5F
                      5F696969E0E0E0BFBFBFBBBBBB808080C0C0C0B1B1B1DEDEDEA2A2A2A4A4A4CC
                      CCCCA0A0A0CFCFCFC3C3C3CACACA979797D7D7D7FFFFFFEBEBEBECECECF9F9F9
                      FFFFFF838383D0D0D0959595BBBBBBD8D8D83232328F8F8FF2F2F28A8A8AE9E9
                      E9666666535353E7E7E74E4E4E949494DDDDDD3C3C3C808080FFFFFFFDFDFDEB
                      EBEBECECECF9F9F9FFFFFFB3B3B3B4B4B4A3A3A3D4D4D4D5D5D58F8F8FC1C1C1
                      E5E5E5A5A5A5E4E4E48E8E8E949494E9E9E9939393D0D0D0CCCCCC8C8C8CB0B0
                      B0FFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFF7B7B7B999999717171B1B1B1FF
                      FFFFF6F6F6FFFFFFD5D5D57D7D7DF3F3F3FAFAFAFAFAFAF8F8F88D8D8DB2B2B2
                      FFFFFFF1F1F1FFFFFFFFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFFB3B3B39292
                      928E8E8ECBCBCBF9F9F9F3F3F3ECECECB6B6B6A0A0A0F8F8F8F4F4F4F5F5F5F7
                      F7F7898989AEAEAEFFFFFFDFDFDFCFCFCFFFFFFFFCFCFCEBEBEBECECECF9F9F9
                      FFFFFF9D9D9D383838979797CECECE787878CECECE838383A7A7A7B9B9B9DDDD
                      DDCBCBCBA8A8A8AFAFAFEDEDEDDDDDDDD0D0D0D8D8D8C6C6C6FEFEFEFEFEFEEB
                      EBEBECECECF9F9F9FFFFFFB3B3B38F8F8FABABABB1B1B17E7E7EC3C3C3979797
                      A9A9A9AAAAAADFDFDFBABABA9C9C9CA4A4A4ECECECE1E1E1CFCFCFD3D3D3AEAE
                      AEFFFFFFFDFDFDEBEBEBECECECF9F9F9FFFFFFFFFFFFFFFFFFFFFFFF8585855C
                      5C5C8787873A3A3AA8A8A8FFFFFFCDCDCD8E8E8E5F5F5F7D7D7DDCDCDCE5E5E5
                      B8B8B8ABABAB9B9B9BFFFFFFFEFEFEEBEBEBECECECF9F9F9FFFFFFFCFCFCF7F7
                      F7FEFEFEB7B7B78F8F8F888888939393BABABAF8F8F8C3C3C3ACACAC94949497
                      9797B0B0B0CBCBCBB8B8B8ACACACACACACFEFEFEFEFEFEEBEBEBECECECFAFAFA
                      FFFFFFCCCCCCACACACACACAC5C5C5C6767679292924B4B4B898989989898A2A2
                      A2A1A1A16D6D6D777777737373767676C2C2C2B5B5B5A2A2A2FFFFFFFEFEFEEB
                      EBEBECECECFAFAFAFFFFFFCCCCCCB1B1B1A1A1A19393939999998E8E8E9A9A9A
                      9999999494949E9E9EB9B9B9939393999999989898979797B9B9B9B5B5B5ACAC
                      ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFB9B9B988888899999962626266
                      66669191914F4F4F828282707070A2A2A2A1A1A16B6B6B7B7B7B7373736F6F6F
                      C6C6C6B5B5B5A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB4B4B48383
                      838C8C8C9A9A9A9999999090909A9A9A999999969696A1A1A1B9B9B993939399
                      99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                      FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                      A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                      EBEBECECECFAFAFAFFFFFFBABABA8D8D8D9292929999999999999090909A9A9A
                      999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                      ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFBCBCBC8D8D8D9D9D9D61616166
                      66669191914E4E4E838383777777A2A2A2A0A0A06B6B6B7A7A7A747474717171
                      C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB9B9B98B8B
                      8B9191919999999999999090909A9A9A999999969696A1A1A1B9B9B993939399
                      99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                      FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                      A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                      EBEBECECECFAFAFAFFFFFFB9B9B98B8B8B9191919999999999999090909A9A9A
                      999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                      ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFBCBCBC8D8D8D9D9D9D61616166
                      66669191914E4E4E838383777777A2A2A2A0A0A06B6B6B7A7A7A747474717171
                      C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB9B9B98B8B
                      8B9191919999999999999090909A9A9A999999969696A1A1A1B9B9B993939399
                      99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                      FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                      A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                      EBEBECECECFAFAFAFFFFFFB9B9B98B8B8B9191919999999797978F8F8F9A9A9A
                      999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                      ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFB8B8B88585859494945E5E5E60
                      60608888884141417A7A7A6E6E6E9B9B9B999999606060707070696969676767
                      C0C0C0AFAFAF999999FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB4B4B48383
                      838888889696969A9A9A979797999999999999979797A5A5A5B5B5B594949499
                      9999999999969696B5B5B5B1B1B1ACACACFEFEFEFEFEFEEBEBEBECECECFAFAFA
                      FFFFFFD8D8D8BDBDBDC4C4C4A1A1A1A5A5A5BEBEBE969696B5B5B5AFAFAFC9C9
                      C9C6C6C6A7A7A7B5B5B5AFAFAFABABABDDDDDDD2D2D2C7C7C7FFFFFFFDFDFDEB
                      EBEBECECECFAFAFAFFFFFFD4D4D4B8B8B8C0C0C0A9A9A9949494A4A4A49C9C9C
                      BCBCBCAAAAAAC5C5C5C3C3C3A5A5A5B0B0B0AAAAAAA8A8A8DADADACFCFCFC5C5
                      C5FFFFFFFDFDFDEBEBEBEBEBEBFAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEEBEBEBEBEBEBF9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCE9E9E9F3F3F3EEEEEE
                      F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
                      F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0EEEEEEEF
                      EFEFF2F2F2EDEDEDEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEF
                      EFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEF
                      EFEFEFEFEEEEEEEFEFEFF8F8F8F4F4F4F2F2F2F3F3F3F3F3F3F3F3F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F2F2F2F3F3F3F8F8F8F8F8F8F5F5F5F2F2F2F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F2F2F2F3F3F3F7F7F7}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 0
                    TabOrder = 4
                    OnClick = btnBoletoClick
                  end
                  object dbedtFC_VALOR_VENDA: TcxDBCurrencyEdit
                    Left = 1297
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_VALOR_TOTAL'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 5
                    Width = 116
                  end
                  object dbedtCARG_PESO_LIQUIDO: TcxDBCurrencyEdit
                    Left = 1184
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_PESO_LIQUIDO'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 8
                    Width = 107
                  end
                  object btnBoletoIndividual: TBitBtn
                    Left = 350
                    Top = 2
                    Width = 119
                    Height = 45
                    Align = alLeft
                    Caption = 'Boleto [F5]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000F7F7F7EEEEEE
                      EBEBEBECECECECECECECECECECECECECECECECECECECECECECECECECECECECEC
                      ECECECECECECECECECECECECECECECECECECECECECECECECECECECECEDEDEDF6
                      F6F6F8F8F8EEEEEEEAEAEAEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEB
                      EBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEB
                      EBEBEBEBEDEDEDF6F6F6F1F1F1F1F1F1F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F3F3F3F2F2F2EDEDEDF0F0F0EFEFEFF2F2F2F2F2F2F2F2
                      F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2
                      F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F1F1F1ECECECEBEBEBFBFBFB
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEEB
                      EBEBEBEBEBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFEFEFEEAEAEAECECECFAFAFAFFFFFFFBFBFBF6F6F6FEFEFEFFFFFFFE
                      FEFEF1F1F1FDFDFDFEFEFEFCFCFCFFFFFFF5F5F5F5F5F5FFFFFFFCFCFCF8F8F8
                      FFFFFFF1F1F1FFFFFFFFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFFF7F7F7EEEE
                      EEFAFAFAFFFFFFFEFEFEEAEAEAFBFBFBFEFEFEF9F9F9FFFFFFEFEFEFF0F0F0FF
                      FFFFFBFBFBF4F4F4FFFFFFE3E3E3DFDFDFFFFFFFFCFCFCEBEBEBECECECF9F9F9
                      FFFFFF898989212121545454EDEDEDD1D1D1333333919191F3F3F3959595EAEA
                      EA626262414141EDEDEDA6A6A68C8C8CDBDBDB3E3E3E848484FFFFFFFDFDFDEB
                      EBEBECECECF9F9F9FFFFFFB3B3B36161615F5F5FD2D2D2D5D5D58E8E8EBEBEBE
                      E8E8E8A6A6A6E5E5E5919191969696CACACABEBEBEC5C5C5CACACA8E8E8EB0B0
                      B0FFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFF808080C5C5C58A8A8AA8A8A893
                      9393BBBBBB8B8B8BC3C3C3999999BCBCBC8C8C8CB4B4B4C9C9C99A9A9AC9C9C9
                      8E8E8EB7B7B77F7F7FDDDDDDFFFFFFEBEBEBECECECF9F9F9FFFFFFB3B3B3CDCD
                      CD949494B5B5B5C2C2C2B9B9B97F7F7FC0C0C0B0B0B0D8D8D8BEBEBE9F9F9FC9
                      C9C9989898BCBCBCC7C7C7C7C7C7979797D8D8D8FFFFFFEBEBEBECECECF9F9F9
                      FFFFFF838383DADADAA0A0A0A6A6A6959595E7E7E79E9E9EB3B3B3A2A2A2C2C2
                      C2313131525252C8C8C8A6A6A6D4D4D4979797D5D5D5959595C6C6C6FFFFFFEB
                      EBEBECECECF9F9F9FFFFFFB3B3B3DEDEDEBEBEBECCCCCCBBBBBBEFEFEF9C9C9C
                      ADADADB3B3B3DADADA939393959595CFCFCFA5A5A5CCCCCCC0C0C0E2E2E28F8F
                      8FC3C3C3FFFFFFEBEBEBECECECF9F9F9FFFFFF7E7E7E202020393939EBEBEB8A
                      8A8ABEBEBE8B8B8BC2C2C29D9D9DC1C1C17A7A7A8A8A8ABDBDBDA0A0A0D0D0D0
                      8C8C8CBABABA808080DBDBDBFFFFFFEBEBEBECECECF9F9F9FFFFFFB4B4B45F5F
                      5F696969E0E0E0BFBFBFBBBBBB808080C0C0C0B1B1B1DEDEDEA2A2A2A4A4A4CC
                      CCCCA0A0A0CFCFCFC3C3C3CACACA979797D7D7D7FFFFFFEBEBEBECECECF9F9F9
                      FFFFFF838383D0D0D0959595BBBBBBD8D8D83232328F8F8FF2F2F28A8A8AE9E9
                      E9666666535353E7E7E74E4E4E949494DDDDDD3C3C3C808080FFFFFFFDFDFDEB
                      EBEBECECECF9F9F9FFFFFFB3B3B3B4B4B4A3A3A3D4D4D4D5D5D58F8F8FC1C1C1
                      E5E5E5A5A5A5E4E4E48E8E8E949494E9E9E9939393D0D0D0CCCCCC8C8C8CB0B0
                      B0FFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFF7B7B7B999999717171B1B1B1FF
                      FFFFF6F6F6FFFFFFD5D5D57D7D7DF3F3F3FAFAFAFAFAFAF8F8F88D8D8DB2B2B2
                      FFFFFFF1F1F1FFFFFFFFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFFB3B3B39292
                      928E8E8ECBCBCBF9F9F9F3F3F3ECECECB6B6B6A0A0A0F8F8F8F4F4F4F5F5F5F7
                      F7F7898989AEAEAEFFFFFFDFDFDFCFCFCFFFFFFFFCFCFCEBEBEBECECECF9F9F9
                      FFFFFF9D9D9D383838979797CECECE787878CECECE838383A7A7A7B9B9B9DDDD
                      DDCBCBCBA8A8A8AFAFAFEDEDEDDDDDDDD0D0D0D8D8D8C6C6C6FEFEFEFEFEFEEB
                      EBEBECECECF9F9F9FFFFFFB3B3B38F8F8FABABABB1B1B17E7E7EC3C3C3979797
                      A9A9A9AAAAAADFDFDFBABABA9C9C9CA4A4A4ECECECE1E1E1CFCFCFD3D3D3AEAE
                      AEFFFFFFFDFDFDEBEBEBECECECF9F9F9FFFFFFFFFFFFFFFFFFFFFFFF8585855C
                      5C5C8787873A3A3AA8A8A8FFFFFFCDCDCD8E8E8E5F5F5F7D7D7DDCDCDCE5E5E5
                      B8B8B8ABABAB9B9B9BFFFFFFFEFEFEEBEBEBECECECF9F9F9FFFFFFFCFCFCF7F7
                      F7FEFEFEB7B7B78F8F8F888888939393BABABAF8F8F8C3C3C3ACACAC94949497
                      9797B0B0B0CBCBCBB8B8B8ACACACACACACFEFEFEFEFEFEEBEBEBECECECFAFAFA
                      FFFFFFCCCCCCACACACACACAC5C5C5C6767679292924B4B4B898989989898A2A2
                      A2A1A1A16D6D6D777777737373767676C2C2C2B5B5B5A2A2A2FFFFFFFEFEFEEB
                      EBEBECECECFAFAFAFFFFFFCCCCCCB1B1B1A1A1A19393939999998E8E8E9A9A9A
                      9999999494949E9E9EB9B9B9939393999999989898979797B9B9B9B5B5B5ACAC
                      ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFB9B9B988888899999962626266
                      66669191914F4F4F828282707070A2A2A2A1A1A16B6B6B7B7B7B7373736F6F6F
                      C6C6C6B5B5B5A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB4B4B48383
                      838C8C8C9A9A9A9999999090909A9A9A999999969696A1A1A1B9B9B993939399
                      99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                      FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                      A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                      EBEBECECECFAFAFAFFFFFFBABABA8D8D8D9292929999999999999090909A9A9A
                      999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                      ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFBCBCBC8D8D8D9D9D9D61616166
                      66669191914E4E4E838383777777A2A2A2A0A0A06B6B6B7A7A7A747474717171
                      C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB9B9B98B8B
                      8B9191919999999999999090909A9A9A999999969696A1A1A1B9B9B993939399
                      99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                      FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                      A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                      EBEBECECECFAFAFAFFFFFFB9B9B98B8B8B9191919999999999999090909A9A9A
                      999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                      ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFBCBCBC8D8D8D9D9D9D61616166
                      66669191914E4E4E838383777777A2A2A2A0A0A06B6B6B7A7A7A747474717171
                      C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB9B9B98B8B
                      8B9191919999999999999090909A9A9A999999969696A1A1A1B9B9B993939399
                      99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                      FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                      A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                      EBEBECECECFAFAFAFFFFFFB9B9B98B8B8B9191919999999797978F8F8F9A9A9A
                      999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                      ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFB8B8B88585859494945E5E5E60
                      60608888884141417A7A7A6E6E6E9B9B9B999999606060707070696969676767
                      C0C0C0AFAFAF999999FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB4B4B48383
                      838888889696969A9A9A979797999999999999979797A5A5A5B5B5B594949499
                      9999999999969696B5B5B5B1B1B1ACACACFEFEFEFEFEFEEBEBEBECECECFAFAFA
                      FFFFFFD8D8D8BDBDBDC4C4C4A1A1A1A5A5A5BEBEBE969696B5B5B5AFAFAFC9C9
                      C9C6C6C6A7A7A7B5B5B5AFAFAFABABABDDDDDDD2D2D2C7C7C7FFFFFFFDFDFDEB
                      EBEBECECECFAFAFAFFFFFFD4D4D4B8B8B8C0C0C0A9A9A9949494A4A4A49C9C9C
                      BCBCBCAAAAAAC5C5C5C3C3C3A5A5A5B0B0B0AAAAAAA8A8A8DADADACFCFCFC5C5
                      C5FFFFFFFDFDFDEBEBEBEBEBEBFAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEEBEBEBEBEBEBF9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCE9E9E9F3F3F3EEEEEE
                      F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
                      F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0EEEEEEEF
                      EFEFF2F2F2EDEDEDEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEF
                      EFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEF
                      EFEFEFEFEEEEEEEFEFEFF8F8F8F4F4F4F2F2F2F3F3F3F3F3F3F3F3F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F2F2F2F3F3F3F8F8F8F8F8F8F5F5F5F2F2F2F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                      F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F2F2F2F3F3F3F7F7F7}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 0
                    TabOrder = 3
                    OnClick = btnBoletoIndividualClick
                  end
                  object btnOpcoes: TcxButton
                    Left = 588
                    Top = 2
                    Width = 120
                    Height = 45
                    Align = alLeft
                    Caption = 'Op'#231#245'es [F6]'
                    DropDownMenu = pmOpcoes
                    Kind = cxbkOfficeDropDown
                    OptionsImage.Glyph.Data = {
                      36090000424D3609000000000000360000002800000018000000180000000100
                      2000000000000009000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000A47874FFA478
                      74FFA47874FFA47874FFA47874FFA47874FFA47874FFA47874FFA47874FFA478
                      74FFA47874FFA47874FFA47874FFA47874FF8C5D5CFF00000000000000000000
                      0000000000000000000000000000000000000000000000000000A47874FFECDE
                      D1FFF9F0E0FFF6EBDAFFF5EAD9FFF5E9D6FFF4E8D4FFF4E8D3FFF4E8D3FFF4E8
                      D4FFF4E8D4FFF4E8D4FFF6ECD7FFEDDFCCFF8C5D5CFF00000000000000000000
                      0000000000000000000000000000000000000000000000000000A47874FFEADB
                      D0FFF7EDDFFFF3E7D9FFF2E7D8FFF2E6D6FFF1E4D4FFF0E3D1FFF0E3D1FFF0E2
                      D0FFF0E3D0FFF0E2D0FFF2E6D2FFEADAC8FF8C5D5CFF00000000000000000000
                      0000000000000000000000000000000000000000000000000000A47874FFEBDC
                      D3FFF7EFE3FFF3EADEFFF3E9DCFFF2E8DAFFF2E6D8FFF1E5D6FFF0E4D3FFEFE3
                      D1FFEFE3D1FFF0E2D0FFF2E5D2FFEADAC8FF8C5D5CFF00000000000000000000
                      0000000000000000000000000000000000000000000000000000B48176FFECDE
                      D7FFF9F2E8FFF9DEC2FFF5C897FFF5C999FFF5C898FFF5C998FFF5C898FFF4C8
                      97FFF5C794FFF5DABDFFF1E7D4FFEADAC8FF8C5D5CFF00000000000000000000
                      0000000000000000000000000000000000000000000000000000B48176FFECE1
                      DAFFF9F3EBFFF8E4CFFFFADCC0FFF9DDC1FFF9DCC0FFF8DCBEFFF8DCBDFFF7DB
                      BCFFF7D9B8FFF3DDC4FFF1E5D3FFE9D9C7FF8C5D5CFF00000000000000000000
                      0000000000000000000000000000000000000000000000000000B48176FFEEE3
                      DCFFFAF5EEFFF6EEE2FFF5E9DCFFF5E9DBFFF4E7D9FFF5E7D8FFF5E6D6FFF3E4
                      D3FFEFE0CEFFEBDECCFFEDE2D1FFE6D8C7FF976A65FF00000000000000000000
                      0000000000000000000000000000000000000000000000000000BA8E85FFF0E6
                      E0FFFBF7F2FFF9DCBEFFF3C28CFFF1C28EFFF3C48FFFF5C48FFFF5C48FFFF1C1
                      8DFFE7B885FFDCC3A9FFD8D0C4FFDACCBEFF936863FF00000000000000000000
                      0000000000000000000000000000000000000000000000000000BA8E85FFF2E8
                      E2FFFBF7F2FFF1E8DDFFE8DBCEFFE1D5C8FFE6D9CCFFEFE1D1FFEEE0CFFFE3D3
                      C4FFCBBDAEFFB5AA9FFFB3ABA1FFBFB4A8FF8A615CFF00000000000000000000
                      0000000000000000000000000001000000020000000200000000CB9A82FFF2EA
                      E4FFF9F8F4FFE9DDD1FFD0C1B1FFC2B4A5FFCABCADFFDBCBB8FFDCCBB9FFC7B7
                      A6FFAA9B8CFF948A80FF938D86FFA0988FFF83605CFF00000000000000000000
                      00060000000B0000001000000041010101550101015500000016CB9A82FFF5ED
                      E9FFF8F9F8FF748DB7FFC0996FFFA88763FFAA8965FFB8946DFFB9956DFFA585
                      61FF557299FF4B618DFF58576FFF89837CFF6C4F4CFF000000000000000A0000
                      005B010101870202029C040404EC0B0A0AF20B0A0AF201010141DCA887FFF7F0
                      ECFFFBFBFBFF7EA2CBFF748DB7FF9E9A9FFF9D9895FF9A9591FF928E8CFF5572
                      99FF79B7D9FF73BCE3FF353C6BFF5C5968FF5B4341FF0606096E040407721616
                      16F0686868FF545454FF5B5757FF464242FF464242FF464242FFDCA887FFF8F2
                      EFFFFDFDFDFF5F6D99FFCBEFF6FF9AADC5FF9A98A0FF959392FF557299FF89D2
                      EBFF557299FF74B5DDFF62A1D0FF333766FF514252FF55699EFE4D5989FD8F8F
                      90FF545454FF545454FF5B5757FF3B3A3CFF353537FF5B5555FFE3B18EFFF9F3
                      EFFFFEFEFEFFB3B3C5FF70799AFFCBEFF6FF9FC1D5FF557299FF90DEF2FF5572
                      99FF86D9F7FF557299FF6BACDBFF558CC1FF2F3160FF2F3160FF2F3160FF8F8F
                      90FFBEBEBFFFBEBEBFFF5B5757FF524D4EFF5B5555FF5B5555FFE3B18EFFFAF3
                      EFFFFFFFFFFFFEFEFEFFB6B6C8FF7383A2FFB8ECF5FF7291B6FF557299FF89D7
                      F0FF557299FF7BCDF3FF557299FF66B5ECFF5BA9E8FF509DE5FF4690E1FF8F8F
                      90FFBABABAFFBABABAFF5B5757FF5B5757FF5F5A5AFF5F5A5AFFEDBD92FFFBF5
                      F1FFFFFFFFFFFFFFFFFFFEFEFEFFB9B9CAFF6B81A1FFA5E9F4FF6789B3FF5572
                      99FF81CEEEFF557299FF70C1F0FF66B5ECFF5BA9E8FF509DE5FF4690E1FF8F8F
                      90FFC7C8C8FFC7C8C8FF5B5757FF6B6767FF6B6767FF6B6767FFEDBD92FFFBF6
                      F2FFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFBBBBCBFF6480A1FF94E2F1FF6586
                      B0FF81CEEEFF7BCDF3FF70C1F0FF66B5ECFF5BA9E8FF509DE5FF4690E1FF8F8F
                      90FFF1F1F1FFEFEFEFFF5B5757FF767474FF767474FF767474FFEDBD92FFDCA8
                      87FFDCA887FFDCA887FFDCA887FFDCA887FFDBA786FFA5847EFF5E7EA0FFC4EB
                      F6FF86D9F7FF7BCDF3FF70C1F0FF66B5ECFF5BA9E8FF509DE5FF4690E1FF8F8F
                      90FFF1F1F1FFF1F1F1FF5B5757FF818080FF818080FF818080FF000000000000
                      0000000000000000000000000000000000000000000000000000231A17375572
                      99FFC3ECFBFFBDE6F9FF70C1F0FF66B5ECFF5BA9E8FF509DE5FF3B5D9BFF8F8F
                      90FFF1F1F1FFF1F1F1FF5B5757FF8B8B8BFF8B8B8BFF8B8B8BFF000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      00000000000B6A96C0FF679AC9FF6195C9FF5A8DC7FF556DA4FF000000128F8F
                      90FF8F8F90FF8F8F90FF5B5757FF8C8C8CFF7C7C7CFF7C7C7CFF000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      000000000000010101145B5757FF5B5757FF5B5757FF5B5757FF000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000}
                    TabOrder = 10
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                end
                object pnlDadosPedido: TPanel
                  Left = 990
                  Top = 2
                  Width = 438
                  Height = 348
                  Align = alRight
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlDadosPedido'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 2
                  object lbl18: TLabel
                    Left = 7
                    Top = 6
                    Width = 38
                    Height = 16
                    Caption = 'Pedido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl19: TLabel
                    Left = 281
                    Top = 6
                    Width = 71
                    Height = 16
                    Caption = 'Total Pedido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl20: TLabel
                    Left = 113
                    Top = 6
                    Width = 43
                    Height = 16
                    Caption = 'Volume'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl21: TLabel
                    Left = 7
                    Top = 51
                    Width = 73
                    Height = 16
                    Caption = 'Forma Pagto'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl22: TLabel
                    Left = 7
                    Top = 96
                    Width = 55
                    Height = 16
                    Caption = 'Vendedor'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl23: TLabel
                    Left = 200
                    Top = 6
                    Width = 36
                    Height = 16
                    Caption = 'Ajuste'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtCARGI_PEDIDO: TcxDBTextEdit
                    Left = 7
                    Top = 25
                    DataBinding.DataField = 'CARGI_PEDIDO'
                    DataBinding.DataSource = DMCarga.dsLISTA_CARGA_ITEM
                    Enabled = False
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 0
                    Width = 99
                  end
                  object dbedtPEV_VALOR_TOTAL: TcxDBCurrencyEdit
                    Left = 281
                    Top = 25
                    DataBinding.DataField = 'PEV_VALOR_TOTAL'
                    DataBinding.DataSource = DMCarga.dsLISTA_CARGA_ITEM
                    Enabled = False
                    ParentFont = False
                    Properties.DisplayFormat = ',0.00'
                    Properties.ReadOnly = True
                    Style.BorderColor = clWindowFrame
                    Style.BorderStyle = ebsFlat
                    Style.Color = clCream
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clBlue
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.HotTrack = True
                    Style.Shadow = False
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlue
                    TabOrder = 1
                    Width = 147
                  end
                  object dbedtPEV_VOLUME: TcxDBTextEdit
                    Left = 113
                    Top = 25
                    DataBinding.DataField = 'PEV_VOLUME'
                    DataBinding.DataSource = DMCarga.dsLISTA_CARGA_ITEM
                    Enabled = False
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 2
                    Width = 81
                  end
                  object dbedtPEV_FORMA_PAGAMENTO: TcxDBTextEdit
                    Left = 7
                    Top = 70
                    DataBinding.DataField = 'PEV_FORMA_PAGAMENTO'
                    DataBinding.DataSource = DMCarga.dsLISTA_CARGA_ITEM
                    Enabled = False
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 3
                    Width = 99
                  end
                  object dbedtFPG_DESCRICAO: TcxDBTextEdit
                    Left = 113
                    Top = 70
                    DataBinding.DataField = 'FPG_DESCRICAO'
                    DataBinding.DataSource = DMCarga.dsLISTA_CARGA_ITEM
                    Enabled = False
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 4
                    Width = 316
                  end
                  object dbedtPEV_VENDEDOR: TcxDBTextEdit
                    Left = 7
                    Top = 115
                    DataBinding.DataField = 'PEV_VENDEDOR'
                    DataBinding.DataSource = DMCarga.dsLISTA_CARGA_ITEM
                    Enabled = False
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 5
                    Width = 99
                  end
                  object dbedtVDR_FANTASIA_APELIDO: TcxDBTextEdit
                    Left = 113
                    Top = 115
                    DataBinding.DataField = 'VDR_FANTASIA_APELIDO'
                    DataBinding.DataSource = DMCarga.dsLISTA_CARGA_ITEM
                    Enabled = False
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 6
                    Width = 315
                  end
                  object dbedtPEV_AJUSTE: TcxDBTextEdit
                    Left = 200
                    Top = 25
                    DataBinding.DataField = 'PEV_AJUSTE'
                    DataBinding.DataSource = DMCarga.dsLISTA_CARGA_ITEM
                    Enabled = False
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -13
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 7
                    Width = 75
                  end
                  object pnlObservacoes: TPanel
                    AlignWithMargins = True
                    Left = 5
                    Top = 141
                    Width = 428
                    Height = 202
                    Align = alBottom
                    Anchors = [akLeft, akTop, akRight, akBottom]
                    BevelOuter = bvNone
                    Caption = 'pnlObservacoes'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ParentShowHint = False
                    ShowCaption = False
                    ShowHint = False
                    TabOrder = 8
                    object grpAlerta: TGroupBox
                      AlignWithMargins = True
                      Left = 3
                      Top = 93
                      Width = 422
                      Height = 106
                      Align = alBottom
                      Caption = '| Mensagem de alerta |'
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
                      object dbmmoPEV_MENSAGEM_ALERTA: TcxDBMemo
                        AlignWithMargins = True
                        Left = 5
                        Top = 18
                        Margins.Left = 0
                        Margins.Top = 0
                        Margins.Right = 0
                        Margins.Bottom = 0
                        Align = alClient
                        DataBinding.DataField = 'PEV_MENSAGEM_ALERTA'
                        DataBinding.DataSource = DMCarga.dsLISTA_CARGA_ITEM
                        Enabled = False
                        ParentFont = False
                        Properties.CharCase = ecUpperCase
                        Style.Font.Charset = DEFAULT_CHARSET
                        Style.Font.Color = clWindowText
                        Style.Font.Height = -13
                        Style.Font.Name = 'Tahoma'
                        Style.Font.Style = []
                        Style.TextStyle = [fsBold]
                        Style.IsFontAssigned = True
                        StyleDisabled.TextColor = clRed
                        TabOrder = 0
                        ExplicitHeight = 59
                        Height = 83
                        Width = 412
                      end
                    end
                    object grpObservacao: TGroupBox
                      Left = 0
                      Top = 0
                      Width = 428
                      Height = 90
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
                      ExplicitHeight = 75
                      object dbmmoPEV_OBSERVACAO: TcxDBMemo
                        Left = 5
                        Top = 18
                        Align = alClient
                        DataBinding.DataField = 'PEV_OBSERVACAO'
                        DataBinding.DataSource = DMCarga.dsLISTA_CARGA_ITEM
                        ParentFont = False
                        Properties.CharCase = ecUpperCase
                        Properties.ReadOnly = True
                        Style.Font.Charset = DEFAULT_CHARSET
                        Style.Font.Color = clWindowText
                        Style.Font.Height = -11
                        Style.Font.Name = 'Tahoma'
                        Style.Font.Style = []
                        Style.IsFontAssigned = True
                        TabOrder = 0
                        ExplicitHeight = 72
                        Height = 67
                        Width = 418
                      end
                    end
                  end
                end
              end
            end
            object tsProdutos: TTabSheet
              Caption = 'Produtos da Carga'
              ImageIndex = 3
              object pnlProdutosCarga: TPanel
                Left = 0
                Top = 0
                Width = 1430
                Height = 404
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Padding.Left = 3
                Padding.Right = 3
                Padding.Bottom = 3
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object Panel2: TPanel
                  Left = 5
                  Top = 347
                  Width = 1420
                  Height = 52
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlTotais'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Padding.Left = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 0
                  DesignSize = (
                    1420
                    52)
                  object Label29: TLabel
                    Left = 1071
                    Top = 3
                    Width = 61
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Peso Bruto'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 950
                  end
                  object Label30: TLabel
                    Left = 958
                    Top = 3
                    Width = 99
                    Height = 13
                    Alignment = taCenter
                    Anchors = [akTop, akRight]
                    Caption = 'Metragem C'#250'bica'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 837
                  end
                  object Label31: TLabel
                    Left = 859
                    Top = 3
                    Width = 48
                    Height = 13
                    Alignment = taCenter
                    Anchors = [akTop, akRight]
                    Caption = 'Volumes'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 738
                  end
                  object Label32: TLabel
                    Left = 1297
                    Top = 3
                    Width = 82
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Total da Carga'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 1176
                  end
                  object Label33: TLabel
                    Left = 1184
                    Top = 5
                    Width = 70
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Peso L'#237'quido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 1063
                  end
                  object btnIncluirProduto: TBitBtn
                    Left = 118
                    Top = 11
                    Width = 113
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Incluir [F2]'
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
                    TabOrder = 1
                    OnClick = btnIncluirProdutoClick
                  end
                  object btnExcluirProduto: TBitBtn
                    Left = 346
                    Top = 11
                    Width = 113
                    Height = 30
                    Anchors = [akLeft, akBottom]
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
                    TabOrder = 3
                    OnClick = btnExcluirProdutoClick
                  end
                  object btnVisualizarProduto: TBitBtn
                    Left = 4
                    Top = 11
                    Width = 113
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Visualizar [F4]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                      A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                      7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                      93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                      B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                      76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                      35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                      93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                      A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                      886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                      CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                      4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                      7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                      1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                      FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                      F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                      669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                      E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                      971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                      EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                      3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                      D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                      8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                      4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                      C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                      739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                      969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                      E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                      F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                      39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                      F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                      8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                      84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                      A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                      70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                      C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                      B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                      D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                      35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                      86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                      8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                      00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                      FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                      B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                      7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                      6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                      6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    OnClick = btnVisualizarProdutoClick
                  end
                  object btnAlterarProduto: TBitBtn
                    Left = 232
                    Top = 11
                    Width = 113
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Alterar [F3]'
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
                      FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                      6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                      A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                      F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                      7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                      C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                      A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                      D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                      C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                      F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                      75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                      A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                      2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                      DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                      BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                      FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                      53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                      8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                      6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                      9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                      E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                      A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                      FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                      3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                      00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                      A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                      FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                      41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                      865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                      EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                      73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                      FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                      6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                      00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                      BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                      FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                      E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                      62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                      F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                      6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                      FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                      8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                      00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                      CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                      FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                      EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                      533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                      FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                      A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                      FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                      A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                      00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                      BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                      F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                      8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                      BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                      96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                      00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                      F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                      6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                      028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                      D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                      B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                      00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                      F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                      856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                      00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                      94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                      C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                      0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                      89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                      0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                      9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                      CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                      00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                      C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 2
                    OnClick = btnAlterarProdutoClick
                  end
                  object cxDBCurrencyEdit1: TcxDBCurrencyEdit
                    Left = 1071
                    Top = 18
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'FC_PESO_BRUTO'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 4
                    Width = 107
                  end
                  object cxDBCurrencyEdit2: TcxDBCurrencyEdit
                    Left = 958
                    Top = 18
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'FC_METRAGEM'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 5
                    Width = 107
                  end
                  object cxDBCurrencyEdit3: TcxDBCurrencyEdit
                    Left = 859
                    Top = 18
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'FC_VOLUMES'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    Width = 93
                  end
                  object cxDBCurrencyEdit4: TcxDBCurrencyEdit
                    Left = 1296
                    Top = 18
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_VALOR_TOTAL'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 7
                    Width = 116
                  end
                  object cxDBCurrencyEdit5: TcxDBCurrencyEdit
                    Left = 1184
                    Top = 18
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'FC_PESO_LIQUIDO'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 8
                    Width = 107
                  end
                end
                object cxgrdProdutos: TcxGrid
                  Left = 5
                  Top = 2
                  Width = 1420
                  Height = 345
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxgrdProdutosDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    DataController.DataModeController.GridModeBufferCount = 50
                    DataController.DataSource = DMCarga.dsLISTA_CARGA_PRODUTO
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'CARGP_SEQUENCIA'
                        Column = cxgrdProdutosDBTableView1CARGP_SEQUENCIA
                        Sorted = True
                      end
                      item
                        Format = ',0.0000'
                        Kind = skSum
                        FieldName = 'CARGP_QUANTIDADE'
                        Column = cxgrdProdutosDBTableView1CARGP_QUANTIDADE
                      end
                      item
                        Format = ',0.0000'
                        Kind = skSum
                        FieldName = 'QTDE_PEDIDO'
                        Column = cxgrdProdutosDBTableView1QTDE_PEDIDO
                      end
                      item
                        Format = ',0.0000'
                        Kind = skSum
                        FieldName = 'FC_QTDE_RESTANTE'
                        Column = cxgrdProdutosDBTableView1FC_QTDE_RESTANTE
                      end
                      item
                        Format = ',0.0000'
                        Kind = skSum
                        FieldName = 'CARGP_VALOR_TOTAL'
                        Column = cxgrdProdutosDBTableView1CARGP_VALOR_TOTAL
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracDelayed
                    OptionsCustomize.ColumnsQuickCustomization = True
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
                    object cxgrdProdutosDBTableView1CARGP_SEQUENCIA: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_SEQUENCIA'
                      Width = 41
                    end
                    object cxgrdProdutosDBTableView1CARGP_PRODUTO: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_PRODUTO'
                      Width = 75
                    end
                    object cxgrdProdutosDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PRD_DESCRICAO'
                      Width = 354
                    end
                    object cxgrdProdutosDBTableView1CARGP_UNIDADE: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_UNIDADE'
                      Width = 61
                    end
                    object cxgrdProdutosDBTableView1CARGP_QUANTIDADE: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_QUANTIDADE'
                      Styles.Content = cxstylCor3
                      Width = 89
                    end
                    object cxgrdProdutosDBTableView1QTDE_PEDIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'QTDE_PEDIDO'
                      Styles.Content = cxstylCor3
                      Width = 87
                    end
                    object cxgrdProdutosDBTableView1FC_QTDE_RESTANTE: TcxGridDBColumn
                      DataBinding.FieldName = 'FC_QTDE_RESTANTE'
                      OnCustomDrawCell = cxgrdProdutosDBTableView1FC_QTDE_RESTANTECustomDrawCell
                      Width = 89
                    end
                    object cxgrdProdutosDBTableView1CARGP_VALOR_UNITARIO: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_VALOR_UNITARIO'
                      Styles.Content = cxstylCor3
                      Width = 89
                    end
                    object cxgrdProdutosDBTableView1CARGP_VALOR_TOTAL: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_VALOR_TOTAL'
                      Styles.Content = cxstylCor3
                      Width = 93
                    end
                    object cxgrdProdutosDBTableView1CARGP_VOLUMES: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_VOLUMES'
                      Width = 56
                    end
                    object cxgrdProdutosDBTableView1CARGP_METRAGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_METRAGEM'
                      Width = 73
                    end
                    object cxgrdProdutosDBTableView1CARGP_PESO_BRUTO: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_PESO_BRUTO'
                      Width = 80
                    end
                    object cxgrdProdutosDBTableView1CARGP_PESO_LIQUIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_PESO_LIQUIDO'
                      Width = 77
                    end
                  end
                  object cxgrdProdutosLevel1: TcxGridLevel
                    GridView = cxgrdProdutosDBTableView1
                  end
                end
              end
            end
            object tsNotasFiscais: TTabSheet
              Caption = 'Notas Fiscais da Carga'
              ImageIndex = 1
              object pnlNotasFiscais: TPanel
                Left = 0
                Top = 0
                Width = 1430
                Height = 404
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                ParentBackground = False
                TabOrder = 0
                object cxgrdNotasFiscais: TcxGrid
                  Left = 2
                  Top = 51
                  Width = 1426
                  Height = 256
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = '3'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  object cxgrdbtblvw1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    OnFocusedRecordChanged = cxgrdbtblvw1FocusedRecordChanged
                    DataController.DataSource = DMCarga.dsLISTA_NOTA_FISCAL
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'NF_SELECIONADO'
                        Column = cxgrdbtblvw1NF_SELECIONADO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'NF_VALOR_TOTAL'
                        Column = cxgrdbclmncxgrdbtblvw1NF_VALOR_TOTAL
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.Visible = True
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Inserting = False
                    OptionsView.Footer = True
                    OptionsView.GroupByBox = False
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    object cxgrdbtblvw1NF_SELECIONADO: TcxGridDBColumn
                      DataBinding.FieldName = 'NF_SELECIONADO'
                      PropertiesClassName = 'TcxCheckBoxProperties'
                      Properties.ImmediatePost = True
                      Properties.NullStyle = nssUnchecked
                      Properties.ValueChecked = 'S'
                      Properties.ValueUnchecked = 'N'
                      Width = 37
                    end
                    object cxgrdbclmncxgrdbtblvw1NF_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'NF_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'DIGITADA'
                          ImageIndex = 0
                          Value = 'D'
                        end
                        item
                          Description = 'TRANSMITIDA'
                          ImageIndex = 1
                          Value = 'T'
                        end
                        item
                          Description = 'CANCELADA'
                          ImageIndex = 2
                          Value = 'C'
                        end
                        item
                          Description = 'PENDENTE DE RETORNO'
                          ImageIndex = 6
                          Value = 'P'
                        end
                        item
                          Description = 'ENVIADA EMAIL'
                          ImageIndex = 4
                          Value = 'E'
                        end
                        item
                          Description = 'GERADA'
                          ImageIndex = 5
                          Value = 'G'
                        end
                        item
                          Description = 'ASSINADA'
                          ImageIndex = 6
                          Value = 'A'
                        end
                        item
                          Description = 'VALIDADA'
                          ImageIndex = 6
                          Value = 'V'
                        end>
                      Properties.ShowDescriptions = False
                      Options.Editing = False
                      Width = 44
                    end
                    object cxgrdbclmncxgrdbtblvw1NF_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'NF_ID'
                      Options.Editing = False
                      Width = 57
                    end
                    object cxgrdbclmncxgrdbtblvw1NF_MODELO: TcxGridDBColumn
                      DataBinding.FieldName = 'NF_MODELO'
                      Options.Editing = False
                      Width = 51
                    end
                    object cxgrdbclmncxgrdbtblvw1NF_SERIE: TcxGridDBColumn
                      DataBinding.FieldName = 'NF_SERIE'
                      Options.Editing = False
                    end
                    object cxgrdbclmncxgrdbtblvw1NF_NUMERO: TcxGridDBColumn
                      DataBinding.FieldName = 'NF_NUMERO'
                      Options.Editing = False
                      Width = 80
                    end
                    object cxgrdbclmncxgrdbtblvw1NF_PEDIDO_VENDA: TcxGridDBColumn
                      DataBinding.FieldName = 'NF_PEDIDO_VENDA'
                      Options.Editing = False
                      Width = 85
                    end
                    object cxgrdbclmncxgrdbtblvw1NF_VALOR_TOTAL: TcxGridDBColumn
                      DataBinding.FieldName = 'NF_VALOR_TOTAL'
                      Options.Editing = False
                      Styles.Content = cxstylCor3
                      Width = 93
                    end
                    object cxgrdbclmncxgrdbtblvw1NOP_DESCRICAO_NF: TcxGridDBColumn
                      DataBinding.FieldName = 'NOP_DESCRICAO_NF'
                      GroupSummaryAlignment = taCenter
                      Options.Editing = False
                      Width = 145
                    end
                    object cxgrdbclmncxgrdbtblvw1NFE_COD_RETORNO: TcxGridDBColumn
                      DataBinding.FieldName = 'NFE_COD_RETORNO'
                      Options.Editing = False
                      Width = 56
                    end
                    object cxgrdbclmncxgrdbtblvw1NFE_MSG_RETORNO: TcxGridDBColumn
                      DataBinding.FieldName = 'NFE_MSG_RETORNO'
                      Options.Editing = False
                      Width = 271
                    end
                    object cxgrdbclmncxgrdbtblvw1NF_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'NF_CLIENTE'
                      Options.Editing = False
                      Width = 63
                    end
                    object cxgrdbclmncxgrdbtblvw1CLI_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                      Options.Editing = False
                      Width = 270
                    end
                    object cxgrdbclmncxgrdbtblvw1NF_VOLUME: TcxGridDBColumn
                      DataBinding.FieldName = 'NF_VOLUME'
                      Options.Editing = False
                    end
                    object cxgrdbclmncxgrdbtblvw1NFE_FORMA_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'NFE_FORMA_EMISSAO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Alignment.Horz = taCenter
                      Properties.Items = <
                        item
                          Description = 'NORMAL'
                          ImageIndex = 0
                          Value = '1'
                        end
                        item
                          Description = 'CONTIG'#202'NCIA'
                          Value = '2'
                        end
                        item
                          Description = 'SCAN'
                          Value = '3'
                        end
                        item
                          Description = 'DPEC'
                          Value = '4'
                        end
                        item
                          Description = 'FS-DA'
                          Value = '5'
                        end
                        item
                          Description = 'SVC-AN'
                          Value = '6'
                        end>
                      Properties.PopupAlignment = taCenter
                      Options.Editing = False
                      Width = 103
                    end
                    object cxgrdbclmncxgrdbtblvw1NFE_CHAVE_ACESSO: TcxGridDBColumn
                      DataBinding.FieldName = 'NFE_CHAVE_ACESSO'
                      Options.Editing = False
                      Width = 193
                    end
                    object cxgrdbtblvw1CLI_EMAIL: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_EMAIL'
                    end
                  end
                  object cxgrdlvl2: TcxGridLevel
                    GridView = cxgrdbtblvw1
                  end
                end
                object pnl2: TPanel
                  Left = 2
                  Top = 307
                  Width = 1426
                  Height = 39
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlTotais'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Padding.Left = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 1
                  object btnTransmitir: TBitBtn
                    AlignWithMargins = True
                    Left = 6
                    Top = 3
                    Width = 123
                    Height = 30
                    Margins.Left = 1
                    Margins.Top = 1
                    Margins.Right = 1
                    Margins.Bottom = 1
                    Align = alLeft
                    Caption = 'Transmitir [F9]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8E5D
                      598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E5D598E
                      5D59FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F
                      9F9F9F9F9F9F9F9E9E9EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF93635BFFE9CEFFE1BDFFDDB5FFD9ACFFD5A5
                      FFD39DFFCF98FFCB91FFCA8EFFC78780504BFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1E2E2E2DDDDDDDB
                      DBDBD9D9D9D6D6D6D4D4D4D2D2D2D1D1D1CFCFCFCDCDCD969696FF00FFFF00FF
                      FF00FFFF00FFFF00FF484A4B484A4B484A4B484A4BFF00FFFF00FFFF00FF9363
                      5BFFEFDCFFE7CBFFE3C2FFE0BBFFDCB2FFD8ABFFD4A1FFD09CFFCE95FFCA8E80
                      504BFF00FFFF00FFFF00FFFF00FFFF00FF979797979797979797979797FF00FF
                      FF00FFFF00FFA1A1A1E6E6E6E2E2E2DFDFDFDDDDDDDBDBDBD8D8D8D6D6D6D4D4
                      D4D1D1D1D0D0D0969696FF00FFFF00FFFF00FFFF00FF484A4B5555587D797E4C
                      4E4F818281484A4B484A4B484A4B97665DFFF4E9FFEED9FFE9D0FFE6C7FFE2BF
                      FFDDB6FFDAB0FFD7A6FFD39FFFCF9880504BFF00FFFF00FFFF00FFFF00FF9797
                      97A0A0A0B9B9B99A9A9ABCBCBC979797979797979797A3A3A3E9E9E9E5E5E5E3
                      E3E3E0E0E0DEDEDEDBDBDBD9D9D9D7D7D7D5D5D5D3D3D3969696FF00FFFF00FF
                      FF00FF484A4B6B696C5757598382844C4E4F9283908B788A868381797A759D6A
                      5FFFFAF3FFF3E5FFF0DEFFEBD5FFE9CCFFE5C5FFE0BBFFDDB5FFD8ABFFD5A580
                      504BFF00FFFF00FFFF00FF979797ADADADA1A1A1BDBDBD9A9A9AC2C2C2BCBCBC
                      BDBDBDB6B6B6A5A5A5EBEBEBE9E9E9E7E7E7E4E4E4E2E2E2E0E0E0DDDDDDDBDB
                      DBD9D9D9D6D6D6969696FF00FFFF00FF484A4B8B888CA4A0A44F50528E898F4C
                      4E4F58905A418946606B76686C81A77462FFFEFCFFF8F0FFF6E9FFF2E1FFEEDA
                      FFEAD1FFE7CBFFE3C2FFDEB8FFDAB080504BFF00FFFF00FF979797C2C2C2D0D0
                      D09C9C9CC2C2C29A9A9AB3B3B3A8A8A8AEAEAEB3B3B3A7A7A7EBEBEBEBEBEBE9
                      E9E9E8E8E8E6E6E6E3E3E3E1E1E1DFDFDFDCDCDCDADADA969696FF00FF484A4B
                      8F8B90D1CAD1928F93505253938E954C4E4F45964914961C4663665D5086A774
                      62FFFFFFFFFDF9FFFAF3FFF8EFFFF4E7FFF0DEFFEED7FFE9CEFFE5C6FFE1BD80
                      504BFF00FF979797C4C4C4E9E9E9C5C5C59C9C9CC6C6C69A9A9AAEAEAE9A9A9A
                      9F9F9FADADADABABABEBEBEBEBEBEBEBEBEBEBEBEBE9E9E9E7E7E7E4E4E4E2E2
                      E2E0E0E0DDDDDD969696484A4B8F8B90D1CAD1BDB7BD928F935153549692974C
                      4D4E8C838B5873722651790F42871E4F8B2762A74A7AB097B3D1FBFAF6FFFAF3
                      FFF6EBFFF3E3FFEFDCFFEBD3FFE7CB80504B979797C4C4C4E9E9E9DDDDDDC6C6
                      C69D9D9DC8C8C89A9A9AC0C0C0AAAAAA9999999393939B9B9BA8A8A8B8B8B8DA
                      DADAEBEBEBEBEBEBEAEAEAE8E8E8E6E6E6E4E4E4E2E2E2969696484A4BD5CFD5
                      BDB7BDBDB7BD929193073A80204E864B4D4E35588007418C0F5EBB187EE51E89
                      F21985F31276E60956B53A6CA5E1E9EEFFFBF5FFF8EFFFF4E7FFF2E1FFEED980
                      504B979797EBEBEBDDDDDDDEDEDEC6C6C68C8C8C9A9A9A999999A1A1A1909090
                      A2A2A2B2B2B2B8B8B8B7B7B7AFAFAF9D9D9DAFAFAFE3E3E3EBEBEBEBEBEBE9E9
                      E9E7E7E7E5E5E5969696484A4BC9C2C9BDB7BDBDB7BD939096073B8203419A08
                      3A7E094CA11679E12492FA2691F21974CE115FB7115FB70C60C50752B62860A0
                      E5EDF3FFFDF9F7F0EBE2D9CFE2D9CF7B4D49979797E4E4E4DEDEDEDEDEDEC7C7
                      C78D8D8D9191918C8C8C979797B0B0B0BEBEBEBDBDBDADADADA2A2A2A2A2A2A3
                      A3A39C9C9CA6A6A6E5E5E5EBEBEBE8E8E8DBDBDBDADADA949494484A4BCEC7CC
                      C0B8C0BDB7BD928F93073B820A6CE70962D1157DED2492FA2893EE0E509D2248
                      7A88A7CAC4D4E588A7CA275EA30540914C79ADFFFFFFEAE9E6B4B3B2B6B1AB75
                      4945979797E7E7E7DFDFDFDEDEDEC6C6C68D8D8DABABABA5A5A5B3B3B3BCBCBC
                      BCBCBC999999989898D3D3D3EDEDEDD3D3D3A6A6A6909090B8B8B8EBEBEBE3E3
                      E3C6C6C6C4C4C4909090484A4BD1CAD1C2BCC2C0B8C0918F93073B820A6CE70D
                      75EF1881EF2691F20F56A42E517AD39A73FFFFFFFFFFFFFFFFFFF5F6F97398C1
                      053A82FFFFFF9C6458A0675BA0675B955C4B979797E9E9E9E1E1E1DFDFDFC6C6
                      C68C8C8CABABABAFAFAFB5B5B5BBBBBB9C9C9C9D9D9DBABABAEBEBEBEBEBEBEB
                      EBEBEBEBEBCACACA8C8C8CEBEBEBA2A2A2A5A5A5A5A5A59C9C9C484A4BD5CFD5
                      C5BFC5C2BCC2939096073B820A6CE70D72EB1985F31A78D406397F747679D89F
                      75FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF97B3D1FFFFFFA0675BFEB04AE98B2DE9
                      8B2D979797EBEBEBE2E2E2E1E1E1C7C7C78C8C8CABABABAEAEAEB6B6B6AFAFAF
                      8B8B8BB5B5B5BDBDBDEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBDADADAEBEBEBA5A5
                      A5B9B9B9AAAAAAA7A7A7484A4BD9D5D9CAC5CBC7C0C6969298073B820A6CE70A
                      72F2147EF21E89F21466BB0B3E81AE8A79FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFA0675BE0A66FDA9863FF00FF979797EEEEEEE5E5E5E3E3E3C8C8
                      C88C8C8CABABABAFAFAFB4B4B4B9B9B9A5A5A58E8E8EAEAEAEEBEBEBEBEBEBEB
                      EBEBEBEBEBEBEBEBEBEBEBEBEBEBA5A5A5BEBEBEB8B8B8FF00FF484A4BE1DAE0
                      CECBCDC7C0C6979699073B82034BB60752B60951AB0C4FA30C4C990B40844B62
                      7DCF916DD1926DD1926DD1926DD1926DD1926DAE8A79A0675BD39A73FF00FFFF
                      00FF979797F1F1F1E8E8E8E3E3E3C9C9C98C8C8C9999999C9C9C9A9A9A999999
                      979797909090949494B8B8B8B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B8B8B8A5A5
                      A5BCBCBCFF00FFFF00FF484A4BE6E2E6D4CFD3E1DAE09895980F3F7A194A891A
                      3F6B48678A686C816C72777979798E8E8F838484484A4BFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797F6F6F6EBEBEBF1F1F1C9C9
                      C98F8F8F9898988F8F8FACACACB2B2B2B2B2B2B7B7B7C4C4C4BDBDBD979797FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF484A4BEEEBEE
                      EBE9EBC6C5C7A09EA1555758A4A5A73B3D3E8283838989898E8E8F8989899393
                      93828383484A4BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF979797FAFAFAF8F8F8E5E5E5CECECEA0A0A0D2D2D28D8D8DBDBDBDC0C0C0
                      C4C4C4C0C0C0C7C7C7BDBDBD979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF484A4BEEEDEFB4B3B29C999CA09EA1525455EBEBED6F
                      7373595B5A4B4C4C5758596C6C6D9291938E8E8F484A4BFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797FAFAFADADADACCCCCCCECE
                      CE9E9E9EF9F9F9B2B2B2A3A3A3989898A1A1A1AFAFAFC6C6C6C4C4C4979797FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF484A4BEEEBEE
                      818182D5D1D4CFCFD060636470727278797B8A8E8CACABACA0A0A37475765758
                      594F4F51484A4BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF979797F9F9F9BCBCBCECECECEAEAEAA8A8A8B2B2B2B7B7B7C2C2C2D5D5D5
                      D0D0D0B4B4B4A1A1A19C9C9C979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF484A4BFBFBFCCECBCDFEFEFEE3E3E6BAB8BC98959888
                      868978797B727373666968656869969899969899484A4BFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797FFFFFFE8E8E8FFFFFFF6F6
                      F6DEDEDEC9C9C9C0C0C0B7B7B7B2B2B2ABABABABABABC9C9C9C9C9C9979797FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF484A4BFFFFFF
                      FBFBFCEEEEF1EEEEF1E7E6E9D9D5D9C4C0C4ACABAC969297888388968E928881
                      83484A4BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF979797FFFFFFFFFFFFFBFBFBFBFBFBF7F7F7EEEEEEE2E2E2D5D5D5C7C7C7
                      BFBFBFC6C6C6BEBEBE979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF484A4BFFFFFFFFFFFFF5F6F9F8F7FBEEEDEFE3E3E6D1
                      CFD4C2BFC4C1BBC1A79FA5484A4B484A4BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797FFFFFFFFFFFFFFFFFFFFFF
                      FFFBFBFBF5F5F5EBEBEBE2E2E2E0E0E0D0D0D0979797979797FF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF484A4B
                      484A4BFFFFFFFFFFFFFFFFFFF0EFF3E6E2E6CAC5CB484A4B484A4BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF979797979797FFFFFFFFFFFFFFFFFFFCFCFCF5F5F5E5E5E5979797
                      979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4C4E4F484A4B484A4B484A4B48
                      4A4B484A4BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9A9A9A9797
                      97979797979797979797979797FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 0
                    OnClick = btnTransmitirClick
                  end
                  object btnVisualizarNF: TBitBtn
                    AlignWithMargins = True
                    Left = 537
                    Top = 3
                    Width = 130
                    Height = 30
                    Margins.Left = 1
                    Margins.Top = 1
                    Margins.Right = 1
                    Margins.Bottom = 1
                    Align = alLeft
                    Caption = 'Visualizar [F4]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                      A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                      7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                      93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                      B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                      76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                      35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                      93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                      A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                      886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                      CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                      4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                      7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                      1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                      FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                      F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                      669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                      E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                      971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                      EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                      3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                      D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                      8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                      4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                      C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                      739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                      969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                      E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                      F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                      39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                      F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                      8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                      84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                      A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                      70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                      C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                      B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                      D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                      35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                      86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                      8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                      00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                      FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                      B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                      7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                      6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                      6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    TabOrder = 4
                    OnClick = btnVisualizarNFClick
                  end
                  object btnAlterarNF: TBitBtn
                    AlignWithMargins = True
                    Left = 669
                    Top = 3
                    Width = 130
                    Height = 30
                    Margins.Left = 1
                    Margins.Top = 1
                    Margins.Right = 1
                    Margins.Bottom = 1
                    Align = alLeft
                    Caption = 'Alterar [F3]'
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
                      FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                      6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                      A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                      F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                      7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                      C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                      A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                      D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                      C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                      F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                      75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                      A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                      2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                      DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                      BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                      FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                      53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                      8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                      6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                      9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                      E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                      A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                      FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                      3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                      00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                      A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                      FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                      41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                      865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                      EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                      73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                      FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                      6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                      00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                      BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                      FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                      E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                      62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                      F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                      6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                      FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                      8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                      00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                      CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                      FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                      EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                      533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                      FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                      A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                      FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                      A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                      00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                      BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                      F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                      8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                      BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                      96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                      00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                      F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                      6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                      028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                      D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                      B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                      00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                      F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                      856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                      00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                      94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                      C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                      0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                      89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                      0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                      9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                      CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                      00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                      C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 5
                    OnClick = btnAlterarNFClick
                  end
                  object btnImprimir: TBitBtn
                    AlignWithMargins = True
                    Left = 131
                    Top = 3
                    Width = 135
                    Height = 30
                    Margins.Left = 1
                    Margins.Top = 1
                    Margins.Right = 1
                    Margins.Bottom = 1
                    Align = alLeft
                    Caption = 'Imprimir [F8]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF817E7FABA9AA8682826F6C6DFF00FFFF00
                      FF7F7D7EB6B6B6C2C1C19A9797807D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF979797BCBCBC9B9B9B
                      878787FF00FFFF00FF969696C6C6C6CFCFCFADADAD969696FF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF817E7FA4A1A3EB
                      EAEAF0EFEF9591918682822A292A2D2C2D535152817F7FAAA9A9CFCECED7D7D7
                      BAB7B78C898AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF979797B6B6B6EFEFEFF3F3F3A8A8A8A4A4A45E5E5E616161808080A2A2A2BD
                      BDBDD9D9D9E0E0E0C8C8C8A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF807E7F938F90DAD9D9FFFEFEFBFAFAEAE9E9918F8F8784841E1D1F0707
                      080D0D0E1717182E2D2E524F51828080B5B4B4D9D8D8C7C6C67D7879FF00FFFF
                      00FFFF00FFFF00FFFF00FF979797A7A7A7E2E2E2FEFEFEFBFBFBEEEEEEA6A6A6
                      A5A5A55151513030303A3A3A4949496262627F7F7FA2A2A2C4C4C4E1E1E1D3D3
                      D3939393FF00FFFF00FFFF00FFFF00FF828081CCC9C9FBFAFAFAF8F8F6F4F4FA
                      F8F8E0DDDE8C89898C89896665663A393A1E1D1F0F0F0F0A0A0A0C0C0D161618
                      2D2C2D585455787676FF00FFFF00FFFF00FFFF00FFFF00FF999999D6D6D6FBFB
                      FBFAFAFAF7F7F7FAFAFAE6E6E6A1A1A1A9A9A98E8E8E6C6C6C5151513C3C3C34
                      34343939394848486161618383839C9C9CFF00FFFF00FFFF00FF757072B4B0B0
                      F3F0F0F8F6F6F0EFEFF0EFEFDAD9D9A5A4A4807E7F6F6C6D737070827F808F8A
                      8C8886866D6C6C45444526252611111209090A181718706D6EFF00FFFF00FFFF
                      00FF8C8C8CC2C2C2F5F5F5F9F9F9F3F3F3F3F3F3E2E2E2B7B7B7979797878787
                      8B8B8B989898AAAAAAA6A6A69494947575755A5A5A4040403333334949499595
                      95FF00FFFF00FFFF00FF757072E5E5E5EBEBEBE7E5E5CECCCC9C98987E797A90
                      8E8EB7B6B68E8A8A797676726E6F6E6A6C726F6F7E797A8A88878A8888787677
                      4F4E4F373738726F6FFF00FFFF00FFFF00FF8C8C8CEBEBEBF0F0F0ECECECD8D8
                      D8AEAEAE949494A5A5A5C6C6C6A2A2A29090908989898686868A8A8A949494A7
                      A7A7A8A8A89C9C9C7D7D7D6B6B6B979797FF00FFFF00FFFF00FF757072D4D3D3
                      C2C1C1918F8F7A7778918F8FBBBABBC9CBC9D1CFCFD8D7D7BDBBBBA7A4A4918F
                      8F827F80767273706D6E6F6C6D7875758681818C8989787676FF00FFFF00FFFF
                      00FF8C8C8CDDDDDDCFCFCFA6A6A6919191A6A6A6C9C9C9D6D6D6DBDBDBE0E0E0
                      CBCBCBB8B8B8A6A6A69898988D8D8D8888888787878F8F8F9B9B9BA1A1A19090
                      90FF00FFFF00FFFF00FF7570728784867A7878939191B7B7B7C4C6C6C0C0C0BA
                      BABADEDDDDF3F0F0EFEFEFE7E5E5D7D4D4C1C0C0ADABAB9A97978A88887D7979
                      737070706D6E6C6869FF00FFFF00FFFF00FF8C8C8C9D9D9D929292A8A8A8C7C7
                      C7D2D2D2CECECEC9C9C9E5E5E5F5F5F5F3F3F3ECECECDFDFDFCECECEBEBEBEAD
                      ADADA0A0A09393938B8B8B888888848484FF00FFFF00FFFF00FF757072959193
                      BAB7B7C1C1C1BCBCBCBBBBBBB6B6B6CFCFCFF0EFEFA19EA0A395A0B4B0B1CCCB
                      CBD8D8D8D9D9D9CECECEC0C0C0B0AFAFA09E9E959191797677FF00FFFF00FFFF
                      00FF8C8C8CA8A8A8C8C8C8CFCFCFCBCBCBCACACAC6C6C6DADADAF3F3F3B3B3B3
                      B0B0B0C2C2C2D7D7D7E1E1E1E2E2E2D9D9D9CECECEC0C0C0B3B3B3A8A8A89090
                      90FF00FFFF00FFFF00FF757072BBBBBBBDBDBDBBBBBBBBBBBBB7B7B7CBCBCBF0
                      EFEF9A95978187804B9C4F878C86817D7F848282959393A9A7A7BDBCBCC4C4C4
                      C4C4C4C1C1C1828181FF00FFFF00FFFF00FF8C8C8CCACACACCCCCCCACACACACA
                      CAC7C7C7D7D7D7F3F3F3ACACAC9B9B9B8B8B8BA0A0A09797979B9B9BA9A9A9BA
                      BABACBCBCBD1D1D1D1D1D1CFCFCF999999FF00FFFF00FFFF00FFFF00FF989697
                      C2C2C2BDC0C0C0C0C0D4D4D4DAD9D98E8A8A969395E9E9E7B7E7BADDE2DDD7D3
                      D4F69A829C989A8886867D7879827F809693939693958C8889FF00FFFF00FFFF
                      00FFFF00FFACACACD0D0D0CDCDCDCDCDCDDDDDDDE1E1E1A1A1A1AAAAAAEDEDED
                      DADADAE7E7E7DEDEDEC9C9C9AEAEAE9E9E9E939393989898AAAAAAAAAAAAA1A1
                      A1FF00FFFF00FFFF00FFFF00FFFF00FF8A8889A9A7A7BBBABAA3A0A0817F7FAB
                      A9A9F0EFEFF0EFEFF0E9EFE3E0E0DDDADAD9D9D9D8D8D8CECECEC0C0C0000000
                      000000000000000000000000FF00FFFF00FFFF00FFFF00FF9F9F9FB9B9B9C7C7
                      C7B3B3B3969696BABABAF2F2F2F2F2F2F0F0F0E7E7E7E3E3E3E1E1E1E1E1E1D9
                      D9D9CECECE3E3E3E3E3E3E3E3E3E3E3E3E3E3E3EFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF706D6E939191C4C4C4ADADAD808181A7A7A7C6C4C4D4D3D3D8D7
                      D7D4D4D4D1D1D1D3D3D3CBCBCB0000007875760008E1FF00FF000000FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF858585A4A4A4CDCDCDBBBBBB959595B7B7B7
                      CFCFCFDBDBDBDEDEDEDCDCDCDBDBDBDCDCDCD7D7D7484848A5A5A5949494FF00
                      FF535353FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868284EFF0F0F0EFEECE
                      C9C7959191919393A0A4A5B7BCBDBABDBDBDC0C0BDBDBDA3A1A3807E7F000003
                      0007E1FF00FF0008E1000161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9696
                      96EDEDEDECECECCFCFCFA2A2A2A2A2A2B1B1B1C4C4C4C6C6C6CACACACACACAB4
                      B4B4969696595959949494FF00FF949494666666FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFE2C0BDFFDACEFFD3C1FEC9B7F6C6B6EFC4B6E7C4BBDEC7
                      C1D4CCC9C2C2C2A5A4A5FF00FF000000FF00FFFF00FFFF00FF0004D6FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFD1D1D1E2E2E2DCDCDCD7D7D7D5D5D5
                      D2D2D2D2D2D2D2D2D2D3D3D3CCCCCCB5B5B5FF00FF575757FF00FFFF00FFFF00
                      FF919191FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD3A09CFFD7C6FF
                      CCBAFFC1AFFFB7A1FFAF95FFA78EFFA488FB9C81DDB5B0FF00FFFF00FF000000
                      0000000000000000000002510004E0FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFBBBBBBDBDBDBD5D5D5CFCFCFCBCBCBC5C5C5C4C4C4C3C3C3C1C1C1CDCDCDFF
                      00FFFF00FF3E3E3E4444443E3E3E4242425D5D5D808080FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFD4A19CFFDDCCFFCCBAFFC1AFFFBAA4FEB098FEA98FFFA0
                      84F49078FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000C000
                      02E1FF00FFFF00FFFF00FFFF00FFFF00FFBABABADBDBDBD2D2D2CCCCCCC8C8C8
                      C3C3C3C0C0C0BEBEBEB8B8B8FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF747474818181FF00FFFF00FFFF00FFFF00FFFF00FFDEADA5FFDDCCFF
                      CCBAFFC1AFFFBAA4FEB098FEA98FFFA186E58976FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFC1C1C1D9D9D9D0D0D0CACACAC6C6C6C0C0C0BEBEBEBDBDBDB0B0B0FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFD8ABA5FFD9C9FFCCBAFFC1AFFFBAA4FEB098FEA98FFFA1
                      86F69A82FF00FFFF00FFFF00FF000000000000000000000000000000FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFBDBDBDD7D7D7CFCFCFC9C9C9C4C4C4
                      BFBFBFBDBDBDBDBDBDBCBCBCFF00FFFF00FFFF00FF3D3D3D3E3E3E3E3E3E3E3E
                      3E3E3E3EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFD7C6FF
                      CCBAFFC1AFFFBAA4FEB098FFA98FF69A82F69A82FF00FFFF00FFFF00FF000000
                      FF00FF0008E1FF00FF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFBCBCBCD6D6D6CFCFCFC9C9C9C5C5C5C0C0C0BFBFBFB9B9B9BDBDBDFF00FFFF
                      00FFFF00FF474747FF00FF939393FF00FF535353FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFD7A7A1FFE7D9FFD7C6FFCCBAFFC1AFFEBAA4FEB198FFAB90F69A
                      82FF00FFFF00FFFF00FFFF00FF0000030007E1FF00FF0008E1000264FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFBEBEBEE0E0E0D7D7D7D0D0D0CACACAC5C5C5
                      C1C1C1C1C1C1BBBBBBFF00FFFF00FFFF00FFFF00FF595959939393FF00FF9393
                      93656565FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFD8ABA5FFEBDDFFDDCCFF
                      D4C0FFC9B5FFC0A9FFB79EE79684F69A82FF00FFFF00FFFF00FFFF00FF000000
                      FF00FFFF00FFFF00FF0004D6FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1
                      C1E4E4E4DBDBDBD4D4D4D0D0D0CBCBCBC7C7C7B5B5B5BEBEBEFF00FFFF00FFFF
                      00FFFF00FF575757FF00FFFF00FFFF00FF909090FF00FFFF00FFFF00FFFF00FF
                      FF00FFC08886D8ABA5D7A49ED7A198D79D93D7978FD79589D38C82F69A82FF00
                      FFFF00FFFF00FFFF00FFFF00FF0000000000000000000000000002510004E0FF
                      00FFFF00FFFF00FFFF00FFAFAFAFC3C3C3BDBDBDB9B9B9B6B6B6B4B4B4B2B2B2
                      AEAEAEBEBEBEFF00FFFF00FFFF00FFFF00FFFF00FF3F3F3F4444443E3E3E4242
                      425D5D5D808080FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF0000C00002E1FF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF747474818181}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 1
                    OnClick = btnImprimirClick
                  end
                  object btnNFe: TBitBtn
                    AlignWithMargins = True
                    Left = 801
                    Top = 3
                    Width = 130
                    Height = 30
                    Margins.Left = 1
                    Margins.Top = 1
                    Margins.Right = 1
                    Margins.Bottom = 1
                    Align = alLeft
                    Caption = 'NFe [F7]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      0E070000424D0E0700000000000036040000280000001A0000001A0000000100
                      080000000000D8020000F92D0000F92D000000010000FC000000FFFFFF00F5FF
                      FF00FFFCF800CCFFFF00D7FCFD00FFF8F700A0FFFF00B2FCFF00F6F7F800C9FA
                      F700F7F6F200FFF5F0007BFEF400FFF2EE00FCEBFF00FFF2E800F1EFEF00E6EC
                      EF00FFEFDB00E6F0DD00F4EAEB00F5E8E600FFEBD800FFE8E0002AF4FF00FFED
                      C800E7E6E500DCECD1007FE7FF00D9E6E400CEDFFD009FE4FF00FFE8D000FFE5
                      D400A1E0FF00F0E5D1008EE7EB00B5DFF70066E5FF004AE8FD0067E3FF00D7E8
                      C900FFE5C50095DDFF00B9E0E700C9E7CB00C8DEE700D6DEE500F0DDDD001DE9
                      F900DCDDDE00E5DEDB00F7DCDA00FFDECE00C8E0D800FFE0BE00E0D6EC00DADD
                      D500A6DBED00FFDCC500E6DCCE004DDCFC0078DCEE00F0DCC700EED7D200F3D9
                      C700FFDEB600E9D7D000F2DBBB00D6D6D400DDDBBF004FDDEB00DFD7CF00CBD4
                      DB005BD5FE00FFD6BC002DE8C600FFD6B60066D9E100F6D5BD00B4D4D900E7DB
                      B000C2D7C500C6DDAF00FFD6AE004AD7EA00F8D2B5003DD4EE0085DBBA00CBD1
                      BC00F3D2AD00CCCCCC00C7D8A300FFD0AD00E0CAC800D7DC8F00F8CBB800BFD8
                      A20070D0D400F5D2A000F8CEA500FFCCA500D6C9BE00B7D4A40047CEDC00F6C9
                      B400BAD69D00C7C6C50083CCC200E6C8A800E7C1BA00F2C4AE00CCCC9900D8C6
                      AB00EDC6A40084C1D800B6D09700B1C8AD00FFC59800BEBFBD00F5BABC00EDBC
                      B100C1BCBE0093BCCB00EBB9B000DAC09400BFC97F00B4C19C00ECB6AE00BDC5
                      8D00B8B6B600E7B4AC00DEB1B70056C0A700DEB1AD00A1C57900E8B1A500E6AC
                      B1003EBBAF00CDBD7800D3ACB000B2B0AD00E2B0980017BDAC00DFAAA700ECAE
                      9200AFADA900AFBE6C00D3B08D00CFB3830074B1A30074C16800A4A8AC00CAB0
                      850095BD6900C5B27E00AAAC9300C5A993002BBB8D0084BE6400C2AD8300CCA6
                      9400DBA29900BBB36B00B2A59B00C7A68B008FB95900A6B45E0025AE9D00B0A0
                      9300AAAA6900CC99990078B651004BAD7A00BD9E85009CB34800B1A471009999
                      990095B04900A5A36C00AC988800B498830064A6700092A563008F949A009790
                      960079AC410056A85100AD907F00B89273009F90840076AA3A0073A44C0081A7
                      3D0078A935006AA73E008AA146008C8B8C006CAF1B009BA03C009197580044A0
                      4F0074A72B00879C430082A2300069A2330084A2260079A4240072A030008A85
                      8200659D3A00789F2A0064A41800899E20001DA1360098807500609F21007391
                      4900887E7F006C9C1E00479B2B00877F7700997E6D00599E1800958166005F9B
                      130066961A00579C0B00639224001F952F0051961600A96F7700539900005A92
                      0F003A8B3300658D1E0043980600807266005A9402006F90090048940000568D
                      1200778706004B8A0000856D500058821500388903003B8300007F7900006C60
                      5300347502002B58000000000000000000000000000000000000000000000000
                      00000032100517424B000000000000000000000067720000000000537F9C8245
                      32414D4D4D3B000000000000000000003B4300000029C3E2D2EAC0672E404B4D
                      4D4D160000000000000000005C43000000CDF5460C4C97DBBB6C494F42422A00
                      0000000000000000735C000053E9710318060046BFD68584644D3B0000000000
                      000000003A5C00006AC133266815000002B2F6B38056424D1600000000000000
                      3A5C000061C14528623402000535C7F3B0835A425D5D4D000000000041700000
                      53CA591C4E430B000B000A9FF7E09042425D763B00000000557300001BC2811F
                      471D0F0000321A14C3FAAE78562A5454000000006D20000000A6B2253D090500
                      82B46D3551D4DB907937376521000000726B0000006ACF524A24001DF9BD6464
                      4D8BE8C4896F4254210000003D4300000013C1932B57041482664343435ED9F6
                      AA8956542100000072610000000074CA757B36001A1A14140A0AB9FBD4A07C54
                      4D00000073740000000000ACCC916E0098D76F4D2001B1F4CFD0A160544B0000
                      726B00164B5D3570E3AF883011D1B56F1211DAAB5FF0C8834B543B000000005D
                      5D4D4D35A7F0A37C15118248087ADE3F12D3F1A569375D000000164254544220
                      20BAEC9590230005489D7219177EF0C8804D4D0000000035376472421635D8E6
                      94A27242724D2A4D3544D4EB8E4B3F000000006B1541BCAE6D8488DFD8949072
                      422A4D5D4D21AFEF963A2F0000000098770082ED3CB8E763C6DB948672545464
                      2A055CD5A83D2E0000000082C50011DD4849F9A299E9E19B806F4D4F390113CE
                      AD55500000000045B13245BEA9001D778C7DD3EEB7732208300E2DF2B6572C00
                      00000000458D6B82D70077BE5E0D239AF0D68F3E1E38CBF88A27040000000000
                      0098005BD1007AA4923200005CACDCE5C9E4F39E310600000000000000320000
                      4500000045000000000046748787580C07000000000000000000000000000000
                      000000000000000000000000000000000000}
                    ParentFont = False
                    TabOrder = 6
                    OnClick = btnNFeClick
                  end
                  object btnDANFE: TBitBtn
                    AlignWithMargins = True
                    Left = 405
                    Top = 3
                    Width = 130
                    Height = 30
                    Margins.Left = 1
                    Margins.Top = 1
                    Margins.Right = 1
                    Margins.Bottom = 1
                    Align = alLeft
                    Caption = 'DANFE [F5]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      76060000424D7606000000000000360400002800000018000000180000000100
                      08000000000040020000120B0000120B00000001000000000000FF00FF00A568
                      6B00FFFEFE008E5D590080504B0090605B0093656000E2D0CE0093655E009566
                      600093655F00986963009F675B009E675B0096655B0095655B009E6E64009866
                      5B00A3726600DDC7C200FBF7F600A775680098685900AC796900DDC4BC00B17E
                      6B00FFFCFB00BB846E00B6816C00DAC0B600CB917300C58C7000C0896F00FCF8
                      F600FAF6F400CF8E6800D4987500CF967400F6EEE900F8F3F000E9D3C400FFFC
                      FA00FEF7F200FBF7F400FEF8F300F2E2D300F4EAE100FBF2EA00DAA16B00EED7
                      C000EFDAC500F0DECC00F8EADC00F2E6DA00FAEEE200FBF2E900FBF3EB00EA89
                      2300E2903A00DD984F00EAB27300EFD3B400EED4B800F6DEC400F6DEC500F7E2
                      CC00F6E2CC00F6E3CE00F8E7D400F7E6D300F8EEE300F6A03600EFA75100EFA9
                      5200EDB57200EAB47400EAC18E00F2D4AF00F2D4B000F2D4B100F2D5B100F2D8
                      B800F4DABB00F3DABC00F6E0C500F6E0C600F4DEC500F6E2CB00F6E3CC00FAEA
                      D700F8EAD900F7EADA00F8EBDC00E9BD8100EBC18800E9BF8700EBC18900EDC5
                      8F00EFC79100EDC59000EBC59200EDC79500EDC79600EDC79700EDC99900EECA
                      9C00EECB9C00EECB9D00EFCEA100F0CFA300F2D1A500EFCEA300EFCEA400EFCF
                      A400EFD0A700F0D1A900CEB49100F0D1AA00F3D5AD00F2D5B000F0D4AF00F0D4
                      B100F6DAB600F3D8B600F2D8B600F2D8B700F2D9B800E5CEAF00C4B09600F3DC
                      BD00F3DCBF00A1927F00F7E2C700F4E0C500F4E0C600A4978600F8E6CF00B8AB
                      9A00F8EBDA00FBF2E600F8EFE300EDC18000EABF7F00EBC08000E9BD7F00E7BB
                      7E00E7BC7E00EBC18200E7BC8000EABF8200EEC58900EBC28800EBC48E00EBC5
                      8F00EFCB9700EEC99600F0CE9E00EDCB9C00EFCFA300F0D5B000F6E0C100FAE9
                      D000E0D0BA00FCF6ED00FCF7F000A79C8B00FFFEFB00FFFFFE00FFFFFF000000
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
                      0000000000000000000000000000000000000000000000000000000000030303
                      030303030303030303030303030303040000000000083D7A766E9C9A6296938F
                      8F8F8F8F8F8D8E0400000000000A3E5250759E6B66615E9590909090908E9204
                      00000000000A31A07E4F75716B666160050505050505920400000000000A3284
                      827D4E756F6A6561605D9090908E9204000000000006338855817D50756F6A66
                      05050505050592040000000000092D594356825179756F6B6763605D908E9204
                      00000000000B3505055705057D05056F05056105058E92040000000000102E8B
                      34454286827D7775709D66995E95910400000000001226A38C5B454256817C9F
                      756F6965989794040000000000152705050505050585817D4F736F9D65615F04
                      00000000001722A72C2F468A454154827D4E756F6A9B4C040000000000192205
                      0505050505050505057C4E736C6A640400000000001C22A8A81A2A38465C4558
                      40817B4D736D680400000000001B22050505050505050505053F537C78727404
                      0000000000202BA8A8A8A8A62A2F368A45573F817F80830400000000001F2BA8
                      05050505050505055A44A1A289A5870400000000001E2B05A8A8A8A8A8A6A437
                      05280D110F0E0E160000000000251405A8A8A8A8A8A829A4051D0C303B3A3901
                      0000000000242105A8A8A8A8A8A8A81A05180C4B4947010000000000002421A8
                      0505050505050505A8130C3C4801000000000000002402A8A8A8A8A8A8A8A8A8
                      A8070C4A010000000000000000232323232323232323232323230C0100000000
                      0000000000000000000000000000000000000000000000000000}
                    ParentFont = False
                    TabOrder = 3
                    OnClick = btnDANFEClick
                  end
                  object btnEnviarEmail: TBitBtn
                    AlignWithMargins = True
                    Left = 268
                    Top = 3
                    Width = 135
                    Height = 30
                    Margins.Left = 1
                    Margins.Top = 1
                    Margins.Right = 1
                    Margins.Bottom = 1
                    Align = alLeft
                    Caption = 'Enviar Email [F6]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      F6060000424DF606000000000000360000002800000018000000180000000100
                      180000000000C0060000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874A47874A47874A47874A4
                      7874A47874A47874A47874A47874A47874A47874A47874A47874A47874A47874
                      A47874A47874A47874A47874A47874FF00FFFF00FFA47874BE9281F0C39BFFD1
                      A2FFD1A1FED1A1FFD1A2FFD1A2FFD1A1FFD1A1FFD1A2FFD1A1FFD1A1FFD1A1FF
                      D1A1FFD1A2FFD1A2FFD1A2FFD1A2FFD2A2F0C39ABE9281A47874FF00FFA47874
                      E2BA9CB98E81F9D2ABFFD7ADFED7ADFFD7AEFFD7ADFFD7AEFED7ADFFD6ADFED7
                      AEFED7AEFFD7ADFFD7AEFFD7ADFED7ADFFD7AEFFD7ADFAD2ABB98E81E2B99CA4
                      7874FF00FFA47874FEDEBCD0A996C9A191FFDEBBFFDEBCFFDEBCFFDEBCFEDEBC
                      FEDEBCFFDEBBFFDEBCFEDEBCFFDEBCFEDEBCFEDEBCFFDEBCFFDEBCFFDEBCC8A1
                      91D0A996FEDEBCA47874FF00FFA47874FEE6CCFCE3CABE988EDCBCAAFEE6CBFF
                      E5CBFFE6CBFEE6CBFEE5CCFFE5CCFFE5CCFFE6CBFEE5CCFEE6CCFEE6CBFFE5CB
                      FFE5CCDCBCAABE988DFDE3C9FFE6CBA47874FF00FFA47874FEEDDBFFEDDBF4DF
                      D0B58E87EED7C7FFEDDBFFEDDBFEEDDBFFEDDBFEEDDBFFEDDBFEEDDBFEEDDBFE
                      EDDBFEEDDBFEEDDBEDD7C8B58E87F3DFCFFEEDDBFEEDDBA47874FF00FFA47874
                      FEF4E9FEF4EAFEF4E9E5D2CAB6918CF8ECE3FFF4EAFEF4EAFEF4EAFEF4E9FEF4
                      EAFEF4E9FEF4EAFEF4E9FEF4E9F9ECE3B6918CE6D2C9FEF4E9FEF4EAFEF4E9A4
                      7874FF00FFA47874FEFAF5FEFAF6FEFAF5FFF9F6D2BAB6C5A7A3FEFAF6FEFAF6
                      FEFAF5FEF9F5FEFAF6FEFAF5FEFAF6FEFAF5FFFAF6C5A7A3D2BBB7FEF9F6FEFA
                      F6FEFAF5FEFAF5A47874FF00FFA47874FEFEFEFEFEFEFEFEFEFEFEFEFDFCFCBF
                      A09ED8C5C4FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFED6C3C1C0A29F
                      FDFCFCFEFEFEFEFEFEFEFEFEFEFEFEA47874FF00FFA47874FEFEFEFEFEFEFEFE
                      FEFDFCFCD4BFBEBE9F9CAD8582AD8582AD8582AD8582AD8582AD8582AD8582AD
                      8582AD8582D0B9B7FDFCFCFEFEFEFEFEFEFEFEFEFEFEFEA47874FF00FFA47874
                      FEFEFEFEFEFEF4F0EFBFA09DC4A7A5F7F4F4FEFEFEFEFEFEFEFEFEFEFEFEFEFE
                      FEFEFEFEFEFEFEFEFEFEF7F4F4C4A7A5BFA09DF4F0EFFEFEFEFEFEFEFEFEFEA4
                      7874FF00FFA47874FEFEFEE4D8D6B48F8CD9C6C5FEFEFEFEFEFEFEFEFEFEFEFE
                      FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFED9C6C5B48F8CE4D8
                      D6FEFEFEFEFEFEA47874FF00FFA47874D3BEBCB89693BEBEBEFEFEFEFEFEFEFE
                      FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFE
                      FEFEFEEEE6E5B89693D3BEBCFEFEFEA47874FF00FFA47874B59D9EB8ECECBEBE
                      BEFFFFFFFCFFFFFBFFFFF8FFFFF8FFFFF3FFFFF3FFFFF3FFFFF5FFFFF5FFFFF7
                      FFFFF8FFFFF7FFFFF3FFFFEDF8F8DCE8E8C5C7C7C3B1B1A47874FF00FFA47874
                      B9AAADBAFEFFBEBEBEFEFFFFFCFFFFFCFFFFFCFFFFFFFFFFFFFFFFFFFFFFFCFF
                      FFF2F9F9DFE6E7CFD8D9C6CCCDBFC4C5BEBFBFBCBFC0B5C0C4AFBEC3B6A6A8A4
                      7874FF00FFFF00FFA47874C8ABABBEBEBEFFFFFFFFFFFFFFFFFFEEF0F0D9DFE0
                      CCD2D3C2C9C9BCC0C1BCBEBFB6BFC1ACC0C5A0C0C996C0CE8CC2D881C9E792BC
                      D4B99BA0A47874FF00FFFF00FFFF00FFFF00FFA47874D3ABAABFC4C5BDC9C9BE
                      BEBEB8C6C8AFC9CBA5CDD299D5DA8FDCE387E1ED88E1F08ADEF08BDCF189E0F9
                      87E0FDA7BFD0A47874A47874FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA478
                      74AC8D8BAEC6CA8BF4FC85F8FF8AEFFB8BF0FC8BF2FD8DF3FF8DF4FF8EF1FE8F
                      EDFD89F0FF90E3F7AFBBC6A47874FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFA47874C1AAAB9DDCE285FFFF8BF8FF8DF3FF8DF3
                      FF8DF3FF8AF7FF87FAFF9ED6E2C1A8ABA47874FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874ADC9CD
                      90F0F887FCFF87FCFF88FAFF8EF2FCADC9CDA47874A47874FF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFA47874A47874B1C0C3AACACFB2BFC1A47874A47874FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA47874A47874A47874FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    ParentFont = False
                    TabOrder = 2
                    OnClick = btnEnviarEmailClick
                  end
                end
                object pnlDadosNFe: TPanel
                  Tag = 50
                  Left = 2
                  Top = 2
                  Width = 1426
                  Height = 49
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'NFe - Nota Fiscal Eletr'#244'nica'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 2
                  DesignSize = (
                    1426
                    49)
                  object lbl24: TLabel
                    Left = 208
                    Top = 3
                    Width = 82
                    Height = 13
                    Caption = 'Tipo Ambiente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbl32: TLabel
                    Left = 327
                    Top = 3
                    Width = 90
                    Height = 13
                    Caption = 'Tipo de Emiss'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lblMotivoContigencia: TLabel
                    Left = 472
                    Top = 3
                    Width = 176
                    Height = 13
                    Caption = 'Motivo Entrada em Contig'#234'ncia'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label6: TLabel
                    Left = 89
                    Top = 3
                    Width = 80
                    Height = 13
                    Caption = 'Envio de Email'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object grpStatus: TGroupBox
                    AlignWithMargins = True
                    Left = 1085
                    Top = 2
                    Width = 336
                    Height = 42
                    Margins.Top = 0
                    Align = alRight
                    Caption = 'Status de Servi'#231'o SEFAZ - MG'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 1
                    DesignSize = (
                      336
                      42)
                    object lblStatus: TLabel
                      Left = 37
                      Top = 18
                      Width = 195
                      Height = 13
                      AutoSize = False
                      Caption = 'STATUS N'#195'O VERIFICADO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                    end
                    object imgVerde: TImage
                      Left = 12
                      Top = 16
                      Width = 18
                      Height = 18
                      Center = True
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                        72650041646F62652046697265776F726B732043533571B5E336000003FC4944
                        4154384F6D920D50D3651CC79F99069C62D3111808C236C63B020201E345A001
                        CE898A57888B324A848DF79C146F0113227543921709042C22E5802EBBCACA82
                        65992198C22912D14905BAE55D3430DE846FCFC6DD0ECCFFDDE7FFFB3DBFE7F7
                        FBDC73CFFF4F003C96CF418C4E8144568148AB29B5346FA7B5C7F5EAF85FA176
                        7E154B31450A8FCF90BEAA39A2AD7FB80675F326A89E27DACA79D24763610318
                        AC47E7962DCA344F088B354453336E83AE291906E75A3130FB11AECE1CC7C5A9
                        24343FF042C58411941344A3D4AE102E9D3524F9BF1A097386093E508BA09EBD
                        898585054C3CBC8BD1991EDCFEF73C7A27DFC337E33968B9BF0D8A7B6628195B
                        81D2B1270D32FDEB8D1B6B2CD2AF31B42787423034D109F5F420B473F7F0F7EC
                        08EE4EF7637852857E6D07BAEE1F45DBD80154DFE1A3F0172672078DB405C3C6
                        160651A2CA589179D9125FFEA1C04F9AB3B83DDE8991C95E68A687A09E1AC4EF
                        0FAE61E09FAFF19DBA066D77327172200205D7EDF07A8F29B27A572BF422713B
                        8B29FE9839BCFF530B54F624E0C26F55F861F42CAEABBFC0E5D173F871B4157D
                        7F7D854B7FBE8FD6C11C54DD1043DE1D844397B8907499E160E7DA6189EA2926
                        D97DC63C667793F9F48E4626A29BD6A1F8E20B68FE598E77542FA3FCFBD770AE
                        BF0CE707AAD0715389535733F0D6B7221CF8C41EFBDACCF162BB39C41DAC694A
                        0C11BCBB212BAAD20AB10D6ED85EB31111954F23A68E83575BFC90F7D95E283A
                        5351DE958E72551A0A2F8891DA118A3D4D3610D59B616783057635EAC922FC23
                        1BA58125560B71B5C148688C8240C14540A9392295F688AF0F4672B308C91F6E
                        87A4458457CE844254C9439872039E2BB784E08425222A2C1704159652E2956D
                        1BEC916DA30D937B22FA58107CF3D8F0CEDD44B1817F011B5B8F3821B4C419E1
                        6FBB2048CE855F21AD175BC3BFC81A01726BF0E5D65A4A30591DEECC7090B2BB
                        DD321CE123DB0CC714369CD3387A9CD26CE19AC1864FB62BF8B99EE0E7792228
                        7F0BFC725CE121E360B3CC9646BB6E9B582E43FFF979C9DC040A1C253CE8E222
                        5424E5C1F7900FC2F242115514816D459188A431342F04BEB22D74DF9EF6B113
                        0CFF91ABC489E120E15EA160295E591E08CBDF8A9DA53BB04FB91762451CE214
                        B1741D8DC03703743D5788E35A8641A483162D28B71CA48B12277ABA6765DEF4
                        0402FD70524D22D2EB5220AD4D464CD92EB8A7BBDC328B5FA7FFAB97897470F6
                        DBADE71DE4B4E945295474D81B427914E2CBC548AB4F416643069E3FBA07EEA9
                        2E6D2482AC5F3A6B484C4C4C087D56518CAD84CF44B35FDA749A97C8E9F14877
                        1B093CEC3F12921DD8E391E47E9A196E1AADEBD1F532188B77BC4CA483C562E9
                        642B0D9B8430098BD812230ACD97D4579A9A9AEAEF661190FF004C33D7C87DD5
                        60A40000000049454E44AE426082}
                      Proportional = True
                    end
                    object imgVermelho: TImage
                      Left = 12
                      Top = 16
                      Width = 18
                      Height = 18
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                        72650041646F62652046697265776F726B732043533571B5E336000003984944
                        4154384F6D945B4C535914864F29855E24F5525BB1DC14A549A1201A8D26CE44
                        128D89B74463A22F2624C6E88BF14163225E62944C7C1EE303524A0D6DB133A4
                        838E9DC15405839DB68E514A48880A2935A288889072117A9C7FFE73024D893C
                        FC3967EDB5D677D65E7BED2300585C0E473E8A8AAE202FAF133A5D9CEF9D2829
                        B902A7337FB1F81F16A8CC69B3B9665A1062B3CB9621595A0A71E34688454510
                        B55A24B3B262C9E2E21A292E3D2F1D208867CF1ABE6834E13102666EDCC0F7DE
                        5E7C7FF30662672766BD5ECC5CBE8CA9CD9B91C8CCC4C4F2E5619C3E6D580CA4
                        1AD46AC3437979487675D104FE9B9C84D8D78764248219BF1FD30E07262E5DC2
                        D7EDDBF1392303232B56843139A992F253A05861E1F97E8D06132D2D10878721
                        7EFA04716808C98101CCF6F4E05B2884299F0FE3B5B5F87CE810DE9BCD78C7F4
                        8FEBD79F4F81BED6D599BA158A78FCC0014C85F9916010DFA25119928CC530CB
                        ED4D1334EE7663E4DA357C387204FD6BD6E035AB7AABD5C613F5F52619D45D51
                        71214CE68B952B3178FD3AC6DBDA9078FA14A3ECCBF0CD9B1875B93062B7E3FD
                        B973E8DFBF1FBD361BBAD9C7570A05BA087BCD7C19F4BCACEC593B418FA90EA5
                        12FD67CEE0EDC993E8AEAA42DFA95318A8A941FCE245F49D38819E1D3BF0AFD1
                        882063FFA1425494F9322860300C06962E4568CB163C649FFEA233C067A8B212
                        2FF7EC41D7C18388B22F2F77ED42C86AC593EC6C3C628CF4E127543037775006
                        FDBD766DB49533123E7C18CF18EC63C93E063CD0EB1158B70E8F2D16598FD897
                        076A35EED3F7A7E49F5387C5129541F7ADD65B2E26FBB9F77B1C3C179D9E3935
                        73DDCB3EC8A22DE9B739FD4EB5D0FFB0B4F4960CEAA8AE2E7764678F39753A34
                        B26C3B031AD2E464DF9AE873495AB2042E5675475AA7DC6AF55890F9324892CB
                        6CB6D7D1713B4D92DD407093C9846656DACCAD497273869C3939B8CD6ADCAB57
                        DBA5FC14A8FDD83173634ECE683ACCCEABD0C413F29694C0C7FBF607AF87A496
                        B232B87273E1D4EB4703478F9A178024DDDBB6EDA7469D2E310F73F0003C8585
                        F0F1F4FC3B77A26DEF5EB4EDDB8756C25849C2B761C3CFF3B90B4092BCBB7757
                        388CC6483DAB71B0179EFC7CB44A63C13168E744FB395B1E8B2572B7B2D2969E
                        B700A25028D4822068B2AAAA56D596971FFFD564BADB5050F0FC4E4141AF67D3
                        A64883CDE6F9C56AAD168A8B0D8C532995CAD4AF64014892E46450D6BC2D5CBD
                        AA576BB54661EB567D6A4D1032552A55C6BC0D40F81F9B66DA4F7A12A4D50000
                        000049454E44AE426082}
                      Proportional = True
                    end
                    object btnStatus: TBitBtn
                      Left = 240
                      Top = 9
                      Width = 57
                      Height = 30
                      Caption = 'Status'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 0
                      OnClick = btnStatusClick
                    end
                    object btnConfNFe: TBitBtn
                      Left = 299
                      Top = 9
                      Width = 30
                      Height = 30
                      Hint = 'Configura'#231#245'es NF-e'
                      Anchors = [akTop]
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      Glyph.Data = {
                        56050000424D5605000000000000160300002800000018000000180000000100
                        08000000000040020000120B0000120B0000B8000000B8000000FF00FF00E3C2
                        C600B68E8A0092695900E9DCD400735E4C00958A7800726B4B00C6C0A4004D5C
                        35002D461600234612003E6A3000124508004E87420096B79000094102004F8B
                        49000546020007490300024300000084000000830000007D0000007500000074
                        000000520000005100000049000000480000004400000040000000350000018E
                        0100176B1600018B030001830400035404000F5F100003930900039009000B95
                        1100086C0D0006990F00079812000C7413000A9F19000D97180001680D00028A
                        12000CA01C000A6B1400117B1C000EA323000FA924000D911F00017513000167
                        12000A741C000D8F230011B12C000AA1250011B12D0011B02D0011A92C000B6A
                        1C0013B02F00159D2D0018A432001CAF3B0017B43A001CBB41000256170030E3
                        5F00076520000B9630001EC14A002ED55B0037DC650047FE7B001ACC510020C7
                        520024C9550026CE5A0028D15C0035E76B0034E0670037E56B003AEA6F003FF2
                        760041F4750046FF7F0014B2460023D15B002BD763002DD5620030DE680030DD
                        690035E76F003CF0760041FB7E0041F4790043F87E0045FB7E0047FE81001C9E
                        4A0032DC6C0047FF86004DFF8A0051FF930002532200047E3500035323001FC0
                        5F002BCF6A002ACB6E0032CA750027BB6C0036BA74000968370034CC7E000F6D
                        430022AA6F0040D493000F8F6300179D720044C1990021A17F0054CCB500CAFB
                        FF00D8FBFF0066B0BA00A7E5F00096EDFE0095EAFB00B7F0FB00CAF6FF0011D0
                        FF002ED7FF0036D7FC004EDEFF004CBDD80070E2FF00A4EDFE00C5F4FF000FCE
                        FF0013C9FC0019B1DA0065D7F70064CEEB0095DEF200C0F0FE000CC0FB0049C9
                        F20048C6EF005BD3F7000AB2EB0036AAD1003CB7E3000BB7F8000FB4F4000FAC
                        E9001C9ED30023A3D80030B0E6001195CF0016A1E0001DA1DA0026A9E200CFF0
                        FF000FA1E9001598DA0018A0E60020A4E90032B4F60013A1ED00004B8200004A
                        810000477B0000467A000045790000427300FFFFFF0000000000000000000000
                        1C1C00000000000000000000000000000000000000001C1C1A1C1C1C00000000
                        0000000000000000000000001C1C1815151C24181C1C1C000000000000000000
                        000000001C242321211C23161719301CB000000000000000000000001C272827
                        271C316F481B38B1AEB2200000000000000000001C2C2C2B2B1C7DB1B5706EB2
                        ADB1391DB0B00000000000001C322E2E2E1C7FB08BB3B3A1A6A2B0B094B00000
                        000000001C363536361C3DB29A8A919FAAACA89E9DB00000000000001C42403F
                        3F1C4B79B28C93B2B1B0ABA8B0000000000000001C46463C6983B1B2869BB32A
                        293BB0ACA3B0B000000000001C4C473E76B082888795B433372FB1AFA7A499B0
                        000000001C514C4C4C1CB0B0878FB34A4177B2A0A5B0B000000000001C535253
                        531C507AB08196B3B4B39298B0000000000000001C5E545E531C78B09797888F
                        8E8C8A919CB00000000000001C605F61611C80B097B0B084858DB0B089B00000
                        000000001C555662611C7BB0B07175B090B05C7CB0B00000000000001C635763
                        631C6473724974B0A9B05D1C00000000000000001C66656B6B1C6D4F5A586A7E
                        B078551C00000000000000001C665647341C454D5A6866586157591C00000000
                        000000001C66260C0F0F11223A434D595B66671C0000000000000000101F0505
                        0201B604080E222D444E6C1C000000000000000000001012100B090601040803
                        0A251C1C00000000000000000000000000001E100D0907100000000000000000
                        0000000000000000000000000010141300000000000000000000}
                      ParentFont = False
                      ParentShowHint = False
                      ShowHint = True
                      TabOrder = 1
                      OnClick = btnConfNFeClick
                    end
                  end
                  object edtMotivoContigencia: TcxTextEdit
                    Left = 472
                    Top = 20
                    Anchors = [akLeft, akTop, akRight]
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 2
                    Width = 606
                  end
                  object cbbTipoAmbiente: TJvComboBox
                    Left = 208
                    Top = 20
                    Width = 113
                    Height = 21
                    CharCase = ecUpperCase
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 3
                    Text = 'PRODU'#199#195'O'
                    Items.Strings = (
                      'PRODU'#199#195'O'
                      'HOMOLOGA'#199#195'O')
                    ItemIndex = 0
                  end
                  object cbbTipoEmissao: TJvComboBox
                    Left = 327
                    Top = 20
                    Width = 139
                    Height = 21
                    CharCase = ecUpperCase
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 4
                    Text = 'NORMAL'
                    Items.Strings = (
                      'NORMAL'
                      'CONTIG'#202'NCIA'
                      'SCAN'
                      'DPEC'
                      'FS-DA'
                      'SVC-AN')
                    ItemIndex = 0
                  end
                  object grpMarcar: TGroupBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 2
                    Width = 79
                    Height = 42
                    Margins.Top = 0
                    Align = alLeft
                    Caption = ' Selecionar '
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 5
                    object btnDesmarcar: TBitBtn
                      Left = 39
                      Top = 15
                      Width = 25
                      Height = 24
                      Hint = 'Desmarcar Todos'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -16
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      Glyph.Data = {
                        DE010000424DDE01000000000000760000002800000024000000120000000100
                        0400000000006801000000000000000000001000000000000000000000000000
                        80000080000000808000800000008000800080800000C0C0C000808080000000
                        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                        333333333333333333333333000033338833333333333333333F333333333333
                        0000333911833333983333333388F333333F3333000033391118333911833333
                        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
                        911118111118333338F3338F833338F3000033333911111111833333338F3338
                        3333F8330000333333911111183333333338F333333F83330000333333311111
                        8333333333338F3333383333000033333339111183333333333338F333833333
                        00003333339111118333333333333833338F3333000033333911181118333333
                        33338333338F333300003333911183911183333333383338F338F33300003333
                        9118333911183333338F33838F338F33000033333913333391113333338FF833
                        38F338F300003333333333333919333333388333338FFF830000333333333333
                        3333333333333333333888330000333333333333333333333333333333333333
                        0000}
                      NumGlyphs = 2
                      ParentFont = False
                      ParentShowHint = False
                      ShowHint = True
                      TabOrder = 0
                      OnClick = btnDesmarcarClick
                    end
                    object btnMarcar: TBitBtn
                      Left = 12
                      Top = 15
                      Width = 25
                      Height = 24
                      Hint = 'Marcar Todos'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -16
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      Glyph.Data = {
                        DE010000424DDE01000000000000760000002800000024000000120000000100
                        0400000000006801000000000000000000001000000000000000000000000000
                        80000080000000808000800000008000800080800000C0C0C000808080000000
                        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                        3333333333333333333333330000333333333333333333333333F33333333333
                        00003333344333333333333333388F3333333333000033334224333333333333
                        338338F3333333330000333422224333333333333833338F3333333300003342
                        222224333333333383333338F3333333000034222A22224333333338F338F333
                        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
                        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
                        0000333333333A222433333333333338F338F33300003333333333A222433333
                        333333338F338F33000033333333333A222433333333333338F338F300003333
                        33333333A222433333333333338F338F00003333333333333A22433333333333
                        3338F38F000033333333333333A223333333333333338F830000333333333333
                        333A333333333333333338330000333333333333333333333333333333333333
                        0000}
                      NumGlyphs = 2
                      ParentFont = False
                      ParentShowHint = False
                      ShowHint = True
                      TabOrder = 1
                      OnClick = btnMarcarClick
                    end
                  end
                  object cbbEnvioEmail: TJvComboBox
                    Left = 89
                    Top = 20
                    Width = 113
                    Height = 21
                    Style = csOwnerDrawFixed
                    CharCase = ecUpperCase
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    ParentFont = False
                    TabOrder = 0
                    Text = 'AUTOMATICO'
                    Items.Strings = (
                      'AUTOMATICO'
                      'MANUAL')
                    ItemIndex = 0
                  end
                end
                object pnlLegenda: TPanel
                  Left = 2
                  Top = 346
                  Width = 1426
                  Height = 56
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Padding.Left = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ParentFont = False
                  TabOrder = 3
                  DesignSize = (
                    1426
                    56)
                  object lbl9: TLabel
                    Left = 1300
                    Top = 4
                    Width = 82
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Total da Carga'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 1090
                  end
                  object lbl11: TLabel
                    Left = 1056
                    Top = 4
                    Width = 109
                    Height = 13
                    Alignment = taCenter
                    Anchors = [akTop, akRight]
                    Caption = 'Notas Transmitidas'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 846
                  end
                  object lbl13: TLabel
                    Left = 1178
                    Top = 4
                    Width = 95
                    Height = 13
                    Alignment = taCenter
                    Anchors = [akTop, akRight]
                    Caption = 'Notas Pendentes'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 968
                  end
                  object grpLegenda: TGroupBox
                    Left = 5
                    Top = 2
                    Width = 604
                    Height = 49
                    Align = alLeft
                    Caption = '| Legenda |'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 0
                    object Label1: TLabel
                      Left = 144
                      Top = 32
                      Width = 41
                      Height = 13
                      Caption = 'GERADA'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lblAberto: TLabel
                      Left = 66
                      Top = 32
                      Width = 49
                      Height = 13
                      Caption = 'DIGITADA'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label3: TLabel
                      Left = 528
                      Top = 32
                      Width = 61
                      Height = 13
                      Caption = 'CANCELADO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label2: TLabel
                      Left = 332
                      Top = 32
                      Width = 69
                      Height = 13
                      Caption = 'TRANSMITIDA'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label4: TLabel
                      Left = 197
                      Top = 32
                      Width = 119
                      Height = 13
                      Caption = 'PENDENTE DE RETORNO'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object img4: TImage
                      Left = 81
                      Top = 13
                      Width = 18
                      Height = 18
                      Center = True
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                        72650041646F62652046697265776F726B732043533571B5E336000003FC4944
                        4154384F6D920D50D3651CC79F99069C62D3111808C236C63B020201E345A001
                        CE898A57888B324A848DF79C146F0113227543921709042C22E5802EBBCACA82
                        65992198C22912D14905BAE55D3430DE846FCFC6DD0ECCFFDDE7FFFB3DBFE7F7
                        FBDC73CFFF4F003C96CF418C4E8144568148AB29B5346FA7B5C7F5EAF85FA176
                        7E154B31450A8FCF90BEAA39A2AD7FB80675F326A89E27DACA79D24763610318
                        AC47E7962DCA344F088B354453336E83AE291906E75A3130FB11AECE1CC7C5A9
                        24343FF042C58411941344A3D4AE102E9D3524F9BF1A097386093E508BA09EBD
                        898585054C3CBC8BD1991EDCFEF73C7A27DFC337E33968B9BF0D8A7B6628195B
                        81D2B1270D32FDEB8D1B6B2CD2AF31B42787423034D109F5F420B473F7F0F7EC
                        08EE4EF7637852857E6D07BAEE1F45DBD80154DFE1A3F0172672078DB405C3C6
                        160651A2CA589179D9125FFEA1C04F9AB3B83DDE8991C95E68A687A09E1AC4EF
                        0FAE61E09FAFF19DBA066D77327172200205D7EDF07A8F29B27A572BF422713B
                        8B29FE9839BCFF530B54F624E0C26F55F861F42CAEABBFC0E5D173F871B4157D
                        7F7D854B7FBE8FD6C11C54DD1043DE1D844397B8907499E160E7DA6189EA2926
                        D97DC63C667793F9F48E4626A29BD6A1F8E20B68FE598E77542FA3FCFBD770AE
                        BF0CE707AAD0715389535733F0D6B7221CF8C41EFBDACCF162BB39C41DAC694A
                        0C11BCBB212BAAD20AB10D6ED85EB31111954F23A68E83575BFC90F7D95E283A
                        5351DE958E72551A0A2F8891DA118A3D4D3610D59B616783057635EAC922FC23
                        1BA58125560B71B5C148688C8240C14540A9392295F688AF0F4672B308C91F6E
                        87A4458457CE844254C9439872039E2BB784E08425222A2C1704159652E2956D
                        1BEC916DA30D937B22FA58107CF3D8F0CEDD44B1817F011B5B8F3821B4C419E1
                        6FBB2048CE855F21AD175BC3BFC81A01726BF0E5D65A4A30591DEECC7090B2BB
                        DD321CE123DB0CC714369CD3387A9CD26CE19AC1864FB62BF8B99EE0E7792228
                        7F0BFC725CE121E360B3CC9646BB6E9B582E43FFF979C9DC040A1C253CE8E222
                        5424E5C1F7900FC2F242115514816D459188A431342F04BEB22D74DF9EF6B113
                        0CFF91ABC489E120E15EA160295E591E08CBDF8A9DA53BB04FB91762451CE214
                        B1741D8DC03703743D5788E35A8641A483162D28B71CA48B12277ABA6765DEF4
                        0402FD70524D22D2EB5220AD4D464CD92EB8A7BBDC328B5FA7FFAB97897470F6
                        DBADE71DE4B4E945295474D81B427914E2CBC548AB4F416643069E3FBA07EEA9
                        2E6D2482AC5F3A6B484C4C4C087D56518CAD84CF44B35FDA749A97C8E9F14877
                        1B093CEC3F12921DD8E391E47E9A196E1AADEBD1F532188B77BC4CA483C562E9
                        642B0D9B8430098BD812230ACD97D4579A9A9AEAEF661190FF004C33D7C87DD5
                        60A40000000049454E44AE426082}
                      Proportional = True
                    end
                    object img5: TImage
                      Left = 357
                      Top = 13
                      Width = 18
                      Height = 18
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                        72650041646F62652046697265776F726B732043533571B5E336000003C94944
                        4154384F6D920D4CD47518C71FFE779D40EA6EA78D0E5094E2ED80A10112930D
                        5761E24B526E2E181AD1ACC54BAB15156FD941BC1CC88C9750E4CE977396C779
                        65B384646A711C1E2AC7242A04030C4F0C844B39E8B8DDFAF6FB5F3B88E17FFB
                        ECF93ECFFF79BEBF67FFFF8F003C12FA19FE741D59741575748DD1C5742FFC1F
                        D5CBB3B870C92AA31FACC7E9E2B459D46EC38A4E3B9619ED105EB1830CB3666A
                        9F3D4E57ECA18BE61624DAD10CD2DE73C82E5950D43F038D7916CADB3614DE9C
                        C1ABDD56441A1EC2B3F501A8F92F079D9FCC58303B271A0732A9F116F6EAC761
                        9E76C0E6F807BD163B5ACC7F4375CB0A79CF03BCD9398984CBE3907C7D1774DA
                        CCB893B9C088AA6E8491A21B09BA415CFE630A37276D1899B2A377C2868ED119
                        9C1B9A82EA570BF28CE3486EBD8B67B4C3F054F6831A18CA81B079A35CBD5652
                        DA89A21F47A0348DE15CBF056DB71FC2746F1A5DA3D3E8345BA1EBB3A0B46314
                        E9DF0FE359751FBC6A7A20A830811426ADD383325B6494D532E1F16E2B761CE9
                        C6FE96DF51A31F81FAFA28EA0D7770C46846D38D3F51DF61C63BDF0E60DBD11E
                        C8AAAE616571073C0ADB41B96D1394D72623DAA3CBA1D433A0642D285587B892
                        36EC6DECC20B950624D55DC5074DBF20EF9B3E7CACFB0DA92A1362150688DFBB
                        00C1DBE7E19EDD02CA68066536E710251E530A5E3A811529A7C1ED548376A821
                        7CE514A4E9CC34EF027696FF84972BF448AAD4237EFF453C95FD1D04C94DA0DD
                        1A76388B296C8114AD9228B6B6DA2DEE0B04249F4248EA5758F27C0328AE1EDC
                        730D7872971AC1691A04BEA641F0EB4DF049FE12C22D2AD06625888F8947415B
                        8FF15413C9CAD328A4DCE1155F07BFCD87C1455482220E30585C77005CE44170
                        518CE8CF414C13D3B4A11A14C388AD61D43A584C23F2CA179377C1A0676031C4
                        A1A520DF4F407E9FCEB3460E51D067783CBCDCC9D2080544A165A0C0125010EB
                        0F291B6451FCDFEF97E6CB991984AB0AC1F41C6EACB6ECE922F8AC57606D4C15
                        D66EA8C21A86749D024B59DDCD87F57B17C8E7EF914FE1725618E6CDFE8F87BF
                        1CAB222B218BAF4154E221446F3D84A82DF5CE5CCA36E3F81971CEF23923A7F0
                        2E0867DC7799F0A749424A10B0F12062B61FC68B2927B06DCF49861A91CC946D
                        749FC41F86CFCDBB8433917E1440D25C236FC4B16FF54458194237D562D32E15
                        76BFA5416AF619C42535421C243792282B60C1AC4B088542811BD163ECAE4B68
                        E51BFBC8EBFDB342DFFC217170F1985F74C558E0C6AA21DFF5F2B32449DFC7F7
                        F0BD02F62C32E2717777E73822E1DC4BF25F4D82EDB144090C6EB5ABCEF78844
                        22CE9503A07F014CFDD626CFF7A7C00000000049454E44AE426082}
                      Proportional = True
                    end
                    object img6: TImage
                      Left = 155
                      Top = 13
                      Width = 18
                      Height = 18
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                        72650041646F62652046697265776F726B732043533571B5E3360000031B4944
                        4154384F6DD35D68D35718C7F1E79FC436A31D242A889BDAED627A65B721769A
                        4D64307C438A08C2BC184CDD2E65BBD940F005C15D6CD60BB7AE8AE8A443E8D6
                        6542354C9456ED9ADAB730146BD3A6F64DADD6C6374453B5353FBF27C5AAAB85
                        4FCF73FE7DCEEF9CF34F6A925EEB88B4A042DAF98BF457395CBD9F67AFEB7526
                        3DD82E2DD92A1DFB514A1FE00181FA1D8740501AC72AE971BD2F7B65B241DAF5
                        350527500B7A90441BEAF0277EC66EECA1976172D032FE5E4A51850C4631846E
                        FC877F518383D881EFC6FDC4F022E803E9B3628A1FD0856B486310BD68472B5C
                        D03E6C833BF997D8C45A06330A0B490D8B9855E31F34A3037D70274AA1097FA0
                        0CDF601D5662156B19CCBC6C7639460A987D0EF782DDBBF81BBFC25D258ADFC0
                        0721DEA3566031DC47F8A134B2505A6EF6E0C15EC83219D9C8883E1D1DD5574F
                        9F2A82D5D9ACBEA5F97BB877F20596E26D84310333315BDA6B363C1C9B924EEB
                        DDBB775570E78E8CD1EEDDD374C23F227CC5A3475AF5F8B1563E79A2089BCC82
                        071B1B1337911F53B2D998597FFF61DF952B2A1E1A52C9F0B0F2AF5F9739CC43
                        6C5074FBB666133E87F069709BE4DCBFAFDC4D1E3E7437396C964C6EC4D85B3D
                        3D2AEAEB935DBE2CA3B6DE5E999B0F0CC8D8C8AE5E950D0E8E6F72E386ECE64D
                        711B593A3D66B76E6D346B6E2EB44422153C7F5E85172FCA2E5C90B9F1D22559
                        4787BCCE4E1574772B4C7888F030E105FDFDF23DDF64602085C2F12F533CBED9
                        1A1BE535358960594B8BACB555BE444261828B089D9B4C6A6E5797DE4BA53407
                        616A1FCFACB373732E23F7ABB2D26FB5B50D5657273B7D5A76E68CBCFA7ABD79
                        EE9CDE696B5331A78DB4B7EB630223789F7A26CFBC44A2C1AAABFD1341B92216
                        0BD9A95371C8F130FDEC59CDE3A411C256B3701D016BB8F67C4E1A8CC7E376E2
                        04DFE5FFFDAFE526A5A5013B7EBCCC4E9ECCF86A6B15E654F338D5272C2CE58A
                        6B50DCD898C98BC5CA6CEAD4C02B6B9F178140C06F668508DAFAF525565EBEC5
                        AAAAA2F9478FD6876A6AEAA745A3517F45C5165BBBB624D743AF9F9F49414E30
                        18F47966F924FA261ACCDE705E9A7BAE272F2F6FA247923D0391069161F24847
                        7E0000000049454E44AE426082}
                    end
                    object img7: TImage
                      Left = 550
                      Top = 13
                      Width = 18
                      Height = 18
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                        72650041646F62652046697265776F726B732043533571B5E336000003984944
                        4154384F6D945B4C535914864F29855E24F5525BB1DC14A549A1201A8D26CE44
                        128D89B74463A22F2624C6E88BF14163225E62944C7C1EE303524A0D6DB133A4
                        838E9DC15405839DB68E514A48880A2935A288889072117A9C7FFE73024D893C
                        FC3967EDB5D677D65E7BED2300585C0E473E8A8AAE202FAF133A5D9CEF9D2829
                        B902A7337FB1F81F16A8CC69B3B9665A1062B3CB9621595A0A71E34688454510
                        B55A24B3B262C9E2E21A292E3D2F1D208867CF1ABE6834E13102666EDCC0F7DE
                        5E7C7FF30662672766BD5ECC5CBE8CA9CD9B91C8CCC4C4F2E5619C3E6D580CA4
                        1AD46AC3437979487675D104FE9B9C84D8D78764248219BF1FD30E07262E5DC2
                        D7EDDBF1392303232B56843139A992F253A05861E1F97E8D06132D2D10878721
                        7EFA04716808C98101CCF6F4E05B2884299F0FE3B5B5F87CE810DE9BCD78C7F4
                        8FEBD79F4F81BED6D599BA158A78FCC0014C85F9916010DFA25119928CC530CB
                        ED4D1334EE7663E4DA357C387204FD6BD6E035AB7AABD5C613F5F52619D45D51
                        71214CE68B952B3178FD3AC6DBDA9078FA14A3ECCBF0CD9B1875B93062B7E3FD
                        B973E8DFBF1FBD361BBAD9C7570A05BA087BCD7C19F4BCACEC593B418FA90EA5
                        12FD67CEE0EDC993E8AEAA42DFA95318A8A941FCE245F49D38819E1D3BF0AFD1
                        882063FFA1425494F9322860300C06962E4568CB163C649FFEA233C067A8B212
                        2FF7EC41D7C18388B22F2F77ED42C86AC593EC6C3C628CF4E127543037775006
                        FDBD766DB49533123E7C18CF18EC63C93E063CD0EB1158B70E8F2D16598FD897
                        076A35EED3F7A7E49F5387C5129541F7ADD65B2E26FBB9F77B1C3C179D9E3935
                        73DDCB3EC8A22DE9B739FD4EB5D0FFB0B4F4960CEAA8AE2E7764678F39753A34
                        B26C3B031AD2E464DF9AE873495AB2042E5675475AA7DC6AF55890F9324892CB
                        6CB6D7D1713B4D92DD407093C9846656DACCAD497273869C3939B8CD6ADCAB57
                        DBA5FC14A8FDD83173634ECE683ACCCEABD0C413F29694C0C7FBF607AF87A496
                        B232B87273E1D4EB4703478F9A178024DDDBB6EDA7469D2E310F73F0003C8585
                        F0F1F4FC3B77A26DEF5EB4EDDB8756C25849C2B761C3CFF3B90B4092BCBB7757
                        388CC6483DAB71B0179EFC7CB44A63C13168E744FB395B1E8B2572B7B2D2969E
                        B700A25028D4822068B2AAAA56D596971FFFD564BADB5050F0FC4E4141AF67D3
                        A64883CDE6F9C56AAD168A8B0D8C532995CAD4AF64014892E46450D6BC2D5CBD
                        AA576BB54661EB567D6A4D1032552A55C6BC0D40F81F9B66DA4F7A12A4D50000
                        000049454E44AE426082}
                      Proportional = True
                    end
                    object Image1: TImage
                      Left = 247
                      Top = 13
                      Width = 18
                      Height = 18
                      AutoSize = True
                      Center = True
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                        72650041646F62652046697265776F726B732043533571B5E336000003954944
                        4154384F6D946B4C935718804F0B02AD0A3F4408ACB2CE293A50862211DD2633
                        C1859B8641452D43B63F236313B36546B4206326C625BB3A8D2EF107CB509299
                        2C5B66C6CCFCB10D25EAE67059DC904B5BE868A180655C6A55DA676F8B370C4D
                        9E9ED373DEF739EF39DFF9AA8059F82111BFB19E80E102E87AC128EDB27A6849
                        9C3D1EF5F8401843861ADCCA8A27162656C164A6F0B4F4E7C2589495D1E49A50
                        DCCCBC474413450BE9D4B76115C1F82770D72674C32D2966E20CFCF73E0C6581
                        331C5C716DF80A16CE22FA3B82CBFA4BB41BC1D72543F2F14FC26DE97B2F8BB8
                        053C8D30D800B617245C0B376265E252C474FE7DD1CF497B6991D287CFC19D11
                        110C4A2BF8A42AEF75D992E48C7C0B8E432229862B09705152DB97EE7D28EAB0
                        C4D3A4B1D2BA1546AF4AF9BF4AFBA708E48CBD76D95627DC1491E314741C84AB
                        3BE0FC22F85EAA3AA7B762AB8B9F1635A7EDE7A89AE2F802F8E3B09CC179D982
                        9C4B4F33FCF531743741E749A9E21DF8A900BE4B85E618F852034D61539C5DB9
                        7F5AF4C58A560E6A02D44A850764F29703F063257CB55656AE82560B5CA815C9
                        EBF0F54638210FE34389FD54F84CF9392DF921916581034BEC14479F873D7AA8
                        96807D517024031AA5822639935342E326194B91C5E47CEB24E6BD107E3E4A70
                        8444537B165F9BAA9CEB0F9CD84EE0C816FC150AFF6B8A40750C81BA64A85F06
                        0DCB45B0581689842A11ECBAC76E111D5A7E2D241AAF7EE6D858B126E07D379D
                        C9B796325E24576A9B62B254D8AEC56BD672AB2C0C9F59E1DBA1B8FD8A502EEC
                        54DC795513B86B493D16128D3498D206722387DD45D1B80B75B85F52B8731543
                        7982B4C385618C94E8B969124AE7E129D1E1D9A2428C96EA86270E97A44D9F91
                        7CF5E5279EB4662A6C590AFB3A698560DBF76224FD857138B71A719506798A01
                        930157FE7CFAB31583A644799C8F5CC8FE7D1506EB73D19EAE67155D19C26A45
                        F79A30AC39F1F4BE9C8CA36C358E9D9938CA856D2BB0E72660CB8EF6B86ACA0C
                        334441FA4CA91BACEBE78F77A78B44443DEBF5D80B9EC4615E85F38D1C9CD5F9
                        B8DEDECCBF156BB1E5C48FD9739FD8703F77862888F3CDBC949E1CC3C59E3511
                        B2CD287A0B92428903BBF319AA35E3AADA84B528B9CD6E4A915BF9302FC8838E
                        56ABD5C84F8DDAF5C1BCB3C559E5BF67279EBE9E6BBCD29197F4CF0D73C66FED
                        A6F4E66FF25756A825EB629452E11A8D66CEACA220415930E8C164E5E7D18B74
                        E1716AC9467927EE8D293547E21EFB3F42FD0F83F157EAF81ECFAF0000000049
                        454E44AE426082}
                      Proportional = True
                    end
                    object Label5: TLabel
                      Left = 412
                      Top = 31
                      Width = 101
                      Height = 13
                      Caption = 'ENVIADA POR EMAIL'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Image2: TImage
                      Left = 453
                      Top = 13
                      Width = 18
                      Height = 18
                      Picture.Data = {
                        0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                        00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                        097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                        72650041646F62652046697265776F726B732043533571B5E3360000032A4944
                        4154384F6D925928EC7114C7FF86660633C63EF6ACA1642BC97253B6D01519A5
                        C856945D8994E696874B511E30230DA564CB8317231E4CCC9BF13277C49BB234
                        79E0411E350FDF7BCECFCC745D7EF5E9FC97733EBFF35B2400DFB2BABA5AB5BC
                        BC6C20AC0683C1BAB2B262585B5BABFA2E97F9F2617E7EFEE7CCCC8C656161E1
                        8D0AB1B9B9898D8D0D984C262C2D2DBD2D2E2E5A48FEF3FFBA4F2F53535346BD
                        5E8FDDDD5D5C5F5FE3F1F111B7B7B7B0DBED383F3FC7FEFE3E4884D9D959C6F8
                        6FADF7617878787D6C6C0C168B05EFEFEF70B95C787979C1FDFDBD90DA6C369C
                        9C9C607B7B1B737373A04999F54FA2EEEE6E5D5757177676764417CFCFCF787D
                        7D15D1E9748AAEAEAEAE707A7A8AADAD2DD0B2313131019A1C2323233A21EAED
                        ED95373434D847474761B55A717171819B9B1BDCDDDDE1E9E949881F1E1EE070
                        38707C7C2CF68B9746025003E8ECECB40F0D0DC9A5CACACAB68A8A0A576D6D2D
                        689361369BC57E30070707383C3CC4D9D999887492989E9EC6C0C000DADBDBD1
                        D2D282A6A626974EA76B930A0A0AF608E4E6E6223B3B1B83838342D8D3D383F1
                        F171B1B946A311740584A4AFAF0F757575282B2B033580F2F2728E7B526A6AEA
                        65565616A833214B4B4B434646064A4B4BD1DADA8AFEFE7ED1014FD0D1D181EA
                        EA6AE4E5E5895C8EF9F9F9CCA514191979141B1B2B44BCBCA4A424444747233E
                        3E1E3C41515191A0A4A444142627278B9C949414501362628A47524040C0A4BF
                        BFBFF890999909954A85A0A0202F1A8D06C1C1C1080D0D45484808C2C2C2101E
                        1E2EA026A0D56A394E4A34B484938450ABD5748E12643299173F3F3F21F41447
                        444408B152A98442A1E0E8A4A8FDB84C92F48B053E3E3E42E48145DC45424282
                        E8D8032F9B65EE7CBDF742D250100E2EF6C049DC616262A238CDE2E262B14F1C
                        737272101313C3395CA3F08ADCB228E20F4B1816F152D2D3D385A0BEBE1ECDCD
                        CD686C6C1427465BC192286FBDE7C12D531126C2C5226E9F4FA6B0B010353535
                        424612171D0EE7A83FD57A1E68537DE96720A1247E10BF09B35C2EB7D1126D24
                        35530E7FE37F9C13E84BE38B88A113905127F2B8B8B88F9F922423346E649E3C
                        CEA1E17D0720FD0542A17D4AE6751EDD0000000049454E44AE426082}
                      Proportional = True
                    end
                  end
                  object dbedtFC_NOTAS_PENDENTES2: TcxDBCurrencyEdit
                    Left = 1300
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_VALOR_TOTAL'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 1
                    Width = 116
                  end
                  object dbedtFC_NOTAS_TRANSMITIDAS: TcxDBCurrencyEdit
                    Left = 1056
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'FC_NOTAS_TRANSMITIDAS'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    Width = 116
                  end
                  object dbedtFC_NOTAS_PENDENTES: TcxDBCurrencyEdit
                    Left = 1178
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'FC_NOTAS_PENDENTES'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    Width = 116
                  end
                end
              end
            end
            object tsOutrasInformacoes: TTabSheet
              Caption = 'Acerto de Carga'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageIndex = 2
              ParentFont = False
              object pnlOutrasInformações: TPanel
                Left = 0
                Top = 0
                Width = 1430
                Height = 404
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
                TabOrder = 0
                object GroupBox5: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 5
                  Width = 689
                  Height = 394
                  Align = alClient
                  Caption = '| Valores '#224' Receber |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object cxGrid2: TcxGrid
                    AlignWithMargins = True
                    Left = 5
                    Top = 18
                    Width = 679
                    Height = 371
                    Align = alClient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = '3'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    object cxGridDBTableView2: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      OnFocusedRecordChanged = cxgrdbtblvwItensFocusedRecordChanged
                      DataController.DataSource = DMCarga.dsVALORES_RECEBER
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <
                        item
                          Format = ',0'
                          Kind = skCount
                          FieldName = 'PEV_FORMA_PAGAMENTO'
                          Column = cxGridDBTableView2PEV_FORMA_PAGAMENTO
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'VALOR_TOTAL'
                          Column = cxGridDBTableView2VALOR_TOTAL
                        end
                        item
                          Format = ',0'
                          Kind = skSum
                          FieldName = 'QTDE_PEDIDO'
                          Column = cxGridDBTableView2QTDE_PEDIDO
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
                      object cxGridDBTableView2PEV_FORMA_PAGAMENTO: TcxGridDBColumn
                        DataBinding.FieldName = 'PEV_FORMA_PAGAMENTO'
                        Width = 77
                      end
                      object cxGridDBTableView2FPG_DESCRICAO: TcxGridDBColumn
                        DataBinding.FieldName = 'FPG_DESCRICAO'
                        Width = 304
                      end
                      object cxGridDBTableView2VALOR_TOTAL: TcxGridDBColumn
                        DataBinding.FieldName = 'VALOR_TOTAL'
                        Styles.Content = cxstylCor3
                        Width = 84
                      end
                      object cxGridDBTableView2QTDE_PEDIDO: TcxGridDBColumn
                        DataBinding.FieldName = 'QTDE_PEDIDO'
                        Width = 79
                      end
                    end
                    object cxGridLevel1: TcxGridLevel
                      GridView = cxGridDBTableView2
                    end
                  end
                end
                object pnlAcertoMotorista: TPanel
                  Left = 697
                  Top = 2
                  Width = 731
                  Height = 400
                  Align = alRight
                  BevelOuter = bvNone
                  TabOrder = 1
                  object grpInformacoesAcerto: TGroupBox
                    AlignWithMargins = True
                    Left = 3
                    Top = 195
                    Width = 725
                    Height = 132
                    Margins.Top = 0
                    Margins.Bottom = 0
                    Align = alClient
                    Caption = '| Informa'#231#245'es do Acerto de Carga  |'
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
                    object dbmmoCARG_INFORMACOES_ACERTO: TcxDBMemo
                      Left = 5
                      Top = 18
                      Align = alClient
                      DataBinding.DataField = 'CARG_INFORMACOES_ACERTO'
                      DataBinding.DataSource = DMCarga.dsTB_CARGA
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      Properties.ScrollBars = ssVertical
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clWindowText
                      Style.Font.Height = -11
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = []
                      Style.IsFontAssigned = True
                      TabOrder = 0
                      Height = 109
                      Width = 715
                    end
                  end
                  object pnlTopo: TPanel
                    Left = 0
                    Top = 0
                    Width = 731
                    Height = 195
                    Align = alTop
                    BevelOuter = bvNone
                    TabOrder = 1
                    object grpVolume: TGroupBox
                      AlignWithMargins = True
                      Left = 3
                      Top = 3
                      Width = 439
                      Height = 122
                      Margins.Bottom = 0
                      Align = alLeft
                      Caption = '| Dados da Viagem |'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 0
                      object lbl46: TLabel
                        Left = 10
                        Top = 15
                        Width = 66
                        Height = 19
                        Caption = 'Km Sa'#237'da'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label14: TLabel
                        Left = 294
                        Top = 15
                        Width = 89
                        Height = 19
                        Caption = 'Km Chegada'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label22: TLabel
                        Left = 10
                        Top = 65
                        Width = 68
                        Height = 19
                        Caption = 'Km Gasto'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label23: TLabel
                        Left = 294
                        Top = 65
                        Width = 91
                        Height = 19
                        Caption = 'Litros Gastos'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label18: TLabel
                        Left = 152
                        Top = 15
                        Width = 98
                        Height = 19
                        Caption = 'Data Chegada'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object Label25: TLabel
                        Left = 152
                        Top = 65
                        Width = 89
                        Height = 19
                        Caption = 'Km por Litro'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object dbedtCARG_KM_SAIDA: TJvDBCalcEdit
                        Left = 10
                        Top = 35
                        Width = 136
                        Height = 27
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 0
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_KM_SAIDAExit
                        DataField = 'CARG_KM_SAIDA'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                      object dbedtCARG_KM_CHEGADA: TJvDBCalcEdit
                        Left = 294
                        Top = 35
                        Width = 136
                        Height = 27
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 2
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_KM_CHEGADAExit
                        DataField = 'CARG_KM_CHEGADA'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                      object dbedtCARG_KM_GASTO: TJvDBCalcEdit
                        Left = 10
                        Top = 85
                        Width = 136
                        Height = 27
                        DisplayFormat = ',0.00'
                        Enabled = False
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 3
                        DisabledTextColor = clBlack
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_KM_CHEGADAExit
                        DataField = 'CARG_KM_GASTO'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                      object dbedtCARG_LITROS_GASTO: TJvDBCalcEdit
                        Left = 294
                        Top = 85
                        Width = 136
                        Height = 27
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 5
                        DisabledTextColor = clBlack
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_LITROS_GASTOExit
                        DataField = 'CARG_LITROS_GASTO'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                      object dbedtCARG_DT_CHEGADA: TJvDBDateEdit
                        Left = 152
                        Top = 35
                        Width = 136
                        Height = 27
                        DataField = 'CARG_DT_CHEGADA'
                        DataSource = DMCarga.dsTB_CARGA
                        CheckOnExit = True
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        ShowNullDate = False
                        TabOrder = 1
                        DisabledTextColor = clWindowText
                      end
                      object dbedtCARG_KM_LITRO: TJvDBCalcEdit
                        Left = 152
                        Top = 85
                        Width = 136
                        Height = 27
                        DisplayFormat = ',0.00'
                        Enabled = False
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 4
                        DisabledTextColor = clBlack
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_KM_CHEGADAExit
                        DataField = 'CARG_KM_LITRO'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                    end
                    object GroupBox4: TGroupBox
                      AlignWithMargins = True
                      Left = 448
                      Top = 3
                      Width = 280
                      Height = 122
                      Margins.Bottom = 0
                      Align = alClient
                      Caption = '| Valores Recebidos |'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 1
                      object Label19: TLabel
                        Left = 10
                        Top = 15
                        Width = 60
                        Height = 19
                        Caption = 'Dinheiro'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label20: TLabel
                        Left = 143
                        Top = 15
                        Width = 53
                        Height = 19
                        Caption = 'Cheque'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label21: TLabel
                        Left = 10
                        Top = 65
                        Width = 46
                        Height = 19
                        Caption = 'Cart'#227'o'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label24: TLabel
                        Left = 143
                        Top = 65
                        Width = 105
                        Height = 19
                        Caption = 'Total Recebido'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object dbedtCARG_REC_DINHEIRO: TJvDBCalcEdit
                        Left = 10
                        Top = 35
                        Width = 127
                        Height = 27
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 0
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_REC_DINHEIROExit
                        DataField = 'CARG_REC_DINHEIRO'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                      object dbedtCARG_REC_CHEQUE: TJvDBCalcEdit
                        Left = 143
                        Top = 35
                        Width = 127
                        Height = 27
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 1
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_REC_DINHEIROExit
                        DataField = 'CARG_REC_CHEQUE'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                      object dbedtCARG_REC_CARTAO: TJvDBCalcEdit
                        Left = 10
                        Top = 85
                        Width = 127
                        Height = 27
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 2
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_REC_DINHEIROExit
                        DataField = 'CARG_REC_CARTAO'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                      object dbedtCARG_TOTAL_RECEBIDO: TJvDBCalcEdit
                        Left = 143
                        Top = 85
                        Width = 127
                        Height = 27
                        DisplayFormat = ',0.00'
                        Enabled = False
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 3
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_REC_DINHEIROExit
                        DataField = 'CARG_TOTAL_RECEBIDO'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                    end
                    object GroupBox3: TGroupBox
                      AlignWithMargins = True
                      Left = 3
                      Top = 125
                      Width = 725
                      Height = 70
                      Margins.Top = 0
                      Margins.Bottom = 0
                      Align = alBottom
                      Caption = '| Totais Acerto |'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 2
                      object Label15: TLabel
                        Left = 10
                        Top = 15
                        Width = 123
                        Height = 19
                        Caption = 'Valor Prev. Desp.'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label16: TLabel
                        Left = 152
                        Top = 15
                        Width = 82
                        Height = 19
                        Caption = 'Valor Gasto'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label17: TLabel
                        Left = 294
                        Top = 15
                        Width = 102
                        Height = 19
                        Caption = 'Valor Restante'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label26: TLabel
                        Left = 436
                        Top = 15
                        Width = 83
                        Height = 19
                        Caption = 'Valor Carga'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label27: TLabel
                        Left = 578
                        Top = 15
                        Width = 94
                        Height = 19
                        Caption = 'Valor Liquido'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object dbedtCARG_VALOR_PREV: TJvDBCalcEdit
                        Left = 10
                        Top = 35
                        Width = 136
                        Height = 27
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 0
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_VALOR_PREVExit
                        DataField = 'CARG_VALOR_PREV'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                      object dbedtCARG_VALOR_GASTO: TJvDBCalcEdit
                        Left = 152
                        Top = 35
                        Width = 136
                        Height = 27
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 1
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_VALOR_PREVExit
                        DataField = 'CARG_VALOR_GASTO'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                      object dbedtCARG_VALOR_RESTANTE: TJvDBCalcEdit
                        Left = 294
                        Top = 35
                        Width = 136
                        Height = 27
                        DisplayFormat = ',0.00'
                        Enabled = False
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 2
                        DisabledTextColor = clBlack
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_VALOR_PREVExit
                        DataField = 'CARG_VALOR_RESTANTE'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                      object dbedtCARG_VALOR_TOTAL2: TJvDBCalcEdit
                        Left = 436
                        Top = 35
                        Width = 136
                        Height = 27
                        DisplayFormat = ',0.00'
                        Enabled = False
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 3
                        DisabledTextColor = clBlack
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_VALOR_PREVExit
                        DataField = 'CARG_VALOR_TOTAL'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                      object dbedtCARG_VALOR_LIQUIDO: TJvDBCalcEdit
                        Left = 578
                        Top = 35
                        Width = 137
                        Height = 27
                        DisplayFormat = ',0.00'
                        Enabled = False
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -16
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 4
                        DisabledTextColor = clBlack
                        DecimalPlacesAlwaysShown = True
                        OnExit = dbedtCARG_VALOR_PREVExit
                        DataField = 'CARG_VALOR_LIQUIDO'
                        DataSource = DMCarga.dsTB_CARGA
                      end
                    end
                  end
                  object grpConferencia: TGroupBox
                    AlignWithMargins = True
                    Left = 3
                    Top = 327
                    Width = 725
                    Height = 70
                    Margins.Top = 0
                    Align = alBottom
                    Caption = ' | Dados Confer'#234'ncia | '
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Padding.Left = 8
                    Padding.Top = 5
                    Padding.Right = 8
                    Padding.Bottom = 3
                    ParentFont = False
                    TabOrder = 2
                    object Label34: TLabel
                      Left = 123
                      Top = 15
                      Width = 101
                      Height = 19
                      Caption = 'Nome Usu'#225'rio'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -16
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label35: TLabel
                      Left = 10
                      Top = 15
                      Width = 54
                      Height = 19
                      Caption = 'Usu'#225'rio'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -16
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label36: TLabel
                      Left = 578
                      Top = 15
                      Width = 120
                      Height = 19
                      Caption = 'Data Confer'#234'ncia'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -16
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbedtCARG_USUARIO_CONFERENCIA: TcxDBTextEdit
                      Left = 10
                      Top = 35
                      DataBinding.DataField = 'CARG_USUARIO_CONFERENCIA'
                      DataBinding.DataSource = DMCarga.dsTB_CARGA
                      Enabled = False
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      Properties.ReadOnly = False
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clWindowText
                      Style.Font.Height = -16
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = []
                      Style.IsFontAssigned = True
                      StyleDisabled.TextColor = clWindowText
                      TabOrder = 0
                      Width = 107
                    end
                    object edtNomeUsuarioConf: TcxTextEdit
                      Left = 123
                      Top = 35
                      AutoSize = False
                      Enabled = False
                      ParentFont = False
                      Properties.Alignment.Horz = taLeftJustify
                      Properties.CharCase = ecUpperCase
                      Properties.HideSelection = False
                      Properties.ReadOnly = True
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clWindowText
                      Style.Font.Height = -16
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = [fsBold]
                      Style.TextStyle = []
                      Style.IsFontAssigned = True
                      StyleDisabled.Color = clWindow
                      StyleDisabled.TextColor = clBackground
                      StyleDisabled.TextStyle = []
                      TabOrder = 1
                      Height = 27
                      Width = 449
                    end
                    object dbedtCARG_DT_CONFERENCIA: TJvDBDateEdit
                      Left = 578
                      Top = 35
                      Width = 137
                      Height = 27
                      DataField = 'CARG_DT_CONFERENCIA'
                      DataSource = DMCarga.dsTB_CARGA
                      CheckOnExit = True
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -16
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      ShowNullDate = False
                      TabOrder = 2
                      DisabledTextColor = clWindowText
                    end
                  end
                end
              end
            end
            object tsFinanceiro: TTabSheet
              Caption = 'Financeiro'
              ImageIndex = 4
              object Panel3: TPanel
                Left = 0
                Top = 0
                Width = 1430
                Height = 404
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object cxgrdRecebimento: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1426
                  Height = 360
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  object cxgrdRecebimentoDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    DataController.DataModeController.SmartRefresh = True
                    DataController.DataSource = DMCarga.dsLISTA_RECEBIMENTO
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'FC_VALOR_TOTAL'
                        Column = cxgrdRecebimentoDBTableView1FC_VALOR_TOTAL
                      end>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'REC_ID'
                        Column = cxgrdRecebimentoDBTableView1REC_STATUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'REC_VALOR'
                        Column = cxgrdRecebimentoDBTableView1REC_VALOR
                      end
                      item
                        Format = ' ,0.00'
                        Kind = skSum
                        FieldName = 'VALOR_ABERTO'
                        Column = cxgrdRecebimentoDBTableView1FC_VALOR_ABERTO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'VALOR_TOTAL'
                        Column = cxgrdRecebimentoDBTableView1FC_VALOR_TOTAL
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'REC_VALOR_JUROS'
                        Column = cxgrdRecebimentoDBTableView1REC_VALOR_JUROS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'REC_VALOR_MULTA'
                        Column = cxgrdbclmnCadastroDBTableView1REC_VALOR_MULTA
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'JUROS_ABERTO'
                        Column = cxgrdRecebimentoDBTableView1JUROS_ABERTO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'JUROS_TOTAL'
                        Column = cxgrdRecebimentoDBTableView1JUROS_TOTAL
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsCustomize.ColumnsQuickCustomization = True
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Editing = False
                    OptionsData.Inserting = False
                    OptionsSelection.CellSelect = False
                    OptionsView.Footer = True
                    OptionsView.GroupByBox = False
                    OptionsView.GroupFooterMultiSummaries = True
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    object cxgrdRecebimentoDBTableView1REC_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'AB'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 2
                          Value = 'CN'
                        end
                        item
                          Description = 'BAIXADO'
                          ImageIndex = 1
                          Value = 'BX'
                        end
                        item
                          Description = 'PARCIALMENTE BAIXADO'
                          ImageIndex = 5
                          Value = 'PB'
                        end
                        item
                          Description = 'PAGO NO CART'#195'O'
                          ImageIndex = 6
                          Value = 'PC'
                        end
                        item
                          Description = 'BOLETO'
                          ImageIndex = 3
                          Value = 'BL'
                        end
                        item
                          Description = 'NEGOCIADO'
                          ImageIndex = 4
                          Value = 'BN'
                        end>
                      Properties.PopupAlignment = taCenter
                      Properties.ShowDescriptions = False
                      Width = 42
                    end
                    object cxgrdRecebimentoDBTableView1REC_TIPO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_TIPO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'DUPLICATA'
                          ImageIndex = 15
                          Value = 'DP'
                        end
                        item
                          Description = 'JUROS'
                          ImageIndex = 16
                          Value = 'JR'
                        end
                        item
                          Description = 'CR'#201'DITO'
                          ImageIndex = 17
                          Value = 'CR'
                        end>
                      Properties.PopupAlignment = taCenter
                      Properties.ShowDescriptions = False
                      Width = 34
                    end
                    object cxgrdRecebimentoDBTableView1REC_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_ID'
                      Width = 58
                    end
                    object cxgrdRecebimentoDBTableView1REC_DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_DOCUMENTO'
                      Width = 73
                    end
                    object cxgrdRecebimentoDBTableView1REC_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_DT_EMISSAO'
                      Width = 71
                    end
                    object cxgrdRecebimentoDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                      Width = 74
                    end
                    object cxgrdRecebimentoDBTableView1REC_VALOR: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_VALOR'
                      Styles.Content = cxstylCor3
                      Width = 70
                    end
                    object cxgrdRecebimentoDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_COBRAR_JUROS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Items = <
                        item
                          Description = 'SIM'
                          ImageIndex = 0
                          Value = 'S'
                        end
                        item
                          Description = 'N'#195'O'
                          Value = 'N'
                        end>
                      Width = 68
                    end
                    object cxgrdRecebimentoDBTableView1JUROS_TOTAL: TcxGridDBColumn
                      DataBinding.FieldName = 'JUROS_TOTAL'
                      Styles.Content = cxstylCor3
                      Width = 67
                    end
                    object cxgrdbclmnCadastroDBTableView1REC_VALOR_MULTA: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_VALOR_MULTA'
                      Styles.Content = cxstylCor3
                      Width = 73
                    end
                    object cxgrdRecebimentoDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_TOTAL'
                      Styles.Content = cxstylCor3
                      Width = 67
                    end
                    object cxgrdRecebimentoDBTableView1FC_VALOR_ABERTO: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_ABERTO'
                      Styles.Content = cxstylCor3
                      Width = 76
                    end
                    object cxgrdRecebimentoDBTableView1REC_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_CLIENTE'
                    end
                    object cxgrdRecebimentoDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                      Width = 228
                    end
                    object cxgrdRecebimentoDBTableView1DATA_ULT_REC: TcxGridDBColumn
                      DataBinding.FieldName = 'DATA_ULT_REC'
                      Width = 69
                    end
                    object cxgrdRecebimentoDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_VALOR_DESCONTO'
                      Visible = False
                    end
                    object cxgrdRecebimentoDBTableView1REC_VALOR_ACRESCIMO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_VALOR_ACRESCIMO'
                      Visible = False
                    end
                    object cxgrdRecebimentoDBTableView1REC_USUARIO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_USUARIO'
                      Visible = False
                    end
                    object cxgrdRecebimentoDBTableView1REC_ABERTO: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_ABERTO'
                      Visible = False
                    end
                    object cxgrdRecebimentoDBTableView1REC_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_ORIGEM'
                      Visible = False
                    end
                    object cxgrdRecebimentoDBTableView1REC_ID_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_ID_ORIGEM'
                    end
                    object cxgrdRecebimentoDBTableView1FC_DIAS_ATRASO: TcxGridDBColumn
                      DataBinding.FieldName = 'DIAS_ATRASO'
                    end
                    object cxgrdRecebimentoDBTableView1REC_JUROS: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_JUROS'
                      Styles.Content = cxstylCor3
                      Width = 59
                    end
                    object cxgrdRecebimentoDBTableView1JUROS_ABERTO: TcxGridDBColumn
                      DataBinding.FieldName = 'JUROS_ABERTO'
                      Width = 80
                    end
                    object cxgrdRecebimentoDBTableView1REC_VALOR_JUROS: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_VALOR_JUROS'
                      Width = 79
                    end
                    object cxgrdRecebimentoDBTableView1REC_PLANO_CONTAS: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_PLANO_CONTAS'
                      Visible = False
                      Width = 87
                    end
                    object cxgrdbclmnCadastroDBTableView1REC_MULTA: TcxGridDBColumn
                      DataBinding.FieldName = 'REC_MULTA'
                      Styles.Content = cxstylCor3
                      Width = 54
                    end
                  end
                  object cxgrdRecebimentoLevel1: TcxGridLevel
                    GridView = cxgrdRecebimentoDBTableView1
                  end
                end
                object Panel6: TPanel
                  Left = 2
                  Top = 362
                  Width = 1426
                  Height = 40
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlControlesCheque'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 1
                  object btnAlterarRec: TBitBtn
                    AlignWithMargins = True
                    Left = 123
                    Top = 5
                    Width = 112
                    Height = 30
                    Align = alLeft
                    Caption = 'Alterar [F3]'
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
                      FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                      6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                      A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                      F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                      7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                      C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                      A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                      D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                      C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                      F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                      75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                      A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                      2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                      DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                      BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                      FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                      53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                      8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                      6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                      9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                      E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                      A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                      FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                      3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                      00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                      A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                      FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                      41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                      865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                      EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                      73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                      FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                      6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                      00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                      BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                      FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                      E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                      62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                      F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                      6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                      FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                      8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                      00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                      CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                      FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                      EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                      533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                      FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                      A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                      FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                      A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                      00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                      BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                      F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                      8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                      BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                      96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                      00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                      F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                      6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                      028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                      D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                      B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                      00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                      F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                      856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                      00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                      94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                      C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                      0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                      89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                      0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                      9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                      CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                      00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                      C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 1
                    OnClick = btnAlterarRecClick
                  end
                  object btnVisualizaRec: TBitBtn
                    AlignWithMargins = True
                    Left = 5
                    Top = 5
                    Width = 112
                    Height = 30
                    Align = alLeft
                    Caption = 'Visualizar [F4]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                      A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                      7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                      93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                      B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                      76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                      35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                      93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                      A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                      886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                      CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                      4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                      7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                      1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                      FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                      F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                      669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                      E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                      971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                      EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                      3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                      D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                      8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                      4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                      C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                      739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                      969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                      E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                      F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                      39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                      F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                      8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                      84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                      A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                      70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                      C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                      B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                      D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                      35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                      86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                      8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                      00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                      FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                      B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                      7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                      6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                      6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    OnClick = btnVisualizaRecClick
                  end
                end
              end
            end
            object tsBorderoRecebimento: TTabSheet
              Caption = 'Border'#244' Recebimento'
              ImageIndex = 5
              object Panel4: TPanel
                Left = 0
                Top = 0
                Width = 1430
                Height = 404
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object Panel5: TPanel
                  Left = 2
                  Top = 362
                  Width = 1426
                  Height = 40
                  Align = alBottom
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
                  object btnIncluirBordero: TBitBtn
                    AlignWithMargins = True
                    Left = 126
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Incluir [F2]'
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
                    TabOrder = 1
                    OnClick = btnIncluirBorderoClick
                  end
                  object btnVisualizarBordero: TBitBtn
                    AlignWithMargins = True
                    Left = 5
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Visualizar [F4]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                      A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                      7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                      93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                      B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                      76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                      35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                      93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                      A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                      886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                      CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                      4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                      7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                      1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                      FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                      F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                      669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                      E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                      971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                      EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                      3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                      D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                      8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                      4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                      C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                      739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                      969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                      E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                      F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                      39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                      F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                      8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                      84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                      A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                      70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                      C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                      B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                      D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                      35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                      86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                      8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                      00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                      FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                      B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                      7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                      6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                      6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    OnClick = btnVisualizarBorderoClick
                  end
                  object btnCancelarBordero: TBitBtn
                    AlignWithMargins = True
                    Left = 247
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Cancelar [F11]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0019EB0008C900006EFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF00006E0001D90004E100006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A59696966B6B6BFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B9696969999996B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0019EB0019EB0019EB00
                      07C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0001D60008EA
                      0008EA0006EA00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9
                      A9A9A9A9A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B
                      6B6B9696969999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E0014D90021EB0019EB0019EB0008C900006EFF00FFFF00FFFF00
                      FFFF00FF00006E0001D60008EA0006EA0008EA0007C900006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A99696966B6B6B
                      FF00FFFF00FFFF00FFFF00FF6B6B6B969696999999A5A5A59999999696966B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0014D60019EB00
                      19EB0019EB0008C900006EFF00FFFF00FF00006E0004E10008EA0008EA0008EA
                      0007C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BA5A5A5A9A9A9A9A9A9A9A9A99999996B6B6BFF00FFFF00FF6B6B6B99999999
                      9999A5A5A59999999696966B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E0014D60021EB0019EB0019EB0014D600006E0000
                      6E0004E10006EA0006EA0008EA0007C900006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9
                      9999996B6B6B6B6B6B999999999999A5A5A59999999696966B6B6BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00
                      14D60021EB0019EB0019EB0014D90006EA0008EA0006EA0008EA0001D900006E
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9A5A5A5999999A5A5A599999999
                      99999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF00006E001AD60021EB0019EB0012EB0008
                      EA0008EA0008EA0001D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1
                      A9A9A9A5A5A5A5A5A5999999A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF00006E0019DE0019EB0012EB0019EB0012EB000ED600006EFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A5A5A5A5A5A5A5A5A59999996B
                      6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0020E70021EB0019EB0019
                      EB0019EB0014D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9
                      A9A9A9A9A9A9A9A9A9A5A5A5A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00
                      006E032AE70129EB0021EB0021EB0021EB0019EB0021EB0014D600006EFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1B1B1A9A9A9A9A9A9A9A9A9A9A9A9A5
                      A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF00006E0428DC0931EB0129EB0129EB0019DE001A
                      D60129EB0021EB0021EB0014D600006EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9B9B9B9B1B1B1
                      B1B1B1A9A9A9A9A9A9B1B1B1A9A9A9A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E092FE009
                      31EB0931EB0E39EB0121D700006E00006E001AD60129EB0021EB0021EB0014D6
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A9A9A96B6B6B6B6B6BA5A5A5B1B1B1B1
                      B1B1A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0E36E0123EEB123EEB0E39EB0220CC00006EFF00FFFF00
                      FF00006E0015CC0129EB0021EB0021EB001AD600006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A5A5A5
                      6B6B6BFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A9A9A9A5A5A56B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E143FE61543EB123EEB12
                      3EEB0220CC00006EFF00FFFF00FFFF00FFFF00FF00006E0015CC0129EB0129EB
                      0021EB0019DE00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB9B9
                      B9C0C0C0B9B9B9C0C0C0A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FF6B6B6B99
                      9999B1B1B1B1B1B1A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E1846EA1846EA1846EA0220CC00006EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF00006E0015CC0129EB0129EB0019DE00006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BC0C0C0C0C0C0C0C0C0A5A5A56B6B6BFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A5A5A56B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E1842E20A28C900
                      006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0018CD
                      0121D700006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BB9B9B9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF6B6B6BA5A5A5A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    TabOrder = 2
                    OnClick = btnCancelarBorderoClick
                  end
                end
                object cxgrdBorderoRecebimento: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1426
                  Height = 360
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxGridDBTableView3: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    DataController.DataModeController.SmartRefresh = True
                    DataController.DataSource = DMCarga.dsLISTA_BORDERO_REC
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'BDR_VALOR_CHEQUE'
                        Column = cxgrdCadastroDBTableView1BDR_VALOR_CHEQUE
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'BDR_VALOR_CREDITO'
                        Column = cxgrdCadastroDBTableView1BDR_VALOR_CREDITO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'BDR_VALOR_JUROS'
                        Column = cxgrdCadastroDBTableView1BDR_VALOR_JUROS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
                        Column = cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_CARTAO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
                        Column = cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_DINHEIRO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
                        Column = cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_TOTAL
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'BDR_VALOR_RECEBIMENTO'
                        Column = cxgrdCadastroDBTableView1BDR_VALOR_RECEBIMENTO
                      end
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'BDR_ID'
                        Column = cxgrdCadastroDBTableView1BDR_STATUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'BDR_VALOR_TOTAL_RECEBER'
                        Column = cxgrdCadastroDBTableView1BDR_VALOR_TOTAL_RECEBER
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsCustomize.ColumnsQuickCustomization = True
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
                    object cxgrdCadastroDBTableView1BDR_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'ATIVO'
                          ImageIndex = 1
                          Value = 'A'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 2
                          Value = 'C'
                        end>
                      Properties.PopupAlignment = taCenter
                      Properties.ShowDescriptions = False
                      Width = 48
                    end
                    object cxgrdCadastroDBTableView1BDR_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_ID'
                    end
                    object cxgrdCadastroDBTableView1BDR_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_DT_EMISSAO'
                      Width = 78
                    end
                    object cxgrdCadastroDBTableView1BDR_VALOR_TOTAL_RECEBER: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_VALOR_TOTAL_RECEBER'
                      Styles.Content = cxstylCor3
                      Width = 94
                    end
                    object cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_TOTAL: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
                      Styles.Content = cxstylCor3
                      Width = 85
                    end
                    object cxgrdCadastroDBTableView1BDR_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_CLIENTE'
                      Width = 73
                    end
                    object cxGridDBColumn1: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                      Width = 376
                    end
                    object cxgrdCadastroDBTableView1BDR_VALOR_RECEBIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_VALOR_RECEBIMENTO'
                      Visible = False
                      Width = 105
                    end
                    object cxgrdCadastroDBTableView1BDR_VALOR_JUROS: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_VALOR_JUROS'
                      Visible = False
                      Width = 75
                    end
                    object cxgrdCadastroDBTableView1BDR_VALOR_CREDITO: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_VALOR_CREDITO'
                      Visible = False
                      Width = 75
                    end
                    object cxgrdCadastroDBTableView1BDR_VALOR_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_VALOR_CHEQUE'
                      Width = 79
                    end
                    object cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
                      Width = 78
                    end
                    object cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
                      Width = 75
                    end
                    object cxgrdbclmnCadastroDBTableView1BDR_VALOR_MOV_BANCARIA: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_VALOR_MOV_BANCARIA'
                      Styles.Content = cxstylCor3
                      Width = 86
                    end
                    object cxgrdbclmnCadastroDBTableView1BDR_DT_LANCAMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_DT_LANCAMENTO'
                      Visible = False
                    end
                    object cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_QUANTIDADE_CHEQUE'
                      Visible = False
                    end
                    object cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_RECEBIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_QUANTIDADE_RECEBIMENTO'
                      Visible = False
                    end
                    object cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_CREDITO: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_QUANTIDADE_CREDITO'
                      Visible = False
                    end
                    object cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_JUROS: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_QUANTIDADE_JUROS'
                      Visible = False
                    end
                    object cxgrdbclmnCadastroDBTableView1BDR_USUARIO: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_USUARIO'
                      Visible = False
                    end
                    object cxgrdbclmnCadastroDBTableView1BDR_FECHAMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'BDR_FECHAMENTO'
                      Visible = False
                    end
                  end
                  object cxGridLevel2: TcxGridLevel
                    GridView = cxGridDBTableView3
                  end
                end
              end
            end
            object tsChequesRecebidos: TTabSheet
              Caption = 'Cheques Recebidos'
              ImageIndex = 6
              object pnlChequeRecebidos: TPanel
                Left = 0
                Top = 0
                Width = 1430
                Height = 404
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
                object pnlControlesCheque: TPanel
                  Left = 2
                  Top = 362
                  Width = 1426
                  Height = 40
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlControlesCheque'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 0
                  object btnAlterarCheque: TBitBtn
                    AlignWithMargins = True
                    Left = 123
                    Top = 5
                    Width = 112
                    Height = 30
                    Align = alLeft
                    Caption = 'Alterar [F3]'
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
                      FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                      6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                      A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                      F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                      7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                      C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                      A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                      D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                      C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                      F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                      75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                      A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                      2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                      DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                      BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                      FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                      53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                      8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                      6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                      9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                      E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                      A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                      FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                      3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                      00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                      A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                      FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                      41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                      865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                      EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                      73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                      FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                      6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                      00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                      BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                      FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                      E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                      62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                      F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                      6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                      FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                      8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                      00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                      CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                      FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                      EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                      533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                      FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                      A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                      FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                      A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                      00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                      BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                      F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                      8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                      BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                      96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                      00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                      F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                      6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                      028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                      D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                      B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                      00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                      F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                      856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                      00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                      94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                      C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                      0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                      89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                      0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                      9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                      CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                      00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                      C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 1
                    OnClick = btnAlterarChequeClick
                  end
                  object btnVisualizarCheque: TBitBtn
                    AlignWithMargins = True
                    Left = 5
                    Top = 5
                    Width = 112
                    Height = 30
                    Align = alLeft
                    Caption = 'Visualizar [F4]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                      A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                      7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                      93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                      B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                      76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                      35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                      93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                      A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                      886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                      CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                      4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                      7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                      1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                      FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                      F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                      669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                      E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                      971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                      EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                      3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                      D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                      8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                      4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                      C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                      739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                      969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                      E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                      F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                      39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                      F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                      8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                      84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                      A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                      70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                      C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                      B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                      D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                      35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                      86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                      8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                      00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                      FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                      B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                      7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                      6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                      6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    OnClick = btnVisualizarChequeClick
                  end
                end
                object cxgrdChequesRecebidos: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1426
                  Height = 360
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxGridDBTableView4: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    DataController.DataModeController.SmartRefresh = True
                    DataController.DataSource = DMCarga.dsLISTA_CHEQUE_RECEBIDO
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'CHR_ID'
                        Column = cxgrdCadastroDBTableView1CHR_STATUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'CHR_VALOR_CHEQUE'
                        Column = cxgrdCadastroDBTableView1CHR_VALOR_CHEQUE
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsCustomize.ColumnsQuickCustomization = True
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
                    object cxgrdCadastroDBTableView1CHR_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'AB'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 2
                          Value = 'CN'
                        end
                        item
                          Description = 'BAIXADO'
                          ImageIndex = 1
                          Value = 'BX'
                        end>
                      Properties.PopupAlignment = taCenter
                      Properties.ShowDescriptions = False
                      Width = 45
                    end
                    object cxgrdCadastroDBTableView1CHR_SITUACAO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_SITUACAO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'RECEBIDO'
                          ImageIndex = 11
                          Value = 'CR'
                        end
                        item
                          Description = ' DEPOSITADO'
                          ImageIndex = 9
                          Value = 'CD'
                        end
                        item
                          Description = 'DEVOLVIDO'
                          ImageIndex = 12
                          Value = 'C1'
                        end
                        item
                          Description = 'DEVOLVIDO 2'
                          ImageIndex = 13
                          Value = 'C2'
                        end
                        item
                          Description = 'INADIPLENTE'
                          ImageIndex = 14
                          Value = 'CI'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 8
                          Value = 'CC'
                        end
                        item
                          Description = 'PASSADO'
                          ImageIndex = 10
                          Value = 'CP'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 51
                    end
                    object cxgrdCadastroDBTableView1CHR_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_ID'
                    end
                    object cxgrdCadastroDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_NUMERO_CHEQUE'
                    end
                    object cxgrdCadastroDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_NUMERO_AGENCIA'
                    end
                    object cxgrdCadastroDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_NUMERO_CONTA'
                    end
                    object cxgrdCadastroDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_DT_EMISSAO'
                    end
                    object cxgrdCadastroDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_DT_VENCIMENTO'
                    end
                    object cxgrdCadastroDBTableView1CHR_VENCIMENTO_ORIGINAL: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_VENCIMENTO_ORIGINAL'
                      Width = 76
                    end
                    object cxgrdCadastroDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_VALOR_CHEQUE'
                      Styles.Content = cxstylCor3
                      Width = 91
                    end
                    object cxgrdCadastroDBTableView1CHR_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_CLIENTE'
                    end
                    object cxGridDBColumn2: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                      Width = 265
                    end
                    object cxgrdbclmnCadastroDBTableView1CHR_TITULAR: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_TITULAR'
                      Visible = False
                    end
                    object cxgrdbclmnCadastroDBTableView1CHR_TIPO_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_TIPO_CHEQUE'
                      Visible = False
                    end
                    object cxgrdbclmnCadastroDBTableView1CHR_BANCO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_BANCO'
                      Visible = False
                    end
                    object cxgrdbclmnCadastroDBTableView1CHR_FECHAMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_FECHAMENTO'
                      Visible = False
                    end
                    object cxgrdCadastroDBTableView1CHR_CAIXA: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_CAIXA'
                    end
                    object cxgrdCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'CAX_DESCRICAO'
                      Width = 125
                    end
                  end
                  object cxGridLevel4: TcxGridLevel
                    GridView = cxGridDBTableView4
                  end
                end
              end
            end
            object tsDevolucao: TTabSheet
              Caption = 'Devolu'#231#245'es'
              ImageIndex = 7
              object pnlDevolucao: TPanel
                Left = 0
                Top = 0
                Width = 1430
                Height = 404
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object Panel8: TPanel
                  Left = 2
                  Top = 362
                  Width = 1426
                  Height = 40
                  Align = alBottom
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
                  object btnIncluirDevolucao: TBitBtn
                    AlignWithMargins = True
                    Left = 126
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Incluir [F2]'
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
                    TabOrder = 1
                    OnClick = btnIncluirDevolucaoClick
                  end
                  object btnVisualizarDevolucao: TBitBtn
                    AlignWithMargins = True
                    Left = 5
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Visualizar [F4]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                      A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                      7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                      93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                      B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                      76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                      35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                      93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                      A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                      886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                      CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                      4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                      7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                      1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                      FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                      F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                      669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                      E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                      971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                      EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                      3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                      D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                      8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                      4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                      C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                      739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                      969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                      E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                      F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                      39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                      F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                      8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                      84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                      A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                      70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                      C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                      B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                      D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                      35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                      86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                      8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                      00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                      FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                      B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                      7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                      6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                      6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    OnClick = btnVisualizarDevolucaoClick
                  end
                  object btnCancelarDevolucao: TBitBtn
                    AlignWithMargins = True
                    Left = 247
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Cancelar [F11]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0019EB0008C900006EFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF00006E0001D90004E100006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A59696966B6B6BFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B9696969999996B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0019EB0019EB0019EB00
                      07C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0001D60008EA
                      0008EA0006EA00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9
                      A9A9A9A9A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B
                      6B6B9696969999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E0014D90021EB0019EB0019EB0008C900006EFF00FFFF00FFFF00
                      FFFF00FF00006E0001D60008EA0006EA0008EA0007C900006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A99696966B6B6B
                      FF00FFFF00FFFF00FFFF00FF6B6B6B969696999999A5A5A59999999696966B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0014D60019EB00
                      19EB0019EB0008C900006EFF00FFFF00FF00006E0004E10008EA0008EA0008EA
                      0007C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BA5A5A5A9A9A9A9A9A9A9A9A99999996B6B6BFF00FFFF00FF6B6B6B99999999
                      9999A5A5A59999999696966B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E0014D60021EB0019EB0019EB0014D600006E0000
                      6E0004E10006EA0006EA0008EA0007C900006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9
                      9999996B6B6B6B6B6B999999999999A5A5A59999999696966B6B6BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00
                      14D60021EB0019EB0019EB0014D90006EA0008EA0006EA0008EA0001D900006E
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9A5A5A5999999A5A5A599999999
                      99999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF00006E001AD60021EB0019EB0012EB0008
                      EA0008EA0008EA0001D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1
                      A9A9A9A5A5A5A5A5A5999999A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF00006E0019DE0019EB0012EB0019EB0012EB000ED600006EFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A5A5A5A5A5A5A5A5A59999996B
                      6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0020E70021EB0019EB0019
                      EB0019EB0014D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9
                      A9A9A9A9A9A9A9A9A9A5A5A5A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00
                      006E032AE70129EB0021EB0021EB0021EB0019EB0021EB0014D600006EFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1B1B1A9A9A9A9A9A9A9A9A9A9A9A9A5
                      A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF00006E0428DC0931EB0129EB0129EB0019DE001A
                      D60129EB0021EB0021EB0014D600006EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9B9B9B9B1B1B1
                      B1B1B1A9A9A9A9A9A9B1B1B1A9A9A9A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E092FE009
                      31EB0931EB0E39EB0121D700006E00006E001AD60129EB0021EB0021EB0014D6
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A9A9A96B6B6B6B6B6BA5A5A5B1B1B1B1
                      B1B1A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0E36E0123EEB123EEB0E39EB0220CC00006EFF00FFFF00
                      FF00006E0015CC0129EB0021EB0021EB001AD600006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A5A5A5
                      6B6B6BFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A9A9A9A5A5A56B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E143FE61543EB123EEB12
                      3EEB0220CC00006EFF00FFFF00FFFF00FFFF00FF00006E0015CC0129EB0129EB
                      0021EB0019DE00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB9B9
                      B9C0C0C0B9B9B9C0C0C0A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FF6B6B6B99
                      9999B1B1B1B1B1B1A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E1846EA1846EA1846EA0220CC00006EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF00006E0015CC0129EB0129EB0019DE00006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BC0C0C0C0C0C0C0C0C0A5A5A56B6B6BFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A5A5A56B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E1842E20A28C900
                      006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0018CD
                      0121D700006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BB9B9B9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF6B6B6BA5A5A5A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    TabOrder = 2
                    OnClick = btnCancelarDevolucaoClick
                  end
                end
                object cxgrdDevolucao: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1426
                  Height = 360
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxgrdDevolucaoDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    DataController.DataModeController.SmartRefresh = True
                    DataController.DataSource = DMCarga.dsLISTA_DEVOLUCAO
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Kind = skCount
                        Column = cxgrdDevolucaoDBTableView1DEV_STAUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        Column = cxgrdDevolucaoDBTableView1DEV_TOTAL_DEVOLUCAO
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsCustomize.ColumnsQuickCustomization = True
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
                    object cxgrdDevolucaoDBTableView1DEV_STAUS: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'NORMAL'
                          ImageIndex = 0
                          Value = 'N'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 2
                          Value = 'C'
                        end>
                      Properties.ShowDescriptions = False
                      FooterAlignmentHorz = taCenter
                      Width = 48
                    end
                    object cxgrdDevolucaoDBTableView1DEV_ID: TcxGridDBColumn
                      Caption = 'Devolu'#231#227'o'
                      DataBinding.FieldName = 'DEV_ID'
                      Width = 70
                    end
                    object cxgrdDevolucaoDBTableView1DEV_PEDIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_PEDIDO'
                      Width = 72
                    end
                    object cxgrdDevolucaoDBTableView1DEV_ORCAMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_ORCAMENTO'
                      Width = 94
                    end
                    object cxgrdDevolucaoDBTableView1DEV_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_DT_EMISSAO'
                      Width = 72
                    end
                    object cxgrdDevolucaoDBTableView1DEV_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_CLIENTE'
                      Width = 76
                    end
                    object cxgrdDevolucaoDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                      Width = 338
                    end
                    object cxgrdDevolucaoDBTableView1DEV_TOTAL_DEVOLUCAO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_TOTAL_DEVOLUCAO'
                      Styles.Content = cxstylCor3
                      Width = 83
                    end
                    object cxgrdbclmnCadastroDBTableView1DEV_VENDEDOR: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_VENDEDOR'
                    end
                    object cxgrdDevolucaoDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn
                      Caption = 'Nome Vendedor'
                      DataBinding.FieldName = 'VDR_FANTASIA_APELIDO'
                      Width = 172
                    end
                    object cxgrdbclmnCadastroDBTableView1DEV_USUARIO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_USUARIO'
                    end
                    object cxGridDBColumn3: TcxGridDBColumn
                      DataBinding.FieldName = 'USU_NOME'
                      Width = 227
                    end
                    object cxgrdDevolucaoDBTableView1DEV_MOTIVO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_MOTIVO'
                    end
                    object cxgrdDevolucaoDBTableView1DEVM_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEVM_DESCRICAO'
                      Width = 280
                    end
                  end
                  object cxgrdDevolucaoLevel1: TcxGridLevel
                    GridView = cxgrdDevolucaoDBTableView1
                  end
                end
              end
            end
            object tsMovCaixa: TTabSheet
              Caption = 'Movimento de Caixa'
              ImageIndex = 8
              object pnlMovCaixa: TPanel
                Left = 0
                Top = 0
                Width = 1430
                Height = 404
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object Panel9: TPanel
                  Left = 2
                  Top = 362
                  Width = 1426
                  Height = 40
                  Align = alBottom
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
                  object btnIncluirMovCaixa: TBitBtn
                    AlignWithMargins = True
                    Left = 126
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Incluir [F2]'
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
                    TabOrder = 1
                    OnClick = btnIncluirMovCaixaClick
                  end
                  object btnVisualizarMovCaixa: TBitBtn
                    AlignWithMargins = True
                    Left = 5
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Visualizar [F4]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                      A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                      7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                      93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                      B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                      76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                      35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                      93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                      A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                      886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                      CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                      4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                      7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                      1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                      FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                      F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                      669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                      E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                      971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                      EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                      3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                      D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                      8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                      4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                      C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                      739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                      969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                      E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                      F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                      39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                      F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                      8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                      84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                      A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                      70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                      C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                      B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                      D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                      35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                      86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                      8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                      00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                      FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                      B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                      7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                      6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                      6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    OnClick = btnVisualizarMovCaixaClick
                  end
                  object btnCancelarMovCaixa: TBitBtn
                    AlignWithMargins = True
                    Left = 485
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Cancelar [F11]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0019EB0008C900006EFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF00006E0001D90004E100006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A59696966B6B6BFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B9696969999996B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0019EB0019EB0019EB00
                      07C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0001D60008EA
                      0008EA0006EA00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9
                      A9A9A9A9A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B
                      6B6B9696969999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E0014D90021EB0019EB0019EB0008C900006EFF00FFFF00FFFF00
                      FFFF00FF00006E0001D60008EA0006EA0008EA0007C900006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A99696966B6B6B
                      FF00FFFF00FFFF00FFFF00FF6B6B6B969696999999A5A5A59999999696966B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0014D60019EB00
                      19EB0019EB0008C900006EFF00FFFF00FF00006E0004E10008EA0008EA0008EA
                      0007C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BA5A5A5A9A9A9A9A9A9A9A9A99999996B6B6BFF00FFFF00FF6B6B6B99999999
                      9999A5A5A59999999696966B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E0014D60021EB0019EB0019EB0014D600006E0000
                      6E0004E10006EA0006EA0008EA0007C900006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9
                      9999996B6B6B6B6B6B999999999999A5A5A59999999696966B6B6BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00
                      14D60021EB0019EB0019EB0014D90006EA0008EA0006EA0008EA0001D900006E
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9A5A5A5999999A5A5A599999999
                      99999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF00006E001AD60021EB0019EB0012EB0008
                      EA0008EA0008EA0001D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1
                      A9A9A9A5A5A5A5A5A5999999A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF00006E0019DE0019EB0012EB0019EB0012EB000ED600006EFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A5A5A5A5A5A5A5A5A59999996B
                      6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0020E70021EB0019EB0019
                      EB0019EB0014D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9
                      A9A9A9A9A9A9A9A9A9A5A5A5A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00
                      006E032AE70129EB0021EB0021EB0021EB0019EB0021EB0014D600006EFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1B1B1A9A9A9A9A9A9A9A9A9A9A9A9A5
                      A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF00006E0428DC0931EB0129EB0129EB0019DE001A
                      D60129EB0021EB0021EB0014D600006EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9B9B9B9B1B1B1
                      B1B1B1A9A9A9A9A9A9B1B1B1A9A9A9A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E092FE009
                      31EB0931EB0E39EB0121D700006E00006E001AD60129EB0021EB0021EB0014D6
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A9A9A96B6B6B6B6B6BA5A5A5B1B1B1B1
                      B1B1A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0E36E0123EEB123EEB0E39EB0220CC00006EFF00FFFF00
                      FF00006E0015CC0129EB0021EB0021EB001AD600006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A5A5A5
                      6B6B6BFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A9A9A9A5A5A56B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E143FE61543EB123EEB12
                      3EEB0220CC00006EFF00FFFF00FFFF00FFFF00FF00006E0015CC0129EB0129EB
                      0021EB0019DE00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB9B9
                      B9C0C0C0B9B9B9C0C0C0A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FF6B6B6B99
                      9999B1B1B1B1B1B1A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E1846EA1846EA1846EA0220CC00006EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF00006E0015CC0129EB0129EB0019DE00006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BC0C0C0C0C0C0C0C0C0A5A5A56B6B6BFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A5A5A56B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E1842E20A28C900
                      006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0018CD
                      0121D700006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BB9B9B9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF6B6B6BA5A5A5A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    TabOrder = 2
                    OnClick = btnCancelarMovCaixaClick
                  end
                  object btnAlterarMovCaixa: TBitBtn
                    AlignWithMargins = True
                    Left = 247
                    Top = 5
                    Width = 113
                    Height = 30
                    Align = alLeft
                    Caption = 'Alterar [F3]'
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
                      FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                      6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                      A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                      F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                      7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                      C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                      A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                      D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                      C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                      F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                      75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                      A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                      2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                      DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                      BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                      FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                      53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                      8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                      6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                      9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                      E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                      A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                      FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                      3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                      00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                      A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                      FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                      41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                      865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                      EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                      73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                      FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                      6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                      00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                      BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                      FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                      E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                      62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                      F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                      6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                      FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                      8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                      00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                      CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                      FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                      EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                      533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                      FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                      A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                      FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                      A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                      00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                      BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                      F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                      8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                      BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                      96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                      00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                      F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                      6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                      028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                      D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                      B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                      00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                      F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                      856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                      00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                      94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                      C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                      0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                      89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                      0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                      9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                      CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                      00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                      C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 3
                    OnClick = btnAlterarMovCaixaClick
                  end
                  object btnExcluirMovCaixa: TBitBtn
                    AlignWithMargins = True
                    Left = 366
                    Top = 5
                    Width = 113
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
                    TabOrder = 4
                    OnClick = btnExcluirMovCaixaClick
                  end
                end
                object cxgrdMovCaixa: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1426
                  Height = 360
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxgrdMovCaixaDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    DataController.DataModeController.SmartRefresh = True
                    DataController.DataSource = DMCarga.dsLISTA_MOVIMENTO_CAIXA
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'MOV_ID'
                        Column = cxgrdbclmnCadastroDBTableView1MOV_STATUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        Column = cxgrdbclmnCadastroDBTableView1MOV_VALOR
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsCustomize.ColumnsQuickCustomization = True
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
                    object cxgrdbclmnCadastroDBTableView1MOV_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'COMPENSADO'
                          ImageIndex = 1
                          Value = 'P'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 2
                          Value = 'C'
                        end
                        item
                          Description = 'AGENDADO'
                          ImageIndex = 0
                          Value = 'A'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 47
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_ID'
                      Width = 77
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_DT_EMISSAO'
                      Width = 88
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_DEBITO_CREDITO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_DEBITO_CREDITO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Items = <
                        item
                          Description = 'D'#201'BITO'
                          ImageIndex = 0
                          Value = 'D'
                        end
                        item
                          Description = 'CR'#201'DITO'
                          Value = 'C'
                        end>
                      Width = 95
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_ESPECIE_MOEDA: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_ESPECIE_MOEDA'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Items = <
                        item
                          Description = 'DINHEIRO'
                          ImageIndex = 0
                          Value = 'DN'
                        end
                        item
                          Description = 'CART'#195'O'
                          Value = 'CC'
                        end
                        item
                          Description = 'CHEQUE'
                          Value = 'CH'
                        end
                        item
                          Description = 'TRANS.BANC.'
                          Value = 'TB'
                        end
                        item
                          Description = 'BOLETO'
                          Value = 'BL'
                        end
                        item
                          Description = 'CR'#201'DITO'
                          Value = 'CR'
                        end>
                      Width = 101
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_VALOR: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_VALOR'
                      Styles.Content = cxstylCor3
                      Width = 90
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_DT_AGENDADO'
                      Width = 90
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_DT_COMPENSADO'
                      Width = 92
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_HISTORICO'
                      Width = 238
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_CAIXA: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_CAIXA'
                      Width = 47
                    end
                    object cxgrdbclmnCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'CAX_DESCRICAO'
                      Width = 174
                    end
                    object cxgrdbclmnCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn
                      DataBinding.FieldName = 'PLC_CODIGO'
                      Width = 90
                    end
                    object cxgrdbclmnCadastroDBTableView1PLC_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PLC_DESCRICAO'
                      Width = 169
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_USUARIO'
                    end
                    object cxGridDBColumn4: TcxGridDBColumn
                      DataBinding.FieldName = 'USU_NOME'
                      Width = 158
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_ORIGEM'
                      Width = 95
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_ID_ORIGEM'
                      Width = 78
                    end
                    object cxgrdbclmnCadastroDBTableView1MOV_FECHAMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_FECHAMENTO'
                    end
                  end
                  object cxgrdMovCaixaLevel1: TcxGridLevel
                    GridView = cxgrdMovCaixaDBTableView1
                  end
                end
              end
            end
            object tsPagamentos: TTabSheet
              Caption = 'Pagamentos'
              ImageIndex = 9
              object Panel7: TPanel
                Left = 0
                Top = 0
                Width = 1430
                Height = 404
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object Panel10: TPanel
                  Left = 2
                  Top = 362
                  Width = 1426
                  Height = 40
                  Align = alBottom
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
                  object btnIncluirPag: TBitBtn
                    AlignWithMargins = True
                    Left = 126
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Incluir [F2]'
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
                    TabOrder = 1
                    OnClick = btnIncluirPagClick
                  end
                  object btnVisualizarPag: TBitBtn
                    AlignWithMargins = True
                    Left = 5
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Visualizar [F4]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                      A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                      7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                      93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                      B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                      76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                      35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                      93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                      A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                      886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                      CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                      4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                      7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                      1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                      FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                      F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                      669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                      E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                      971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                      EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                      3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                      D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                      8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                      4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                      C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                      739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                      969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                      E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                      F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                      39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                      F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                      8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                      84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                      A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                      70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                      C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                      B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                      D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                      35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                      86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                      8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                      00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                      FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                      B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                      7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                      6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                      6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    OnClick = btnVisualizarPagClick
                  end
                  object btnAlterarPag: TBitBtn
                    AlignWithMargins = True
                    Left = 247
                    Top = 5
                    Width = 113
                    Height = 30
                    Align = alLeft
                    Caption = 'Alterar [F3]'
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
                      FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                      6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                      A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                      F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                      7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                      C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                      A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                      D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                      C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                      F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                      75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                      A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                      2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                      DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                      BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                      FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                      53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                      8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                      6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                      9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                      E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                      A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                      FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                      3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                      00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                      A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                      FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                      41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                      865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                      EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                      73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                      FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                      6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                      00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                      BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                      FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                      E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                      62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                      F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                      6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                      FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                      8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                      00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                      CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                      FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                      EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                      533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                      FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                      A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                      FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                      A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                      00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                      BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                      F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                      8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                      BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                      96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                      00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                      F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                      6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                      028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                      D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                      B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                      00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                      F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                      856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                      00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                      94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                      C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                      0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                      89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                      0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                      9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                      CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                      00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                      C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 2
                    OnClick = btnAlterarPagClick
                  end
                  object btnExcluirPag: TBitBtn
                    AlignWithMargins = True
                    Left = 366
                    Top = 5
                    Width = 113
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
                    TabOrder = 3
                    OnClick = btnExcluirPagClick
                  end
                  object btnCancelarPag: TBitBtn
                    AlignWithMargins = True
                    Left = 485
                    Top = 5
                    Width = 115
                    Height = 30
                    Align = alLeft
                    Caption = 'Cancelar [F11]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0019EB0008C900006EFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF00006E0001D90004E100006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A59696966B6B6BFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B9696969999996B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0019EB0019EB0019EB00
                      07C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0001D60008EA
                      0008EA0006EA00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9
                      A9A9A9A9A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B
                      6B6B9696969999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E0014D90021EB0019EB0019EB0008C900006EFF00FFFF00FFFF00
                      FFFF00FF00006E0001D60008EA0006EA0008EA0007C900006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A99696966B6B6B
                      FF00FFFF00FFFF00FFFF00FF6B6B6B969696999999A5A5A59999999696966B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0014D60019EB00
                      19EB0019EB0008C900006EFF00FFFF00FF00006E0004E10008EA0008EA0008EA
                      0007C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BA5A5A5A9A9A9A9A9A9A9A9A99999996B6B6BFF00FFFF00FF6B6B6B99999999
                      9999A5A5A59999999696966B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E0014D60021EB0019EB0019EB0014D600006E0000
                      6E0004E10006EA0006EA0008EA0007C900006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9
                      9999996B6B6B6B6B6B999999999999A5A5A59999999696966B6B6BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00
                      14D60021EB0019EB0019EB0014D90006EA0008EA0006EA0008EA0001D900006E
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9A5A5A5999999A5A5A599999999
                      99999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF00006E001AD60021EB0019EB0012EB0008
                      EA0008EA0008EA0001D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1
                      A9A9A9A5A5A5A5A5A5999999A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF00006E0019DE0019EB0012EB0019EB0012EB000ED600006EFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A5A5A5A5A5A5A5A5A59999996B
                      6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0020E70021EB0019EB0019
                      EB0019EB0014D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9
                      A9A9A9A9A9A9A9A9A9A5A5A5A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00
                      006E032AE70129EB0021EB0021EB0021EB0019EB0021EB0014D600006EFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1B1B1A9A9A9A9A9A9A9A9A9A9A9A9A5
                      A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF00006E0428DC0931EB0129EB0129EB0019DE001A
                      D60129EB0021EB0021EB0014D600006EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9B9B9B9B1B1B1
                      B1B1B1A9A9A9A9A9A9B1B1B1A9A9A9A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E092FE009
                      31EB0931EB0E39EB0121D700006E00006E001AD60129EB0021EB0021EB0014D6
                      00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A9A9A96B6B6B6B6B6BA5A5A5B1B1B1B1
                      B1B1A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF00006E0E36E0123EEB123EEB0E39EB0220CC00006EFF00FFFF00
                      FF00006E0015CC0129EB0021EB0021EB001AD600006EFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A5A5A5
                      6B6B6BFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A9A9A9A5A5A56B6B6BFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E143FE61543EB123EEB12
                      3EEB0220CC00006EFF00FFFF00FFFF00FFFF00FF00006E0015CC0129EB0129EB
                      0021EB0019DE00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB9B9
                      B9C0C0C0B9B9B9C0C0C0A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FF6B6B6B99
                      9999B1B1B1B1B1B1A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF00006E1846EA1846EA1846EA0220CC00006EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF00006E0015CC0129EB0129EB0019DE00006EFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF6B6B6BC0C0C0C0C0C0C0C0C0A5A5A56B6B6BFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A5A5A56B6B
                      6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E1842E20A28C900
                      006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0018CD
                      0121D700006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                      6BB9B9B9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF6B6B6BA5A5A5A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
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
                    TabOrder = 4
                    OnClick = btnCancelarPagClick
                  end
                end
                object cxgrdPagamentos: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1426
                  Height = 360
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxgrdPagamentosDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    DataController.DataModeController.SmartRefresh = True
                    DataController.DataSource = DMCarga.dsLISTA_PAGAMENTO
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'PAG_ID'
                        Column = cxgrdPagamentosDBTableView1PAG_STATUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'VALOR_DOCUMENTO'
                        Column = cxgrdPagamentosDBTableView1VALOR_DOCUMENTO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'VALOR_ABERTO'
                        Column = cxgrdPagamentosDBTableView1VALOR_ABERTO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'VALOR_DOCUMENTO'
                        Column = cxgrdPagamentosDBTableView1VALOR_DOCUMENTO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PAG_VALOR_ACRESCIMO'
                        Column = cxgrdPagamentosDBTableView1PAG_VALOR_ACRESCIMO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PAG_VALOR_DESCONTO'
                        Column = cxgrdPagamentosDBTableView1PAG_VALOR_DESCONTO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'VALOR_PAGO'
                        Column = cxgrdPagamentosDBTableView1VALOR_PAGO
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsCustomize.ColumnsQuickCustomization = True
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
                    object cxgrdPagamentosDBTableView1PAG_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'AB'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 2
                          Value = 'CN'
                        end
                        item
                          Description = 'BAIXADO'
                          ImageIndex = 1
                          Value = 'BX'
                        end
                        item
                          Description = 'PARCIALMENTE BAIXADO'
                          ImageIndex = 5
                          Value = 'PB'
                        end>
                      Properties.PopupAlignment = taCenter
                      Properties.ShowDescriptions = False
                      Width = 42
                    end
                    object cxgrdPagamentosDBTableView1PAG_TIPO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_TIPO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'DUPLICATA'
                          ImageIndex = 15
                          Value = 'DP'
                        end
                        item
                          Description = 'JUROS'
                          ImageIndex = 16
                          Value = 'JR'
                        end
                        item
                          Description = 'CR'#201'DITO'
                          ImageIndex = 17
                          Value = 'CR'
                        end>
                      Properties.PopupAlignment = taCenter
                      Properties.ShowDescriptions = False
                      Width = 33
                    end
                    object cxgrdPagamentosDBTableView1PAG_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_ID'
                    end
                    object cxgrdPagamentosDBTableView1PAG_DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DOCUMENTO'
                      Width = 85
                    end
                    object cxgrdPagamentosDBTableView1PARCELA: TcxGridDBColumn
                      DataBinding.FieldName = 'PARCELA'
                      Width = 58
                    end
                    object cxgrdPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DT_EMISSAO'
                      Width = 78
                    end
                    object cxgrdPagamentosDBTableView1PAG_DT_VENCIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DT_VENCIMENTO'
                      Width = 73
                    end
                    object cxgrdPagamentosDBTableView1DATA_ULT_PAG: TcxGridDBColumn
                      DataBinding.FieldName = 'DATA_ULT_PAG'
                      Width = 74
                    end
                    object cxgrdPagamentosDBTableView1PAG_VALOR: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_VALOR'
                      Visible = False
                      Styles.Content = cxstylCor3
                      Width = 71
                    end
                    object cxgrdPagamentosDBTableView1PAG_VALOR_DESCONTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_VALOR_DESCONTO'
                      Visible = False
                      Styles.Content = cxstylCor3
                      Width = 74
                    end
                    object cxgrdPagamentosDBTableView1PAG_VALOR_ACRESCIMO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_VALOR_ACRESCIMO'
                      Visible = False
                      Styles.Content = cxstylCor3
                      Width = 67
                    end
                    object cxgrdPagamentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_DOCUMENTO'
                      Styles.Content = cxstylCor3
                      Width = 93
                    end
                    object cxgrdPagamentosDBTableView1VALOR_ABERTO: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_ABERTO'
                      Styles.Content = cxstylCor3
                      Width = 86
                    end
                    object cxgrdPagamentosDBTableView1VALOR_PAGO: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_PAGO'
                      Styles.Content = cxstylCor3
                      Width = 81
                    end
                    object cxgrdPagamentosDBTableView1PAG_FORNECEDOR: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_FORNECEDOR'
                    end
                    object cxgrdPagamentosDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'FOR_RSOCIAL_NOME'
                      Width = 253
                    end
                    object cxgrdPagamentosDBTableView1PLC_CODIGO: TcxGridDBColumn
                      DataBinding.FieldName = 'PLC_CODIGO'
                      HeaderGlyphAlignmentHorz = taRightJustify
                      Width = 82
                    end
                    object cxgrdPagamentosDBTableView1PLC_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PLC_DESCRICAO'
                      Width = 151
                    end
                    object cxgrdPagamentosDBTableView1PAG_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_ORIGEM'
                      Visible = False
                      Width = 95
                    end
                    object cxgrdPagamentosDBTableView1PAG_ID_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_ID_ORIGEM'
                      Visible = False
                      Width = 86
                    end
                  end
                  object cxgrdPagamentosLevel1: TcxGridLevel
                    GridView = cxgrdPagamentosDBTableView1
                  end
                end
              end
            end
          end
        end
      end
      object tsObservacao: TTabSheet
        Caption = 'Observa'#231#227'o'
        ImageIndex = 1
        object pnl1: TPanel
          Left = 0
          Top = 0
          Width = 1442
          Height = 509
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          ParentBackground = False
          TabOrder = 0
          object GroupBox2: TGroupBox
            Left = 2
            Top = 2
            Width = 1438
            Height = 505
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
            TabOrder = 0
            object cxdbmCARG_OBSERVACAO: TcxDBMemo
              AlignWithMargins = True
              Left = 8
              Top = 21
              Align = alClient
              DataBinding.DataField = 'CARG_OBSERVACAO'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 476
              Width = 1422
            end
          end
        end
      end
      object tsAuditoria: TTabSheet
        Caption = 'Auditoria'
        ImageIndex = 2
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 1442
          Height = 509
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object Panel1: TPanel
            Left = 5
            Top = 448
            Width = 1432
            Height = 56
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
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
            TabOrder = 0
            object GroupBox1: TGroupBox
              Left = 5
              Top = 2
              Width = 1422
              Height = 49
              Align = alClient
              Caption = '| Legenda |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              object Image3: TImage
                Left = 602
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000005
                  5E49444154484B8D54694C545714BE4D7F1A6BEB124559ECC832304001710690
                  1191196618A12A830255441150700B5111A996C6D8A676494CEC8F26FEE80F6C
                  D3D6A54D63A2696A6D1B695D4AED0FD3466B9B26CACC9B61DE1B76B79E777ACE
                  9B79F8404CFAE3DC7BEE79E77EDF59EE3BE29010BAE47708E123B94B7A8E6E7F
                  E3C9F70967A39D7592E99D427C47F7FF215B79D42644574459B14F88919ECD5E
                  BC5CB70AF70AF190EC39FC8D0178D7453F1BEDA4CFA0FBF7BECC32616F850DF7
                  0BF12FD9EA75021B835F69A8C2B193EFE1E8C747B0E7350FB6093146DFF2FE07
                  C1EC76216E9FCE588823FBAA70A4DD0BBF555899E411F97805A5F467CFFA0A1C
                  EB7E47558E7742F858073C3A7148BD546E47FA769F9C34125D382AC33E877C7E
                  3F9918838F0E5683BC6325845A5CEAE06E0FF4BA33F97E401C10E2FA371E3B8E
                  9EE882C163ED38F4411B0E1DDD058F3FDC8B174B6D1A0981E54D91C1EC08F87C
                  7CD0E105B9D58DC1162706B63A406971E02FA5E97CD7C7CEB15473E582C386F0
                  5127816FC781B75B413EDC8C63EFEFC48B4E2BEE8994CB6620984165B9757251
                  0CDE6FAFC450AB0B02CD4E941A8B516929811B2E0B9748255F979E6E0C8104CF
                  2E49C587C7DA20F466A32A773540FFC18D30F2D616F5A78A7C6EFC63F25D42BE
                  D3B8A1A7D3E2F041FB6A086C2D05A9A95895B61441B8A518AE14A7704040BE4E
                  2EA3966E343213A5143C936BC6D1A39441E7060C1DA8C5E0FE1A18EEACC5CBA5
                  394C3248E07F9DB1C4E3C02E0F04B73A506A5A8E01066F2EC29E6549484F1509
                  B84CCFD648C0FB2226399B9D8463471AB07FDF3A94F75482D2B69A5E48255EB2
                  A7E1A7D4D0819D6518685A01810602DF6447B9A910AE16256BE00785F01831B5
                  8585D389EA268A32783E2F1587F75781B27B952AEF2C87D0F6325076B821BCA3
                  540D342E077FC33255DA940FA18602E8758C97A5CC80A3614ECE40D713B81CE7
                  ADC938DC56C14F0F03CD25D4C44839A4CD85E8ABCF83D0A63CEC2D4E420A0808
                  CC39054E646199CC4C7B1C91F8BECA8C47A5D50191A8ED206D2C507D755608D4
                  59D5AB852695C0C7C8D735E9EEB83E816D923E8D9EE29D4F4C7350D9568C52FD
                  52F46DB4A16F432E48358BB1BF361BBECD8AE1C60F91FFE267E14C3818747EE7
                  F74E99635069A292D4E7A3AF6E094AB5B928556781B42E13A5AA7450AA33F087
                  6C8DE401DD7B6A763D8B409B2DA752E6A2D268477F9D0D7CEB197C3106ABB351
                  AE790524AF05A5351690569931B4260DBFCF98A7FF8C13669746C00B4BB476DA
                  6CE98E9F8943AD45E0DF60055F4D8E2AADCB06B9360BAE15C4AB671367A242D1
                  4BAFA6A87D1E33F8CA9221546E512F24CD796A764DEE81365BBA1366E140D352
                  F051C452750E523980A2C65F0BE39132BB4FE5089C4B9E8DFD1569D0E736639F
                  C38C771D44E2B1E0F9C40809016BB38B4974026DB674C7BF84038D055C0E90D6
                  66A17F6D3A2AD5997063690283AB74B18C2ECDA797237FFD3265B2D2827D4E22
                  284906DE998433E1974598368D8096E9DCD0CF897D784B3E35301BA4AA0CD55F
                  6981704D065CB3C58ECF16BEC06993C45026C1CF16BC80F2CA34B85792A23209
                  0B91A83F5AE6E9B32B57D0EF7DF534B12AFCFCE875F8BDE92C105E9B813FE72E
                  98305BF4B4A3BB89467DF08BD8173512CE40CF26E84EC54BA973B95C7D82C6EA
                  E84D473286A889814A0BB284A98957A2E0C6D9328980776D769D229270F99372
                  49AE54BCB36C91D60F76DCF63A01DD7226AAB2D7023295A6372F6ECAD9C2A29F
                  0D766D76714F026E33F85D66F5EFE589EAE1E79FE3E00E6BD190D2C1247F142D
                  C4EBD6586EE894B3C57836DA494F2092C173A65978DB6ED2C009EF5D0EC2E8B4
                  9B521AA6BAF693EE36D8C77D8C67A33DAAC7D1DD9B54F23005DC15B10BF11F91
                  934C77AC70338C0000000049454E44AE426082}
                Proportional = True
              end
              object img1: TImage
                Left = 509
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004724944
                  4154484BAD956D489B5714C763DDC6DAAD1FC6BE6DB0D22FDB3E6CEBCAC65E60
                  305A288C313618135A56C6B06CA55B5BC13A371553ADE25BCABA56C42AD619E2
                  2ACE051BC90B9884C4A091BCE02C51AC62A54B89254A62481E929084E7BF73EE
                  D3A8A969BB412FFCD0E7E6DEF3BFF73CE7FC1F158027429B3383EDE4E7772CFC
                  BFD49AA582C079DA09FEBDE8A6FF42992E82F2A128CEDD88A1C99616013970AB
                  43A1C59EA665DB04CE8FC7D03D9344974FC225B7840E57024DF638AAC636F0DD
                  7014C70723383A1041993682AFEE738C444EFD19458D29210236DB32B8389945
                  8B23552870C52B219095B1480FB788791998CB81E68099940CEB7A16DAC534D4
                  CE048ED3A93FBFB6BEC931ED3A2A4637D03691C6D0620E9E3804973D892D01FB
                  5A5604E780DB61118605F977C61DCFA1672E85C64949D0359B8479350B7F72EB
                  704C0B1D8686226008668A0A3CC876B165222FCAF3B39491BF5374FA842CA8B5
                  D035F202BD748A62023769136FCC6FE653F2DC12E18FC5E08EAE618E0E3A4BB1
                  98E9480ED65585337F45B7049A1D0911201FC47B3F8FD3316283D2426B272332
                  BC11C0150EE313FD977841F3229E6DD98DF7063F8661C58BD30E35C683518C2C
                  405020C095E2B827638A82B8D66438C3B278B68714AC7765D882802F9CC5C181
                  0FA13AA782AA9AA853D8DDBA07FBBB5F85ED761ABD9E9CA04080D1DDCC882096
                  1519E6DB324CCB328C4B32C616658C2E90F00A50E9D04055A3C2BBDA0FF08DA5
                  1CAF74ED4389BA4488BCD67300C6F91C3AA83C991D021AA784B15B32F4F4C646
                  02390CCF6E717D06189B4FE1A52BFB7162FC7BDE2886DADDB4798B37FADEC7A0
                  5F46BD4912D0107137057E198B43EBA37A27FA3D59F47932E8716770752A8DAB
                  6E4033E9C3D7E672DE2846FFBC0ECFB7ED456943A91078FBDA6174B964D1D90C
                  8D4201BED2456712BF4DA4F0AB33058D2389767B12AD3609CDD6143ADD414492
                  C25FC4084B514CAD7A29AD4EE8970DD005A6516F4EE0F44874333DCCA600536B
                  8AA3C19280DA1C471DFDCFB7AA36C450A99748E82E0E0D1DC1E1E123F86CF40B
                  7C6B398960E21E6D534697DF802A43083F92753C54A0421F4525B53DFFE585A7
                  C883D806D8573AFD019436EEA25C52CEE945FF603F838C4CCD42A366AA1E077A
                  3F85DA9479B4005F8F179CBC1E41B57103FD8124B8CB6F50055D9EF1E0E9A667
                  94B26CD983912503C2C975118C85AB267AD06891C5F32305F8D46C7EEE3895E6
                  0655D0520ADD3EA0CE398E5D0D4A49969C2FA1A04FE1B9F6BDA21FDE1A780777
                  72590CCC650A823305024CDE36D845CDA10C061752E8A332ADB00EE2F59E8378
                  B3EF23A534294D9CAE973BF7C1180AE00EED19260F79AC00BB25BB221B962994
                  856E214DDF08F27AD72C3A2682B844FD52A657E3D01F4771C27201C67FC2C262
                  BC6431176CF1C70B70CED91D951B2802ECEDFC11F9C920E1AC3E46250CFCEE07
                  F4745523753FAF6B9D48EC08CE143CE4E12F1B0B312CC0EFA4D1C60D44154655
                  C556CC7EAF99A21E71C445E5150BCEEC98C8C3D5F4B33106FE94D65962A82643
                  E4D37320167958C007293AF9E480EA5F0FFE04BC0B9E32850000000049454E44
                  AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img2: TImage
                Left = 326
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000001874944
                  4154484B63F8FFFF3F4D3156416A62AC82D8307B0CF37F648C2E8F0B631544C7
                  50035100B196601544C7300B0A6E39FC2FBEEBF8BFFCA1336D2CC8BF69FF3FFB
                  862DED2C48BF6CF53FE1821918D3C482983326FFC34E1A80314D2C083EA6FBDF
                  F7901618936501481336CC1A0BB1C063AFC67FC75D2A600C12C3A616844166C1
                  308AE18480DD56A5FFE61BE4FE1BAE91828A6007C8966058907DDDE67FD279F3
                  FF51A78CFF071DD5FDEF7D40EBBFF32ED5FF365B15FF9BAE97F9AFBF4AE2BFC6
                  12D1FF4A0B04FFCBCEE1FF2F319DE7BFD0248EFF7C7D6CFF797B58FFF3F6B1E2
                  B720E5B2C5FFA83340C38F030D3FA8F9DF65AFEA7FEB6D0AFF8DD7C8FCD7592E
                  F15F6DB1C87F857902FFA5E7F0FE179BCEF55F7012FB7FDE7EA0C148982C0BB4
                  978BFD575928FC5F6E2EC4D5245B00C220096C1816C9B273F9FE8BCFE0066392
                  23191F865920360DE2621046370817C62A888E6116F04F0046249660C087B10A
                  A263D6182620F51F9C42686201CBA805C4609081C8185D1E17C62A484D8C5590
                  7AF83F030027A00FF2BDC595610000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img3: TImage
                Left = 417
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004614944
                  4154484BAD926B4C93571CC65F371797CD99ED83CBE2967D58B20FCB966D9971
                  B86C9F5C9625CB800D95A1388DE0C6B88E4BC18ECAB55C5AB90E689902AE500C
                  43E4520908589C290A58B002A21605A6146A814AB9B4B4E5B267E7BC2F360255
                  59C2499E2F27E7FC7EFFF3BC2F03605DD3B9F35D34BCB9C5B1C32496DEC1FF4D
                  54422D92131B086139FCDAE7EF61F17830C676BF8FB35B5F607799CCCA41FC4B
                  8FAE71F5DD1D65056957A69649AE176EC035976DB0057C05EDD76F43B5FD459C
                  DEF21C27B0CD2DD2836B5A5DBD23AC20BDC584A0A619FC742417FDE50C2C2A06
                  4D5F6EC4F017AFA1FDD3CD507DB209675F7F7EED820572C44E9EDAD1CD09322E
                  9B7058D2061FDF74E86BC9233A19F4CB19283EDE00C55B1B59F8498601935171
                  0736FBC212C6F99A2770B37D1133F340AB46C70AC27E57422028834CD685E6BC
                  ADAC80C6D8C849289C2C86492FBB0DEB53040B646A0A375916304ED23D3001BF
                  5F0B59B852694255D510C2FD43D05DBC09262527E83EC5C16998E3F29E270A68
                  2D16529F697601A3D3F3D099E65051A75E824FB2F0E2E25EE4E6B6C1DFFF0F84
                  FA1E40988F3BBDCAC26918B14CE3544027B790D2E9E42C7C9283D3CEEBEA1EA0
                  BA5AE7802727372234B4186E6E51F4AA034EC3880AD5B0DA48B98F2D077CC5E4
                  1CDCE01CEE1E49AF2E83D33029275A9709D85A087C92C0C7A6E7304C26576B0D
                  2CBCBE7E143535C32829B90589E42A52532F202CAC04DF79F0E1EE1942AFAF16
                  244B550E81B3C9293C2030EF89705ACBBEE0787CBF2F8222560B843917590161
                  63768EEB9C4E4E3BBF3B6675C0158A11C8E5B71DF0F070395CDD22F143800007
                  7829F03C748C109C0812339B609E9D838D8CFF782D03463BB252FC2114D6AC82
                  F378651C3CF018BC2392E01B9F87C381E984E744109F568F89691BA66C8BDCE4
                  263B0BBF396206CFFB0D4445C9515AAA8554AA8648A4C4D1A315D8B337165E41
                  B138C817E3E7949308955623885F44784E04B1A2733098AC30926A8649E7147E
                  EBC12C8A8A3250C07B197181DF90FFFE0C0BE7F339F8FEE038F8C4642128A314
                  7CD905086B34881456109E13418CB0123AA3057AF251071F12B8C18ACEFB93F8
                  C5EB4328925E4265C22B10057E84FDAEBBE0E1E68D1F4393E027942242528998
                  B216881AB5C856E9109DAA203C270241FC190C8C5A70CF348FBE713BBA746614
                  2B2EC27FEF3BA84EDC8CCC805711ECB90DBE47F6C02F361B21693244179D87B0
                  AA03E9CDFDC869334072750C02712DE1391144C79543AB37B3F01EBD15AD8326
                  B87B78C265C70E7CBBEB031C3AE88A30710178D9A5882E3887C4BF5A20AEEF45
                  966A88054B3B1EB279AAA04737831B061B3A86CCB8D467C4672E3BE1B6DB0B82
                  1C39124E29907C5A0971753B32CEF722934E7D450F897A9C05E7774E3C5BA0B9
                  370D0D99BEEDBE19CDDA0954750E41F6F74DE4375C87B4F106F22FF523FFB20E
                  92A53A1E811FE59982F6C169A87556A8FEB1A0A96F0A8A5E23CA3506C8D57AFC
                  A936A0B0631C27086425784D82DF884098403EDA3A64259C66D5C6FA06CC7F95
                  B7F1D04CBC4B7A0000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object Label10: TLabel
                Left = 310
                Top = 33
                Width = 51
                Height = 13
                Caption = 'INCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl14: TLabel
                Left = 396
                Top = 33
                Width = 60
                Height = 13
                Caption = 'ALTERA'#199#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl16: TLabel
                Left = 492
                Top = 33
                Width = 52
                Height = 13
                Caption = 'EXCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label11: TLabel
                Left = 571
                Top = 33
                Width = 81
                Height = 13
                Caption = 'CANCELAMENTO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
            end
          end
          object cxGrid1: TcxGrid
            Left = 5
            Top = 5
            Width = 1432
            Height = 443
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'AUD_SEQUENCIA'
                  Column = cxgrdbclmnCadastroDBTableView1AUD_ACAO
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
              object cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_ACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMAuditoria.ilAuditoria
                Properties.Items = <
                  item
                    Description = 'INCLUS'#195'O'
                    ImageIndex = 0
                    Value = 'I'
                  end
                  item
                    Description = 'ALTERA'#199#195'O'
                    ImageIndex = 1
                    Value = 'A'
                  end
                  item
                    Description = 'EXCLUS'#195'O'
                    ImageIndex = 2
                    Value = 'E'
                  end
                  item
                    Description = 'CANCELAMENTO'
                    ImageIndex = 3
                    Value = 'C'
                  end>
                Properties.ShowDescriptions = False
                Width = 45
              end
              object cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_DT_LANCAMENTO'
                Width = 135
              end
              object cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_TABELA_DESC'
                Width = 213
              end
              object cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_DESC_REGISTRO'
                Width = 295
              end
              object cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_USUARIO'
                Width = 82
              end
              object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 278
              end
            end
            object cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO_ITEM
              DataController.DetailKeyFieldNames = 'AUDI_AUDITORIA'
              DataController.KeyFieldNames = 'AUDI_AUDITORIA'
              DataController.MasterKeyFieldNames = 'AUD_SEQUENCIA'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              Styles.Content = cxstylCor2
              Styles.ContentEven = cxstylCor1
              object cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_CAMPO_DESC'
                Width = 200
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_ANTIGO'
                Width = 235
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_NOVO'
                Width = 235
              end
            end
            object cxGridLevel3: TcxGridLevel
              GridView = cxGridDBTableView1
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView2
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 288
    Top = 560
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 560
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 136
    Top = 552
    PixelsPerInch = 96
  end
  object rdprntEtiquetaPedido: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = True
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Visualizador de Impress'#227'o'
    OpcoesPreview.PreviewZoom = -1
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = True
    OpcoesPreview.BotaoSetup = Ativo
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    Margens.Left = 10
    Margens.Right = 10
    Margens.Top = 10
    Margens.Bottom = 10
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'PARMASOFT LTDA'
    RegistroUsuario.SerieProduto = 'SITE-0216/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-11WS-U4HH-XZSX-FGI3'
    About = 'RDprint 6.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Visualizador de Impress'#227'o'
    TitulodoRelatorio = 'Relat'#243'rio'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Grafico
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'EPSON=EPSON'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-810=EPSON'
      'FX-2170=EPSON'
      'FX-1170=EPSON'
      'LQ-1170=EPSON'
      'LQ-2170=EPSON'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DARUMA=BOBINA'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 9
    TamanhoQteColunas = 80
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprntEtiquetaPedidoNewPage
    Left = 504
    Top = 216
  end
  object pmOpcoes: TPopupMenu
    Images = ilOpcoes
    Left = 240
    Top = 288
    object JuntarPedidos1: TMenuItem
      Caption = 'Juntar Pedidos'
      ImageIndex = 14
      OnClick = JuntarPedidos1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object ImprimirPedido1: TMenuItem
      Caption = 'Imprimir Pedido'
      ImageIndex = 13
      OnClick = ImprimirPedido1Click
    end
    object ImprimirEtiqueta1: TMenuItem
      Caption = 'Imprimir Etiqueta'
      ImageIndex = 12
      OnClick = ImprimirEtiqueta1Click
    end
    object ImprimirCarregamento1: TMenuItem
      Caption = 'Imprimir Carregamento'
      ImageIndex = 3
      OnClick = ImprimirCarregamento1Click
    end
    object ImprimirRomaneio1: TMenuItem
      Caption = 'Imprimir Romaneio'
      ImageIndex = 3
      OnClick = ImprimirRomaneio1Click
    end
  end
  object ilOpcoes: TcxImageList
    FormatVersion = 1
    DesignInfo = 15204592
    ImageInfo = <
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0002000000090000000E0000000F000000100000001000000011000000110000
          00110000001200000012000000110000000C0000000300000000000000000000
          00085C3C32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C
          58FFAA6B58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000
          000CAD725EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1
          EDFFF8F1ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000293B02AD5C81
          04FF5B8003FF5A7E03FF597D02FF597C02FF577B01FF567A01FF557801FF5578
          00FF547700FF527600FF537600FF527500FF527500FF253600AD5D8305FFFAF6
          F6FF5C8104FFF9F5F3FF5B7E03FFF8F2F1FFF7F2EFFFA7B677FFF7EFEDFFF6EE
          EBFFA6B475FF547700FFF4ECE7FF537600FFF3EAE5FF527500FF5E8405FFFBF7
          F6FF5C8204FFF9F5F4FF5B8003FFF8F4F2FF597D02FF587C02FF577B01FFA8B6
          77FFF6EEEBFF557800FFF5EDE8FF527600FFF4EBE6FF527500FF608506FFADBE
          7EFFFBF7F6FFACBD7CFF5A8103FFF9F5F2FF5A7E03FF597D02FFA9B878FFF6F1
          EEFF587A02FF547900FFA6B375FFF5EDE8FFA4B273FF537600FF5F8605FFFCF8
          F8FF5E8405FFFBF7F6FF5E8205FFFAF5F3FF5B8003FF5A7E03FFF8F3F0FF597C
          02FF577B01FF567901FFF6EEEAFF537700FFF4ECE8FF527600FF608606FFFBFA
          F9FF608506FFFAF8F7FF5C8305FFFAF7F5FF5C8104FF5C8004FFAAB97AFFF8F2
          F0FFF7F2EFFF587B01FFF6EFECFF547900FFF5EDE9FF547700FF2C3D03AD6086
          06FF5F8506FF5E8505FF5E8405FF5D8305FF5D8304FF5C8104FF5C8004FF5A7E
          03FF597D02FF567B02FF557A01FF567A01FF557900FF273700AD000000000000
          0006C18F7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5
          F0FFFAF4EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B00000000000000000000
          0006C49382FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4
          F2FFFBF5F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B00000000000000000000
          0005C79985FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6
          F4FFFCF6F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A00000000000000000000
          0004C99A89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFE
          FDFFFEFEFDFFFEFDFDFFFEFDFDFFC49382FF0000000800000000000000000000
          000272574DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A
          88FFC99987FFC79887FFC89886FF6F554BC20000000500000000000000000000
          0001000000020000000300000004000000040000000500000005000000050000
          0006000000060000000600000006000000050000000100000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000085C3C
          32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C58FFAA6B
          58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000000CAD72
          5EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB076
          61FFFDFBFAFFD0A27CFFBD7C48FFBB7A46FFB87842FFB67640FFB4743EFFB273
          3CFFAF7138FFAE6F36FFAD6E34FFAB6D32FFA96B31FF4C3115AD0000000BB078
          65FFFDFBFBFFC07E4BFFFAF6F6FFBC7B46FFF9F5F3FFB77841FFB57640FFF7F2
          EFFFB1733BFFAF7138FFF6EEEBFFAC6E34FFF4EDE9FFA86B2FFF0000000AB37B
          68FFFEFCFBFFC0804CFFFBF7F6FFBE7C48FFF9F5F4FFB97A43FFB77841FFF8F2
          F0FFB2733CFFB0723BFFF6F0ECFFAD6F35FFF5EEEAFFA96C31FF00000009B67E
          6BFFFEFDFCFFC1814DFFFBF8F7FFFBF7F6FFFAF6F5FFBA7A46FFB87942FFF9F4
          F1FFB4743EFFB2723BFFF6F1EEFFAD6F36FFF6EEEAFFAB6D32FF00000009B983
          70FFFEFDFCFFC2814FFFFCF8F8FFC0804AFFFBF7F6FFBC7B47FFBA7A45FFF9F4
          F3FFB5753FFFB3743EFFF7F1EFFFF7F0EDFFF6F0ECFFAB6E34FF00000008BC88
          76FFFEFEFDFFC38250FFFBFAF9FFC1804BFFFAF8F7FFBD7D48FFFAF7F5FFFAF5
          F4FFF9F4F2FFB5753EFFF8F2F0FFC79C73FFF6F0EDFFAD6E34FF00000007BF8C
          79FFFEFEFDFFD5A885FFC2824FFFC1814DFFC0804BFFBF7D49FFBC7C48FFBA7A
          45FFB87942FFB67640FFB3743EFFB1733BFFAF7139FF4F3419AD00000006C18F
          7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000027257
          4DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF6F554BC2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000085C3C
          32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C58FFAA6B
          58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000000CAD72
          5EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB076
          61FFFDFBFAFF726861FF655B54FF635850FF5F564EFF5D534BFF5B5048FF584D
          46FF554B43FF544A41FF52463EFF4F453CFF4E433AFF4C4139FF0000000BB078
          65FFFDFBFBFF746A63FF665C55FFFAF7F6FF625750FF5E544DFFF9F4F2FF5A4F
          47FFF7F1EFFF554B43FF534740FFF7EEECFF4F443CFF4E433AFF0000000AB37B
          68FFFEFCFBFF756D65FF685E56FFFAF7F6FF635850FF60564EFFF8F5F3FF5C50
          4AFFF7F3F0FF564C44FF544A41FFF6EFEDFF50453EFF4E443AFF00000009B67E
          6BFFFEFDFCFF787068FF695F57FFFAF8F7FF645B53FF62584FFF928984FFF8F4
          F2FF8E857EFF584E46FF554B43FFF7EFEEFF52463EFF4F443CFF00000009B983
          70FFFEFDFCFF7A726BFF6B605AFFFBF9F7FF655C54FF645A52FFF9F6F5FF5E54
          4CFFF9F3F2FF5A4F47FF574D45FFF7F0EEFF53473FFF50463EFF00000008BC88
          76FFFEFEFDFF7D736CFFFBF9F8FFFBF9F8FFFAF8F7FF655B54FFF9F7F5FF6055
          4EFFF9F5F3FF5B5048FFF8F2EFFFF7F1EFFFF7F0EDFF52473FFF00000007BF8C
          79FFFEFEFDFF7E746FFF7C736BFF796F69FF756D65FF736962FF6F665FFF6D62
          5AFF695F57FF655B53FF62574FFF5F544DFF5B514AFF594E46FF00000006C18F
          7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000027257
          4DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF6F554BC2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          000000000000000000030000000C000000120000001400000014000000150000
          0015000000140000000D00000003000000000000000000000000000000000000
          00000000000000000009684A41C2BD8A77FFBE8A77FFBD8A77FFBD8977FFBD89
          77FFBE8977FF674B41C30000000B000000000000000000000000000000030000
          000E0000001500000021C08D7BFFF6EEE9FFF5EDE9FFF5EDE9FFF5ECE8FFF4EC
          E8FFF5ECE7FFBF8D7AFF00000026000000180000000F000000040000000C5E3D
          32C5A76D5AFF9F6654FFC2917EFFF7F0ECFFE2B47CFFE2B379FFE1B076FFE0AE
          71FFF6EEEAFFC2907EFF845444FF895746FF4B3026C70000000E00000011BB7D
          6AFFECD9CCFFE3CEBEFFC59483FFF9F2F0FFE4B984FFE3B781FFE3B47BFFE0B1
          75FFF7F0EDFFC59483FFE0CBBCFFEBD8CBFFB67662FF0000001400000010BE85
          70FFF1E5DAFFECDBD0FF794734FF794734FF794734FF794734FF794734FF7947
          34FF794734FF794734FFEBDBCFFFF1E2D8FFB97B68FF000000130000000EC28B
          77FFF5EEE7FFF2E7DDFFF2E7DEFFF3E7DEFFF2E5DEFFF3E5DEFFF2E7DDFFF2E7
          DDFFF2E7DEFFF2E7DDFFF2E5DEFFF5EDE6FFBC826DFF000000120000000CC793
          7EFFFAF4F1FFCDBEB8FF6E5347FF604236FF603F34FF5E3E33FF5D3E32FF5C3C
          31FF5C3C33FF694B43FFCABCB6FFF9F5F1FFC18874FF000000100000000ACC99
          86FFFDFAFAFF7C5F53FF734F42FF734E42FF734D42FF724D42FF724D41FF714C
          41FF714B40FF714B3FFF72574CFFFDFAFAFFC58F7BFF0000000E00000008CF9F
          8DFFFFFFFFFF79594BFF8E6859FFF9F4F1FFF0E6E0FFF0E5DFFFEFE5DEFFEFE5
          DEFFF6EFEBFF866152FF6F4E42FFFFFFFFFFCA9683FF0000000B00000005AD88
          79E9F5ECE8FF866555FF977161FFFAF6F4FFF2E8E3FFF1E8E1FFF1E7E2FFF1E7
          E1FFF8F2EEFF8E695AFF795A4BFFF5EAE6FFAA8272EA00000008000000020E0B
          094585695DCC947161FFA07A69FFFCF9F8FFF3EBE6FFF4EAE5FFF2EAE5FFF3EA
          E3FFF9F5F3FF977162FF876557FF86675BCE0E0B094800000003000000000000
          0001000000030000000AC89B89FFFDFBFAFFF5EDE8FFF4EDE8FFF5EDE7FFF5EC
          E7FFFBF7F6FFC59685FF00000011000000040000000200000000000000000000
          00000000000000000005CA9E8DFFFEFCFCFFF7F0ECFFF6EFEBFFF7EFEBFFF5EF
          EAFFFCFAF8FFC89A89FF00000009000000000000000000000000000000000000
          00000000000000000003CDA291FFFEFEFDFFFEFDFDFFFEFDFCFFFEFCFCFFFEFC
          FBFFFDFBFAFFCB9F8DFF00000007000000000000000000000000000000000000
          00000000000000000001735A51BFCFA493FFCEA493FFCEA493FFCEA492FFCDA3
          91FFCDA391FF735A50C100000004000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          000A0000000F0000001000000010000000100000001100000011000000110000
          001100000011000000100000000B000000030000000000000000000000093426
          21C15F443AFF634940FFB87C4DFFB97949FFB47343FFB06B3CFFA76335FFA763
          35FF573C35FF5A3D36FF2C1E19C20000000A00000000000000000000000D6E52
          46FF947768FF694E45FFD8B07AFFD7AE76FFD7AB73FFD6A96FFFD5A66CFFD4A5
          69FF5C4039FF674A40FF533830FF0000000E00000000000000000000000C7256
          49FF987C6DFF6F554AFFFFFFFFFFF6EFEAFFF6EFE9FFF6EEE9FFF5EEE9FFF6EE
          E8FF61463EFF705247FF563A32FF0000000F00000000000000000000000B775B
          4DFF9D8272FF755B4FFFFFFFFFFFF7F0EBFFF7F0EBFFF7EFEBFFF6EFEAFFF6EF
          EAFF674D43FF71544AFF583D34FF0000000E00000000000000000000000A7B5F
          4FFFA28776FF7A6053FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFFF1F1
          F1FF89746DFF8A7168FF5E433AFF0000000C0000000000000000000000097E62
          53FFA78E7CFF977969FF967868FF957866FF84685BFF6F5447FF8F7A72FF0A66
          36FF285C3BFF81736AFF806B62FF0000000C0000000000000000000000088366
          56FFAB9382FF624940FF60463FFF5D453CFF5B433BFF5A423AFF766660FF0966
          36FF29AF7EFF0F6036FF5A6251FF000000160000000300000000000000078669
          58FFAF9788FF664D43FFF3EAE4FFE8D9CEFFE9DFD7FFE5DBD5FFD8CFC9FF0A69
          3AFF4DDCB2FF26C48DFF0B7645FF011C0E9C000000190000000500000006886C
          5BFFB39C8CFF6A5147FFF4ECE6FFEBE3DCFF46916AFF036A37FF036A37FF046A
          37FF39D7A5FF36D6A2FF31D3A0FF189965FF033D1FD50002013A000000058B6F
          5DFFB7A091FF6F554CFFF6EFEAFFEBE4DFFF157D4DFF84EDD1FF51E1B6FF4CDF
          B3FF47DDAFFF43DBACFF3ED9A9FF39D7A6FF31BE8EFF0E653CF6000000048E71
          5FFFBBA595FF74594FFFF7F1ECFFF1EEEBFF178251FFB8F7E7FFB4F5E6FFAFF4
          E4FF85EDD2FF51E1B7FF4CDFB3FF5CE2BBFF65D0AEFF157449F6000000024F40
          36BF8F7260FF785D53FF755C51FFAFA19CFF3A8962FF0C814CFF0C804CFF0C80
          4BFF95F1DAFF64E7C2FF83ECCFFF56B28FFF044929D200020132000000010000
          000200000003000000030000000300000005000000090000000C000000140C74
          46F2AEF6E5FF94E5CEFF329065FD012011910000000F00000003000000000000
          0000000000000000000000000000000000000000000000000000000000070E78
          49F287CBB3FF0E613BE60008044C000000060000000100000000000000000000
          0000000000000000000000000000000000000000000000000000000000050F7A
          4DF102321CAE0000001700000003000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000C24F000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000BD4C000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000BD4C000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000018640C001C620C000000000000000000842405008424
          0500842405008424050084240500000000000000000000000000000000000000
          000000000000000000001C650D001C660E00000000000000000084240500FFC1
          7900E58E4000D36E1A0084240500000000000000000000000000000000000000
          00001B670F001874160018781800187617001A6D12001C650D00832304008424
          0500842305008323040084240500000000000000000000000000000000000000
          00001B670F0019731600187E1C00187B1B001A6C11001C650D00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000018791900187919000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000001B6910001B6910000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00DC1F0000C01F0000DC1F0000DFFF0000DC1F0000C01F0000DC1F0000DFFF
          0000DC1F0000C01F0000DC13000007F3000007C0000007C00000FFF30000FFF3
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100D06A00009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100CC6701009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100CC6701009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D0000000000000000000000000000000000000000009C3B0D009C3B
          0D009C3B0D009C3B0D009C3B0D00000000000000000000000000000000000000
          0000000000000017DD000017DD00000000000017DD000017DD009C3B0D00FFCF
          9200EBA45A00DD882E009C3B0D00000000000000000000000000000000000000
          0000000000000017DD000017DD000017DD000017DD000017DD009B390B009C3B
          0D009C3A0D009B3A0C009C3B0D00000000000000000000000000000000000000
          000000000000000000000017DD000017DD000017DD0000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000017DD000017DD000017DD000017DD000017DD00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000017DD000017DD00000000000017DD000017DD00}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00DC1F0000C01F0000DC1F0000DFFF0000DC1F0000C01F0000DC1F0000DFFF
          0000DC1F0000C01F0000DC1F000007E4000007E0000007F10000FFE00000FFE4
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF8484
          84FF848484FF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFFFFF
          FFFF9D9D9DFFE6E6E6FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF9D9D
          9DFFE6E6E6FFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FFE6E6
          E6FFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFF5F5F5FA6A6A6ADD0505053300000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF6A6A6ADD050505330000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
          84FF828282FE848484FF05050533000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000B7818300B781
          8300B7818300B7818300B7818300B7818300B7818300B7818300B7818300B781
          8300B7818300B7818300B7818300000000000000000000000000B7818300FDEF
          D900F4E1C900E4CFB400D1BCA000CDB79800DAC09A00E4C59900E9C89600EDCB
          9600EECC9700F3D19900B7818300000000000000000000000000B4817600FEF3
          E300F8E7D30049464500373C3E0051606100AE9C8200BFA88900D0B48D00E4C3
          9300EDCB9600F3D19900B7818300000000000000000000000000B4817600FFF7
          EB00F9EBDA00B0A598001B617D00097CA80018556F0066625B00A7947900C5AC
          8600DCBD8D00EECD9500B7818300000000000000000000000000BA8E8500FFFC
          F400FAEFE400F2E5D6003872860029799A008D787F00956D6F00795953009D8B
          7300BAA38000D9BC8C00B47F8100000000000000000000000000BA8E8500FFFF
          FD00FBF4EC00FAEFE300A5B3B1007C707800E5A6A300C8929200A47272007657
          510095856C00AF997800A8777900000000000000000000000000CB9A8200FFFF
          FF00FEF9F500FBF3EC00F4EBDF0085787C00EEB7B500DAA6A600C38E8E009E6E
          6E0073564F0093836B00996E6F00000000000000000000000000CB9A8200FFFF
          FF00FFFEFD00FDF8F400FBF3EC00F0E4D900A3797800E9B5B500D9A5A500C48F
          8F009D6D6D00775952008F676900000000000000000000000000DCA88700FFFF
          FF00FFFFFF00FFFEFD00FEF9F400FBF3EB00E8D9CE009E747300E8B5B500D8A4
          A400C18D8D009D6C6C007D555600000000000000000000000000DCA88700FFFF
          FF00FFFFFF00FFFFFF00FFFEFD00FDF9F400FBF3EB00E0CFC500A1767600ECB9
          B900D6A2A200C68E8E00965F5D00585C60000000000000000000E3B18E00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFEFD00FDF8F300FDF6EC00DAC5BC00AC80
          8000F3BCBB00A3878C003392B30019ADCC0019ADCC0000000000E3B18E00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFEFC00FFFEF900E3CFC900AA7A
          7100B2787300469CBA000FCAF40000A4E600021EAA0000009900EDBD9200FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E4D4D200B885
          7A00DCA76A0010A5CF0004A8E6000936C900092CC3000318AE00EDBD9200FCF7
          F400FCF7F300FBF6F300FBF6F300FAF5F300F9F5F300F9F5F300E1D0CE00B885
          7A00CF9B860000000000077DCD004860F100204ADD000416AA00EDBD9200DCA8
          8700DCA88700DCA88700DCA88700DCA88700DCA88700DCA88700DCA88700B885
          7A000000000000000000000000003E4BDB00192DC40000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00FFFF00000007000000070000000700000007000000070000000700000007
          0000000700000007000000030000000100000000000000000000001000000039
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          200000000000000400000000000000000000000000000000000000000000C058
          5900A5787800CBBEBC00F1EDEB00E5E6E500A3575600A53F3F00000000000000
          0000000000000000000000000000000000000000000000000000C4716D00CD64
          6400A46868009D454400E5D9D800FEFEFE00A9585700A53F3F00B55C5D000000
          0000000000000000000000000000000000000000000000000000C4716D00CD64
          6400B57A7A009F555400B1A1A000F1EDEB0005720A0005720A00087F0F000572
          0A00000000000000000000000000000000000000000000000000C16F6B00C058
          5900C8717100CB807F00C3727200CA787800C16F6B00CD64640005720A000C99
          18000A91140005720A0000000000000000000000000000000000B7645E00D09C
          9A00EEDCDC00EEDCDC00EEDCDC00EED8D700EFE3E100D28E8D00AD4C4D000572
          0A000FA31B000A91140005720A00000000000000000000000000B7645E00E6CC
          CA00F3F8F700EAE9E900EAE9E900EAE9E900F2F6F500D28E8D00AD4C4D00B781
          830005720A0011A9200005720A00B7818300B7818300B7818300B7645E00E5C6
          C500E5E6E500DBD7D700DDD9D900DDD9D900EAE9E900D28E8D00AD4C4D00FAE7
          C60005720A001FB6350005720A00F3D29800F9DB9B00B7818300B7645E00E5C6
          C500EAE9E900E5E6E500E5E6E500E5E6E500EFE3E100D5918F0005720A000572
          0A0005720A0033C5520005720A0005720A0005720A00B781830000000000D2B6
          B500EAE9E900E5D9D800E5D9D800E5D9D800EAE9E900C285840005720A0034B3
          510053DB800046D16C002BBB45001EA5300005720A00B7818300000000000000
          00000000000000000000000000000000000000000000CAA39800FDF9F5000572
          0A0048CB700060ED940030B34B0005720A00F6DBAC00B7818300000000000000
          00000000000000000000000000000000000000000000D1A69300FEFEFE00FDF9
          F50005720A003CBB5D0005720A00F5DDC100FBE2BA00B7818300000000000000
          00000000000000000000000000000000000000000000E2B89800FEFEFE00FEFE
          FE00FDF9F50005720A00F9EAD900FDEDD500F4E6C700B7818300000000000000
          00000000000000000000000000000000000000000000E2B89800FEFEFE00FEFE
          FE00FEFEFE00FDF9F500FCF3E800B5837800B5837800B7818300000000000000
          00000000000000000000000000000000000000000000EBC39F00FEFEFE00FEFE
          FE00FEFEFE00FEFEFE00FAF7F400B5837800E8AA6100CD8C6200000000000000
          00000000000000000000000000000000000000000000F0C8A100FAF7F400FAF7
          F400FAF7F400FDF9F500F6F0EF00B5837800D59E7D0000000000000000000000
          00000000000000000000000000000000000000000000EBC39F00DDAE9400E0B3
          9600DCA88700DCA88700DCA88700B58378000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF0080FF0000007F0000003F0000000F00000007000000000000000000000000
          000080000000FE000000FE000000FE000000FE000000FE000000FE010000FE03
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000669A0000669A0000669A0000669A0000669A000066
          9A0000669A0000669A0000669A0000669A0000669A0000000000000000000000
          00000000000000669A002497BF0049E4FF0000BFFF0000BFFF0000BFFF0000BF
          FF0000BFFF0000BFFF0000BFFF0000BFFF00048CBF0000669A00A0502700954B
          2500B17C60001679A5006CDEEC002493BA00206D9500387B9D00387B9D00387B
          9D0000669A00166B9700206D95000388BB0008BCED000173A600AB4E2100FEF4
          E900FEF6EC001177A50094FBFC001E7BA600FEEBD600FEE9D200EEE1CD000066
          9A000BA3D3002679A200FEEBD4001378A60007CCFD000172A500AB4E2100FEF8
          F200FEF8F3001B7FAB0099FFFE002B91B6002F7DA3003E86A70000669A0045DD
          F80027BFE6001D749D002F7EA4000183B60005CEFF000175A900AB4E2100D682
          0000E6B36400477E8A003DA3C20099FFFE0081FFFE0081FFFE0085F8FE006CF0
          FE004FE0F8002EC2E6001BBCE60009CFFF00018FC20000669A00AB4E2100FEFE
          FE00FEFDFB00E6EEF0003F7B8C0000669A0000669A0000669A0098FFFE008DFB
          FE0066E1F20000669A0000669A0000669A00306B8A0000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFD00E6B46600FEFAF600FEF8F100CEDBDD0000669A008FF5
          F80070D8E500267AA300FEEBD600FEE7CD00934F2C0000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFE00D6820000FEFCF900FEF9F300FEF9F300EEEEE9000066
          9A0056BCD2002679A100FEE2C200FEDFBD008F48230000000000AB4E2100D682
          0000D6820000D6820000D6820000D6820000D6820000D7850600E6B46600E6B4
          660000669A00206A8300D6820000D68200008F48230000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFE00D6820000FEFEFE00FEFEFE00FEFDFB00FEFAF500E6B4
          6600FEF7EF00FEEFDE00FEEBD600FEE7CD008E47220000000000AB4E2100E4E4
          E400E4E4E400E4E4E400D6820000E4E4E400E4E4E400E4E4E400E4E4E400D682
          0000E4E2E100E4E0DC00E4DED600E4DACF00944D290000000000AE5C2700AE61
          2200AD5F2000AD5F2000AD5F2000AD5F2000AD5F2000AD5F2000AD5F2100AF62
          2500AE612200AF622500AC602400AA6128008F48230000000000AE5C2700EE97
          3300EE973300EE973300EE973300EE973300EE973300EE973300EE973300EE97
          3300EE973300EE973300EE973300EE973300B95D19000000000000000000CB73
          1A00CC731A00CC731A00CC731A00CC731A00CC731A00CC731A00CC741A00CD75
          1B00CC731800CD751B00CA721A00C8721E000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00F0010000E000000000000000000000000000000000000000000100000001
          000000010000000100000001000000010000000100000001000080030000FFFF
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000070000
          000B0000000C0000000C0000000C0000000C0000000C0000000C0000000C0000
          000C0000000C0000000D0000000D0000000C0000000800000002614339BEB57D
          6BFFB47C6AFFB47B69FFB47B69FFB37A69FFB37A68FFB37A68FFB27967FFB279
          66FFB27866FFB17866FFB27765FFB17765FF5E3F36BF00000007B8816FFFFCF8
          F6FFFCF7F5FFFBF7F4FFFBF7F4FFFBF7F4FFFBF7F3FFFBF6F3FFFAF5F3FFFBF5
          F2FFFBF5F2FFFAF5F1FFFAF5F1FFFAF4F1FFB27867FF0000000BBA8572FFFCF9
          F7FFF8EFEAFFF8EFEAFFF8EFE9FFF8EFE9FFF7EFE9FFF8EFE9FFF7EEE8FFF7EE
          E7FFF7EEE7FFF7EDE7FFF7EDE6FFFBF6F2FFB47B69FF0000000BBC8876FFFDFB
          F9FFF9F1EDFF4E3C35FFF9F1EBFFF8F0EBFFF8F0EBFFF9F0EAFFF8F0EAFFF8EF
          EAFFF8EFEAFF4D3A33FFF7EFE9FFFBF7F5FFB67E6CFF0000000ABF8B79FFFDFB
          FAFFF9F3EFFF58453CFFC3B8B3FF503D36FFD9D0CBFF4F3D36FFC2B7B1FF4E3C
          35FFD9CEC9FF56433AFFF8F0EBFFFCF9F7FFB98270FF00000009C18F7DFFFEFC
          FCFFFAF4F1FF5A473DFFC7BCB6FF5A463DFFDCD3CDFF58453CFFC6BBB6FF5845
          3CFFDBD2CCFF58453BFFF9F1EDFFFDFAF8FFBB8674FF00000008C49482FFFEFD
          FDFFFBF6F3FF5C483EFFC8BEB9FF5B473DFFDDD4D0FF5B463DFFC8BCB7FF5A46
          3CFFDCD3CEFF59453CFFF9F3F0FFFDFBFAFFBD8A77FF00000008C69786FFFEFE
          FDFFFCF7F5FF5D493FFFC9BFBBFF5C493EFFDDD5D2FF5C483EFFC8BEB9FF5B48
          3EFFDDD5D0FF5B483DFFFAF4F1FFFEFCFBFFBF8D7BFF00000007C89B8AFFFFFE
          FEFFFCF8F7FF5E4B40FFCAC0BCFF5E4A40FFDED7D4FF5D4A3FFFCAC0BBFF5D49
          3FFFDDD6D2FF5D493FFFFBF7F4FFFEFDFCFFC39180FF00000006CB9E8DFFFFFF
          FEFFFCFAF9FFFDFAF9FFFCF9F8FFFDF9F7FFFCF9F8FFFCF9F7FFFCF9F7FFFDF8
          F7FFFCF8F6FFFCF8F6FFFCF8F6FFFEFEFDFFC59484FF00000006CDA191FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFFFE
          FEFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFC89987FF00000005735A51BFCFA3
          93FFCEA393FFCEA292FFCDA292FFCDA191FFCDA090FFCDA08FFFCC9F8FFFCB9F
          8EFFCC9E8EFFCB9D8DFFCB9D8CFFCA9D8CFF71574DC000000003000000020000
          0003000000030000000300000003000000030000000300000003000000030000
          0003000000040000000400000004000000030000000200000001000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000060000
          000A0000000A0000000A0000000A0000000B0000000B0000000B0000000B0000
          000B0000000B0000000B0000000B0000000B00000007000000027E5D52BDAF82
          72FFAF8272FFAE8172FFAE8072FFAE8071FFAE8071FFAE8070FFAD8070FFAD7F
          70FFAD7F70FFAC7F6FFFAC7F6FFFAD7E6FFF7C5B4FBE00000007B28577FFFCF8
          F6FFFCF8F5FFFBF7F6FFFBF7F5FFFBF7F5FFFBF7F5FFFBF6F4FFFBF6F4FFFBF6
          F3FFFBF6F3FFFBF6F3FFFAF5F2FFFAF5F2FFAE8072FF0000000AB5897AFFFCF9
          F7FFC59062FFC59062FFC58F61FFC58E60FFC48F60FFC58E60FFC48E5FFFC48D
          5FFFC48D5EFFC48C5EFFC48C5DFFFBF6F3FFB18475FF0000000AB68C7EFFFDFA
          F8FFCD9F75FFECD5B5FFE5C59CFFE5C49CFFE5C39BFFE4C49AFFE4C299FFE5C3
          9AFFE4C298FFE4C298FFC48E5FFFFBF7F5FFB28778FF00000009B98F81FFFDFB
          F9FFCEA178FFCEA177FFCEA077FFCDA077FFCEA077FFCEA077FFCDA076FFCDA0
          76FFCDA075FFCD9F75FFC69062FFFBF7F6FFB58A7CFF00000009BB9385FFFDFB
          FAFFF7F0EBFFF8EFEBFFF8F0EBFFF7EFEBFFF7EFEBFFF7F0EBFFF8EFEBFFF7EF
          EAFFF8EFEAFFF7EFEAFFF8EFEBFFFCF9F7FFB88E7FFF00000008BE9688FFFEFC
          FBFFCA9B6FFFCA9A6EFFCA996DFFCA996DFFCA986BFFC9976BFFC9966AFFC997
          6AFFC89569FFC99568FFC89568FFFCF9F8FFBA9183FF00000007C0998BFFFEFC
          FCFFD2A880FFF1E0C8FFE9CEAAFFE9CEA9FFE8CDA9FFE9CCA8FFE9CCA7FFE8CB
          A6FFE8CBA6FFE8CBA5FFCA976BFFFDFAF9FFBD9587FF00000007C29C8EFFFEFD
          FCFFD2A982FFD3A982FFD2AA82FFD2A981FFD2A881FFD2A881FFD2A981FFD1A8
          80FFD1A880FFD2A780FFCB9A6FFFFDFBFAFFC0978AFF00000006C49E91FFFEFE
          FDFFF9F0EDFFF8F1EDFFF9F0EDFFF9F0EDFFF8F1EDFFF8F0EDFFF8F1ECFFF8F0
          EDFFF8F0ECFFF8F0ECFFF8F0ECFFFDFCFBFFC29B8DFF00000006C6A093FFFFFE
          FEFFD1A77EFFD1A67DFFD1A67CFFD1A57BFFD0A57BFFCFA47AFFCFA379FFCFA2
          78FFCFA177FFCEA176FFCEA176FFFEFCFBFFC49E90FF00000005C7A396FFFFFE
          FEFFD6B18AFFF5E9D6FFEDD8B8FFEDD8B8FFEDD7B7FFECD7B6FFECD6B5FFECD5
          B5FFECD5B5FFECD4B3FFD0A479FFFEFDFCFFC5A093FF00000005C8A497FFFFFF
          FFFFD7B38DFFD7B38CFFD7B28CFFD8B18CFFD7B28BFFD7B28BFFD6B18AFFD7B1
          8AFFD6B18AFFD7B08AFFD1A77EFFFEFDFDFFC7A295FF00000004CAA699FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFEFEFFFFFE
          FEFFFFFEFEFFFFFEFEFFFFFEFEFFFEFEFEFFC8A497FF00000003967C72BECAA7
          9AFFCAA79AFFCAA79AFFCAA79AFFCAA79AFFCAA699FFCAA699FFCAA699FFCAA6
          99FFCAA699FFCAA699FFCAA699FFCAA699FF967B70BF00000002}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000B8824DFFB882
          4DFFB8824DFF251A0F3300000000000000000000000000000000000000000000
          00004FB5EAFF4FB5EAFF4FB5EAFF4FB5EAFF4FB5EAFF00000000B8824DFFB882
          4DFF251A0F33B8824DFF251A0F33000000000000000000000000000000000000
          00004FB5EAFF72C4EEFF72C4EEFF72C4EEFF5B9DBECC00000000B8824DFF251A
          0F33B8824DFFB8824DFFB8824DFF251A0F330000000000000000000000000000
          00004FB5EAFF72C4EEFF00000000000000000000000000000000251A0F33B882
          4DFFB8824DFFB8824DFFB8824DFFB8824DFF251A0F3300000000000000000000
          00004FB5EAFF72C4EEFF0000000000000000000000000101010200000000251A
          0F33B8824DFFB8824DFFB8824DFFB8824DFFB8824DFF251A0F33000000000000
          00004FB5EAFF72C4EEFF00000000000000002E32244D77845DC9323727540000
          0000251A0F33B8824DFFB8824DFFB8824DFF251A0F33B8824DFF000000000000
          00004FB5EAFF72C4EEFF000000002E32244D97A776FF97A776FF95A474FB3237
          275400000000251A0F33B8824DFF251A0F33B8824DFFB8824DFF000000000000
          00004FB5EAFF72C4EEFF00000000636E4EA896A675FD3F46326B95A474FB95A4
          74FB3136265200000000251A0F33B8824DFFB8824DFF251A0F33000000000000
          00004FB5EAFF72C4EEFF000000000000000000000000040403063439285795A5
          75FC95A474FB0000000000000000000000000000000000000000000000000000
          00004FB5EAFF72C4EEFF00000000030302050000000000000000000000003237
          2754626D4DA60000000072C4EEFF4FB5EAFF0000000000000000000000000000
          00004FB5EAFF72C4EEFF00000000000000000000000000000000000000000000
          0000000000000000000072C4EEFF4FB5EAFF0000000000000000000000000000
          00004FB5EAFF72C4EEFF00000000000000000000000000000000000000000000
          0000000000000000000072C4EEFF4FB5EAFF0000000000000000000000000000
          00004FB5EAFF0000000000000000000000000000000000000000000000000000
          000000000000000000000000000050B5E9FF0000000001010001000000000000
          00004FB5EAFF00000000848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF000000004FB5EAFF0000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF00000000000000008484
          84FF848484FF848484FF00000000000000000000000000000000000000000000
          000000000000000000000000000000000000848484FF848484FF848484FF8484
          84FF000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0005710A00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0005710A0005710A00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF0005710A0076F9A70005710A000571
          0A0005710A0005710A0005710A0005710A00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF0005710A0076F9A70076F9A7006FF39E005BE3
          830042CE610028B93F0014A8240005710A00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF0005710A0076F9A70005710A000571
          0A0005710A0005710A0005710A0005710A00FF00FF00FF00FF00FF00FF001C78
          D5001C78D5001C78D5001C78D5001C599600FF00FF0005710A0005710A00FF00
          FF00FF00FF00E4F0FC001C78D5001C78D5001C78D5001C78D5001C78D50082C6
          F90057BCFF004EB5FF004DB4FF001C599600FF00FF00FF00FF0005710A00FF00
          FF00FF00FF00E4F0FC002A95FF00369BFF00379CFF001C78D5001C78D5007DC3
          F70056BCFF004EB4FE004DB3FF001C599600FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00E4F0FC002893FF003499FF00359AFF001C78D5001C78D50080C6
          F9005BC1FF0053BAFF0052B8FF001C599600FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00E4F0FC001F8EFF002B95FF002C96FF001C78D5001C78D50080C6
          F9005BC1FF0053BAFF0052B8FF001C599600FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00E4F0FC00E4F0FC00E4F0FC00E4F0FC00E4F0FC001C78D500629D
          CF003589CF003589CF003589CF001C5996001C5996001C5996001C5996001C59
          96001C599600FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001C78D50086CC
          F90065CBFF005DC3FF005CC4FF003589CF0053BAFF0053BAFF004EB4FF004DB4
          FF001C78D500FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001C78D50084C9
          F70065CAFF005EC3FE005EC4FF003589CF0053BAFF0054BAFF004FB4FE004FB4
          FF001C78D500FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001C78D50085CB
          F80064CBFF005EC6FF005EC7FF003589CF0053BAFF0055BDFF0050B7FF0050B7
          FF001C78D500FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001C78D5009ECF
          F50092D7FD0088D2FC008CD5FD00629DCF0085CEFD0085CEFD0080C9FC0084CB
          FD001C78D500FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001C78
          D5001C78D5001C78D5001C78D5001C78D5001C78D5001C78D5001C78D5001C78
          D500FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
end
