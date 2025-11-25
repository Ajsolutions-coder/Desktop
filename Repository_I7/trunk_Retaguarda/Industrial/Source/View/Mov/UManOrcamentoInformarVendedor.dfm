inherited FrmManOrcamentoInformarVendedor: TFrmManOrcamentoInformarVendedor
  Caption = 'Manuten'#231#227'o de Or'#231'amento'
  ClientHeight = 141
  ClientWidth = 694
  ExplicitWidth = 700
  ExplicitHeight = 170
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 92
    Width = 694
    Height = 49
    ExplicitTop = 336
    ExplicitWidth = 994
    ExplicitHeight = 49
    inherited btnFechar: TBitBtn
      Left = 564
      Top = 9
      ExplicitLeft = 564
      ExplicitTop = 9
    end
    inherited btnConfirmar: TBitBtn
      Left = 564
      Top = 9
      ExplicitLeft = 564
      ExplicitTop = 9
    end
    inherited btnCancelar: TBitBtn
      Left = 436
      Top = 9
      Align = alCustom
      ExplicitLeft = 436
      ExplicitTop = 9
    end
  end
  inherited pnlDados: TPanel
    Width = 694
    Height = 92
    ExplicitWidth = 1053
    ExplicitHeight = 64
    inherited pgcManutencao: TPageControl
      Width = 690
      Height = 88
      Font.Height = -16
      ParentFont = False
      ExplicitLeft = -126
      ExplicitTop = 52
      ExplicitWidth = 659
      ExplicitHeight = 85
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Informe o Vendedor'
        Font.Color = clBackground
        Font.Height = -16
        ParentFont = False
        ExplicitLeft = 4
        ExplicitTop = 30
        ExplicitWidth = 643
        ExplicitHeight = 49
        inherited pnlDadosPrincipais: TPanel
          Width = 682
          Height = 54
          Font.Color = clBackground
          Font.Height = -16
          ParentFont = False
          ExplicitWidth = 643
          ExplicitHeight = 49
          object cbbVendedor: TcxLookupComboBox
            Left = 2
            Top = 2
            Align = alClient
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
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clDefault
            Style.Font.Height = -29
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 0
            OnExit = cbbVendedorExit
            ExplicitHeight = 53
            Width = 678
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
