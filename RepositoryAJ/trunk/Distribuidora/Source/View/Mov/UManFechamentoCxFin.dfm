inherited FrmManFechamentoCxFin: TFrmManFechamentoCxFin
  Caption = 'Manuten'#231#227'o de Fechamento de Caixa'
  ClientHeight = 561
  ClientWidth = 878
  ExplicitTop = -39
  ExplicitWidth = 884
  ExplicitHeight = 590
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 515
    Width = 878
    ExplicitTop = 515
    ExplicitWidth = 878
    inherited btnFechar: TBitBtn
      Left = 746
      ExplicitLeft = 746
    end
    inherited btnCancelar: TBitBtn
      Left = 617
      ExplicitLeft = 617
    end
    inherited btnConfirmar: TBitBtn
      Left = 746
      ExplicitLeft = 746
    end
  end
  inherited pnlDados: TPanel
    Width = 878
    Height = 515
    ExplicitWidth = 878
    ExplicitHeight = 515
    inherited pgcManutencao: TPageControl
      Width = 874
      Height = 511
      ParentFont = False
      ExplicitWidth = 874
      ExplicitHeight = 511
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 866
        ExplicitHeight = 483
        inherited pnlDadosPrincipais: TPanel
          Width = 866
          Height = 483
          ExplicitWidth = 866
          ExplicitHeight = 483
          object grpTotais: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 403
            Width = 856
            Height = 75
            Align = alBottom
            Caption = '| Totais do Caixa |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl5: TLabel
              Left = 366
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
            object lbl6: TLabel
              Left = 517
              Top = 20
              Width = 71
              Height = 13
              Caption = 'Total em Caixa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 668
              Top = 20
              Width = 46
              Height = 13
              Caption = 'Diferen'#231'a'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl11: TLabel
              Left = 215
              Top = 20
              Width = 62
              Height = 13
              Caption = 'Valor Cr'#233'dito'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl14: TLabel
              Left = 64
              Top = 20
              Width = 58
              Height = 13
              Caption = 'Valor D'#233'bito'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtFCX_VALOR_TOTAL: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 366
              Top = 36
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'FCX_VALOR_TOTAL'
              DataBinding.DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 0
              Width = 145
            end
            object dbedtFCX_VALOR_CAIXA: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 517
              Top = 36
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'FCX_VALOR_CAIXA'
              DataBinding.DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 1
              Width = 145
            end
            object dbedtFCX_VALOR_DIFERENCA: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 668
              Top = 36
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'FCX_VALOR_DIFERENCA'
              DataBinding.DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clRed
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clRed
              TabOrder = 2
              Width = 124
            end
            object dbedtFC_VALOR_CREDITO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 215
              Top = 36
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'FC_VALOR_CREDITO'
              DataBinding.DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 3
              Width = 145
            end
            object dbedtFC_VALOR_DEBITO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 64
              Top = 36
              Margins.Top = 0
              Margins.Bottom = 0
              DataBinding.DataField = 'FC_VALOR_DEBITO'
              DataBinding.DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clBlue
              Style.TextStyle = [fsBold]
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlue
              TabOrder = 4
              Width = 145
            end
          end
          object grpValores: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 141
            Width = 856
            Height = 256
            Align = alClient
            Caption = '| Valores do Caixa |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object cxgrdValoresCaixa: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 18
              Width = 846
              Height = 233
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvw1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                OnEditValueChanged = cxgrdbtblvw1EditValueChanged
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = DMFechamentoCxFin.dsLISTA_FECHAMENTO_CX_ITEM
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Filter.AutoDataSetFilter = True
                DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'ORC_ID'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'FHCI_TOTAL_MOEDA'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'FHCI_VALOR_GAVETA'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'FHCI_VALOR_SUPRIMENTO'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'FHCI_VALOR_SANGRIA'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'FHCI_DIFERENCA'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'FHCI_VALOR_MOEDA'
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.ApplyChanges = fracImmediately
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Inserting = False
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdbclmncxgrdbtblvw1FCXI_ESPECIE_MOEDA: TcxGridDBColumn
                  DataBinding.FieldName = 'FCXI_ESPECIE_MOEDA'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Items = <
                    item
                      Description = 'DINHEIRO'
                      ImageIndex = 0
                      Value = 'DN'
                    end
                    item
                      Description = 'CHEQUE'
                      Value = 'CH'
                    end
                    item
                      Description = 'CARTAO CREDITO'
                      Value = 'CC'
                    end
                    item
                      Description = 'TRANS.BANCARIA'
                      Value = 'TB'
                    end
                    item
                      Description = 'CREDITO'
                      Value = 'CR'
                    end
                    item
                      Description = 'RESIDUO'
                      Value = 'RS'
                    end
                    item
                      Description = 'CARTAO DEBITO'
                      Value = 'CD'
                    end
                    item
                      Description = 'PIX'
                      Value = 'PX'
                    end
                    item
                      Description = 'FATURA'
                      Value = 'FT'
                    end
                    item
                      Description = 'PRAZO'
                      Value = 'PZ'
                    end
                    item
                      Description = 'PIX SAQUE'
                      Value = 'PS'
                    end>
                  Options.Editing = False
                  Width = 127
                end
                object cxgrdbclmncxgrdbtblvw1FCXI_VALOR_DEBITO: TcxGridDBColumn
                  DataBinding.FieldName = 'FCXI_VALOR_DEBITO'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                end
                object cxgrdbclmncxgrdbtblvw1FCXI_VALOR_CREDITO: TcxGridDBColumn
                  DataBinding.FieldName = 'FCXI_VALOR_CREDITO'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                end
                object cxgrdbclmncxgrdbtblvw1FCXI_VALOR_MOEDA: TcxGridDBColumn
                  DataBinding.FieldName = 'FCXI_VALOR_MOEDA'
                  Options.Editing = False
                end
                object cxgrdbclmncxgrdbtblvw1FCXI_VALOR_CAIXA: TcxGridDBColumn
                  DataBinding.FieldName = 'FCXI_VALOR_CAIXA'
                end
                object cxgrdbclmncxgrdbtblvw1FCXI_DIFERENCA: TcxGridDBColumn
                  DataBinding.FieldName = 'FCXI_DIFERENCA'
                  Options.Editing = False
                  Styles.Content = cxstylCor3
                  Width = 127
                end
              end
              object cxGridLevel6: TcxGridLevel
                GridView = cxgrdbtblvw1
              end
            end
          end
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 862
            Height = 136
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlCabecalho'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 2
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 72
              Width = 412
              Height = 61
              Align = alLeft
              Caption = '| Caixa a ser fechado |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                412
                61)
              object lbl8: TLabel
                Left = 82
                Top = 17
                Width = 91
                Height = 13
                Caption = 'Descri'#231#227'o do Caixa'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl17: TLabel
                Left = 10
                Top = 17
                Width = 27
                Height = 13
                Caption = 'Caixa'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtFCX_CAIXA: TJvDBComboEdit
                Left = 10
                Top = 32
                Width = 66
                Height = 21
                DataField = 'FCX_CAIXA'
                DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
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
                TabOrder = 0
                OnButtonClick = dbedtFCX_CAIXAButtonClick
                OnExit = dbedtFCX_CAIXAExit
                OnKeyDown = dbedtFCX_CAIXAKeyDown
              end
              object edtNomeCaixa: TcxTextEdit
                Left = 82
                Top = 32
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 1
                Width = 316
              end
            end
            object grpCaixaDestino: TGroupBox
              AlignWithMargins = True
              Left = 421
              Top = 72
              Width = 438
              Height = 61
              Align = alClient
              Caption = '| Caixa de Destino |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              DesignSize = (
                438
                61)
              object lbl1: TLabel
                Left = 82
                Top = 17
                Width = 91
                Height = 13
                Caption = 'Descri'#231#227'o do Caixa'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 10
                Top = 17
                Width = 27
                Height = 13
                Caption = 'Caixa'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtFCX_CAIXA_DESTINO: TJvDBComboEdit
                Left = 10
                Top = 32
                Width = 66
                Height = 21
                DataField = 'FCX_CAIXA_DESTINO'
                DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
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
                TabOrder = 0
                OnButtonClick = dbedtFCX_CAIXA_DESTINOButtonClick
                OnExit = dbedtFCX_CAIXA_DESTINOExit
                OnKeyDown = dbedtFCX_CAIXA_DESTINOKeyDown
              end
              object edtNomeCaixaDestino: TcxTextEdit
                Left = 82
                Top = 32
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 1
                Width = 343
              end
            end
            object grpCabecalho: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 856
              Height = 63
              Align = alTop
              Caption = '| Cabecalho |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              DesignSize = (
                856
                63)
              object lbl9: TLabel
                Left = 396
                Top = 17
                Width = 115
                Height = 13
                Caption = 'Data e hora lan'#231'amento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl10: TLabel
                Left = 265
                Top = 17
                Width = 85
                Height = 13
                Caption = 'Data Fechamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl12: TLabel
                Left = 124
                Top = 17
                Width = 31
                Height = 13
                Caption = 'Status'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl13: TLabel
                Left = 10
                Top = 17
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
                Left = 615
                Top = 17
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
              object lbl4: TLabel
                Left = 543
                Top = 17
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
              object dbedtFCX_ID: TcxDBTextEdit
                Left = 10
                Top = 33
                DataBinding.DataField = 'FCX_ID'
                DataBinding.DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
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
                TabOrder = 0
                Width = 108
              end
              object dbedtFCX_DT_FECHAMENTO: TJvDBDateEdit
                Left = 265
                Top = 33
                Width = 125
                Height = 21
                DataField = 'FCX_DT_FECHAMENTO'
                DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
                CheckOnExit = True
                DefaultToday = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
                OnExit = dbedtFCX_DT_FECHAMENTOExit
                DisabledTextColor = clBlack
              end
              object dbedtFCX_DT_LANCAMENTO: TcxDBTextEdit
                Left = 396
                Top = 33
                DataBinding.DataField = 'FCX_DT_LANCAMENTO'
                DataBinding.DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
                Enabled = False
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = True
                Style.Color = clWhite
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clBlack
                TabOrder = 2
                Width = 142
              end
              object dbcbbFCX_STATUS: TJvDBComboBox
                Left = 124
                Top = 33
                Width = 135
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'FCX_STATUS'
                DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'ATIVO'
                  'CANCELADO')
                ParentFont = False
                TabOrder = 3
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'A'
                  'C')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtFCX_CAIXA2: TJvDBComboEdit
                Left = 543
                Top = 33
                Width = 66
                Height = 21
                DataField = 'FCX_CAIXA'
                DataSource = DMFechamentoCxFin.dsTB_FECHAMENTO_CX_FIN
                Enabled = False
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
                TabOrder = 4
                OnButtonClick = dbedtFCX_CAIXAButtonClick
                OnExit = dbedtFCX_CAIXAExit
                OnKeyDown = dbedtFCX_CAIXAKeyDown
              end
              object edtNomeUsuario: TcxTextEdit
                Left = 615
                Top = 33
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 5
                Width = 228
              end
            end
          end
        end
      end
      object tsMovimentosCaixa: TTabSheet
        Caption = 'Movimenta'#231#245'es de  Caixa'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 1
        ParentFont = False
        object pnl1: TPanel
          Left = 0
          Top = 0
          Width = 866
          Height = 483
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
          object cxgrdMovCaixa: TcxGrid
            Left = 2
            Top = 2
            Width = 862
            Height = 479
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvwMovCaixa: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = DMFechamentoCxFin.dsLISTA_MOVIMENTO_CAIXA
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'MOV_ID'
                  Column = cxgrdbclmnMovCaixaMOV_STATUS
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'MOV_VALOR'
                  Column = cxgrdbclmnMovCaixaMOV_VALOR
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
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
              object cxgrdbclmnMovCaixaMOV_STATUS: TcxGridDBColumn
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
                Width = 62
              end
              object cxgrdbclmnMovCaixaMOV_ID: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_ID'
              end
              object cxgrdbclmnMovCaixaMOV_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_DT_EMISSAO'
                Width = 76
              end
              object cxgrdbclmnMovCaixaMOV_DEBITO_CREDITO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_DEBITO_CREDITO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Alignment.Horz = taCenter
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
                Width = 87
              end
              object cxgrdbclmnMovCaixaMOV_ESPECIE_MOEDA: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_ESPECIE_MOEDA'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'DINHEIRO'
                    ImageIndex = 0
                    Value = 'DN'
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
                    Description = 'CARTAO'
                    Value = 'CC'
                  end
                  item
                    Description = 'CREDITO'
                    Value = 'CR'
                  end
                  item
                    Description = 'RESIDUO'
                    Value = 'RS'
                  end
                  item
                    Description = 'CARTAO DEBITO'
                    Value = 'CD'
                  end
                  item
                    Description = 'PIX'
                    Value = 'PX'
                  end
                  item
                    Description = 'FATURA'
                    Value = 'FT'
                  end
                  item
                    Description = 'PRAZO'
                    Value = 'PZ'
                  end
                  item
                    Description = 'PIX SAQUE'
                    Value = 'PS'
                  end>
                Width = 95
              end
              object cxgrdbclmnMovCaixaMOV_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_VALOR'
                Styles.Content = cxstylCor3
                Width = 87
              end
              object cxgrdbclmnMovCaixaMOV_HISTORICO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_HISTORICO'
                Width = 255
              end
              object cxgrdbclmnMovCaixaMOV_DT_COMPENSADO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_DT_COMPENSADO'
                Width = 99
              end
              object cxgrdbclmnMovCaixaMOV_DT_AGENDADO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_DT_AGENDADO'
                Width = 94
              end
              object cxgrdbclmnMovCaixaPLC_CODIGO: TcxGridDBColumn
                DataBinding.FieldName = 'PLC_CODIGO'
                Width = 99
              end
              object cxgrdbclmnMovCaixaPLC_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PLC_DESCRICAO'
                Width = 190
              end
              object cxgrdbclmnMovCaixaMOV_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_USUARIO'
              end
              object cxgrdbclmnMovCaixaUSU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 144
              end
              object cxgrdbclmnMovCaixaMOV_ORIGEM: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_ORIGEM'
                Width = 86
              end
              object cxgrdbclmnMovCaixaMOV_ID_ORIGEM: TcxGridDBColumn
                DataBinding.FieldName = 'MOV_ID_ORIGEM'
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = cxgrdbtblvwMovCaixa
            end
          end
        end
      end
      object tsBorderoPagamento: TTabSheet
        Caption = 'Border'#244's de Pagamento'
        ImageIndex = 2
        object pnl2: TPanel
          Left = 0
          Top = 0
          Width = 866
          Height = 483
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
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 2
            Width = 862
            Height = 479
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = DMFechamentoCxFin.dsLISTA_BORDERO_PAG
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'BDP_ID'
                  Column = cxgrdbclmnCadastroDBTableView1BDP_STATUS
                end
                item
                  Format = '0,00'
                  Kind = skSum
                  FieldName = 'BDP_VALOR_TOTAL_PAGAR'
                  Column = cxgrdbclmnCadastroDBTableView1BDP_VALOR_TOTAL_PAGAR
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDP_VALOR_PAGO_TOTAL'
                  Column = cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_TOTAL
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDP_VALOR_CHEQUE_EMITIDO'
                  Column = cxgrdbclmnCadastroDBTableView1BDP_VALOR_CHEQUE_EMITIDO
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDP_VALOR_CREDITO'
                  Column = cxgrdbclmnCadastroDBTableView1BDP_VALOR_CREDITO
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDP_VALOR_JUROS'
                  Column = cxgrdbclmnCadastroDBTableView1BDP_VALOR_JUROS
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDP_VALOR_PAGAMENTO'
                  Column = cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGAMENTO
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDP_VALOR_PAGO_CHEQUE_REC'
                  Column = cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_CHEQUE_REC
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDP_VALOR_PAGO_DINHEIRO'
                  Column = cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_DINHEIRO
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDP_VALOR_PAGO_TOTAL'
                  Column = cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_TOTAL
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDP_VALOR_TOTAL_PAGAR'
                  Column = cxgrdbclmnCadastroDBTableView1BDP_VALOR_TOTAL_PAGAR
                end>
              DataController.Summary.SummaryGroups = <>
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
              object cxgrdbclmnCadastroDBTableView1BDP_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'BDP_STATUS'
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
                Width = 43
              end
              object cxgrdbclmnCadastroDBTableView1BDP_ID: TcxGridDBColumn
                DataBinding.FieldName = 'BDP_ID'
                Width = 58
              end
              object cxgrdbclmnCadastroDBTableView1BDP_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'BDP_DT_EMISSAO'
                Width = 78
              end
              object cxgrdbclmnCadastroDBTableView1BDP_VALOR_TOTAL_PAGAR: TcxGridDBColumn
                DataBinding.FieldName = 'BDP_VALOR_TOTAL_PAGAR'
                Styles.Content = cxstylCor3
                Width = 88
              end
              object cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'BDP_VALOR_PAGO_TOTAL'
                Styles.Content = cxstylCor3
                Width = 83
              end
              object cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_DINHEIRO: TcxGridDBColumn
                DataBinding.FieldName = 'BDP_VALOR_PAGO_DINHEIRO'
                Styles.Content = cxstylCor3
                Width = 85
              end
              object cxgrdbclmnCadastroDBTableView1BDP_VALOR_MOV_BANCARIA: TcxGridDBColumn
                DataBinding.FieldName = 'BDP_VALOR_MOV_BANCARIA'
                Styles.Content = cxstylCor3
                Width = 85
              end
              object cxgrdbclmnCadastroDBTableView1BDP_VALOR_CHEQUE_EMITIDO: TcxGridDBColumn
                Caption = 'Vlr Ch Pr'#243'prio'
                DataBinding.FieldName = 'BDP_VALOR_CHEQUE_EMITIDO'
                Styles.Content = cxstylCor3
                Width = 81
              end
              object cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_CHEQUE_REC: TcxGridDBColumn
                Caption = 'Vlr Ch Terceiros'
                DataBinding.FieldName = 'BDP_VALOR_PAGO_CHEQUE_REC'
                Styles.Content = cxstylCor3
                Width = 91
              end
              object cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_CARTAO: TcxGridDBColumn
                DataBinding.FieldName = 'BDP_VALOR_PAGO_CARTAO'
                Styles.Content = cxstylCor3
                Width = 79
              end
              object cxgrdbclmnCadastroDBTableView1BDP_FORNECEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'BDP_FORNECEDOR'
                Width = 80
              end
              object cxgrdbclmnCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'FOR_RSOCIAL_NOME'
                Width = 272
              end
              object cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGAMENTO: TcxGridDBColumn
                Caption = 'Valor Pgto'
                DataBinding.FieldName = 'BDP_VALOR_PAGAMENTO'
                Visible = False
                Width = 77
              end
              object cxgrdbclmnCadastroDBTableView1BDP_VALOR_CREDITO: TcxGridDBColumn
                DataBinding.FieldName = 'BDP_VALOR_CREDITO'
                Visible = False
                Width = 76
              end
              object cxgrdbclmnCadastroDBTableView1BDP_VALOR_JUROS: TcxGridDBColumn
                DataBinding.FieldName = 'BDP_VALOR_JUROS'
                Visible = False
                Width = 70
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdbtblvwCadastroDBTableView1
            end
          end
        end
      end
      object tsBorderoRecebimento: TTabSheet
        Caption = 'Border'#244's de Recebimento'
        ImageIndex = 3
        object pnl3: TPanel
          Left = 0
          Top = 0
          Width = 866
          Height = 483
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
          object cxgrd1: TcxGrid
            Left = 2
            Top = 2
            Width = 862
            Height = 479
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = DMFechamentoCxFin.dsLISTA_BORDERO_REC
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDR_VALOR_CHEQUE'
                  Column = cxgrdbclmnCadastroDBTableView2BDR_VALOR_CHEQUE
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDR_VALOR_CREDITO'
                  Column = cxgrdbclmnCadastroDBTableView2BDR_VALOR_CREDITO
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDR_VALOR_JUROS'
                  Column = cxgrdbclmnCadastroDBTableView2BDR_VALOR_JUROS
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
                  Column = cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_CARTAO
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
                  Column = cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_DINHEIRO
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
                  Column = cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_TOTAL
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDR_VALOR_RECEBIMENTO'
                  Column = cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIMENTO
                end
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'BDR_ID'
                  Column = cxgrdbclmnCadastroDBTableView2BDR_STATUS
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BDR_VALOR_TOTAL_RECEBER'
                  Column = cxgrdbclmnCadastroDBTableView2BDR_VALOR_TOTAL_RECEBER
                end>
              DataController.Summary.SummaryGroups = <>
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
              object cxgrdbclmnCadastroDBTableView2BDR_STATUS: TcxGridDBColumn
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
                Width = 44
              end
              object cxgrdbclmnCadastroDBTableView2BDR_ID: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_ID'
                Width = 58
              end
              object cxgrdbclmnCadastroDBTableView2BDR_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_DT_EMISSAO'
                Width = 78
              end
              object cxgrdbclmnCadastroDBTableView2BDR_VALOR_TOTAL_RECEBER: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_VALOR_TOTAL_RECEBER'
                Styles.Content = cxstylCor3
                Width = 89
              end
              object cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
                Styles.Content = cxstylCor3
                Width = 85
              end
              object cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_VALOR_RECEBIMENTO'
                Visible = False
                Width = 105
              end
              object cxgrdbclmnCadastroDBTableView2BDR_VALOR_JUROS: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_VALOR_JUROS'
                Visible = False
                Width = 75
              end
              object cxgrdbclmnCadastroDBTableView2BDR_VALOR_CREDITO: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_VALOR_CREDITO'
                Visible = False
                Width = 75
              end
              object cxgrdbclmnCadastroDBTableView2BDR_VALOR_CHEQUE: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_VALOR_CHEQUE'
                Styles.Content = cxstylCor3
                Width = 79
              end
              object cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
                Styles.Content = cxstylCor3
                Width = 78
              end
              object cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
                Styles.Content = cxstylCor3
                Width = 75
              end
              object cxgrdbclmnCadastroDBTableView1BDR_VALOR_MOV_BANCARIA: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_VALOR_MOV_BANCARIA'
                Styles.Content = cxstylCor3
                Width = 86
              end
              object cxgrdbclmnCadastroDBTableView2BDR_CLIENTE: TcxGridDBColumn
                DataBinding.FieldName = 'BDR_CLIENTE'
                Width = 73
              end
              object cxgrdbclmnCadastroDBTableView2CLI_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                Width = 376
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxgrdbtblvwCadastroDBTableView2
            end
          end
        end
      end
      object tsChequeRecebido: TTabSheet
        Caption = 'Cheques Recebidos'
        ImageIndex = 4
        object pnl4: TPanel
          Left = 0
          Top = 0
          Width = 866
          Height = 483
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
          object cxgrdChequeRecebido: TcxGrid
            Left = 2
            Top = 2
            Width = 862
            Height = 479
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvwCadastroDBTableView3: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = DMFechamentoCxFin.dsLISTA_FECHAMENTO_CX_FIN_CHEQUE
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'CHR_ID'
                  Column = cxgrdbclmnCadastroDBTableView3CHR_STATUS
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'CHR_VALOR_CHEQUE'
                  Column = cxgrdbclmnCadastroDBTableView3CHR_VALOR_CHEQUE
                end>
              DataController.Summary.SummaryGroups = <>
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
              object cxgrdbclmnCadastroDBTableView3CHR_STATUS: TcxGridDBColumn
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
                    Description = 'BAIXADO'
                    ImageIndex = 1
                    Value = 'BX'
                  end
                  item
                    Description = 'CANCELADO'
                    ImageIndex = 2
                    Value = 'CN'
                  end>
                Properties.ShowDescriptions = False
                Width = 42
              end
              object cxgrdbclmnCadastroDBTableView3CHR_SITUACAO: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_SITUACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'CHEQUE RECEBIDO'
                    ImageIndex = 11
                    Value = 'CR'
                  end
                  item
                    Description = 'CHEQUE DEPOSITADO'
                    ImageIndex = 9
                    Value = 'CD'
                  end
                  item
                    Description = 'CHEQUE PASSADO'
                    ImageIndex = 10
                    Value = 'CP'
                  end
                  item
                    Description = 'DEVOLU'#199#195'O 1'
                    ImageIndex = 12
                    Value = 'C1'
                  end
                  item
                    Description = 'DEVOLU'#199#195'O 2'
                    ImageIndex = 13
                    Value = 'C2'
                  end
                  item
                    Description = 'CHEQUE INADIPLENTE'
                    ImageIndex = 14
                    Value = 'CI'
                  end
                  item
                    Description = 'CANCELADO'
                    ImageIndex = 8
                    Value = 'CN'
                  end>
                Properties.ShowDescriptions = False
                Width = 55
              end
              object cxgrdbclmnCadastroDBTableView3CHR_ID: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_ID'
                Width = 61
              end
              object cxgrdbclmnCadastroDBTableView3CHR_NUMERO_CHEQUE: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_NUMERO_CHEQUE'
              end
              object cxgrdbclmnCadastroDBTableView3CHR_NUMERO_AGENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_NUMERO_AGENCIA'
              end
              object cxgrdbclmnCadastroDBTableView3CHR_NUMERO_CONTA: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_NUMERO_CONTA'
                Width = 81
              end
              object cxgrdbclmnCadastroDBTableView3CHR_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_DT_EMISSAO'
                Width = 74
              end
              object cxgrdbclmnCadastroDBTableView3CHR_DT_VENCIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_DT_VENCIMENTO'
                Width = 86
              end
              object cxgrdbclmnCadastroDBTableView3CHR_VENCIMENTO_ORIGINAL: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_VENCIMENTO_ORIGINAL'
                Width = 79
              end
              object cxgrdbclmnCadastroDBTableView3CHR_VALOR_CHEQUE: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_VALOR_CHEQUE'
                Styles.Content = cxstylCor3
                Width = 87
              end
              object cxgrdbclmnCadastroDBTableView3CHR_CLIENTE: TcxGridDBColumn
                DataBinding.FieldName = 'CHR_CLIENTE'
                Width = 62
              end
              object cxgrdbclmnCadastroDBTableView3CLI_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                Width = 244
              end
            end
            object cxGridLevel3: TcxGridLevel
              GridView = cxgrdbtblvwCadastroDBTableView3
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 320
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 360
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
    object cxstylCor4: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxgrdMovCaixa
    PopupMenus = <>
    AlwaysFireOnPopup = True
    Left = 48
    Top = 232
  end
end
