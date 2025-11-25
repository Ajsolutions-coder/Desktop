inherited FrmManCest: TFrmManCest
  Caption = 'Manuten'#231#227'o de CEST'
  ClientHeight = 261
  ClientWidth = 863
  ExplicitWidth = 869
  ExplicitHeight = 290
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 215
    Width = 863
    ExplicitTop = 215
    ExplicitWidth = 863
    inherited btnFechar: TBitBtn
      Left = 731
      ExplicitLeft = 731
    end
    inherited btnConfirmar: TBitBtn
      Left = 730
      ExplicitLeft = 730
    end
    inherited btnCancelar: TBitBtn
      Left = 602
      ExplicitLeft = 602
    end
  end
  inherited pnlDados: TPanel
    Width = 863
    Height = 215
    ExplicitWidth = 863
    ExplicitHeight = 215
    inherited pgcManutencao: TPageControl
      Width = 859
      Height = 211
      ExplicitWidth = 859
      ExplicitHeight = 211
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 851
          Height = 183
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentFont = False
          ExplicitWidth = 851
          ExplicitHeight = 183
          object lbl1: TLabel
            Left = 10
            Top = 13
            Width = 25
            Height = 13
            Caption = 'CEST'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl2: TLabel
            Left = 10
            Top = 55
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
          object lbl3: TLabel
            Left = 112
            Top = 13
            Width = 22
            Height = 13
            Caption = 'NCM'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtCEST_CODIGO: TcxDBTextEdit
            Left = 10
            Top = 28
            DataBinding.DataField = 'CEST_CODIGO'
            DataBinding.DataSource = DMCEST.dsTB_CEST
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
            Width = 96
          end
          object dbedtCEST_NCM: TcxDBTextEdit
            Left = 112
            Top = 28
            DataBinding.DataField = 'CEST_NCM'
            DataBinding.DataSource = DMCEST.dsTB_CEST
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
            TabOrder = 1
            Width = 96
          end
          object dbmmoCEST_DESCRICAO: TcxDBMemo
            AlignWithMargins = True
            Left = 8
            Top = 70
            Align = alBottom
            DataBinding.DataField = 'CEST_DESCRICAO'
            DataBinding.DataSource = DMCEST.dsTB_CEST
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ScrollBars = ssVertical
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 2
            ExplicitLeft = 5
            ExplicitTop = 74
            Height = 105
            Width = 835
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 40
    Top = 400
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 104
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 184
    Top = 400
    PixelsPerInch = 96
  end
end
