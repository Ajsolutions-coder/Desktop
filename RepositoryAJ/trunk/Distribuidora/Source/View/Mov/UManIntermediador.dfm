inherited frmManIntermediador: TfrmManIntermediador
  Caption = 'Manuten'#231#227'o Intermediador'
  ClientHeight = 205
  OnClose = FormClose
  ExplicitWidth = 639
  ExplicitHeight = 234
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 159
    ExplicitTop = 159
  end
  inherited pnlDados: TPanel
    Height = 159
    ExplicitHeight = 159
    inherited pgcManutencao: TPageControl
      Height = 155
      ExplicitHeight = 155
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 127
        inherited pnlDadosPrincipais: TPanel
          Height = 127
          ExplicitHeight = 127
          object grpDados: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 611
            Height = 117
            Align = alClient
            Caption = '| Dados Intermediador |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label1: TLabel
              Left = 10
              Top = 21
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
            object Label21: TLabel
              Left = 79
              Top = 21
              Width = 31
              Height = 13
              Caption = 'Status'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label4: TLabel
              Left = 183
              Top = 21
              Width = 54
              Height = 13
              Caption = 'CNPJ / CPF'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label3: TLabel
              Left = 10
              Top = 64
              Width = 97
              Height = 13
              Caption = 'Raz'#227'o Social / Nome'
              Color = clBtnFace
              FocusControl = dbedtINT_RAZAO_SOCIAL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtINT_ID: TcxDBTextEdit
              Left = 10
              Top = 37
              DataBinding.DataField = 'INT_ID'
              DataBinding.DataSource = DMIntermediador.dsTB_INTERMEDIADOR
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
              Width = 63
            end
            object dbcbbINT_STATUS: TJvDBComboBox
              Left = 79
              Top = 37
              Width = 98
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'INT_STATUS'
              DataSource = DMIntermediador.dsTB_INTERMEDIADOR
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
              TabOrder = 1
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
            object dbedtINT_CNPJ_CPF: TcxDBMaskEdit
              Left = 183
              Top = 37
              DataBinding.DataField = 'INT_CNPJ_CPF'
              DataBinding.DataSource = DMIntermediador.dsTB_INTERMEDIADOR
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.EditMask = '00\.000\.000/0000-00;0;_'
              Style.TextStyle = []
              TabOrder = 2
              Width = 131
            end
            object dbedtINT_RAZAO_SOCIAL: TcxDBTextEdit
              Left = 10
              Top = 80
              DataBinding.DataField = 'INT_RAZAO_SOCIAL'
              DataBinding.DataSource = DMIntermediador.dsTB_INTERMEDIADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Color = clWhite
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 3
              Width = 592
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 88
    Top = 264
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 80
    Top = 280
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
