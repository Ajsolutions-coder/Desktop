inherited frmRelMovimentoCaixa: TfrmRelMovimentoCaixa
  Caption = 'Relat'#243'rio Movimenta'#231#227'o de Caixa'
  ClientHeight = 262
  ClientWidth = 394
  ExplicitWidth = 400
  ExplicitHeight = 291
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 202
    Width = 394
    ExplicitTop = 362
    ExplicitWidth = 628
    inherited btnCancelar: TBitBtn
      Left = 148
      ExplicitLeft = 56
      ExplicitTop = 6
      ExplicitHeight = 56
    end
    inherited btnConfirmar: TBitBtn
      Left = 270
      OnClick = btnConfirmarClick
      ExplicitLeft = 382
      ExplicitTop = 2
      ExplicitHeight = 56
    end
  end
  inherited pnlDados: TPanel
    Width = 394
    Height = 202
    ExplicitWidth = 628
    ExplicitHeight = 362
    inherited pgcManutencao: TPageControl
      Width = 390
      Height = 198
      ExplicitWidth = 624
      ExplicitHeight = 358
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 616
        ExplicitHeight = 330
        inherited pnlFiltros: TPanel
          Width = 382
          Height = 170
          ExplicitWidth = 616
          ExplicitHeight = 330
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 378
            Height = 83
            Align = alTop
            TabOrder = 0
            ExplicitWidth = 376
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 231
              Height = 75
              Align = alLeft
              Caption = '| Informe o per'#237'odo da consulta |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = 281
              ExplicitTop = 7
              ExplicitHeight = 69
              object lbl3: TLabel
                Left = 10
                Top = 22
                Width = 53
                Height = 13
                Caption = 'Data Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 118
                Top = 22
                Width = 48
                Height = 13
                Caption = 'Data Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDataInicial: TJvDateEdit
                Left = 10
                Top = 37
                Width = 102
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
              end
              object edtDataFinal: TJvDateEdit
                Left = 118
                Top = 37
                Width = 102
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
            end
            object grpTipoData: TGroupBox
              AlignWithMargins = True
              Left = 241
              Top = 4
              Width = 133
              Height = 75
              Align = alRight
              Caption = '| Tipo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ExplicitLeft = 242
              ExplicitTop = 10
              ExplicitHeight = 69
              object cbbTipo: TJvComboBox
                Left = 10
                Top = 32
                Width = 113
                Height = 19
                Style = csOwnerDrawVariable
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 13
                ParentFont = False
                TabOrder = 0
                Text = 'TODOS'
                Items.Strings = (
                  'TODOS'
                  'CREDITO'
                  'DEBITO')
                ItemIndex = 0
              end
            end
          end
          object pnl2: TPanel
            Left = 2
            Top = 85
            Width = 378
            Height = 83
            Align = alTop
            TabOrder = 1
            object grpPlano: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 370
              Height = 75
              Align = alClient
              Caption = '| Plano |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = 96
              ExplicitTop = -8
              ExplicitWidth = 185
              ExplicitHeight = 105
              object cbbPlano: TcxLookupComboBox
                Left = 10
                Top = 36
                Properties.KeyFieldNames = 'TBP_ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'TBP_DESCRICAO'
                  end>
                Properties.ListSource = DMTabelaPreco.dsPESQUISA_TABELA_PRECO
                TabOrder = 0
                Width = 350
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 616
        ExplicitHeight = 330
        inherited pnlConfRDPrint: TPanel
          Width = 382
          Height = 170
          ExplicitWidth = 616
          ExplicitHeight = 330
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
