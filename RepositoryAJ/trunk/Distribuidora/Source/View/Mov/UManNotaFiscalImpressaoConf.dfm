inherited frmManNotaFiscalImpressaoConf: TfrmManNotaFiscalImpressaoConf
  Caption = 'Configurar Impress'#227'o NF-e'
  ClientHeight = 198
  ExplicitHeight = 237
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 138
    ExplicitTop = 123
    inherited btnCancelar: TcxButton
      LookAndFeel.SkinName = ''
    end
    inherited btnConfirmar: TcxButton
      LookAndFeel.SkinName = ''
    end
    inherited btnFechar: TcxButton
      LookAndFeel.SkinName = ''
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Height = 138
    ExplicitHeight = 123
    inherited pgcManutencao: TPageControl
      Height = 134
      ExplicitHeight = 119
      inherited tsDadosPrincipais: TTabSheet
        ExplicitHeight = 106
        inherited pnlDadosPrincipais: TPanel
          Height = 106
          ExplicitHeight = 91
          object grpImpressora: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 607
            Height = 96
            Align = alClient
            Caption = '| Impressora Padr'#227'o NF-e |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitHeight = 81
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
