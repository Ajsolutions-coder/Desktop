inherited FrmManUnidadeMedida: TFrmManUnidadeMedida
  Caption = 'Manuten'#231#227'o de Unidades de Medida'
  ClientHeight = 204
  ClientWidth = 323
  ExplicitWidth = 329
  ExplicitHeight = 233
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 158
    Width = 323
    ExplicitTop = 158
    ExplicitWidth = 323
    inherited btnFechar: TBitBtn
      Left = 191
      ExplicitLeft = 191
    end
    inherited btnCancelar: TBitBtn
      Left = 62
      ExplicitLeft = 62
    end
    inherited btnConfirmar: TBitBtn
      Left = 190
      ExplicitLeft = 190
    end
  end
  inherited pnlDados: TPanel
    Width = 323
    Height = 158
    ExplicitWidth = 323
    ExplicitHeight = 158
    inherited pgcManutencao: TPageControl
      Width = 319
      Height = 154
      ExplicitWidth = 319
      ExplicitHeight = 154
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 311
        ExplicitHeight = 126
        inherited pnlDadosPrincipais: TPanel
          Width = 311
          Height = 126
          ParentFont = False
          ExplicitWidth = 311
          ExplicitHeight = 126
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
            TabOrder = 2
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
            Left = 69
            Top = 33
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
            TabOrder = 1
            Width = 216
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
