inherited frmManRegiao: TfrmManRegiao
  Caption = 'Manuten'#231#227'o de Regi'#227'o'
  ClientHeight = 202
  ClientWidth = 578
  ExplicitWidth = 584
  ExplicitHeight = 231
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 156
    Width = 578
    ExplicitTop = 156
    ExplicitWidth = 578
    inherited btnFechar: TBitBtn
      Left = 446
      ExplicitLeft = 446
    end
    inherited btnConfirmar: TBitBtn
      Left = 445
      ExplicitLeft = 445
    end
    inherited btnCancelar: TBitBtn
      Left = 317
      ExplicitLeft = 317
    end
  end
  inherited pnlDados: TPanel
    Width = 578
    Height = 156
    ExplicitWidth = 578
    ExplicitHeight = 156
    inherited pgcManutencao: TPageControl
      Width = 574
      Height = 152
      ExplicitWidth = 574
      ExplicitHeight = 152
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 566
        ExplicitHeight = 124
        inherited pnlDadosPrincipais: TPanel
          Width = 566
          Height = 124
          ExplicitWidth = 566
          ExplicitHeight = 124
          object lbl1: TLabel
            Left = 17
            Top = 18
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
            FocusControl = edtREG_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edtREG_DESCRICAO: TcxDBTextEdit
            Left = 17
            Top = 76
            DataBinding.DataField = 'REG_DESCRICAO'
            DataBinding.DataSource = DMRegiao.dsTB_REGIAO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 528
          end
          object edtREG_ID: TcxDBTextEdit
            Left = 17
            Top = 34
            DataBinding.DataField = 'REG_ID'
            DataBinding.DataSource = DMRegiao.dsTB_REGIAO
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
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 272
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
