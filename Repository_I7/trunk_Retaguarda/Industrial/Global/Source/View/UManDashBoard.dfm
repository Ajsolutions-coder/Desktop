inherited frmManDashBoard: TfrmManDashBoard
  Caption = 'DashBoard'
  ClientHeight = 514
  ClientWidth = 824
  ExplicitWidth = 830
  ExplicitHeight = 543
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 468
    Width = 824
    inherited btnFechar: TBitBtn
      Left = 691
    end
    inherited btnCancelar: TBitBtn
      Left = 566
    end
    inherited btnConfirmar: TBitBtn
      Left = 691
    end
  end
  inherited pnlDados: TPanel
    Width = 824
    Height = 468
    inherited pgcManutencao: TPageControl
      Width = 820
      Height = 464
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 812
          Height = 436
        end
      end
    end
  end
  object dbcht1: TDBChart [2]
    Left = 8
    Top = 26
    Width = 400
    Height = 250
    Title.Text.Strings = (
      'TDBChart')
    TabOrder = 2
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
    object brsrsSeries1: TBarSeries
      DataSource = DMDashBoard.fdqryRECEBER_DIA
      XLabelsSource = 'MES'
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'VALOR_ABERTO'
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'VALOR_TOTAL'
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 264
    Top = 448
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 176
    Top = 448
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 72
    Top = 456
    PixelsPerInch = 96
    object cxstylGrafico: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnFace
    end
  end
  object flsvdlgPEDIDO: TFileSaveDialog
    FavoriteLinks = <>
    FileTypes = <>
    Options = []
    Left = 432
    Top = 470
  end
end
