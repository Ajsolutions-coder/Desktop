inherited FrmManPadrao1: TFrmManPadrao1
  Caption = 'FrmManPadrao1'
  ClientWidth = 800
  ExplicitWidth = 806
  ExplicitHeight = 469
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Width = 800
    inherited btnFechar: TBitBtn
      Left = 668
    end
    inherited btnCancelar: TBitBtn
      Left = 539
    end
    inherited btnConfirmar: TBitBtn
      Left = 668
    end
  end
  inherited pnlDados: TPanel
    Width = 800
    inherited pgcManutencao: TPageControl
      Width = 796
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 788
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 224
    Top = 408
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
