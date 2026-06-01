inherited FrmManFormaPagto: TFrmManFormaPagto
  Caption = 'Manuten'#231#227'o de Forma de Pagamento'
  ClientHeight = 480
  ClientWidth = 990
  ExplicitWidth = 1006
  ExplicitHeight = 519
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 420
    Width = 990
    ExplicitTop = 420
    ExplicitWidth = 990
    inherited btnCancelar: TcxButton
      Left = 685
      LookAndFeel.SkinName = ''
      ExplicitLeft = 685
    end
    inherited btnConfirmar: TcxButton
      Left = 786
      LookAndFeel.SkinName = ''
      ExplicitLeft = 786
    end
    inherited btnFechar: TcxButton
      Left = 887
      LookAndFeel.SkinName = ''
      ExplicitLeft = 887
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 990
    Height = 420
    ExplicitWidth = 990
    ExplicitHeight = 420
    inherited pgcManutencao: TPageControl
      Width = 986
      Height = 416
      ExplicitWidth = 986
      ExplicitHeight = 416
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 978
        ExplicitHeight = 388
        inherited pnlDadosPrincipais: TPanel
          Width = 978
          Height = 388
          ExplicitWidth = 978
          ExplicitHeight = 388
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 696
            Height = 384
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
                'PRAZO')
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
                '')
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
              Top = 165
              Width = 271
              Height = 85
              Caption = '| Despesas Acess'#243'rias |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 11
              object lbl7: TLabel
                Left = 94
                Top = 29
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
                Left = 175
                Top = 29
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
              object lbl9: TLabel
                Left = 8
                Top = 30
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
                Top = 46
                Width = 82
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
                Left = 94
                Top = 45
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
                Left = 175
                Top = 45
                Width = 86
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
              Left = 287
              Top = 165
              Width = 126
              Height = 85
              Caption = '| Permiss'#245'es |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 12
              StyleElements = [seFont, seBorder]
              object dbchkFPG_AJUSTAR: TcxDBCheckBox
                Left = 5
                Top = 14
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
                Transparent = True
              end
              object dbchkFPG_APLICAR_ACRES_DESC: TcxDBCheckBox
                Left = 5
                Top = 36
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
                Transparent = True
              end
              object dbchkFPG_EXPORTAR: TcxDBCheckBox
                Left = 5
                Top = 58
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
                Transparent = True
              end
            end
            object grpUsarForma: TGroupBox
              Left = 419
              Top = 165
              Width = 153
              Height = 85
              Caption = '| Usar a Forma |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 13
              StyleElements = [seFont, seBorder]
              object chckFPG_USAR_NFCE: TcxDBCheckBox
                Left = 7
                Top = 14
                Caption = 'Pr'#233'-Venda/NFC-e/Hotel'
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
                Transparent = True
              end
              object chckFPG_PERMITIR_TROCO: TcxDBCheckBox
                Left = 7
                Top = 36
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
                Transparent = True
              end
              object chckFPG_USAR_CUPOM_EXPRESSO: TcxDBCheckBox
                Left = 7
                Top = 58
                Caption = 'NFC-e Expresso'
                DataBinding.DataField = 'FPG_USAR_CUPOM_EXPRESSO'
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
                Transparent = True
              end
            end
            object GroupBox1: TGroupBox
              Left = 578
              Top = 165
              Width = 107
              Height = 85
              Caption = '| Ordem NFC-e |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 14
              StyleElements = [seFont, seBorder]
              object dbedtFPG_ORDEM: TJvDBCalcEdit
                Left = 7
                Top = 20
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
                Top = 39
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
                Transparent = True
                Height = 38
                Width = 100
              end
            end
            object GroupBox6: TGroupBox
              AlignWithMargins = True
              Left = 10
              Top = 256
              Width = 552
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
                Top = 20
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 2
                Width = 362
              end
              object dbedtFPG_PLANO_CONTAS: TJvDBComboEdit
                Left = 10
                Top = 20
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
                Top = 20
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
              Top = 313
              Width = 552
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
                Width = 270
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
            object GroupBox3: TGroupBox
              AlignWithMargins = True
              Left = 568
              Top = 257
              Width = 117
              Height = 117
              Margins.Top = 0
              Caption = '| Imagem |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 17
              object Label13: TLabel
                Left = 2
                Top = 102
                Width = 113
                Height = 13
                Align = alBottom
                Alignment = taCenter
                Caption = 'Bot'#227'o direito Imagem'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clGray
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                Layout = tlCenter
                ExplicitWidth = 102
              end
              object dbimgPGRU_IMAGEM: TcxDBImage
                AlignWithMargins = True
                Left = 5
                Top = 15
                Margins.Top = 0
                Align = alClient
                DataBinding.DataField = 'FPG_IMAGEM'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                Properties.FitMode = ifmStretch
                Properties.GraphicClassName = 'TdxPNGImage'
                Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave]
                TabOrder = 0
                Height = 84
                Width = 107
              end
            end
          end
          object pnlLateral: TPanel
            Left = 698
            Top = 2
            Width = 278
            Height = 384
            Align = alClient
            TabOrder = 1
            object cxgrdFormaPagto: TcxGrid
              Left = 1
              Top = 1
              Width = 276
              Height = 382
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdFormaPagtoDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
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
end
