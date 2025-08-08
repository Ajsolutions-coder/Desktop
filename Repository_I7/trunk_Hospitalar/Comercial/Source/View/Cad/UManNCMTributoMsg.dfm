inherited FrmManNCMTributoMsg: TFrmManNCMTributoMsg
  Caption = 'Manuten'#231#227'o de Mensagens Fiscais'
  ClientHeight = 243
  ExplicitWidth = 639
  ExplicitHeight = 272
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 197
    ExplicitTop = 197
  end
  inherited pnlDados: TPanel
    Height = 197
    ExplicitHeight = 197
    inherited pgcManutencao: TPageControl
      Height = 193
      ExplicitHeight = 193
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 165
        inherited pnlDadosPrincipais: TPanel
          Height = 165
          ExplicitHeight = 165
          object Label1: TLabel
            Left = 11
            Top = 8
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
          object dbedtNCMG_ID: TcxDBTextEdit
            Left = 11
            Top = 24
            DataBinding.DataField = 'NMSG_ID'
            DataBinding.DataSource = DMNCMTributoMsg.dsTB_NCM_TRIBUTO_MSG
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
            Width = 96
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 53
            Width = 611
            Height = 107
            Align = alBottom
            Caption = '| Mensagem |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object dbmmoNMSG_MESAGEM: TcxDBMemo
              AlignWithMargins = True
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'NMSG_MENSAGEM'
              DataBinding.DataSource = DMNCMTributoMsg.dsTB_NCM_TRIBUTO_MSG
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              Height = 84
              Width = 601
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
