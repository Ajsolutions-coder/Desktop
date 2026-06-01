inherited frmRelOpcaoHospedagem: TfrmRelOpcaoHospedagem
  Caption = 'Op'#231#227'o Hospedagem'
  ClientHeight = 201
  ClientWidth = 344
  ExplicitWidth = 360
  ExplicitHeight = 240
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 141
    Width = 344
    ExplicitTop = 141
    ExplicitWidth = 344
    inherited btnCancelar: TBitBtn
      Left = 98
      DoubleBuffered = True
      ExplicitLeft = 98
      ExplicitTop = 2
      ExplicitHeight = 56
    end
    inherited btnConfirmar: TBitBtn
      Left = 220
      DoubleBuffered = True
      OnClick = btnConfirmarClick
      ExplicitLeft = 220
      ExplicitTop = 2
      ExplicitHeight = 56
    end
  end
  inherited pnlDados: TPanel
    Width = 344
    Height = 141
    ExplicitWidth = 344
    ExplicitHeight = 141
    inherited pgcManutencao: TPageControl
      Width = 340
      Height = 137
      ExplicitWidth = 340
      ExplicitHeight = 137
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 332
        ExplicitHeight = 109
        inherited pnlFiltros: TPanel
          Width = 332
          Height = 109
          ExplicitWidth = 332
          ExplicitHeight = 109
          object grpOpcao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 322
            Height = 99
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
              Checked = True
              DoubleBuffered = True
              ParentDoubleBuffered = False
              TabOrder = 0
              TabStop = True
              Transparent = True
            end
            object rbDiaria: TcxRadioButton
              Left = 10
              Top = 47
              Width = 192
              Height = 17
              Caption = 'Somente as Di'#225'rias'
              TabOrder = 1
              Transparent = True
            end
            object rbConsumo: TcxRadioButton
              Left = 10
              Top = 70
              Width = 266
              Height = 17
              Caption = 'Somente o Consumo e as Liga'#231#245'es'
              TabOrder = 2
              Transparent = True
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 332
        ExplicitHeight = 109
        inherited pnlConfRDPrint: TPanel
          Width = 332
          Height = 109
          ExplicitWidth = 332
          ExplicitHeight = 109
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
