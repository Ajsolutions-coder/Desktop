inherited FrmManRCPEMov: TFrmManRCPEMov
  Caption = 'Incluir Movimento RCPE'
  ClientHeight = 272
  ClientWidth = 496
  ExplicitWidth = 502
  ExplicitHeight = 301
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 226
    Width = 496
    ExplicitTop = 226
    ExplicitWidth = 496
    inherited btnFechar: TBitBtn
      Left = 363
      ExplicitLeft = 363
    end
    inherited btnCancelar: TBitBtn
      Left = 238
      ExplicitLeft = 238
    end
    inherited btnConfirmar: TBitBtn
      Left = 363
      ExplicitLeft = 363
    end
  end
  inherited pnlDados: TPanel
    Width = 496
    Height = 226
    ExplicitWidth = 496
    ExplicitHeight = 226
    inherited pgcManutencao: TPageControl
      Width = 492
      Height = 222
      ExplicitWidth = 492
      ExplicitHeight = 222
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 484
        ExplicitHeight = 194
        inherited pnlDadosPrincipais: TPanel
          Width = 484
          Height = 194
          ExplicitWidth = 484
          ExplicitHeight = 194
          object GroupBox2: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 73
            Width = 474
            Height = 119
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alClient
            Caption = '| Movimento |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object lbl12: TLabel
              Left = 10
              Top = 20
              Width = 36
              Height = 13
              Caption = 'Esp'#233'cie'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 73
              Top = 20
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
            object Label1: TLabel
              Left = 116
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
            object Label2: TLabel
              Left = 280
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
            object Label13: TLabel
              Left = 347
              Top = 20
              Width = 88
              Height = 13
              Caption = 'ENTRADA / SA'#205'DA'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 232
              Top = 20
              Width = 19
              Height = 13
              Caption = 'C'#243'd'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl22: TLabel
              Left = 117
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
            object Label4: TLabel
              Left = 232
              Top = 62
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
            object Label5: TLabel
              Left = 347
              Top = 62
              Width = 41
              Height = 13
              Caption = 'Valor IPI'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label18: TLabel
              Left = 10
              Top = 62
              Width = 23
              Height = 13
              Caption = 'Data'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbRCPEM_ESP: TJvDBComboBox
              Left = 10
              Top = 36
              Width = 58
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'RCPEM_ESP'
              DataSource = DMRCPE.dsLISTA_RCPE_MOVIMENTOS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'OP'
                'NF')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'OP'
                'NF')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtRCPEM_SERIE: TcxDBTextEdit
              Left = 74
              Top = 36
              DataBinding.DataField = 'RCPEM_SERIE'
              DataBinding.DataSource = DMRCPE.dsLISTA_RCPE_MOVIMENTOS
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 37
            end
            object dbedtRCPEM_NUMERO: TcxDBTextEdit
              Left = 117
              Top = 36
              DataBinding.DataField = 'RCPEM_NUMERO'
              DataBinding.DataSource = DMRCPE.dsLISTA_RCPE_MOVIMENTOS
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
            object dbedtRCPEM_CFOP: TcxDBTextEdit
              Left = 280
              Top = 36
              DataBinding.DataField = 'RCPEM_CFOP'
              DataBinding.DataSource = DMRCPE.dsLISTA_RCPE_MOVIMENTOS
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
              Width = 61
            end
            object dbcbbRCPEM_SAIDA_ENT: TJvDBComboBox
              Left = 347
              Top = 36
              Width = 109
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'RCPEM_SAIDA_ENT'
              DataSource = DMRCPE.dsLISTA_RCPE_MOVIMENTOS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ENTRADA'
                'SAIDA')
              ParentFont = False
              TabOrder = 5
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'E'
                'S')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtRCPEM_COD: TcxDBTextEdit
              Left = 232
              Top = 36
              DataBinding.DataField = 'RCPEM_COD'
              DataBinding.DataSource = DMRCPE.dsLISTA_RCPE_MOVIMENTOS
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 42
            end
            object dbedtRCPEM_QTDE: TJvDBCalcEdit
              Left = 117
              Top = 78
              Width = 109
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
              OnExit = dbedtRCPEM_QTDEExit
              DataField = 'RCPEM_QTDE'
              DataSource = DMRCPE.dsLISTA_RCPE_MOVIMENTOS
            end
            object dbedtRCPEM_VALOR: TJvDBCalcEdit
              Left = 232
              Top = 78
              Width = 109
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
              DisabledTextColor = clBlack
              DecimalPlacesAlwaysShown = True
              DataField = 'RCPEM_VALOR'
              DataSource = DMRCPE.dsLISTA_RCPE_MOVIMENTOS
            end
            object dbedtRCPEM_VALOR_IPI: TJvDBCalcEdit
              Left = 347
              Top = 78
              Width = 109
              Height = 21
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 9
              DecimalPlacesAlwaysShown = True
              DataField = 'RCPEM_VALOR_IPI'
              DataSource = DMRCPE.dsLISTA_RCPE_MOVIMENTOS
            end
            object dbedtRCPEM_DATA: TJvDBDateEdit
              Left = 10
              Top = 78
              Width = 101
              Height = 21
              DataField = 'RCPEM_DATA'
              DataSource = DMRCPE.dsLISTA_RCPE_MOVIMENTOS
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 6
            end
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 474
            Height = 71
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Produtos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label6: TLabel
              Left = 10
              Top = 20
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
            object Label7: TLabel
              Left = 117
              Top = 20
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
            object dbedtRCPEP_PRODUTO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'RCPEP_PRODUTO'
              DataBinding.DataSource = DMRCPE.dsLISTA_RCPE_PRODUTO
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 0
              Width = 101
            end
            object dbedtPRD_DESCRICAO: TcxDBTextEdit
              Left = 117
              Top = 36
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMRCPE.dsLISTA_RCPE_PRODUTO
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 1
              Width = 339
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 24
    Top = 416
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 32
    Top = 416
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 56
    Top = 424
    PixelsPerInch = 96
  end
end
