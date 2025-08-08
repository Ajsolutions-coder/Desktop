inherited frmManNFCeClienteAvulso: TfrmManNFCeClienteAvulso
  Caption = 'Manuten'#231#227'o de Identifica'#231#227'o do Cliente'
  ClientHeight = 406
  ClientWidth = 624
  OnClose = FormClose
  OnKeyPress = FormKeyPress
  ExplicitWidth = 630
  ExplicitHeight = 435
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 360
    Width = 624
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    ExplicitTop = 360
    ExplicitWidth = 624
    object lbl3: TLabel [0]
      Left = 75
      Top = 15
      Width = 4
      Height = 16
      Anchors = [akTop, akRight]
      Color = clBtnFace
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
      ExplicitLeft = 81
    end
    inherited btnFechar: TBitBtn
      Left = 375
      Top = 5
      Height = 36
      Align = alRight
      ExplicitLeft = 375
      ExplicitTop = 5
      ExplicitHeight = 36
    end
    inherited btnCancelar: TBitBtn
      Left = 253
      Top = 5
      Height = 36
      Align = alRight
      ExplicitLeft = 253
      ExplicitTop = 5
      ExplicitHeight = 36
    end
    inherited btnConfirmar: TBitBtn
      Left = 497
      Top = 5
      Height = 36
      Align = alRight
      ExplicitLeft = 497
      ExplicitTop = 5
      ExplicitHeight = 36
    end
  end
  inherited pnlDados: TPanel
    Width = 624
    Height = 360
    ExplicitWidth = 624
    ExplicitHeight = 360
    inherited pgcManutencao: TPageControl
      Width = 620
      Height = 356
      ExplicitWidth = 620
      ExplicitHeight = 356
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 612
        ExplicitHeight = 328
        inherited pnlDadosPrincipais: TPanel
          Width = 612
          Height = 328
          ExplicitWidth = 612
          ExplicitHeight = 328
          object lbl25: TLabel
            Left = 16
            Top = 25
            Width = 239
            Height = 18
            Caption = 'Raz'#227'o Social - [F4 - Procurar Cliente]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl23: TLabel
            Left = 14
            Top = 83
            Width = 74
            Height = 18
            Caption = 'CNPJ / CPF'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl24: TLabel
            Left = 308
            Top = 81
            Width = 152
            Height = 18
            Caption = 'Inscri'#231#227'o Estadual / RG'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl26: TLabel
            Left = 16
            Top = 141
            Width = 60
            Height = 18
            Caption = 'Endere'#231'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 509
            Top = 141
            Width = 52
            Height = 18
            Caption = 'N'#250'mero'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl1: TLabel
            Left = 430
            Top = 201
            Width = 57
            Height = 18
            Caption = 'Telefone'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl28: TLabel
            Left = 16
            Top = 199
            Width = 37
            Height = 18
            Caption = 'Bairro'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl29: TLabel
            Left = 16
            Top = 257
            Width = 43
            Height = 18
            Caption = 'Cidade'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl30: TLabel
            Left = 408
            Top = 257
            Width = 18
            Height = 18
            Caption = 'UF'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl31: TLabel
            Left = 462
            Top = 257
            Width = 25
            Height = 18
            Caption = 'CEP'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtNF_AVULSO_RAZAO: TcxDBTextEdit
            Left = 16
            Top = 46
            DataBinding.DataField = 'NF_AVULSO_RAZAO'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -19
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 0
            Width = 578
          end
          object dbedtNF_AVULSO_CNPJ_CPF: TcxDBTextEdit
            Left = 16
            Top = 104
            DataBinding.DataField = 'NF_AVULSO_CNPJ_CPF'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -19
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 1
            Width = 286
          end
          object dbedtNF_AVULSO_IE_CI: TcxDBTextEdit
            Left = 308
            Top = 104
            DataBinding.DataField = 'NF_AVULSO_IE_CI'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -19
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 2
            Width = 286
          end
          object dbedtNF_AVULSO_ENDERECO: TcxDBTextEdit
            Left = 16
            Top = 162
            DataBinding.DataField = 'NF_AVULSO_ENDERECO'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -19
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 3
            Width = 487
          end
          object dbedtNF_AVULSO_NUMERO: TcxDBTextEdit
            Left = 509
            Top = 162
            DataBinding.DataField = 'NF_AVULSO_NUMERO'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -19
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 4
            Width = 85
          end
          object dbedtNF_AVULSO_TELEFONE: TcxDBTextEdit
            Left = 430
            Top = 220
            DataBinding.DataField = 'NF_AVULSO_TELEFONE'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -19
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 6
            Width = 164
          end
          object dbedtNF_AVULSO_BAIRRO: TcxDBTextEdit
            Left = 16
            Top = 220
            DataBinding.DataField = 'NF_AVULSO_BAIRRO'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -19
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 5
            Width = 408
          end
          object dbcbbNF_AVULSO_COD_CIDADE: TcxDBLookupComboBox
            Left = 16
            Top = 278
            DataBinding.DataField = 'NF_AVULSO_COD_CIDADE'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'CID_ID'
            Properties.ListColumns = <
              item
                FieldName = 'CID_NOME'
              end
              item
                FieldName = 'est_sigla'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = DMCidade.dsLISTA_CIDADE
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -19
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 7
            OnExit = dbcbbNF_AVULSO_COD_CIDADEExit
            Width = 386
          end
          object dbedtNF_AVULSO_ESTADO: TcxDBTextEdit
            Left = 408
            Top = 278
            DataBinding.DataField = 'NF_AVULSO_ESTADO'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL
            Enabled = False
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -19
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 8
            Width = 48
          end
          object dbedtNF_AVULSO_CEP: TcxDBTextEdit
            Left = 462
            Top = 278
            DataBinding.DataField = 'NF_AVULSO_CEP'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsTB_NOTA_FISCAL
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -19
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 9
            Width = 132
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 296
    Top = 448
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 440
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 192
    Top = 440
    PixelsPerInch = 96
  end
  object ACBrEnterTab1: TACBrEnterTab
    EnterAsTab = True
    Left = 240
    Top = 360
  end
end
