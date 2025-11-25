inherited FrmManFormaPagto: TFrmManFormaPagto
  Caption = 'Manuten'#231#227'o de Forma de Pagamento'
  ClientHeight = 469
  ClientWidth = 990
  ExplicitWidth = 996
  ExplicitHeight = 498
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 423
    Width = 990
    ExplicitTop = 423
    ExplicitWidth = 990
    inherited btnFechar: TBitBtn
      Left = 858
      ExplicitLeft = 858
    end
    inherited btnCancelar: TBitBtn
      Left = 729
      ExplicitLeft = 729
    end
    inherited btnConfirmar: TBitBtn
      Left = 857
      ExplicitLeft = 857
    end
  end
  inherited pnlDados: TPanel
    Width = 990
    Height = 423
    ExplicitWidth = 990
    ExplicitHeight = 423
    inherited pgcManutencao: TPageControl
      Width = 986
      Height = 419
      ExplicitWidth = 986
      ExplicitHeight = 419
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 978
        ExplicitHeight = 391
        inherited pnlDadosPrincipais: TPanel
          Width = 978
          Height = 391
          ExplicitWidth = 978
          ExplicitHeight = 391
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 696
            Height = 387
            Align = alLeft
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
              Left = 10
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
              Left = 165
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
              Left = 79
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
              Left = 521
              Top = 54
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
              Left = 419
              Top = 54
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
              Left = 323
              Top = 54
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
              Left = 604
              Top = 54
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
              Left = 10
              Top = 54
              Width = 132
              Height = 13
              Caption = 'Forma Pagamento NF-e 4.0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtFPG_ID: TcxDBTextEdit
              Left = 10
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
              Width = 63
            end
            object dbedtFPG_DESCRICAO: TcxDBTextEdit
              Left = 165
              Top = 24
              DataBinding.DataField = 'FPG_DESCRICAO'
              DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 2
              Width = 520
            end
            object dbcbbFPG_STATUS: TJvDBComboBox
              Left = 79
              Top = 24
              Width = 80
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
              Left = 10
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
              Left = 330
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
              Left = 521
              Top = 70
              Width = 77
              Height = 21
              TabOrder = 6
              DecimalPlacesAlwaysShown = False
              DataField = 'FPG_TAXA_CARTAO'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
            end
            object dbcbbFPG_ESPECIE_MOEDA: TJvDBComboBox
              Left = 419
              Top = 70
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
                'ALIMENTACAO'
                'BOLETO'
                'CARTAO CRE'
                'CARTAO DEB '
                'CHEQUE'
                'DINHEIRO'
                'FATURA'
                'PIX'
                'PIX SAQUE'
                'PRAZO'
                'TROCA')
              ParentFont = False
              TabOrder = 5
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'IN'
                'AL'
                'BL'
                'CC'
                'CD'
                'CH'
                'DN'
                'FT'
                'PX'
                'PS'
                'PZ'
                'TR')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbFPG_ESPECIE_MOEDAChange
            end
            object grpValorMinimo: TGroupBox
              Left = 208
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
              Left = 323
              Top = 70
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
              Left = 604
              Top = 70
              Width = 81
              Height = 21
              DisplayFormat = ',0.00'
              TabOrder = 7
              ZeroEmpty = False
              DecimalPlacesAlwaysShown = True
              DataField = 'FPG_AJUSTE'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              EmptyIsNull = True
            end
            object gpbDespesaAcessoria: TGroupBox
              AlignWithMargins = True
              Left = 10
              Top = 168
              Width = 192
              Height = 88
              Caption = '| Despesas Acess'#243'rias |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 11
              object lbl7: TLabel
                Left = 10
                Top = 44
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
                Left = 91
                Top = 44
                Width = 86
                Height = 13
                Caption = 'Valor M'#225'x. Pedido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtFPG_VALOR_DESPESA: TJvDBCalcEdit
                Left = 10
                Top = 60
                Width = 75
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
                Left = 91
                Top = 60
                Width = 91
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
              object chckFPG_APLICAR_DESPESA: TcxDBCheckBox
                Left = 10
                Top = 20
                Caption = 'Aplicar no pedido'
                DataBinding.DataField = 'FPG_APLICAR_DESPESA'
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
            object dbcbbFPG_FORMA_PAGTO_NFE: TJvDBComboBox
              Left = 10
              Top = 70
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
                '16=DEPOSITO BANC'#193'RIO'
                '17=PAGAMENTO INSTANT'#194'NEO (PIX)'
                '18=TRANSFER'#202'NCIA BANC'#193'RIA'
                '19=PROGRAMA FIDELIDADE'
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
                '16'
                '17'
                '18'
                '19'
                '90'
                '99')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object gpbPermissoes: TGroupBox
              Left = 208
              Top = 168
              Width = 126
              Height = 88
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
                Top = 17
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
                Top = 39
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
                Width = 129
              end
              object dbchkFPG_EXPORTAR: TcxDBCheckBox
                Left = 5
                Top = 61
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
            object grpUsarForma: TGroupBox
              Left = 339
              Top = 168
              Width = 233
              Height = 88
              Caption = '| Usar a Forma |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 13
              object chckFPG_USAR_NFCE: TcxDBCheckBox
                Left = 7
                Top = 12
                AutoSize = False
                Caption = 'Pr'#233'-Venda/NFC-e /Hotel'
                DataBinding.DataField = 'FPG_USAR_NFCE'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                ParentFont = False
                Properties.MultiLine = True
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
                Height = 34
                Width = 127
              end
              object chckFPG_PERMITIR_TROCO: TcxDBCheckBox
                Left = 7
                Top = 42
                Caption = 'Permitir Troco'
                DataBinding.DataField = 'FPG_PERMITIR_TROCO'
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
                Width = 113
              end
              object cxDBCheckBox1: TcxDBCheckBox
                Left = 7
                Top = 63
                Caption = 'Imprime no Pedido?'
                DataBinding.DataField = 'FPG_IMPRIME_NO_PEDIDO'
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
                Width = 125
              end
              object chckFPG_USAR_AUTO: TcxDBCheckBox
                Left = 130
                Top = 12
                AutoSize = False
                Caption = 'Auto Atendimento'
                DataBinding.DataField = 'FPG_USAR_AUTO'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                ParentFont = False
                Properties.MultiLine = True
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
                TabOrder = 3
                Height = 34
                Width = 100
              end
              object chckFPG_USAR_IMPORTADOS: TcxDBCheckBox
                Left = 130
                Top = 42
                Caption = 'Importa'#231#227'o'
                DataBinding.DataField = 'FPG_USAR_IMPORTADOS'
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
                TabOrder = 4
                Width = 100
              end
            end
            object GroupBox1: TGroupBox
              Left = 578
              Top = 168
              Width = 107
              Height = 88
              Caption = '| Ordem NFC-e |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 14
              object dbedtFPG_ORDEM: TJvDBCalcEdit
                Left = 7
                Top = 24
                Width = 87
                Height = 21
                DecimalPlaces = 0
                DisplayFormat = ',0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = False
                DataField = 'FPG_ORDEM'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              end
              object chckFPG_EMITIR_FINALIZAR: TcxDBCheckBox
                Left = 7
                Top = 43
                Hint = 
                  'Marcando essa op'#231#227'o o sistema ir'#225' emitir o NFC-e ao finalizar a ' +
                  'venda'
                AutoSize = False
                Caption = 'Emitir NFC-e ao finalizar'
                DataBinding.DataField = 'FPG_EMITIR_FINALIZAR'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                ParentFont = False
                Properties.MultiLine = True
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
                Height = 38
                Width = 100
              end
            end
            object GroupBox6: TGroupBox
              AlignWithMargins = True
              Left = 10
              Top = 262
              Width = 675
              Height = 51
              Caption = '| Plano de Contas |'
              DoubleBuffered = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentDoubleBuffered = False
              ParentFont = False
              TabOrder = 15
              object edtDescPlanoContas: TcxTextEdit
                Left = 180
                Top = 23
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 2
                Width = 485
              end
              object dbedtFPG_PLANO_CONTAS: TJvDBComboEdit
                Left = 10
                Top = 23
                Width = 66
                Height = 21
                DataField = 'FPG_PLANO_CONTAS'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                  BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                  2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                  00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                  B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                  EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                  FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                  C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                  FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                  E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                  C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                  C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                  DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                  86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                ParentFont = False
                TabOrder = 0
                OnButtonClick = dbedtFPG_PLANO_CONTASButtonClick
                OnExit = dbedtFPG_PLANO_CONTASExit
              end
              object edtCodPlanoContas: TcxTextEdit
                Left = 82
                Top = 23
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                StyleDisabled.TextStyle = [fsBold]
                TabOrder = 1
                Width = 92
              end
            end
            object GroupBox2: TGroupBox
              AlignWithMargins = True
              Left = 10
              Top = 319
              Width = 675
              Height = 61
              Caption = '| Conta Banc'#225'ria |'
              DoubleBuffered = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentDoubleBuffered = False
              ParentFont = False
              TabOrder = 16
              object lbl10: TLabel
                Left = 108
                Top = 18
                Width = 38
                Height = 13
                Caption = 'Ag'#234'ncia'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label7: TLabel
                Left = 203
                Top = 18
                Width = 29
                Height = 13
                Caption = 'Banco'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label8: TLabel
                Left = 272
                Top = 18
                Width = 59
                Height = 13
                Caption = 'Nome Banco'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label9: TLabel
                Left = 11
                Top = 18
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
              object dbedtFPG_NUMERO_CONTA: TJvDBComboEdit
                Left = 11
                Top = 34
                Width = 91
                Height = 21
                DataField = 'FPG_NUMERO_CONTA'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                  BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                  2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                  00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                  B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                  EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                  FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                  C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                  FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                  E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                  C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                  C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                  DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                  86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                ParentFont = False
                TabOrder = 0
                OnButtonClick = dbedtFPG_NUMERO_CONTAButtonClick
              end
              object edtNomeBanco: TcxTextEdit
                Left = 272
                Top = 34
                Enabled = False
                Properties.AutoSelect = False
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                StyleDisabled.TextColor = clBackground
                TabOrder = 1
                Width = 393
              end
              object dbedtFPG_BANCO_AGENCIA: TcxDBTextEdit
                Left = 108
                Top = 34
                DataBinding.DataField = 'FPG_BANCO_AGENCIA'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                Enabled = False
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clBackground
                TabOrder = 2
                Width = 90
              end
              object dbedtFPG_BANCO: TcxDBTextEdit
                Left = 203
                Top = 34
                DataBinding.DataField = 'FPG_BANCO'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                Enabled = False
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clBackground
                TabOrder = 3
                Width = 63
              end
            end
          end
          object pnl1: TPanel
            Left = 699
            Top = 2
            Width = 277
            Height = 387
            Align = alRight
            TabOrder = 1
            ExplicitLeft = 700
            object cxgrdFormaPagto: TcxGrid
              Left = 4
              Top = 1
              Width = 272
              Height = 385
              Align = alRight
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = 5
              ExplicitTop = 4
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
                  Width = 63
                end
                object cxgrdFormaPagtoDBTableView1FPGP_PRAZO_DIAS: TcxGridDBColumn
                  DataBinding.FieldName = 'FPGP_PRAZO_DIAS'
                  Styles.Content = cxstylCor1
                  Width = 78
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
                    end
                    item
                      Description = 'PRAZO'
                      Value = 'PZ'
                    end
                    item
                      Description = 'PIX'
                      Value = 'PX'
                    end
                    item
                      Description = 'ALIMENTA'#199#195'O'
                      Value = 'AL'
                    end
                    item
                      Description = 'TROCA'
                      Value = 'TR'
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
            object pnlImagem: TPanel
              Left = 4
              Top = 179
              Width = 272
              Height = 210
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlImagem'
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentBackground = False
              ShowCaption = False
              TabOrder = 1
              object pnlFoto: TPanel
                Left = 5
                Top = 5
                Width = 262
                Height = 140
                Align = alClient
                BevelInner = bvLowered
                Caption = 'Sem foto '
                Color = clWindow
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                ExplicitWidth = 107
                ExplicitHeight = 200
                object imgProduto: TImage
                  Left = 2
                  Top = 2
                  Width = 258
                  Height = 136
                  Align = alClient
                  Center = True
                  Proportional = True
                  Stretch = True
                  ExplicitWidth = 103
                  ExplicitHeight = 195
                end
              end
              object btnLimparImagem: TBitBtn
                Left = 5
                Top = 175
                Width = 262
                Height = 30
                Align = alBottom
                Caption = 'Limpar'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  B60D0000424DB60D000000000000360000002800000030000000180000000100
                  180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FF1878EB1877E91674E11372DAFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFACACACAAAAAAA6A6A6A2A2A2FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1877E31878EB1776E61573
                  DE1370D8116ED10F6BCBFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA8A8A8
                  ACACACA9A9A9A4A4A4A1A1A19D9D9D999999FF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FF1574C91C7DE21877EA1675E31473DD136FD5116DCF0F6AC90D68C20C65BC
                  0A63B6FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FF9C9C9CAAAAAAABABABA7A7A7A3A3A39F9F9F9B9B9B97
                  97979494949090908C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF116EC51F82D32E97E23AA6EE37A3F237A3
                  F22286E1106CCC0E69C60D67C00B64BA0A62B4085EAD065CA70559A0FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF989898A6A6A6B6B6B6
                  C1C1C1C1C1C1C1C1C1AEAEAE9A9A9A9696969292928E8E8E8B8B8B8787878383
                  837F7F7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF19
                  7ACE2991DE37A3EB41B0F445B4F84CBDFE4DBFFF3AA6F22184D90F6AC10A63B7
                  0960B1075DAB065BA505599E035698035493FF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFA1A1A1B1B1B1BEBEBEC7C7C7CBCBCBD0D0D0D1D1D1C2C2C2AA
                  AAAA9494948D8D8D8989898585858181817D7D7D797979767676FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF1473C7248AD9339EE73EACF23BA6EF2C8EDE41AC
                  F24CBDFF48B7FE3EA9F443B1FF2990E20B64B4075DA9055AA304589C03559603
                  5493FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BACACACBABABAC4C4C4
                  C2C2C2B3B3B3C6C6C6D1D1D1CECECEC5C5C5CCCCCCB3B3B38C8C8C8484848080
                  807C7C7C787878767676FF00FFFF00FFFF00FFFF00FFFF00FF0B647801500A13
                  70CA36A0FA2F96E62483DA1B6DC44DBFFF43B1F82E95E53AA4F241AFFF3EAAFE
                  38A1F639A3FF3097F3116CB8035495035493FF00FFFF00FFFF00FFFF00FFFF00
                  FF7272725555559B9B9BC3C3C3B8B8B8ADADAD9E9E9ED1D1D1CACACAB7B7B7C2
                  C2C2CBCBCBC9C9C9C3C3C3C7C7C7BDBDBD929292777777767676FF00FFFF00FF
                  FF00FFFF00FF01500A0F6C652D659D01500A0A4BAA1978E1166AD43DAAFC43B1
                  F82687DD2582D742B0FF3EAAFC3097E938A3FC37A0FF37A0FF37A0FF2386D9FF
                  00FFFF00FFFF00FFFF00FFFF00FF7D7D7D707070999999555555878787A8A8A8
                  A1A1A1C8C8C8CACACAAFAFAFACACACCCCCCCC8C8C8B9B9B9C5C5C5C6C6C6C6C6
                  C6C6C6C6ABABABFF00FFFF00FFFF00FFFF00FF004D00096C10188940339EEB27
                  84DD2482E601500A01500A1357B51B79E11160C0379FF2349AF62486DD3096ED
                  38A1FF37A0FF37A0FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7B7B7B9393
                  93838383BCBCBCAFAFAFC2C2C27D7D7D7D7D7D929292BCBCBC969696C1C1C1C0
                  C0C0AEAEAEBBBBBBC6C6C6C6C6C6C6C6C6FF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FF08680D20A4383CDE6745F67821AA41198366288BC21C6DC93092F20150
                  0A01500A165CAF176DC41C77D3349AF437A0FE37A0FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FF909090949494BCBCBCCACACA9797979F9F9FBABABA
                  A1A1A1BDBDBD7D7D7D7D7D7D9292929B9B9BA4A4A4C0C0C0C5C5C5C6C6C6FF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FF06640C1F9F353ADA6546F67939E5632A
                  CF481BB82E0D9C16067B15167D733397DE267FDA2F95F42886E301500A2C8FEE
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8D8D8D919191B9B9
                  B9CACACABDBDBDACACAC9999998F8F8F929292A0A0A0C7C7C7C0C0C0BDBDBDB2
                  B2B27D7D7DB9B9B9FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  1C9A3136D45E46F6793AE7652BD14A1CBA310FA41A048E070082000082000178
                  030C812921959960A7D31E7AD9FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FF8E8E8EB5B5B5CACACABEBEBEADADAD9B9B9B8F8F8F919191
                  9393939393938F8F8F777777909090CACACAA8A8A8FF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FF1890290C721321AA392DD34D1EBC3310
                  A61C05900800820000820001870409971518B43F1BB4450F8B26FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868686919191AFAF
                  AFC1C1C19D9D9D8F8F8F9191919393939393939292929191919696969797977E
                  7E7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF004B001AA62D11A71E06910A00820000810001870307951313AB
                  3218AB3E0F8B26FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FF7979799191918C8C8C919191939393939393
                  9292929191918F8F8F9292927E7E7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF004B0023AB3D32DA560FA41A00
                  8001005E00005C00026B04067611015503FF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF797979BCBC
                  BCB5B5B58888889393938282826F6F6F8282826D6D6D585858FF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  004B001A962D35DE5A13AA20018101005500FF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FF7979798A8A8AB8B8B88E8E8E6C6C6C7E7E7EFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF004B0013842036E15E15AD23018202005500FF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7979797E7E7EBABABA9191
                  916D6D6D7E7E7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF08680D
                  38E36217B128028803005500FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FF8D8D8DBCBCBC9494947070707E7E7EFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FF02550335DA5B19B52B028904005F00FF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7F7F7FB7B7B79797977171718383
                  83FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF035C061BB82F
                  038B05005E00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FF8686869999999B9B9B828282FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FF0F8B19037F06005100FF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7E7E7E9595957C7C7CFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                Spacing = 2
                TabOrder = 2
                OnClick = btnLimparImagemClick
                ExplicitLeft = 1
                ExplicitTop = 180
              end
              object btnCarregarImagem: TBitBtn
                Left = 5
                Top = 145
                Width = 262
                Height = 30
                Align = alBottom
                Caption = 'Carregar'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  B2050000424DB205000000000000720300002800000018000000180000000100
                  08000000000040020000120B0000120B0000CF000000CF00000000000000FFFF
                  FF00FF00FF00FFB59E0099330000FFC39700FFC8940084838200FFC17B00FFC4
                  8200FFC58400FFC68600FFC78900FFC88A00FFC88C00FFC98D00FFC98E00FFC9
                  8F00FFCA8F00FBC78E00FFCA9100FFCA9200FFCA9300F6C89500FFBB6900FFBD
                  6B00FFBD6C00FFBF7000FFBF7300FFC07400FFC07500FFC17600FFC17800FFC2
                  7800FFC27A00FFC27C00FFC37D00FFC37E00FFC47F00FFC58100FFC58200FFC5
                  8300FFC68500FFC78700FDC68700FFC88900FFAE4100FFAF4200FFB04400FFB0
                  4500FFB04700FFB14700FFB14800FFB14900FFB24B00FFB34D00FFB34E00FFB3
                  5000FFB45000FFB45200FFB55500FFB65500FFB65600FFB65700FFB75800FFB6
                  5900FFB75900FFB75B00FFB85D00FFB95F00FFB96000FFBA6000FFB96100FFBA
                  6200FFBA6300FFBB6400FFBB6500FFBB6600FFBC6800FFBD6A00FFBE6D00FFBF
                  6E00DAC4A600918D88008C898500FF990000FF990200FF990300FF9A0400FF9A
                  0700FF9C0700FF9C0900FF9C0B00FF9D0D00FF9E0D00FF9F0F00FF9E1000FF9F
                  1300FFA01500FFA11500FFA11700FFA21A00FFA21C00FFA21D00FFA31E00FFA3
                  1F00FFA52100FFA52200FFA52400FFA52500FFA52600FFA62800FFA72900FFA7
                  2A00FFA72C00FFA82C00FFA82E00FFA82F00FFA92F00FFA93000FFAA3200FFAA
                  3300FFAB3400FFAB3500FFAB3600FFAB3700FFAC3900FFAD3A00FFAD3B00FFAD
                  3C00FFAE3E00FFAF3F00FFB04300F0D6AF00EBD2AD00ABA19200A99F91009E97
                  8D0089878400FFE2B500FBDFB300F6DBB100EFD6AE00EED5AE00E8D0AB00E3CC
                  A900DEC9A800D5C2A400D3C0A300B3A89600B1A69500A0998E00E7B66200E6BB
                  7000B8AC9800ABA293009D978D00949089008D8B8600D3BB7700D4BF8300D5C0
                  8900D6C38F0084848200C5C69D0020932000229322003D8E3D003E8E3E00458C
                  4500468C4600478C47004C8B4C004E8A4E005589550063876300648664006886
                  68006D856D006F846F0073847300788378007982790097C1A20097C8B80065C3
                  BD00AFBDBC0074CACB0058CBD90034C8DE0035C9DF0034CCE90000CCFF0004CC
                  FD0007CCFC0007CCFB000BCBF9000CCCF9000FCBF60011CCF80020CFF60023CF
                  F50088B7D00046AFF10068B2E00058B0E9008181810002020202020202020202
                  0202020202020202020202020202020202020202020202020202020202020202
                  0202020202020202040404040404040404040404040404040404040402020202
                  04201B4E453D37308078716B65615D5956555504020202020427221C4F47403A
                  33827B736C67625E5A57550402020202042D28231E194A433B35837C746E6863
                  5F5B58040202020204120D0A251E504C443C362F7E776F6964605C0402020202
                  0416140E0B26211B18483F38318179706A65610402020202041616150F2B0908
                  1C1949423A34827A726C6604020202020416161615100C29231D1A4B433B352E
                  7D756D0402020202040305061616110D2A241F514D443C362F7E760402020202
                  04CBCDCCCABA5217132C26201B4E463E37847F040202020204C0C0C0C0C1C7BF
                  BCBBB8A4A2A1A099413932040202020204C0C0C0C0C0C0C0C0C0C0C2C5C4C3BE
                  B79F98040202020204C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C6BDB90402020202
                  04C8C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C8040202020204AAACAFB2B1A9A6
                  A5ABB3B6B5B4B0ADA8A7AE040202020204CECECECECECECECECECEA397968807
                  CECECE0402020202049B538AA3CECECECECE9C93858C8D9487899D0402020202
                  048D9091929A9ECE54958F8B8B8B8B8B8D8E860402020202048B8B8B8B8B8B8B
                  8B8B8B8B8B8B8B8B8B8B8B040202020204040404040404040404040404040404
                  0404040402020202020202020202020202020202020202020202020202020202
                  02020202020202020202020202020202020202020202}
                ParentFont = False
                Spacing = 2
                TabOrder = 1
                OnClick = btnCarregarImagemClick
                ExplicitLeft = 1
                ExplicitTop = 149
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 320
    Top = 448
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 464
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 160
    Top = 448
    PixelsPerInch = 96
  end
  object dlgPicture: TOpenPictureDialog
    Filter = 
      'All (*.png;*.jpg;*.jpeg;*.gif;*.tif;*.tiff;*.gif;*.png;*.jpg;*.j' +
      'peg;*.bmp;*.tif;*.tiff;*.ico;*.emf;*.wmf)|*.png;*.jpg;*.jpeg;*.g' +
      'if;*.tif;*.tiff;*.gif;*.png;*.jpg;*.jpeg;*.bmp;*.tif;*.tiff;*.ic' +
      'o;*.emf;*.wmf|PNG graphics from DevExpress (*.png)|*.png|JPEG gr' +
      'aphics from DevExpress (*.jpg)|*.jpg|JPEG graphics from DevExpre' +
      'ss (*.jpeg)|*.jpeg|GIF graphics from DevExpress (*.gif)|*.gif|TI' +
      'FF graphics from DevExpress (*.tif)|*.tif|TIFF graphics from Dev' +
      'Express (*.tiff)|*.tiff|GIF Image (*.gif)|*.gif|Portable Network' +
      ' Graphics (*.png)|*.png|JPEG Image File (*.jpg)|*.jpg|JPEG Image' +
      ' File (*.jpeg)|*.jpeg|Bitmaps (*.bmp)|*.bmp|TIFF Images (*.tif)|' +
      '*.tif|TIFF Images (*.tiff)|*.tiff|Icons (*.ico)|*.ico|Enhanced M' +
      'etafiles (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf'
    Left = 470
    Top = 275
  end
end
