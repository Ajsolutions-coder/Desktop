inherited frmManExcluirDadosOrcamento: TfrmManExcluirDadosOrcamento
  Caption = 'Manuten'#231#227'o Pr'#233'-Venda'
  ClientHeight = 156
  ClientWidth = 492
  ExplicitWidth = 498
  ExplicitHeight = 185
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 110
    Width = 492
    ExplicitTop = 105
    ExplicitWidth = 484
    inherited btnFechar: TBitBtn
      Left = 359
      Top = 71
      ExplicitLeft = 351
      ExplicitTop = 71
    end
    inherited btnCancelar: TBitBtn
      Left = 246
      Top = 2
      Height = 42
      Align = alRight
      Caption = 'Fechar [ESC]'
      ExplicitLeft = 356
      ExplicitTop = 6
      ExplicitHeight = 42
    end
    inherited btnConfirmar: TBitBtn
      Left = 368
      Top = 2
      Height = 42
      Align = alRight
      ExplicitLeft = 374
      ExplicitTop = -2
      ExplicitHeight = 42
    end
    object btn180: TBitBtn
      Left = 124
      Top = 2
      Width = 122
      Height = 42
      Align = alLeft
      Caption = 'Excluir > 180 dias'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 3
      OnClick = btn180Click
      ExplicitLeft = 136
      ExplicitTop = 6
      ExplicitHeight = 30
    end
    object btn365: TBitBtn
      Left = 2
      Top = 2
      Width = 122
      Height = 42
      Align = alLeft
      Caption = 'Excluir > 365 dias'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 4
      OnClick = btn365Click
      ExplicitLeft = 202
      ExplicitTop = 6
    end
  end
  inherited pnlDados: TPanel
    Width = 492
    Height = 110
    ExplicitWidth = 484
    ExplicitHeight = 105
    inherited pgcManutencao: TPageControl
      Width = 488
      Height = 106
      ExplicitWidth = 480
      ExplicitHeight = 101
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 472
        ExplicitHeight = 73
        inherited pnlDadosPrincipais: TPanel
          Width = 480
          Height = 78
          ExplicitWidth = 472
          ExplicitHeight = 73
          object lblStatus: TLabel
            Left = 2
            Top = 2
            Width = 476
            Height = 34
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = 'Status'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Layout = tlCenter
            ExplicitWidth = 468
          end
          object gStatus: TGauge
            AlignWithMargins = True
            Left = 5
            Top = 39
            Width = 470
            Height = 34
            Align = alClient
            ForeColor = clGreen
            Progress = 0
            ExplicitLeft = 2
            ExplicitTop = 35
            ExplicitWidth = 468
            ExplicitHeight = 35
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 160
    Top = 368
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 32
    Top = 368
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 72
    Top = 392
    PixelsPerInch = 96
  end
end
