inherited FrmManClassificacao: TFrmManClassificacao
  Caption = 'Manuten'#231#227'o de Classifica'#231#227'o'
  ClientHeight = 194
  ClientWidth = 573
  ExplicitWidth = 579
  ExplicitHeight = 223
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 148
    Width = 573
    inherited btnFechar: TBitBtn
      Left = 440
    end
    inherited btnCancelar: TBitBtn
      Left = 315
    end
    inherited btnConfirmar: TBitBtn
      Left = 440
    end
  end
  inherited pnlDados: TPanel
    Width = 573
    Height = 148
    inherited pgcManutencao: TPageControl
      Width = 569
      Height = 144
      inherited tsDadosPrincipais: TTabSheet
        inherited pnlDadosPrincipais: TPanel
          Width = 561
          Height = 116
          object Label1: TLabel
            Left = 10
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
          object Label2: TLabel
            Left = 10
            Top = 57
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtCLA_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtCLA_DESCRICAO: TcxDBTextEdit
            Left = 10
            Top = 73
            DataBinding.DataField = 'CLA_DESCRICAO'
            DataBinding.DataSource = DMClassificacao.dsTB_CLASSIFICACAO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 0
            Width = 528
          end
          object dbedtCLA_ID: TcxDBTextEdit
            Left = 10
            Top = 31
            DataBinding.DataField = 'CLA_ID'
            DataBinding.DataSource = DMClassificacao.dsTB_CLASSIFICACAO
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
            TabOrder = 1
            Width = 121
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
