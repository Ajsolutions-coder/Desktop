inherited frmManAlteraStatusDelivery: TfrmManAlteraStatusDelivery
  Caption = 'Manuten'#231#227'o Status Delivery'
  ClientHeight = 254
  ClientWidth = 457
  ExplicitWidth = 463
  ExplicitHeight = 283
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 208
    Width = 457
    ExplicitTop = 208
    ExplicitWidth = 457
    inherited btnFechar: TBitBtn
      Left = 324
      ExplicitLeft = 324
    end
    inherited btnCancelar: TBitBtn
      Left = 199
      ExplicitLeft = 199
    end
    inherited btnConfirmar: TBitBtn
      Left = 324
      ExplicitLeft = 324
    end
  end
  inherited pnlDados: TPanel
    Width = 457
    Height = 208
    ExplicitWidth = 457
    ExplicitHeight = 208
    inherited pgcManutencao: TPageControl
      Width = 453
      Height = 204
      ExplicitWidth = 453
      ExplicitHeight = 204
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 445
        ExplicitHeight = 176
        inherited pnlDadosPrincipais: TPanel
          Width = 445
          Height = 176
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 445
          ExplicitHeight = 176
          object dbrgrpORC_STATUS_DELIVERY: TDBRadioGroup
            Left = 5
            Top = 5
            Width = 435
            Height = 166
            Align = alClient
            Caption = '| Status Delivery |'
            DataField = 'ORC_STATUS_DELIVERY'
            DataSource = DMOrcamento.dsTB_ORCAMENTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Items.Strings = (
              'Iniciado'
              'Aguardando / Em Espera'
              'Saiu para Entrega'
              'Finalizado / Entregue')
            ParentFont = False
            TabOrder = 0
            Values.Strings = (
              'I'
              'A'
              'S'
              'F')
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 96
    Top = 432
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 96
    Top = 480
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 96
    Top = 536
    PixelsPerInch = 96
  end
end
