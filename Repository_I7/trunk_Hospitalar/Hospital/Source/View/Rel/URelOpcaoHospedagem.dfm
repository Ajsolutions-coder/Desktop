inherited frmRelOpcaoHospedagem: TfrmRelOpcaoHospedagem
  Caption = 'Op'#231#227'o Hospedagem'
  ClientHeight = 184
  ClientWidth = 348
  ExplicitWidth = 354
  ExplicitHeight = 213
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 138
    Width = 348
    ExplicitTop = 138
    ExplicitWidth = 348
    inherited btnCancelar: TBitBtn
      Left = 91
      ExplicitLeft = 91
    end
    inherited btnConfirmar: TBitBtn
      Left = 215
      OnClick = btnConfirmarClick
      ExplicitLeft = 215
    end
  end
  inherited pnlDados: TPanel
    Width = 348
    Height = 138
    ExplicitWidth = 348
    ExplicitHeight = 138
    inherited pgcManutencao: TPageControl
      Width = 344
      Height = 134
      ExplicitWidth = 344
      ExplicitHeight = 134
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 336
        ExplicitHeight = 106
        inherited pnlFiltros: TPanel
          Width = 336
          Height = 106
          ExplicitWidth = 336
          ExplicitHeight = 106
          object grpOpcao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 326
            Height = 96
            Align = alClient
            Caption = '| Escolha a op'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object rbCompleto: TcxRadioButton
              Left = 10
              Top = 24
              Width = 266
              Height = 17
              Caption = 'Completo (Di'#225'ria, Consumo e Liga'#231#245'es)'
              TabOrder = 0
            end
            object rbDiaria: TcxRadioButton
              Left = 10
              Top = 47
              Width = 192
              Height = 17
              Caption = 'Somente as Di'#225'rias'
              TabOrder = 1
            end
            object rbConsumo: TcxRadioButton
              Left = 10
              Top = 70
              Width = 266
              Height = 17
              Caption = 'Somente o Consumo e as Liga'#231#245'es'
              TabOrder = 2
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 336
        ExplicitHeight = 106
        inherited pnlConfRDPrint: TPanel
          Width = 336
          Height = 106
          ExplicitWidth = 336
          ExplicitHeight = 106
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
