inherited frmManConferePedidoTabletFinalizar: TfrmManConferePedidoTabletFinalizar
  Caption = 'Minas Rio Auto Servi'#231'o - Finalizar Confer'#234'ncia de Venda Tablet'
  ClientHeight = 230
  ClientWidth = 625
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
      Left = 364
      ExplicitLeft = 364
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
          object lblConferente: TLabel
            Left = 18
            Top = 52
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
            Left = 311
            Top = 52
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
          object Label1: TLabel
            Left = 18
            Top = 12
            Width = 235
            Height = 19
            Caption = 'Dados Finais de Confer'#234'ncia:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object dbcbbConferente: TcxDBLookupComboBox
            Left = 18
            Top = 77
            DataBinding.DataField = 'PDV_CONFERENTE'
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
            Width = 287
          end
          object dbcbbEmbalador: TcxDBLookupComboBox
            Left = 311
            Top = 77
            DataBinding.DataField = 'PDV_EMBALADOR'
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
            Width = 287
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
