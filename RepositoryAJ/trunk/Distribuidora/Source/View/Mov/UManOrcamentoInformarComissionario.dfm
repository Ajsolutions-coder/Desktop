inherited FrmManOrcamentoInformarComissionario: TFrmManOrcamentoInformarComissionario
  Caption = 'Manuten'#231#227'o de Comission'#225'rio'
  ClientHeight = 141
  ClientWidth = 694
  ExplicitWidth = 700
  ExplicitHeight = 170
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 95
    Width = 694
    ExplicitTop = 95
    ExplicitWidth = 694
    inherited btnFechar: TBitBtn
      Left = 562
      ExplicitLeft = 562
    end
    inherited btnConfirmar: TBitBtn
      Left = 561
      ExplicitLeft = 561
    end
    inherited btnCancelar: TBitBtn
      Left = 433
      ExplicitLeft = 433
    end
  end
  inherited pnlDados: TPanel
    Width = 694
    Height = 95
    ExplicitWidth = 694
    ExplicitHeight = 95
    inherited pgcManutencao: TPageControl
      Width = 690
      Height = 91
      Font.Height = -16
      ParentFont = False
      ExplicitWidth = 690
      ExplicitHeight = 91
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Informar Comissionado'
        Font.Height = -16
        ParentFont = False
        ExplicitLeft = 4
        ExplicitTop = 30
        ExplicitWidth = 682
        ExplicitHeight = 57
        inherited pnlDadosPrincipais: TPanel
          Width = 682
          Height = 57
          ExplicitWidth = 682
          ExplicitHeight = 57
          object cbbComissionado: TcxLookupComboBox
            Left = 2
            Top = 2
            Align = alClient
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'COM_ID'
            Properties.ListColumns = <
              item
                FieldName = 'COM_NOME_DESC'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListOptions.SyncMode = True
            Properties.ListSource = DMComissionado.dsPESQUISA_COMISSIONADO
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clDefault
            Style.Font.Height = -29
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 0
            OnExit = cbbComissionadoExit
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
