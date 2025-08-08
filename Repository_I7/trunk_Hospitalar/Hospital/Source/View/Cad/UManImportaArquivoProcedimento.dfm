inherited frmManImportaArquivoProcedimento: TfrmManImportaArquivoProcedimento
  Caption = 'Manuten'#231#227'o de Arquivo Procedimento'
  ClientHeight = 156
  ExplicitWidth = 639
  ExplicitHeight = 185
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 96
    ExplicitTop = 83
    object pbStatus: TGauge [0]
      Left = 6
      Top = 19
      Width = 233
      Height = 21
      ForeColor = clNavy
      Progress = 0
    end
    inherited btnCancelar: TcxButton
      LookAndFeel.SkinName = ''
    end
    inherited btnConfirmar: TcxButton
      LookAndFeel.SkinName = ''
    end
    inherited btnFechar: TcxButton
      LookAndFeel.SkinName = ''
    end
  end
  inherited pnlDados: TPanel
    Height = 96
    ExplicitHeight = 83
    inherited pgcManutencao: TPageControl
      Height = 92
      ExplicitHeight = 79
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 51
        inherited pnlDadosPrincipais: TPanel
          Height = 64
          ExplicitHeight = 51
          object lbl1: TLabel
            Left = 10
            Top = 16
            Width = 96
            Height = 13
            Caption = 'Caminho do Arquivo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edtCaminho: TJvComboEdit
            Left = 10
            Top = 32
            Width = 601
            Height = 21
            ButtonWidth = 17
            ImageKind = ikEllipsis
            TabOrder = 0
            Text = ''
            OnButtonClick = edtCaminhoButtonClick
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  object JvSelectDirectory1: TJvSelectDirectory
    Left = 440
    Top = 3
  end
end
