inherited FrmManAssuntoEmail: TFrmManAssuntoEmail
  Caption = 'Manuten'#231#227'o de Assunto de E-mail'
  ClientHeight = 410
  ClientWidth = 524
  ExplicitWidth = 536
  ExplicitHeight = 448
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 350
    Width = 524
    ExplicitTop = 326
    ExplicitWidth = 520
    inherited btnCancelar: TcxButton
      Left = 219
      LookAndFeel.SkinName = ''
      ExplicitLeft = 215
    end
    inherited btnConfirmar: TcxButton
      LookAndFeel.SkinName = ''
      ExplicitLeft = 316
      ExplicitTop = 2
    end
    inherited btnFechar: TcxButton
      Left = 421
      LookAndFeel.SkinName = ''
      ExplicitLeft = 417
    end
  end
  inherited pnlDados: TPanel
    Width = 524
    Height = 350
    ExplicitWidth = 520
    ExplicitHeight = 326
    inherited pgcManutencao: TPageControl
      Width = 520
      Height = 346
      ExplicitWidth = 516
      ExplicitHeight = 322
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 512
        ExplicitHeight = 318
        inherited pnlDadosPrincipais: TPanel
          Width = 512
          Height = 318
          ExplicitWidth = 508
          ExplicitHeight = 294
          object Label1: TLabel
            Left = 10
            Top = 4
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
          object Label2: TLabel
            Left = 10
            Top = 46
            Width = 39
            Height = 13
            Caption = 'Assunto'
            FocusControl = dbedtMAIL_ASSUNTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl12: TLabel
            Left = 137
            Top = 4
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
          object Label3: TLabel
            Left = 250
            Top = 4
            Width = 20
            Height = 13
            Caption = 'Tela'
            Color = clBtnFace
            FocusControl = dbedtMAIL_TABELA_DESC
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtMAIL_ASSUNTO: TcxDBTextEdit
            Left = 10
            Top = 62
            DataBinding.DataField = 'MAIL_ASSUNTO'
            DataBinding.DataSource = DMAssuntoEmail.dsTB_ASSUNTO_EMAIL
            Properties.ReadOnly = False
            TabOrder = 0
            Width = 487
          end
          object dbedtMAIL_ID: TcxDBTextEdit
            Left = 10
            Top = 20
            DataBinding.DataField = 'MAIL_ID'
            DataBinding.DataSource = DMAssuntoEmail.dsTB_ASSUNTO_EMAIL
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
            TabOrder = 1
            Width = 121
          end
          object dbcbbMAIL_STATUS: TJvDBComboBox
            Left = 137
            Top = 20
            Width = 107
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'MAIL_STATUS'
            DataSource = DMAssuntoEmail.dsTB_ASSUNTO_EMAIL
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'ATIVO'
              'INATIVO')
            ParentFont = False
            TabOrder = 2
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'A'
              'I')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtMAIL_TABELA_DESC: TcxDBTextEdit
            Left = 250
            Top = 20
            DataBinding.DataField = 'MAIL_TABELA_DESC'
            DataBinding.DataSource = DMAssuntoEmail.dsTB_ASSUNTO_EMAIL
            Enabled = False
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Color = clWhite
            StyleDisabled.TextColor = clBlack
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 3
            Width = 247
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 89
            Width = 502
            Height = 224
            Align = alBottom
            Anchors = [akLeft, akTop, akRight, akBottom]
            Caption = '| Mensagem |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
            object dbmmoMAIL_MENSAGEM: TcxDBMemo
              AlignWithMargins = True
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'MAIL_MENSAGEM'
              DataBinding.DataSource = DMAssuntoEmail.dsTB_ASSUNTO_EMAIL
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 488
              ExplicitHeight = 197
              Height = 201
              Width = 492
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 448
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 496
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 552
    PixelsPerInch = 96
  end
end
