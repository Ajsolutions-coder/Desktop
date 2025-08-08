inherited FrmManTerminalPDV: TFrmManTerminalPDV
  Caption = 'Manuten'#231#227'o de Terminais de Ponto de Venda.'
  ClientHeight = 216
  ExplicitWidth = 639
  ExplicitHeight = 245
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 170
    ExplicitTop = 170
  end
  inherited pnlDados: TPanel
    Height = 170
    ExplicitHeight = 170
    inherited pgcManutencao: TPageControl
      Height = 166
      ExplicitHeight = 166
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 138
        inherited pnlDadosPrincipais: TPanel
          Height = 138
          ExplicitHeight = 138
          object Label1: TLabel
            Left = 17
            Top = 18
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
          end
          object Label2: TLabel
            Left = 144
            Top = 18
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtTPDV_NOME
          end
          object lblIP: TLabel
            Left = 398
            Top = 18
            Width = 10
            Height = 13
            Caption = 'IP'
            FocusControl = dbedtTPDV_IP
          end
          object Label3: TLabel
            Left = 17
            Top = 74
            Width = 73
            Height = 13
            Caption = 'Caminho Banco'
            FocusControl = dbedtTPDV_CAMINHO
          end
          object dbedtTPDV_ID: TcxDBTextEdit
            Left = 17
            Top = 34
            DataBinding.DataField = 'TPDV_ID'
            DataBinding.DataSource = DMTerminalPDV.dsTB_TERMINAL_PDV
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
          object dbedtTPDV_NOME: TcxDBTextEdit
            Left = 144
            Top = 34
            DataBinding.DataField = 'TPDV_NOME'
            DataBinding.DataSource = DMTerminalPDV.dsTB_TERMINAL_PDV
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 248
          end
          object dbedtTPDV_IP: TcxDBTextEdit
            Left = 398
            Top = 34
            DataBinding.DataField = 'TPDV_IP'
            DataBinding.DataSource = DMTerminalPDV.dsTB_TERMINAL_PDV
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 2
            Width = 208
          end
          object dbedtTPDV_CAMINHO: TcxDBTextEdit
            Left = 17
            Top = 90
            DataBinding.DataField = 'TPDV_CAMINHO'
            DataBinding.DataSource = DMTerminalPDV.dsTB_TERMINAL_PDV
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 3
            Width = 589
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 264
    Top = 104
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 104
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 160
    Top = 104
    PixelsPerInch = 96
  end
end
