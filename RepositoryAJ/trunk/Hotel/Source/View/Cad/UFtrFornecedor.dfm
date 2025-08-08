inherited frmFtrFornecedor: TfrmFtrFornecedor
  Caption = 'Filtro de Fornecedor'
  ClientHeight = 248
  ClientWidth = 614
  ExplicitWidth = 620
  ExplicitHeight = 277
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 202
    Width = 614
    ExplicitTop = 202
    ExplicitWidth = 614
    inherited btnFechar: TBitBtn
      Left = 482
      ExplicitLeft = 482
    end
    inherited btnCancelar: TBitBtn
      Left = 356
    end
    inherited btnConfirmar: TBitBtn
      Left = 481
      ExplicitLeft = 481
    end
  end
  inherited pnlDados: TPanel
    Width = 614
    Height = 202
    ExplicitWidth = 614
    ExplicitHeight = 202
    inherited pgcManutencao: TPageControl
      Width = 610
      Height = 198
      ExplicitWidth = 610
      ExplicitHeight = 198
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 602
          Height = 170
          ExplicitWidth = 602
          ExplicitHeight = 170
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 598
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitTop = 3
            ExplicitWidth = 617
            object grpStatus: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 115
              Height = 69
              Align = alLeft
              Caption = '| Status |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cbbStatus: TJvComboBox
                Left = 10
                Top = 32
                Width = 95
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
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
                  'ATIVOS'
                  'INATIVOS')
                ItemIndex = 0
              end
            end
            object grpTipoPessoa: TGroupBox
              AlignWithMargins = True
              Left = 258
              Top = 7
              Width = 131
              Height = 69
              Align = alLeft
              Caption = '| Tipo Pessoa |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              ExplicitLeft = 144
              object cbbTipoPessoa: TJvComboBox
                Left = 10
                Top = 32
                Width = 111
                Height = 19
                Style = csOwnerDrawVariable
                CharCase = ecUpperCase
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
                  'FISICA'
                  'JURIDICA')
                ItemIndex = 0
              end
            end
            object grpCodigoFornecedor: TGroupBox
              AlignWithMargins = True
              Left = 128
              Top = 7
              Width = 124
              Height = 69
              Align = alLeft
              Caption = '| C'#243'd. Fornecedor |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ExplicitLeft = 129
              object edtCodigo: TcxTextEdit
                Left = 10
                Top = 32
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
                Width = 104
              end
            end
            object grpIeRg: TGroupBox
              AlignWithMargins = True
              Left = 395
              Top = 7
              Width = 196
              Height = 69
              Align = alRight
              Caption = '| I.E. / RG. |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              ExplicitLeft = 397
              object edtIeRg: TcxTextEdit
                Left = 10
                Top = 32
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
                Width = 176
              end
            end
          end
          object pnl2: TPanel
            Left = 2
            Top = 85
            Width = 598
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object grpCnpjCpf: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 245
              Height = 69
              Align = alLeft
              Caption = '| CNPJ / CPF |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object edtCnpjCpf: TcxTextEdit
                Left = 10
                Top = 32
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
                Width = 224
              end
            end
            object grpCidade: TGroupBox
              AlignWithMargins = True
              Left = 258
              Top = 7
              Width = 333
              Height = 69
              Align = alRight
              Caption = '| Cidade |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ExplicitLeft = 257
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
                Width = 313
              end
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
