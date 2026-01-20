inherited FrmManCotacaoImportarProduto: TFrmManCotacaoImportarProduto
  Caption = 'Manuten'#231#227'o de Cota'#231#227'o - Importar Produtos'
  ClientHeight = 318
  ClientWidth = 530
  ExplicitWidth = 542
  ExplicitHeight = 356
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 258
    Width = 530
    ExplicitTop = 257
    ExplicitWidth = 497
    inherited btnCancelar: TcxButton
      Left = 225
      LookAndFeel.SkinName = ''
      ExplicitLeft = 192
    end
    inherited btnConfirmar: TcxButton
      Left = 326
      LookAndFeel.SkinName = ''
      ExplicitLeft = 293
    end
    inherited btnFechar: TcxButton
      Left = 427
      LookAndFeel.SkinName = ''
      ExplicitLeft = 394
    end
  end
  inherited pnlDados: TPanel
    Width = 530
    Height = 258
    ExplicitWidth = 497
    ExplicitHeight = 257
    inherited pgcManutencao: TPageControl
      Width = 526
      Height = 254
      ExplicitWidth = 493
      ExplicitHeight = 253
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitTop = 6
        ExplicitWidth = 518
        ExplicitHeight = 244
        inherited pnlDadosPrincipais: TPanel
          Width = 518
          Height = 244
          ExplicitLeft = 16
          ExplicitWidth = 518
          ExplicitHeight = 244
          object grpGrupo: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 508
            Height = 57
            Align = alTop
            Caption = '| Escolha o Grupo |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 479
            object cbbGrupo: TcxLookupComboBox
              Left = 10
              Top = 24
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ImmediateDropDownWhenActivated = True
              Properties.ImmediatePost = True
              Properties.KeyFieldNames = 'PGRU_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'PGRU_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListOptions.SyncMode = True
              Properties.ListSource = DMProdGrupo.dsPESQUISA_GRUPO
              Properties.PostPopupValueOnTab = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 488
            end
          end
          object grpMarca: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 68
            Width = 508
            Height = 54
            Align = alTop
            Caption = '| Escolha a Marca |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 479
            object cbbMarca: TcxLookupComboBox
              Left = 10
              Top = 23
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ImmediateDropDownWhenActivated = True
              Properties.ImmediatePost = True
              Properties.KeyFieldNames = 'PMAR_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'PMAR_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListOptions.SyncMode = True
              Properties.ListSource = DMProdMarca.dsPESQUISAR_MARCA
              Properties.PostPopupValueOnTab = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 488
            end
          end
          object grpAcimaMinimo: TGroupBox
            AlignWithMargins = True
            Left = 406
            Top = 128
            Width = 107
            Height = 111
            Align = alRight
            Caption = '|Op'#231#245'es|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 2
            ExplicitLeft = 377
            object lbl1: TLabel
              Left = 10
              Top = 21
              Width = 63
              Height = 13
              Caption = 'Porcentagem'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 10
              Top = 61
              Width = 68
              Height = 13
              Caption = 'Dias Sugest'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtAcimaMinimo: TJvCalcEdit
              Left = 10
              Top = 37
              Width = 89
              Height = 21
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = True
            end
            object edtDiaSugestao: TJvCalcEdit
              Left = 10
              Top = 77
              Width = 89
              Height = 21
              Hint = 
                'Selecionarndo Sugest'#227'o de Compra e Deixando os Dias com 0 (Zero)' +
                ' abrir'#225' uma tela para selecionar os produtos'
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              DecimalPlacesAlwaysShown = True
            end
          end
          object grpOpcoesProdutos: TGroupBox
            AlignWithMargins = True
            Left = 109
            Top = 128
            Width = 156
            Height = 111
            Align = alLeft
            Caption = '|Op'#231#245'es de Estoque |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 3
            object rdgrpOpcoesProduto: TcxRadioGroup
              Left = 5
              Top = 15
              Align = alClient
              Alignment = alCenterCenter
              ParentFont = False
              Properties.Items = <
                item
                  Caption = 'Todos Produtos'
                end
                item
                  Caption = 'Abaixo M'#237'nimo'
                end
                item
                  Caption = 'Estoque Negativo'
                end
                item
                  Caption = 'Sugest'#227'o de Compras'
                end>
              ItemIndex = 0
              Style.BorderStyle = ebsNone
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clNavy
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 0
              ExplicitWidth = 125
              Height = 91
              Width = 146
            end
          end
          object grpOpcoesQtde: TGroupBox
            AlignWithMargins = True
            Left = 271
            Top = 128
            Width = 129
            Height = 111
            Align = alClient
            Caption = '|Op'#231#245'es de Qtde |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 4
            ExplicitLeft = 250
            ExplicitWidth = 121
            object rdgrpOpcoesQtde: TcxRadioGroup
              Left = 5
              Top = 15
              Align = alClient
              Alignment = alCenterCenter
              ParentFont = False
              Properties.Items = <
                item
                  Caption = 'Qtde Zerada'
                end
                item
                  Caption = 'Atender M'#237'nimo'
                end
                item
                  Caption = 'Zerar Estoque'
                end>
              ItemIndex = 0
              Style.BorderStyle = ebsNone
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clNavy
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 0
              ExplicitWidth = 111
              Height = 91
              Width = 119
            end
          end
          object grpTipoEstoque: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 128
            Width = 98
            Height = 111
            Align = alLeft
            Caption = '|Estoque |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 5
            object rdgrpTipoEstoque: TcxRadioGroup
              Left = 5
              Top = 15
              Align = alClient
              Alignment = alCenterCenter
              ParentFont = False
              Properties.Items = <
                item
                  Caption = 'Deposito'
                end
                item
                  Caption = 'Cont'#225'bil'
                end>
              ItemIndex = 0
              Style.BorderStyle = ebsNone
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clNavy
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 91
              Width = 88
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
