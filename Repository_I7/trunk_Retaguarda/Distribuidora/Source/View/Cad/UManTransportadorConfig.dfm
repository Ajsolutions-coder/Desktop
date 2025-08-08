inherited frmManTransportadorConfig: TfrmManTransportadorConfig
  Caption = 'Configura'#231#227'o de Cliente'
  ClientHeight = 179
  ClientWidth = 596
  ExplicitWidth = 610
  ExplicitHeight = 214
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 119
    Width = 596
    ExplicitTop = 115
    ExplicitWidth = 594
    inherited btnCancelar: TcxButton
      Left = 291
      LookAndFeel.SkinName = ''
      ExplicitLeft = 289
    end
    inherited btnConfirmar: TcxButton
      Left = 392
      LookAndFeel.SkinName = ''
      ExplicitLeft = 390
    end
    inherited btnFechar: TcxButton
      Left = 493
      LookAndFeel.SkinName = ''
      ExplicitLeft = 491
    end
  end
  inherited pnlDados: TPanel
    Width = 596
    Height = 119
    ExplicitWidth = 594
    ExplicitHeight = 115
    inherited pgcManutencao: TPageControl
      Width = 592
      Height = 115
      ExplicitWidth = 590
      ExplicitHeight = 111
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 584
        ExplicitHeight = 87
        inherited pnlDadosPrincipais: TPanel
          Width = 584
          Height = 87
          ExplicitWidth = 582
          ExplicitHeight = 83
          object pnlConfig1: TPanel
            Left = 2
            Top = 2
            Width = 580
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitWidth = 578
            object GroupBox1: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 78
              Height = 69
              Align = alLeft
              Caption = '| Validar | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                78
                69)
              object Label1: TLabel
                Left = 10
                Top = 17
                Width = 38
                Height = 13
                Caption = 'Campos'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbTRAC_VALIDAR_CAMPOS: TJvDBComboBox
                Left = 10
                Top = 33
                Width = 58
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'TRAC_VALIDAR_CAMPOS'
                DataSource = DMTransportador.dsTRANSPORTADOR_CONFIG
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akLeft, akTop, akRight]
                Items.Strings = (
                  'SIM'
                  'NAO')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'S'
                  'N')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 104
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 104
    Top = 456
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 104
    Top = 512
    PixelsPerInch = 96
  end
  object dlgOpenPicPicture: TOpenPictureDialog
    Filter = 'All (*.fr3)|*.fr3'
    Left = 466
    Top = 207
  end
end
