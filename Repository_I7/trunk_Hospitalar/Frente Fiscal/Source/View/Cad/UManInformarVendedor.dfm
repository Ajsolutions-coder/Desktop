inherited frmManInformarVendedor: TfrmManInformarVendedor
  Caption = ''
  ClientHeight = 171
  ClientWidth = 761
  ExplicitWidth = 767
  ExplicitHeight = 200
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 116
    Width = 761
    Height = 55
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    ExplicitTop = 108
    ExplicitWidth = 850
    ExplicitHeight = 55
    object lblMenuFiscal: TLabel [0]
      Left = 12
      Top = 19
      Width = 144
      Height = 16
      Caption = '[Ctrl+F12]: Menu Fiscal'
      Color = clBtnFace
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
    end
    inherited btnFechar: TBitBtn
      Left = 634
      Top = 14
      Height = 36
      ExplicitLeft = 530
      ExplicitTop = 5
      ExplicitHeight = 36
    end
    inherited btnCancelar: TBitBtn
      Left = 496
      Top = 61
      Enabled = False
      Visible = False
      ExplicitLeft = 392
      ExplicitTop = 52
    end
    inherited btnConfirmar: TBitBtn
      Left = 634
      Top = 5
      Height = 45
      Align = alRight
      ExplicitLeft = 723
      ExplicitTop = 5
      ExplicitHeight = 36
    end
  end
  inherited pnlDados: TPanel
    Width = 761
    Height = 116
    ExplicitWidth = 657
    ExplicitHeight = 117
    inherited pgcManutencao: TPageControl
      Width = 757
      Height = 112
      Font.Height = -16
      ParentFont = False
      ExplicitWidth = 653
      ExplicitHeight = 113
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Informe o Vendedor'
        Font.Height = -16
        ParentFont = False
        ExplicitLeft = 4
        ExplicitTop = 30
        ExplicitWidth = 645
        ExplicitHeight = 79
        inherited pnlDadosPrincipais: TPanel
          Width = 749
          Height = 78
          ExplicitWidth = 645
          ExplicitHeight = 79
          object cbbVendedor: TcxLookupComboBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Align = alClient
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'VDR_ID'
            Properties.ListColumns = <
              item
                FieldName = 'VDR_FANTASIA_APELIDO'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListOptions.SyncMode = True
            Properties.ListSource = DMCupomFiscal.dsPESQUISA_VENDEDOR
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clDefault
            Style.Font.Height = -48
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 0
            OnExit = cbbVendedorExit
            ExplicitLeft = 10
            ExplicitTop = 6
            ExplicitWidth = 625
            ExplicitHeight = 66
            Width = 739
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 296
    Top = 400
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
