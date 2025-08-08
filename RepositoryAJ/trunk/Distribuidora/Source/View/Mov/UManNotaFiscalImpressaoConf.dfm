inherited frmManNotaFiscalImpressaoConf: TfrmManNotaFiscalImpressaoConf
  Caption = 'Configurar Impress'#227'o NF-e'
  ClientHeight = 183
  ExplicitWidth = 639
  ExplicitHeight = 212
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 137
    ExplicitTop = 106
  end
  inherited pnlDados: TPanel
    Height = 137
    ExplicitHeight = 106
    inherited pgcManutencao: TPageControl
      Height = 133
      ExplicitHeight = 102
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 74
        inherited pnlDadosPrincipais: TPanel
          Height = 105
          ExplicitHeight = 74
          object grpImpressora: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 611
            Height = 95
            Align = alClient
            Caption = '| Impressora Padr'#227'o NF-e |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitHeight = 64
            object cbbImpressoras: TJvComboBox
              Left = 10
              Top = 31
              Width = 591
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              Text = 'cbbImpressoras'
            end
          end
        end
      end
    end
  end
  object chkMostrarInativo: TcxCheckBox [2]
    Left = 21
    Top = 94
    Caption = 'Mostrar produtos inativos na consulta'
    Properties.ValueChecked = 'S'
    Properties.ValueUnchecked = 'N'
    State = cbsGrayed
    TabOrder = 2
    Width = 316
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 80
    Top = 312
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 80
    Top = 360
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 80
    Top = 416
    PixelsPerInch = 96
  end
end
