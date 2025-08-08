inherited frmRelImprimirBoletoCarne: TfrmRelImprimirBoletoCarne
  Caption = 'Imprimir Carn'#234
  ClientHeight = 169
  ClientWidth = 444
  ExplicitWidth = 450
  ExplicitHeight = 198
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 109
    Width = 444
    inherited btnCancelar: TBitBtn
      Left = 198
      ExplicitLeft = 382
      ExplicitTop = 2
    end
    inherited btnConfirmar: TBitBtn
      Left = 320
      OnClick = btnConfirmarClick
      ExplicitLeft = 504
      ExplicitTop = 2
    end
  end
  inherited pnlDados: TPanel
    Width = 444
    Height = 109
    inherited pgcManutencao: TPageControl
      Width = 440
      Height = 105
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 616
        ExplicitHeight = 330
        inherited pnlFiltros: TPanel
          Width = 432
          Height = 77
          object grpCidade: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 422
            Height = 67
            Align = alClient
            Caption = '| Cidade |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitLeft = 0
            ExplicitWidth = 427
            ExplicitHeight = 104
            object cbbCidade: TcxLookupComboBox
              Left = 10
              Top = 29
              ParentFont = False
              Properties.KeyFieldNames = 'CID_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'CID_NOME'
                end
                item
                  FieldName = 'EST_SIGLA'
                end>
              Properties.ListOptions.SyncMode = True
              Properties.ListSource = DMCidade.dsLISTA_CIDADE
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 402
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 432
        ExplicitHeight = 114
        inherited pnlConfRDPrint: TPanel
          Width = 432
          Height = 77
          ExplicitWidth = 432
          ExplicitHeight = 114
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
