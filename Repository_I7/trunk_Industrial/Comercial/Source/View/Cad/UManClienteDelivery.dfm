inherited frmManClienteDelivery: TfrmManClienteDelivery
  Caption = 'Manuten'#231#227'o Cliente Delivery'
  ClientHeight = 315
  ClientWidth = 634
  OnClose = FormClose
  ExplicitWidth = 640
  ExplicitHeight = 344
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 269
    Width = 634
    ExplicitTop = 269
    ExplicitWidth = 634
    inherited btnFechar: TBitBtn
      Left = 501
      ExplicitLeft = 501
    end
    inherited btnCancelar: TBitBtn
      Left = 376
      ExplicitLeft = 376
    end
    inherited btnConfirmar: TBitBtn
      Left = 501
      ExplicitLeft = 501
    end
  end
  inherited pnlDados: TPanel
    Width = 634
    Height = 269
    ExplicitWidth = 634
    ExplicitHeight = 269
    inherited pgcManutencao: TPageControl
      Width = 630
      Height = 265
      ExplicitWidth = 630
      ExplicitHeight = 265
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 622
        ExplicitHeight = 237
        inherited pnlDadosPrincipais: TPanel
          Width = 622
          Height = 237
          ExplicitWidth = 622
          ExplicitHeight = 237
          object grpCliente: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 612
            Height = 68
            Align = alTop
            Caption = '| Cliente |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 10
              Top = 18
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 70
              Top = 18
              Width = 27
              Height = 13
              Caption = 'Nome'
              Color = clBtnFace
              FocusControl = dbedtCLI_RSOCIAL_NOME
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtCLI_RSOCIAL_NOME: TcxDBTextEdit
              Left = 70
              Top = 34
              DataBinding.DataField = 'CLI_RSOCIAL_NOME'
              DataBinding.DataSource = DMCliente.dsTB_CLIENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Color = clWhite
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 1
              Width = 530
            end
            object dbedtCLI_ID: TcxDBTextEdit
              Left = 10
              Top = 34
              DataBinding.DataField = 'CLI_ID'
              DataBinding.DataSource = DMCliente.dsTB_CLIENTE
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
              Width = 54
            end
          end
          object grpEndereco: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 79
            Width = 612
            Height = 150
            Align = alTop
            Caption = '| Endere'#231'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object lbl8: TLabel
              Left = 10
              Top = 20
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              FocusControl = dbedtCLI_ENDERECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl9: TLabel
              Left = 10
              Top = 63
              Width = 65
              Height = 13
              Caption = 'Complemento'
              FocusControl = dbedtCLI_COMPLEMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl10: TLabel
              Left = 540
              Top = 20
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = dbedtCLI_NUMERO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl11: TLabel
              Left = 372
              Top = 63
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = dbedtCLI_BAIRRO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 10
              Top = 106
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
            object lbl13: TLabel
              Left = 282
              Top = 106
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
            object lbl14: TLabel
              Left = 242
              Top = 106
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
            object lblUF: TLabel
              Left = 242
              Top = 122
              Width = 34
              Height = 21
              Alignment = taCenter
              AutoSize = False
              Color = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = False
              Layout = tlCenter
            end
            object lbl2: TLabel
              Left = 372
              Top = 106
              Width = 42
              Height = 13
              Caption = 'Telefone'
              FocusControl = dbedtCLI_TELEFONE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 489
              Top = 106
              Width = 33
              Height = 13
              Caption = 'Celular'
              FocusControl = dbedtCLI_CELULAR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtCLI_ENDERECO: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'CLI_ENDERECO'
              DataBinding.DataSource = DMCliente.dsTB_CLIENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              Width = 524
            end
            object dbedtCLI_COMPLEMENTO: TcxDBTextEdit
              Left = 10
              Top = 79
              DataBinding.DataField = 'CLI_COMPLEMENTO'
              DataBinding.DataSource = DMCliente.dsTB_CLIENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              Width = 356
            end
            object dbedtCLI_NUMERO: TcxDBTextEdit
              Left = 540
              Top = 36
              DataBinding.DataField = 'CLI_NUMERO'
              DataBinding.DataSource = DMCliente.dsTB_CLIENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              Width = 60
            end
            object dbedtCLI_BAIRRO: TcxDBTextEdit
              Left = 372
              Top = 79
              DataBinding.DataField = 'CLI_BAIRRO'
              DataBinding.DataSource = DMCliente.dsTB_CLIENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              Width = 228
            end
            object cbbCLI_CIDADE: TcxDBLookupComboBox
              Left = 10
              Top = 122
              DataBinding.DataField = 'CLI_CIDADE'
              DataBinding.DataSource = DMCliente.dsTB_CLIENTE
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
              TabOrder = 4
              OnExit = cbbCLI_CIDADEExit
              Width = 226
            end
            object dbedtCLI_CEP: TcxDBMaskEdit
              Left = 282
              Top = 122
              DataBinding.DataField = 'CLI_CEP'
              DataBinding.DataSource = DMCliente.dsTB_CLIENTE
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
              TabOrder = 5
              Width = 84
            end
            object dbedtCLI_TELEFONE: TcxDBTextEdit
              Left = 372
              Top = 122
              DataBinding.DataField = 'CLI_TELEFONE'
              DataBinding.DataSource = DMCliente.dsTB_CLIENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 6
              Width = 111
            end
            object dbedtCLI_CELULAR: TcxDBTextEdit
              Left = 489
              Top = 122
              DataBinding.DataField = 'CLI_CELULAR'
              DataBinding.DataSource = DMCliente.dsTB_CLIENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 7
              Width = 111
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 152
    Top = 504
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 96
    Top = 472
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 96
    Top = 528
    PixelsPerInch = 96
  end
end
