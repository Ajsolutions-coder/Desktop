inherited frmManConferePedidoTabletFinalizar: TfrmManConferePedidoTabletFinalizar
  Caption = 'Finalizar Confer'#234'ncia de Pedido Tablet'
  ClientHeight = 230
  ClientWidth = 625
  OnClose = FormClose
  ExplicitWidth = 631
  ExplicitHeight = 259
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 184
    Width = 625
    ExplicitTop = 184
    ExplicitWidth = 625
    inherited btnFechar: TBitBtn
      Left = 493
      ExplicitLeft = 493
    end
    inherited btnCancelar: TBitBtn
      Left = 367
      ExplicitLeft = 367
    end
    inherited btnConfirmar: TBitBtn
      Left = 493
      ExplicitLeft = 493
    end
  end
  inherited pnlDados: TPanel
    Width = 625
    Height = 184
    ExplicitWidth = 625
    ExplicitHeight = 184
    inherited pgcManutencao: TPageControl
      Width = 621
      Height = 180
      ExplicitWidth = 621
      ExplicitHeight = 180
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 613
        ExplicitHeight = 152
        inherited pnlDadosPrincipais: TPanel
          Width = 613
          Height = 152
          ExplicitWidth = 613
          ExplicitHeight = 152
          object grpConferente: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 603
            Height = 142
            Align = alClient
            Caption = '| Dados Confer'#234'ncia |'
            TabOrder = 0
            ExplicitLeft = 216
            ExplicitTop = 24
            ExplicitWidth = 185
            ExplicitHeight = 105
            object lblConferente: TLabel
              Left = 10
              Top = 20
              Width = 97
              Height = 19
              Caption = 'Conferente:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lblEmbalador: TLabel
              Left = 10
              Top = 81
              Width = 93
              Height = 19
              Caption = 'Embalador:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dbcbbConferente: TcxDBLookupComboBox
              Left = 10
              Top = 42
              DataBinding.DataField = 'RECP_CONFERENTE'
              DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
              ParentFont = False
              Properties.KeyFieldNames = 'COL_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'COL_NOME'
                end>
              Properties.ListSource = DMColaborador.dtsPESQUISA_COLABORADOR
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -21
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 583
            end
            object dbcbbEmbalador: TcxDBLookupComboBox
              Left = 10
              Top = 103
              DataBinding.DataField = 'RECP_EMBALADOR'
              DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
              ParentFont = False
              Properties.KeyFieldNames = 'COL_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'COL_NOME'
                end>
              Properties.ListSource = DMColaborador.dtsPESQUISA_COLABORADOR
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -21
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 583
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 552
    Top = 48
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
