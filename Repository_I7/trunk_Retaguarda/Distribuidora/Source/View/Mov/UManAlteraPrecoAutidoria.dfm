inherited FrmManPadrao1: TFrmManPadrao1
  Caption = 'Alterar pre'#231'o audit'#243'ria'
  ClientHeight = 199
  ClientWidth = 464
  ExplicitWidth = 470
  ExplicitHeight = 228
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 153
    Width = 464
    inherited btnFechar: TBitBtn
      Left = 331
    end
    inherited btnCancelar: TBitBtn
      Left = 206
    end
    inherited btnConfirmar: TBitBtn
      Left = 331
    end
  end
  inherited pnlDados: TPanel
    Width = 464
    Height = 153
    inherited pgcManutencao: TPageControl
      Width = 460
      Height = 149
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 452
          Height = 121
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 208
    Top = 288
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 152
    Top = 296
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
