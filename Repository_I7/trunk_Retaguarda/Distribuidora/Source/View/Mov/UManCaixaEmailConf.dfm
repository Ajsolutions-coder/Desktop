inherited FrmManCaixaEmailConf: TFrmManCaixaEmailConf
  Caption = 'Configura'#231#227'o de Hospedagem'
  ClientHeight = 171
  ClientWidth = 686
  ExplicitWidth = 692
  ExplicitHeight = 200
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 125
    Width = 686
    ExplicitTop = 223
    ExplicitWidth = 615
    inherited btnFechar: TBitBtn
      Left = 553
      ExplicitLeft = 482
    end
    inherited btnCancelar: TBitBtn
      Left = 428
      ExplicitLeft = 357
    end
    inherited btnConfirmar: TBitBtn
      Left = 553
      ExplicitLeft = 482
    end
  end
  inherited pnlDados: TPanel
    Width = 686
    Height = 125
    ExplicitWidth = 615
    ExplicitHeight = 223
    inherited pgcManutencao: TPageControl
      Width = 682
      Height = 121
      ExplicitWidth = 611
      ExplicitHeight = 219
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 603
        ExplicitHeight = 191
        inherited pnlDadosPrincipais: TPanel
          Width = 674
          Height = 93
          ExplicitWidth = 603
          ExplicitHeight = 191
          object Label118: TLabel
            Left = 10
            Top = 7
            Width = 22
            Height = 13
            Caption = 'Host'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label119: TLabel
            Left = 434
            Top = 7
            Width = 26
            Height = 13
            Caption = 'Porta'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label120: TLabel
            Left = 10
            Top = 50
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
          object Label121: TLabel
            Left = 337
            Top = 50
            Width = 30
            Height = 13
            Caption = 'Senha'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtHSPC_EMAIL_HOST: TcxDBTextEdit
            Left = 10
            Top = 23
            DataBinding.DataField = 'HSPC_EMAIL_HOST'
            DataBinding.DataSource = DMHospedagem.dsTB_HOSP_CONFIG
            ParentFont = False
            TabOrder = 0
            Width = 418
          end
          object dbedtHSPC_EMAIL_PORTA: TcxDBTextEdit
            Left = 434
            Top = 23
            DataBinding.DataField = 'HSPC_EMAIL_PORTA'
            DataBinding.DataSource = DMHospedagem.dsTB_HOSP_CONFIG
            ParentFont = False
            Properties.CharCase = ecUpperCase
            TabOrder = 1
            Width = 76
          end
          object dbedtHSPC_EMAIL_USUARIO: TcxDBTextEdit
            Left = 10
            Top = 66
            DataBinding.DataField = 'HSPC_EMAIL_USUARIO'
            DataBinding.DataSource = DMHospedagem.dsTB_HOSP_CONFIG
            ParentFont = False
            TabOrder = 2
            Width = 321
          end
          object dbedtHSPC_EMAIL_SENHA: TcxDBTextEdit
            Left = 337
            Top = 66
            DataBinding.DataField = 'HSPC_EMAIL_SENHA'
            DataBinding.DataSource = DMHospedagem.dsTB_HOSP_CONFIG
            ParentFont = False
            Properties.EchoMode = eemPassword
            TabOrder = 3
            Width = 173
          end
          object grpOpcoesEnvio: TGroupBox
            AlignWithMargins = True
            Left = 516
            Top = 2
            Width = 153
            Height = 86
            Margins.Top = 0
            Align = alRight
            Caption = '| Op'#231#245'es de Envio |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Top = 5
            ParentFont = False
            TabOrder = 4
            ExplicitHeight = 81
            object chckHSPC_EMAIL_SSL: TcxDBCheckBox
              AlignWithMargins = True
              Left = 5
              Top = 18
              Margins.Top = 0
              AutoSize = False
              Caption = 'SSL - Conex'#227'o Segura'
              DataBinding.DataField = 'HSPC_EMAIL_SSL'
              DataBinding.DataSource = DMHospedagem.dsTB_HOSP_CONFIG
              ParentFont = False
              Properties.ImmediatePost = True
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
              TabOrder = 0
              Height = 22
              Width = 143
            end
            object chckHSPC_EMAIL_CONFIRMA: TcxDBCheckBox
              AlignWithMargins = True
              Left = 5
              Top = 64
              Margins.Top = 0
              AutoSize = False
              Caption = 'Confirma'#231#227'o de Leitura'
              DataBinding.DataField = 'HSPC_EMAIL_CONFIRMA'
              DataBinding.DataSource = DMHospedagem.dsTB_HOSP_CONFIG
              ParentFont = False
              Properties.ImmediatePost = True
              Properties.NullStyle = nssUnchecked
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 2
              Height = 22
              Width = 143
            end
            object chckHSPC_EMAIL_TSL: TcxDBCheckBox
              AlignWithMargins = True
              Left = 5
              Top = 41
              Margins.Top = 0
              AutoSize = False
              Caption = 'TLS - Transporte Seguro'
              DataBinding.DataField = 'HSPC_EMAIL_TSL'
              DataBinding.DataSource = DMHospedagem.dsTB_HOSP_CONFIG
              ParentFont = False
              Properties.ImmediatePost = True
              Properties.NullStyle = nssUnchecked
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 1
              Height = 22
              Width = 143
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 501
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 389
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 445
    PixelsPerInch = 96
  end
  object JvSelectDirectory1: TJvSelectDirectory
    Left = 40
    Top = 406
  end
end
