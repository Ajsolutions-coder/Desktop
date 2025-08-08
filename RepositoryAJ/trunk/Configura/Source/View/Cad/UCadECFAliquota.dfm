inherited frmCadECFAliquota: TfrmCadECFAliquota
  Caption = 'Configura'#231#227'o de ECF - Cadastros.'
  ClientHeight = 439
  ExplicitWidth = 800
  ExplicitHeight = 468
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Height = 439
    inherited pnlControles: TPanel
      Top = 374
    end
    inherited pnlFiltro: TPanel
      inherited chkTodaParte: TcxCheckBox
        Style.IsFontAssigned = True
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 277
    end
    inherited pnlTitulo: TPanel
      Caption = 'Cadastro de Al'#237'quota do ECF'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
