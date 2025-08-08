inherited frmManRegiao: TfrmManRegiao
  Caption = 'Manuten'#231#227'o de Regi'#227'o'
  ClientHeight = 202
  ClientWidth = 578
  ExplicitWidth = 584
  ExplicitHeight = 231
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 142
    Width = 578
    ExplicitTop = 142
    ExplicitWidth = 578
    inherited btnCancelar: TcxButton
      Left = 273
      LookAndFeel.SkinName = ''
      ExplicitLeft = 273
    end
    inherited btnConfirmar: TcxButton
      Left = 374
      LookAndFeel.SkinName = ''
      ExplicitLeft = 374
    end
    inherited btnFechar: TcxButton
      Left = 475
      LookAndFeel.SkinName = ''
      ExplicitLeft = 475
    end
  end
  inherited pnlDados: TPanel
    Width = 578
    Height = 142
    ExplicitWidth = 578
    ExplicitHeight = 142
    inherited pgcManutencao: TPageControl
      Width = 574
      Height = 138
      ExplicitWidth = 574
      ExplicitHeight = 138
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 566
        ExplicitHeight = 110
        inherited pnlDadosPrincipais: TPanel
          Width = 566
          Height = 110
          ExplicitWidth = 566
          ExplicitHeight = 110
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
