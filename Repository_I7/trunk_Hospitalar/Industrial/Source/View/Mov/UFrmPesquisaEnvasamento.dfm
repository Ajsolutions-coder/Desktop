inherited FrmPesquisarEnvasamento: TFrmPesquisarEnvasamento
  Caption = 'FrmPesquisarEnvasamento'
  ClientHeight = 482
  ClientWidth = 958
  OnCreate = FormCreate
  ExplicitWidth = 974
  ExplicitHeight = 521
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 444
    Width = 958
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
    Width = 958
    Height = 444
    ExplicitWidth = 818
    inherited grpResultado: TGroupBox
      Width = 948
      Height = 360
      ExplicitWidth = 808
      inherited cxgrdPesquisa: TcxGrid
        Width = 938
        Height = 334
        ExplicitLeft = 5
        ExplicitTop = 21
        ExplicitWidth = 740
        ExplicitHeight = 269
      end
    end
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
        Style.IsFontAssigned = True
        OnExit = edtFiltroExit
        ExplicitLeft = 10
        ExplicitTop = 40
        ExplicitWidth = 399
        ExplicitHeight = 24
        Width = 588
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 855
        Top = 34
        Style.IsFontAssigned = True
        ExplicitLeft = 666
        ExplicitTop = 34
        ExplicitHeight = 21
      end
      inherited cbbFiltro: TcxComboBox
        Left = 663
        Top = 40
        Style.IsFontAssigned = True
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
