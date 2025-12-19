inherited FrmManOrcamentoInformarVendedor: TFrmManOrcamentoInformarVendedor
  BorderStyle = bsNone
  Caption = 'Manuten'#231#227'o de Or'#231'amento'
  ClientHeight = 207
  ClientWidth = 706
  ExplicitWidth = 706
  ExplicitHeight = 207
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 147
    Width = 706
    ExplicitTop = 138
    ExplicitWidth = 694
    inherited btnCancelar: TcxButton
      Left = 244
      Top = 6
      Align = alCustom
      LookAndFeel.SkinName = ''
      ExplicitLeft = 244
      ExplicitTop = 6
    end
    inherited btnConfirmar: TcxButton
      Left = 603
      LookAndFeel.SkinName = ''
      ExplicitLeft = 605
      ExplicitTop = -5
    end
    inherited btnFechar: TcxButton
      Left = 502
      LookAndFeel.SkinName = ''
      ExplicitLeft = 587
      ExplicitHeight = 45
    end
  end
  inherited pnlDados: TPanel
    Width = 706
    Height = 147
    ExplicitWidth = 690
    ExplicitHeight = 129
    inherited pgcManutencao: TPageControl
      Width = 702
      Height = 143
      Font.Height = -16
      ParentFont = False
      ExplicitTop = 0
      ExplicitWidth = 690
      ExplicitHeight = 145
      inherited tsDadosPrincipais: TTabSheet
        Caption = ''
        Font.Color = clBackground
        Font.Height = -16
        ParentFont = False
        ExplicitTop = 30
        ExplicitWidth = 694
        ExplicitHeight = 109
        inherited pnlDadosPrincipais: TPanel
          Width = 694
          Height = 109
          Font.Color = clBackground
          Font.Height = -16
          ParentFont = False
          ExplicitWidth = 678
          ExplicitHeight = 91
          object jvshp1: TJvShape
            AlignWithMargins = True
            Left = 5
            Top = 48
            Width = 684
            Height = 56
            Align = alClient
            Shape = stRoundRect
            ExplicitLeft = 0
            ExplicitTop = 10
            ExplicitWidth = 672
            ExplicitHeight = 82
          end
          object jvshp2: TJvShape
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 684
            Height = 37
            Align = alTop
            Brush.Color = 16311004
            Shape = stRoundRect
            ExplicitLeft = 1
            ExplicitTop = 1
            ExplicitWidth = 649
          end
          object lbl1: TLabel
            Left = 260
            Top = 14
            Width = 163
            Height = 19
            Alignment = taCenter
            Caption = 'Informe o Vendedor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object cbbVendedor: TcxLookupComboBox
            Left = 15
            Top = 55
            Anchors = [akLeft, akTop, akRight]
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ImmediatePost = True
            Properties.KeyFieldNames = 'VDR_ID'
            Properties.ListColumns = <
              item
                FieldName = 'VDR_FANTASIA_APELIDO'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListOptions.SyncMode = True
            Properties.ListSource = DMVendedor.dsPESQUISA_VENDEDOR
            Style.BorderColor = clWindow
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clDefault
            Style.Font.Height = -29
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 0
            OnExit = cbbVendedorExit
            ExplicitWidth = 652
            Width = 664
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 160
    Top = 296
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 288
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
