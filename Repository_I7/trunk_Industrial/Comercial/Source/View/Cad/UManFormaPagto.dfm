inherited FrmManFormaPagto: TFrmManFormaPagto
  Caption = 'Manuten'#231#227'o de Forma de Pagamento'
  ClientHeight = 529
  ClientWidth = 707
  ExplicitWidth = 713
  ExplicitHeight = 558
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 483
    Width = 707
    ExplicitTop = 483
    ExplicitWidth = 707
    inherited btnFechar: TBitBtn
      Left = 575
      ExplicitLeft = 575
    end
    inherited btnCancelar: TBitBtn
      Left = 446
      ExplicitLeft = 446
    end
    inherited btnConfirmar: TBitBtn
      Left = 574
      ExplicitLeft = 574
    end
  end
  inherited pnlDados: TPanel
    Width = 707
    Height = 483
    ExplicitWidth = 707
    ExplicitHeight = 483
    inherited pgcManutencao: TPageControl
      Width = 703
      Height = 479
      ExplicitWidth = 703
      ExplicitHeight = 479
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 695
        ExplicitHeight = 451
        inherited pnlDadosPrincipais: TPanel
          Width = 695
          Height = 451
          ExplicitWidth = 695
          ExplicitHeight = 451
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 691
            Height = 239
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object Label1: TLabel
              Left = 7
              Top = 8
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 232
              Top = 8
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedtFPG_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label21: TLabel
              Left = 113
              Top = 8
              Width = 31
              Height = 13
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblTaxaCartao: TLabel
              Left = 518
              Top = 50
              Width = 70
              Height = 13
              Caption = 'Tx Cart'#227'o (%)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 416
              Top = 50
              Width = 71
              Height = 13
              Caption = 'Esp'#233'cie moeda'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 320
              Top = 50
              Width = 87
              Height = 13
              Caption = 'Forma Pagto NF-e'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 601
              Top = 50
              Width = 31
              Height = 13
              Caption = 'Ajuste'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 7
              Top = 50
              Width = 166
              Height = 13
              Caption = 'Forma Pagamento NF-e/NFC-e 4.0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtFPG_ID: TcxDBTextEdit
              Left = 7
              Top = 24
              DataBinding.DataField = 'FPG_ID'
              DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 98
            end
            object dbedtFPG_DESCRICAO: TcxDBTextEdit
              Left = 232
              Top = 24
              DataBinding.DataField = 'FPG_DESCRICAO'
              DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 2
              Width = 446
            end
            object dbcbbFPG_STATUS: TJvDBComboBox
              Left = 113
              Top = 24
              Width = 112
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FPG_STATUS'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ATIVO'
                'INATIVO')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object grpAcrescDesc: TGroupBox
              Left = 7
              Top = 97
              Width = 192
              Height = 65
              Caption = '| Acr'#233'scimo / Desconto |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 8
              object lbl2: TLabel
                Left = 11
                Top = 19
                Width = 60
                Height = 13
                Caption = 'Acr'#233's / Desc'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 112
                Top = 19
                Width = 46
                Height = 13
                Caption = 'Valor (%)'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbFPG_ACRES_DESC: TJvDBComboBox
                Left = 11
                Top = 35
                Width = 95
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'FPG_ACRES_DESC'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'DESCONTO'
                  'ACR'#201'SCIMO')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'D'
                  'A')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
                OnChange = dbcbbFPG_ESPECIE_MOEDAChange
              end
              object dbedtFPG_VALOR_ACRES_DESC: TJvDBCalcEdit
                Left = 112
                Top = 35
                Width = 70
                Height = 21
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = False
                DataField = 'FPG_VALOR_ACRES_DESC'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              end
            end
            object grpParcelas: TGroupBox
              AlignWithMargins = True
              Left = 327
              Top = 97
              Width = 355
              Height = 65
              Caption = '| Parcelas |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 10
              object lbl1: TLabel
                Left = 70
                Top = 19
                Width = 67
                Height = 13
                Caption = 'Qtde Parcelas'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 143
                Top = 19
                Width = 66
                Height = 13
                Caption = 'Intervalo dias'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl5: TLabel
                Left = 8
                Top = 19
                Width = 38
                Height = 13
                Caption = 'Entrada'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object btnGerarParcelas: TBitBtn
                Left = 214
                Top = 15
                Width = 139
                Height = 48
                Align = alRight
                Caption = 'Gerar Parcelas [F2]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  F2010000424DF201000000000000760000002800000024000000130000000100
                  0400000000007C01000000000000000000001000000000000000000000000000
                  80000080000000808000800000008000800080800000C0C0C000808080000000
                  FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333334433333
                  3333333333388F3333333333000033334224333333333333338338F333333333
                  0000333422224333333333333833338F33333333000033422222243333333333
                  83333338F3333333000034222A22224333333338F33F33338F33333300003222
                  A2A2224333333338F383F3338F33333300003A2A222A222433333338F8333F33
                  38F33333000034A22222A22243333338833333F3338F333300004222A2222A22
                  2433338F338F333F3338F3330000222A3A2224A22243338F3838F338F3338F33
                  0000A2A333A2224A2224338F83338F338F3338F300003A33333A2224A2224338
                  333338F338F3338F000033333333A2224A2243333333338F338F338F00003333
                  33333A2224A2233333333338F338F83300003333333333A2224A333333333333
                  8F338F33000033333333333A222433333333333338F338F30000333333333333
                  A224333333333333338F38F300003333333333333A223333333333333338F8F3
                  000033333333333333A3333333333333333383330000}
                NumGlyphs = 2
                ParentFont = False
                Spacing = 0
                TabOrder = 3
                OnClick = btnGerarParcelasClick
              end
              object edtIntervaloDias: TJvCalcEdit
                Left = 143
                Top = 35
                Width = 66
                Height = 21
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = False
              end
              object dbcbbFPG_ENTRADA: TJvDBComboBox
                Left = 6
                Top = 35
                Width = 58
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'FPG_ENTRADA'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'SIM'
                  'N'#195'O')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'S'
                  'N')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtFPG_NR_PARCELAS: TJvDBCalcEdit
                Left = 70
                Top = 35
                Width = 67
                Height = 21
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = False
                DataField = 'FPG_NR_PARCELAS'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              end
            end
            object dbedtFPG_TAXA_CARTAO: TJvDBCalcEdit
              Left = 518
              Top = 66
              Width = 77
              Height = 21
              TabOrder = 6
              DecimalPlacesAlwaysShown = False
              DataField = 'FPG_TAXA_CARTAO'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
            end
            object dbcbbFPG_ESPECIE_MOEDA: TJvDBComboBox
              Left = 416
              Top = 66
              Width = 96
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FPG_ESPECIE_MOEDA'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'INDEFINIDO'
                'DINHEIRO'
                'CHEQUE'
                'CARTAO CRE'
                'CARTAO DEB '
                'BOLETO'
                'PRAZO')
              ParentFont = False
              TabOrder = 5
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'IN'
                'DN'
                'CH'
                'CC'
                'CD'
                'BL'
                'PZ')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbFPG_ESPECIE_MOEDAChange
            end
            object grpValorMinimo: TGroupBox
              Left = 205
              Top = 97
              Width = 116
              Height = 65
              Caption = '| Valor M'#237'nimo |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 9
              object Label4: TLabel
                Left = 11
                Top = 19
                Width = 65
                Height = 13
                Caption = 'M'#237'nimo Tablet'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtFPG_VALOR_MINIMO: TJvDBCalcEdit
                Left = 11
                Top = 35
                Width = 96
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
                DataField = 'FPG_VALOR_MINIMO'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              end
            end
            object dbcbbFPG_NOTA_FISCAL: TJvDBComboBox
              Left = 320
              Top = 66
              Width = 90
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FPG_NOTA_FISCAL'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                #192' VISTA'
                #192' PRAZO'
                'OUTROS')
              ParentFont = False
              TabOrder = 4
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'V'
                'P'
                'O')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbFPG_ESPECIE_MOEDAChange
            end
            object dbedtFPG_AJUSTE: TJvDBCalcEdit
              Left = 601
              Top = 66
              Width = 77
              Height = 21
              DisplayFormat = ',0.00'
              TabOrder = 7
              ZeroEmpty = False
              DecimalPlacesAlwaysShown = True
              DataField = 'FPG_AJUSTE'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              EmptyIsNull = True
            end
            object gpbPermissoes: TGroupBox
              Left = 310
              Top = 165
              Width = 242
              Height = 66
              Caption = '| Permiss'#245'es |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 12
              object dbchkFPG_AJUSTAR: TcxDBCheckBox
                Left = 5
                Top = 20
                Caption = 'Ajustar Venda'
                DataBinding.DataField = 'FPG_AJUSTAR'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                ParentFont = False
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 0
                Width = 98
              end
              object dbchkFPG_APLICAR_ACRES_DESC: TcxDBCheckBox
                Left = 5
                Top = 41
                Caption = 'Alterar Acr'#233's/Desc'
                DataBinding.DataField = 'FPG_APLICAR_ACRES_DESC'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                ParentFont = False
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 1
                Width = 114
              end
              object dbchkFPG_EXPORTAR: TcxDBCheckBox
                Left = 131
                Top = 20
                Caption = 'Exportar Tablet'
                DataBinding.DataField = 'FPG_EXPORTAR'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                ParentFont = False
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 2
                Width = 114
              end
            end
            object gpbDespesaAcessoria: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 165
              Width = 297
              Height = 66
              Caption = '| Despesas Acess'#243'rias |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 11
              object lbl7: TLabel
                Left = 108
                Top = 18
                Width = 68
                Height = 13
                Caption = 'Valor Despesa'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl8: TLabel
                Left = 204
                Top = 18
                Width = 82
                Height = 13
                Caption = 'Valor M'#225'x Pedido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl9: TLabel
                Left = 8
                Top = 19
                Width = 82
                Height = 13
                Caption = 'Aplicar no pedido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbFPG_APLICAR_DESPESA: TJvDBComboBox
                Left = 6
                Top = 35
                Width = 97
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'FPG_APLICAR_DESPESA'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'SIM'
                  'N'#195'O')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'S'
                  'N')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtFPG_VALOR_DESPESA: TJvDBCalcEdit
                Left = 108
                Top = 34
                Width = 90
                Height = 21
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = False
                DataField = 'FPG_VALOR_DESPESA'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              end
              object dbedtFPG_VALOR_PEDIDO_DESPESA: TJvDBCalcEdit
                Left = 204
                Top = 34
                Width = 82
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = True
                DataField = 'FPG_VALOR_PEDIDO_DESPESA'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              end
            end
            object dbcbbFPG_FORMA_PAGTO_NFE: TJvDBComboBox
              Left = 7
              Top = 66
              Width = 306
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FPG_FORMA_PAGTO_NFE'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                '01=DINHEIRO'
                '02=CHEQUE'
                '03=CART'#195'O DE CR'#201'DITO'
                '04=CART'#195'O DE D'#201'BITO'
                '05=CR'#201'DITO LOJA'
                '10=VALE ALIMENTA'#199#195'O'
                '11=VALE REFEI'#199#195'O'
                '12=VALE PRESENTE'
                '13=VALE COMBUST'#205'VEL'
                '14=DUPLICATA MERCANTIL'
                '15=BOLETO BANC'#193'RIO'
                '90=SEM PAGAMENTO'
                '99=OUTROS')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '01'
                '02'
                '03'
                '04'
                '05'
                '10'
                '11'
                '12'
                '13'
                '14'
                '15'
                '90'
                '99')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object grpUsarForma: TGroupBox
              Left = 558
              Top = 165
              Width = 124
              Height = 66
              Caption = '| Usar a Forma na|'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 13
              object chckFPG_USAR_NFCE: TcxDBCheckBox
                Left = 10
                Top = 27
                Caption = 'Pr'#233'-Venda/NFC-e'
                DataBinding.DataField = 'FPG_USAR_NFCE'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                ParentFont = False
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 0
                Width = 113
              end
            end
          end
          object cxgrdFormaPagto: TcxGrid
            Left = 2
            Top = 241
            Width = 691
            Height = 208
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdFormaPagtoDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              OnEditValueChanged = cxgrdFormaPagtoDBTableView1EditValueChanged
              DataController.DataSource = DMFormaPagto.dsLISTA_FORMA_PAGTO_PARCELAS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'REC_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'VALOR_ABERTO'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'VALOR_DOCUMENTO'
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdFormaPagtoDBTableView1FPGP_SEQUENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'FPGP_SEQUENCIA'
                Options.Editing = False
                Width = 82
              end
              object cxgrdFormaPagtoDBTableView1FPGP_PRAZO_DIAS: TcxGridDBColumn
                DataBinding.FieldName = 'FPGP_PRAZO_DIAS'
                Styles.Content = cxstylCor1
                Width = 86
              end
              object cxgrdFormaPagtoDBTableView1FPGP_ESPECIE_MOEDA: TcxGridDBColumn
                DataBinding.FieldName = 'FPGP_ESPECIE_MOEDA'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.Items = <
                  item
                    Description = 'INDEFINIDO'
                    Value = 'IN'
                  end
                  item
                    Description = 'DINHEIRO'
                    Value = 'DN'
                  end
                  item
                    Description = 'CHEQUE'
                    Value = 'CH'
                  end
                  item
                    Description = 'CART'#195'O'
                    Value = 'CC'
                  end
                  item
                    Description = 'BOLETO'
                    Value = 'BL'
                  end>
                Properties.PopupAlignment = taCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 96
              end
            end
            object cxgrdFormaPagtoLevel1: TcxGridLevel
              GridView = cxgrdFormaPagtoDBTableView1
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 80
    Top = 480
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 336
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
