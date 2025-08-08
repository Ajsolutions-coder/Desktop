inherited FrmRelMalaClienteEtqZebra: TFrmRelMalaClienteEtqZebra
  Caption = 'Etiquetas de Clientes'
  ClientHeight = 184
  ClientWidth = 284
  ExplicitWidth = 290
  ExplicitHeight = 213
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 138
    Width = 284
    ExplicitTop = 138
    ExplicitWidth = 284
    inherited btnCancelar: TBitBtn
      Left = 23
      ExplicitLeft = 23
    end
    inherited btnConfirmar: TBitBtn
      Left = 151
      OnClick = btnConfirmarClick
      ExplicitLeft = 151
    end
  end
  inherited pnlDados: TPanel
    Width = 284
    Height = 138
    ExplicitWidth = 284
    ExplicitHeight = 138
    inherited pgcManutencao: TPageControl
      Width = 280
      Height = 134
      ExplicitWidth = 280
      ExplicitHeight = 134
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 272
        ExplicitHeight = 106
        inherited pnlFiltros: TPanel
          Width = 272
          Height = 106
          ExplicitWidth = 272
          ExplicitHeight = 106
          object grpCodigoCliente: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 262
            Height = 96
            Align = alClient
            Caption = '| Cliente a ser Impresso |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object edtCodigo: TcxTextEdit
              Left = 83
              Top = 44
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 97
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 620
        ExplicitHeight = 345
        inherited pnlConfRDPrint: TPanel
          Width = 272
          Height = 106
          ExplicitWidth = 272
          ExplicitHeight = 106
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
