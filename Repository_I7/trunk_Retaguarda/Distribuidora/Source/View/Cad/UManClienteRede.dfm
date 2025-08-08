inherited FrmManClienteRede: TFrmManClienteRede
  Caption = 'Manuten'#231#227'o de Rede de Clientes'
  ClientHeight = 213
  ClientWidth = 580
  ExplicitWidth = 586
  ExplicitHeight = 242
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 167
    Width = 580
    ExplicitTop = 167
    ExplicitWidth = 580
    inherited btnFechar: TBitBtn
      Left = 447
      ExplicitLeft = 447
    end
    inherited btnCancelar: TBitBtn
      Left = 322
      ExplicitLeft = 322
    end
    inherited btnConfirmar: TBitBtn
      Left = 447
      ExplicitLeft = 447
    end
  end
  inherited pnlDados: TPanel
    Width = 580
    Height = 167
    ExplicitWidth = 580
    ExplicitHeight = 167
    inherited pgcManutencao: TPageControl
      Width = 576
      Height = 163
      ExplicitWidth = 576
      ExplicitHeight = 163
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 568
        ExplicitHeight = 135
        inherited pnlDadosPrincipais: TPanel
          Width = 568
          Height = 135
          ExplicitWidth = 568
          ExplicitHeight = 135
          object lbl1: TLabel
            Left = 15
            Top = 26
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
          object lbl2: TLabel
            Left = 15
            Top = 68
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Color = clBtnFace
            FocusControl = dbedtCLIG_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtCLIG_ID: TcxDBTextEdit
            Left = 15
            Top = 42
            DataBinding.DataField = 'CLIR_ID'
            DataBinding.DataSource = DMClienteRede.dsTB_CLIENTE_REDE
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
            Width = 55
          end
          object dbedtCLIG_DESCRICAO: TcxDBTextEdit
            Left = 15
            Top = 84
            DataBinding.DataField = 'CLIR_DESCRICAO'
            DataBinding.DataSource = DMClienteRede.dsTB_CLIENTE_REDE
            ParentFont = False
            Properties.CharCase = ecUpperCase
            TabOrder = 1
            Width = 499
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
