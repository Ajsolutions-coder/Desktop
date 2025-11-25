inherited FrmManBanco: TFrmManBanco
  Caption = 'Manuten'#231#227'o de Bancos/Intermediador'
  ClientHeight = 404
  ClientWidth = 569
  ExplicitWidth = 575
  ExplicitHeight = 433
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 358
    Width = 569
    ExplicitTop = 230
    ExplicitWidth = 593
    inherited btnFechar: TBitBtn
      Left = 437
      ExplicitLeft = 461
    end
    inherited btnCancelar: TBitBtn
      Left = 308
      ExplicitLeft = 332
    end
    inherited btnConfirmar: TBitBtn
      Left = 436
      ExplicitLeft = 460
    end
  end
  inherited pnlDados: TPanel
    Width = 569
    Height = 358
    ExplicitWidth = 593
    ExplicitHeight = 230
    inherited pgcManutencao: TPageControl
      Width = 565
      Height = 354
      ExplicitWidth = 589
      ExplicitHeight = 226
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 581
        ExplicitHeight = 198
        inherited pnlDadosPrincipais: TPanel
          Width = 557
          Height = 326
          ExplicitWidth = 581
          ExplicitHeight = 198
          object grpEndereco: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 167
            Width = 547
            Height = 152
            Align = alTop
            Caption = '| Endere'#231'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitLeft = -6
            ExplicitTop = 224
            ExplicitWidth = 577
            object Label7: TLabel
              Left = 10
              Top = 20
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              FocusControl = dbedtBCO_ENDERECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 10
              Top = 62
              Width = 65
              Height = 13
              Caption = 'Complemento'
              FocusControl = dbedtBCO_COMPLEMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 416
              Top = 20
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = dbedtBCO_NUMERO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 265
              Top = 62
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = dbedtBCO_BAIRRO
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
            object Label12: TLabel
              Left = 423
              Top = 104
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
            object Label18: TLabel
              Left = 387
              Top = 104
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
            object dbedtBCO_ENDERECO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'BCO_ENDERECO'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 400
            end
            object dbedtBCO_COMPLEMENTO: TcxDBTextEdit
              Left = 10
              Top = 78
              DataBinding.DataField = 'BCO_COMPLEMENTO'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 248
            end
            object dbedtBCO_NUMERO: TcxDBTextEdit
              Left = 416
              Top = 36
              DataBinding.DataField = 'BCO_NUMERO'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 118
            end
            object dbedtBCO_BAIRRO: TcxDBTextEdit
              Left = 264
              Top = 78
              DataBinding.DataField = 'BCO_BAIRRO'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 270
            end
            object dbcbbBCO_CIDADE: TcxDBLookupComboBox
              Left = 10
              Top = 120
              DataBinding.DataField = 'BCO_CIDADE'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'CID_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'CID_NOME'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMCidade.dsLISTA_CIDADE
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 4
              OnExit = dbcbbBCO_CIDADEExit
              Width = 371
            end
            object edtUF: TcxTextEdit
              Left = 387
              Top = 120
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 5
              Width = 30
            end
            object dbedtBCO_CEP: TcxDBMaskEdit
              Left = 423
              Top = 120
              DataBinding.DataField = 'BCO_CEP'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
              ParentFont = False
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.IncrementalSearch = False
              Properties.EditMask = '00000\-999;0;_'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 6
              Width = 111
            end
          end
          object grpInformacoes: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 547
            Height = 156
            Align = alTop
            Caption = '| Informa'#231#245'es |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 571
            object lbl1: TLabel
              Left = 10
              Top = 20
              Width = 65
              Height = 13
              Caption = 'C'#243'digo Banco'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 104
              Top = 20
              Width = 27
              Height = 13
              Caption = 'Nome'
              FocusControl = dbedtBCO_NOME_BANCO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 10
              Top = 63
              Width = 88
              Height = 13
              Caption = 'Nome Institucional'
              FocusControl = dbedtBCO_NOME_INSTITUICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 269
              Top = 106
              Width = 18
              Height = 13
              Caption = 'Site'
              FocusControl = dbedtBCO_SITE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 10
              Top = 106
              Width = 25
              Height = 13
              Caption = 'CNPJ'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 147
              Top = 106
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
            object dbedtBCO_NOME_BANCO: TcxDBTextEdit
              Left = 104
              Top = 36
              DataBinding.DataField = 'BCO_NOME_BANCO'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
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
              OnKeyPress = dbedtBCO_NOME_BANCOKeyPress
              Width = 430
            end
            object dbedtBCO_CODIGO_BANCO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'BCO_CODIGO_BANCO'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Color = clWindow
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              OnKeyPress = dbedtBCO_CODIGO_BANCOKeyPress
              Width = 88
            end
            object dbedtBCO_NOME_INSTITUICAO: TcxDBTextEdit
              Left = 10
              Top = 79
              DataBinding.DataField = 'BCO_NOME_INSTITUICAO'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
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
              OnKeyPress = dbedtBCO_NOME_INSTITUICAOKeyPress
              Width = 524
            end
            object dbedtBCO_SITE: TcxDBTextEdit
              Left = 269
              Top = 122
              DataBinding.DataField = 'BCO_SITE'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
              ParentFont = False
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 265
            end
            object dbedtBCO_IE: TcxDBTextEdit
              Left = 147
              Top = 122
              DataBinding.DataField = 'BCO_IE'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 4
              Width = 116
            end
            object dbedtBCO_CNPJ: TcxDBMaskEdit
              Left = 10
              Top = 122
              DataBinding.DataField = 'BCO_CNPJ'
              DataBinding.DataSource = DMBanco.dsTB_BANCO
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.EditMask = '00\.000\.000/0000-00;0;_'
              Style.TextStyle = []
              TabOrder = 3
              Width = 131
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 200
    Top = 432
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 72
    Top = 424
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 128
    Top = 424
    PixelsPerInch = 96
  end
end
