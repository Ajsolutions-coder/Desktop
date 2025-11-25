inherited FrmCadPerdas: TFrmCadPerdas
  Caption = 'Sistema de Gest'#227'o - Movimenta'#231#227'o'
  ExplicitWidth = 800
  ExplicitHeight = 620
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
      inherited btnFiltrar: TBitBtn
        Left = 39
        ExplicitLeft = 39
      end
      inherited btnVisualizar: TBitBtn
        Left = 140
        ExplicitLeft = 140
      end
      inherited btnIncluir: TBitBtn
        Left = 241
        ExplicitLeft = 241
      end
      inherited btnAlterar: TBitBtn
        Left = 342
        ExplicitLeft = 342
      end
      inherited btnExcluir: TBitBtn
        Left = 443
        ExplicitLeft = 443
      end
      inherited btnCancelar: TBitBtn
        Top = 80
        Enabled = False
        Visible = False
        ExplicitTop = 80
      end
      inherited btnImprimir: TBitBtn
        Left = 544
        ExplicitLeft = 544
      end
      inherited btnSair: TBitBtn
        Left = 645
        ExplicitLeft = 645
      end
    end
    inherited pnlFiltro: TPanel
      inherited lb1: TLabel
        Left = 13
        Width = 137
        ExplicitLeft = 13
        ExplicitWidth = 137
      end
      inherited lb2: TLabel
        Left = 184
        ExplicitLeft = 184
      end
      inherited cbbFiltro: TcxComboBox
        Left = 13
        Properties.Items.Strings = (
          'C'#211'DIGO'
          'DESCRI'#199#195'O'
          'N'#218'MERO')
        Text = 'DESCRI'#199#195'O'
        ExplicitLeft = 13
        ExplicitWidth = 165
        Width = 165
      end
      inherited edtFiltro: TcxTextEdit
        Left = 184
        ExplicitLeft = 184
        ExplicitWidth = 501
        Width = 501
      end
      inherited chkTodaParte: TcxCheckBox
        State = cbsChecked
        Style.IsFontAssigned = True
        ExplicitHeight = 21
      end
    end
    inherited pnlTitulo: TPanel
      Caption = 'Movimenta'#231#227'o de Perdas (Quebra/Uso Consumo)'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
