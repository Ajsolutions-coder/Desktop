inherited frmManGerarEAD: TfrmManGerarEAD
  Caption = 'Gerador de Chave EAD'
  ClientHeight = 181
  ClientWidth = 407
  ExplicitWidth = 413
  ExplicitHeight = 210
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 135
    Width = 407
    inherited btnFechar: TBitBtn
      Left = 275
    end
    inherited btnCancelar: TBitBtn
      Left = 150
      ExplicitLeft = 150
    end
    inherited btnConfirmar: TBitBtn
      Left = 274
    end
  end
  inherited pnlDados: TPanel
    Width = 407
    Height = 135
    inherited pgcManutencao: TPageControl
      Width = 403
      Height = 131
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 395
          Height = 103
          object lbl1: TLabel
            Left = 2
            Top = 2
            Width = 391
            Height = 99
            Align = alClient
            Alignment = taCenter
            AutoSize = False
            Caption = 
              #13#10'Este formul'#225'rio tem como objetivo gerar a chave EAD, que ser'#225' ' +
              'usada para assinatura e valida'#231#227'o dos arquivos PAF-ECF.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            WordWrap = True
            ExplicitLeft = 5
            ExplicitTop = 24
            ExplicitWidth = 461
            ExplicitHeight = 41
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
