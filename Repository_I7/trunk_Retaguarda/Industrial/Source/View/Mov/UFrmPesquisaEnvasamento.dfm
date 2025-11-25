inherited FrmPesquisarEnvasamento: TFrmPesquisarEnvasamento
  Caption = 'FrmPesquisarEnvasamento'
  ClientHeight = 482
  ClientWidth = 958
  OnCreate = FormCreate
  ExplicitWidth = 970
  ExplicitHeight = 520
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 444
    Width = 958
    ExplicitTop = 443
    ExplicitWidth = 954
    inherited btnConfirmar: TBitBtn
      Left = 818
      ExplicitLeft = 814
    end
    inherited btnCancelar: TBitBtn
      Left = 695
      ExplicitLeft = 691
    end
  end
  inherited pnlResultado: TPanel
    Width = 958
    Height = 444
    ExplicitWidth = 954
    ExplicitHeight = 443
    inherited grpFiltro: TGroupBox
      Width = 948
      ExplicitWidth = 944
      inherited lbllb1: TLabel
        Left = 663
        ExplicitLeft = 663
      end
      inherited edtFiltro: TcxTextEdit
        Top = 40
        OnExit = edtFiltroExit
        ExplicitTop = 40
        ExplicitWidth = 584
        ExplicitHeight = 24
        Width = 588
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 855
        Top = 34
        ExplicitLeft = 851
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
    inherited cxgrdPesquisa: TcxGrid
      Width = 948
      Height = 360
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
