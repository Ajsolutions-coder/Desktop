inherited FrmPesquisarEnvasamento: TFrmPesquisarEnvasamento
  Caption = 'FrmPesquisarEnvasamento'
  ClientHeight = 481
  ClientWidth = 954
  OnCreate = FormCreate
  ExplicitWidth = 970
  ExplicitHeight = 520
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 443
    Width = 954
    ExplicitTop = 444
    ExplicitWidth = 818
    inherited btnConfirmar: TBitBtn
      Left = 822
      ExplicitLeft = 682
    end
    inherited btnCancelar: TBitBtn
      Left = 699
      ExplicitLeft = 559
    end
  end
  inherited pnlResultado: TPanel
    Width = 954
    Height = 443
    ExplicitWidth = 818
    ExplicitHeight = 444
    inherited grpFiltro: TGroupBox
      Width = 948
      ExplicitWidth = 918
      inherited lbllb1: TLabel
        Left = 663
        ExplicitLeft = 663
      end
      inherited edtFiltro: TcxTextEdit
        Left = 10
        Top = 40
        OnExit = edtFiltroExit
        ExplicitLeft = 10
        ExplicitTop = 40
        ExplicitWidth = 588
        ExplicitHeight = 24
        Width = 588
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 855
        Top = 34
        ExplicitLeft = 666
        ExplicitTop = 34
      end
      inherited cbbFiltro: TcxComboBox
        Left = 663
        Top = 40
        ExplicitLeft = 663
        ExplicitTop = 40
        ExplicitWidth = 186
        ExplicitHeight = 24
        Width = 186
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
