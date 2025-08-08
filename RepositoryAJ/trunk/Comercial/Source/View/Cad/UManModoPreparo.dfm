inherited frmManModoPreparo: TfrmManModoPreparo
  Caption = 'Manuten'#231#227'o Modo Preparo'
  ClientHeight = 192
  ClientWidth = 574
  ExplicitWidth = 580
  ExplicitHeight = 221
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 146
    Width = 574
    ExplicitTop = 173
    inherited btnFechar: TBitBtn
      Left = 441
    end
    inherited btnCancelar: TBitBtn
      Left = 316
    end
    inherited btnConfirmar: TBitBtn
      Left = 441
    end
  end
  inherited pnlDados: TPanel
    Width = 574
    Height = 146
    ExplicitHeight = 173
    inherited pgcManutencao: TPageControl
      Width = 570
      Height = 142
      ExplicitHeight = 169
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 141
        inherited pnlDadosPrincipais: TPanel
          Width = 562
          Height = 114
          ExplicitHeight = 141
          object lbl1: TLabel
            Left = 17
            Top = 15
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
          object lbl2: TLabel
            Left = 17
            Top = 60
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtMDP_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtMDP_ID: TcxDBTextEdit
            Left = 17
            Top = 34
            DataBinding.DataField = 'MDP_ID'
            DataBinding.DataSource = DMModoPreparo.dsTB_MODO_PREPARO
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
            TabOrder = 0
            Width = 121
          end
          object dbedtMDP_DESCRICAO: TcxDBTextEdit
            Left = 17
            Top = 76
            DataBinding.DataField = 'MDP_DESCRICAO'
            DataBinding.DataSource = DMModoPreparo.dsTB_MODO_PREPARO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 528
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 96
    Top = 192
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
