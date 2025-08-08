inherited FrmManComissionado: TFrmManComissionado
  Caption = 'Manuten'#231#227'o de Comissionados'
  ClientHeight = 210
  ClientWidth = 625
  ExplicitWidth = 631
  ExplicitHeight = 239
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 164
    Width = 625
    inherited btnFechar: TBitBtn
      Left = 493
    end
    inherited btnConfirmar: TBitBtn
      Left = 492
    end
    inherited btnCancelar: TBitBtn
      Left = 364
    end
  end
  inherited pnlDados: TPanel
    Width = 625
    Height = 164
    inherited pgcManutencao: TPageControl
      Width = 621
      Height = 160
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 613
          Height = 132
          object lbl1: TLabel
            Left = 17
            Top = 18
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
          end
          object lbl2: TLabel
            Left = 17
            Top = 60
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtCOM_NOME_DESC
          end
          object dbedtCOM_ID: TcxDBTextEdit
            Left = 17
            Top = 34
            DataBinding.DataField = 'COM_ID'
            DataBinding.DataSource = DMComissionado.dsTB_COMISSIONADO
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
          object dbedtCOM_NOME_DESC: TcxDBTextEdit
            Left = 17
            Top = 76
            DataBinding.DataField = 'COM_NOME_DESC'
            DataBinding.DataSource = DMComissionado.dsTB_COMISSIONADO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 528
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
