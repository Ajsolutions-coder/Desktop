inherited FrmManUnidadeMedida: TFrmManUnidadeMedida
  Caption = 'Manuten'#231#227'o de Unidades de Medida'
  ClientHeight = 222
  ClientWidth = 323
  ExplicitWidth = 335
  ExplicitHeight = 260
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 162
    Width = 323
    ExplicitTop = 143
    ExplicitWidth = 319
    inherited btnCancelar: TcxButton
      Left = 18
      LookAndFeel.SkinName = ''
      ExplicitLeft = 14
    end
    inherited btnConfirmar: TcxButton
      Left = 119
      LookAndFeel.SkinName = ''
      ExplicitLeft = 115
    end
    inherited btnFechar: TcxButton
      Left = 220
      LookAndFeel.SkinName = ''
      ExplicitLeft = 216
    end
  end
  inherited pnlDados: TPanel
    Width = 323
    Height = 162
    ExplicitWidth = 319
    ExplicitHeight = 143
    inherited pgcManutencao: TPageControl
      Width = 319
      Height = 158
      ExplicitWidth = 315
      ExplicitHeight = 139
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 311
        ExplicitHeight = 130
        inherited pnlDadosPrincipais: TPanel
          Width = 311
          Height = 130
          ParentFont = False
          ExplicitWidth = 307
          ExplicitHeight = 111
          object lbl2: TLabel
            Left = 17
            Top = 60
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtUN_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 17
            Top = 17
            Width = 22
            Height = 13
            Caption = 'Sigla'
            FocusControl = dbedtUN_SIGLA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtUN_DESCRICAO: TcxDBTextEdit
            Left = 17
            Top = 76
            DataBinding.DataField = 'UN_DESCRICAO'
            DataBinding.DataSource = DMUnidadeMedida.dsTB_UNIDADE_MEDIDA
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 280
          end
          object dbedtUN_SIGLA: TcxDBTextEdit
            Left = 17
            Top = 33
            DataBinding.DataField = 'UN_SIGLA'
            DataBinding.DataSource = DMUnidadeMedida.dsTB_UNIDADE_MEDIDA
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
            Width = 46
          end
          object chckUN_FRACIONADO: TcxDBCheckBox
            Left = 17
            Top = 102
            Caption = 'Produto pode ser fracionado'
            DataBinding.DataField = 'UN_FRACIONADO'
            DataBinding.DataSource = DMUnidadeMedida.dsTB_UNIDADE_MEDIDA
            ParentFont = False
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
            TabOrder = 2
            Transparent = True
          end
          object chckUN_FRACIONADO1: TcxDBCheckBox
            Left = 240
            Top = 104
            Caption = 'Pes'#225'vel'
            DataBinding.DataField = 'UN_PESAVEL'
            DataBinding.DataSource = DMUnidadeMedida.dsTB_UNIDADE_MEDIDA
            ParentFont = False
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'S'
            Properties.ValueUnchecked = 'N'
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.TransparentBorder = False
            Style.IsFontAssigned = True
            StyleDisabled.BorderColor = clWindowText
            StyleDisabled.TextColor = clBtnText
            TabOrder = 3
            Transparent = True
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 96
    Top = 336
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 320
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 72
    Top = 320
    PixelsPerInch = 96
  end
end
