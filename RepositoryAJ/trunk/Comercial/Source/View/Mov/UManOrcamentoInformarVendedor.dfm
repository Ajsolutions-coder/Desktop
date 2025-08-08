inherited FrmManOrcamentoInformarVendedor: TFrmManOrcamentoInformarVendedor
  Caption = 'Manuten'#231#227'o de Or'#231'amento'
  ClientHeight = 179
  ClientWidth = 694
  ExplicitWidth = 700
  ExplicitHeight = 208
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 130
    Width = 694
    Height = 49
    ExplicitTop = 217
    ExplicitWidth = 694
    ExplicitHeight = 49
    inherited btnFechar: TBitBtn
      Left = 564
      Top = 9
      ExplicitLeft = 564
      ExplicitTop = 9
    end
    inherited btnCancelar: TBitBtn
      Left = 436
      Align = alCustom
      ExplicitLeft = 436
    end
    inherited btnConfirmar: TBitBtn
      Left = 564
      Top = 8
      ExplicitLeft = 564
      ExplicitTop = 8
    end
  end
  inherited pnlDados: TPanel
    Width = 694
    Height = 130
    ExplicitWidth = 694
    ExplicitHeight = 217
    inherited pgcManutencao: TPageControl
      Width = 690
      Height = 126
      Font.Height = -16
      ParentFont = False
      ExplicitWidth = 690
      ExplicitHeight = 213
      inherited tsDadosPrincipais: TTabSheet
        Caption = ''
        Font.Color = clBackground
        Font.Height = -16
        ParentFont = False
        ExplicitLeft = 4
        ExplicitTop = 30
        ExplicitWidth = 682
        ExplicitHeight = 179
        inherited pnlDadosPrincipais: TPanel
          Width = 682
          Height = 92
          Font.Color = clBackground
          Font.Height = -16
          ParentFont = False
          ExplicitWidth = 682
          ExplicitHeight = 179
          object grpVendedor: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 672
            Height = 80
            Align = alTop
            Caption = '| Informe o Vendedor |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBackground
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            DesignSize = (
              672
              80)
            object cbbVendedor: TcxLookupComboBox
              Left = 17
              Top = 30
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
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clDefault
              Style.Font.Height = -29
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              OnExit = cbbVendedorExit
              Width = 645
            end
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
