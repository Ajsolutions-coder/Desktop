inherited FrmManNotaFiscalRecebidaImportarXML: TFrmManNotaFiscalRecebidaImportarXML
  BorderIcons = [biMaximize]
  Caption = 'Manuten'#231#227'o de Nota Fiscal Recebida - Importar XML'
  ClientHeight = 571
  ClientWidth = 1198
  WindowState = wsMaximized
  OnClose = FormClose
  ExplicitWidth = 1210
  ExplicitHeight = 609
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 511
    Width = 1198
    ExplicitTop = 510
    ExplicitWidth = 1194
    inherited btnCancelar: TcxButton
      Left = 878
      Width = 106
      LookAndFeel.SkinName = ''
      ExplicitLeft = 874
      ExplicitWidth = 106
    end
    inherited btnConfirmar: TcxButton
      Left = 1090
      Width = 106
      Caption = 'Importar [F12]'
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 73
      TabOrder = 2
      ExplicitLeft = 1086
      ExplicitWidth = 106
    end
    inherited btnFechar: TcxButton
      Left = 984
      Width = 106
      LookAndFeel.SkinName = ''
      TabOrder = 3
      ExplicitLeft = 980
      ExplicitWidth = 106
    end
    inherited btn1: TBitBtn
      TabOrder = 0
    end
    object btnAbrirXML: TcxButton
      Left = 772
      Top = 2
      Width = 106
      Height = 56
      Align = alRight
      Caption = 'Abrir XML [F1]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 104
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAbrirXMLClick
      ExplicitLeft = 768
    end
    object btnAbrirProdutos: TcxButton
      Left = 666
      Top = 2
      Width = 106
      Height = 56
      Align = alRight
      Caption = 'Produtos [F2]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 97
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAbrirProdutosClick
      ExplicitLeft = 662
    end
    object btnAtualizaDados: TcxButton
      Left = 454
      Top = 2
      Width = 106
      Height = 56
      Align = alRight
      Caption = 'Alt. Cest/NCM'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 44
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 6
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAtualizaDadosClick
      ExplicitLeft = 450
    end
    object btnAtualizaAssociacao: TcxButton
      Left = 560
      Top = 2
      Width = 106
      Height = 56
      Align = alRight
      Caption = 'Alt. Associa'#231#227'o'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 8
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 7
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAtualizaAssociacaoClick
      ExplicitLeft = 556
    end
  end
  inherited pnlDados: TPanel
    Width = 1198
    Height = 511
    Padding.Left = 3
    Padding.Right = 3
    Padding.Bottom = 3
    ExplicitWidth = 1194
    ExplicitHeight = 510
    object grpTotalizadores: TGroupBox [0]
      Left = 5
      Top = 443
      Width = 1188
      Height = 63
      Align = alBottom
      Caption = '| Totalizadores |'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      ExplicitTop = 442
      ExplicitWidth = 1184
      object lbl1: TLabel
        Left = 192
        Top = 18
        Width = 63
        Height = 13
        Caption = 'BC ICMS ST'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl2: TLabel
        Left = 282
        Top = 18
        Width = 78
        Height = 13
        Caption = 'Valor ICMS ST'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl3: TLabel
        Left = 731
        Top = 14
        Width = 58
        Height = 13
        Caption = 'Total Nota'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl4: TLabel
        Left = 372
        Top = 18
        Width = 49
        Height = 13
        Caption = 'Valor IPI'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl5: TLabel
        Left = 462
        Top = 18
        Width = 83
        Height = 13
        Caption = 'Total Produtos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl6: TLabel
        Left = 552
        Top = 18
        Width = 62
        Height = 13
        Caption = 'Total Desc.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl7: TLabel
        Left = 642
        Top = 18
        Width = 73
        Height = 13
        Caption = 'Total Acr'#233'sc.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl8: TLabel
        Left = 12
        Top = 18
        Width = 46
        Height = 13
        Caption = 'BC ICMS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl9: TLabel
        Left = 102
        Top = 18
        Width = 61
        Height = 13
        Caption = 'Valor ICMS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dbedtXML_VALOR_BC_ICMS_ST: TcxDBCurrencyEdit
        Left = 192
        Top = 34
        DataBinding.DataField = 'XML_VALOR_BC_ICMS_ST'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 0
        Width = 84
      end
      object dbedtXML_VALOR_ICMS_ST: TcxDBCurrencyEdit
        Left = 282
        Top = 34
        DataBinding.DataField = 'XML_VALOR_ICMS_ST'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 84
      end
      object dbedtFC_TOTAL_NOTA: TcxDBCurrencyEdit
        Left = 732
        Top = 30
        DataBinding.DataField = 'XML_VALOR_TOTAL'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsFlat
        Style.Color = clCream
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clBlue
        Style.Font.Height = -16
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.HotTrack = True
        Style.Shadow = False
        Style.IsFontAssigned = True
        TabOrder = 2
        Width = 143
      end
      object dbedtXML_VALOR_IPI: TcxDBCurrencyEdit
        Left = 372
        Top = 34
        DataBinding.DataField = 'XML_VALOR_IPI'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 84
      end
      object dbedtXML_VALOR_PRODUTOS: TcxDBCurrencyEdit
        Left = 462
        Top = 34
        DataBinding.DataField = 'XML_VALOR_PRODUTOS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 4
        Width = 84
      end
      object dbedtXML_DESCONTO: TcxDBCurrencyEdit
        Left = 552
        Top = 34
        DataBinding.DataField = 'XML_DESCONTO'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 5
        Width = 84
      end
      object dbedtXML_OUTRAS_DESPEZAS: TcxDBCurrencyEdit
        Left = 642
        Top = 34
        DataBinding.DataField = 'XML_OUTRAS_DESPEZAS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 6
        Width = 84
      end
      object dbedtXML_VALOR_BC_ICMS: TcxDBCurrencyEdit
        Left = 12
        Top = 34
        DataBinding.DataField = 'XML_VALOR_BC_ICMS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 7
        Width = 84
      end
      object dbedtXML_VALOR_ICMS: TcxDBCurrencyEdit
        Left = 102
        Top = 34
        DataBinding.DataField = 'XML_VALOR_ICMS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 8
        Width = 84
      end
    end
    inherited pgcManutencao: TPageControl
      Left = 5
      Width = 1188
      Height = 441
      ActivePage = tsItens
      ParentFont = False
      TabOrder = 1
      OnChange = pgcManutencaoChange
      ExplicitLeft = 5
      ExplicitWidth = 1184
      ExplicitHeight = 440
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1180
        ExplicitHeight = 413
        inherited pnlDadosPrincipais: TPanel
          Width = 1180
          Height = 413
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentFont = False
          ExplicitWidth = 1176
          ExplicitHeight = 412
          object grpDestinatario: TGroupBox
            Left = 5
            Top = 219
            Width = 1170
            Height = 126
            Align = alTop
            Caption = '| Dados do Destinat'#225'rio |'
            Color = clBtnFace
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentBackground = False
            ParentColor = False
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 2
            ExplicitWidth = 1166
            object Label30: TLabel
              Left = 9
              Top = 20
              Width = 58
              Height = 13
              Caption = 'Destinat'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label79: TLabel
              Left = 392
              Top = 20
              Width = 54
              Height = 13
              Caption = 'CNPJ / CPF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label86: TLabel
              Left = 544
              Top = 20
              Width = 87
              Height = 13
              Caption = 'Inscri'#231#227'o Estadual'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label88: TLabel
              Left = 689
              Top = 20
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label89: TLabel
              Left = 1089
              Top = 20
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label90: TLabel
              Left = 322
              Top = 62
              Width = 28
              Height = 13
              Caption = 'Bairro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label91: TLabel
              Left = 562
              Top = 62
              Width = 33
              Height = 13
              Caption = 'Cidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label92: TLabel
              Left = 839
              Top = 62
              Width = 13
              Height = 13
              Caption = 'UF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label93: TLabel
              Left = 962
              Top = 62
              Width = 19
              Height = 13
              Caption = 'CEP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblDestinatarioInvalido: TLabel
              Left = 312
              Top = 105
              Width = 550
              Height = 16
              Caption = 
                'ATEN'#199#195'O: CNPJ DA NFe N'#195'O '#201' IGUAL DA EMPRESA LOGADA, N'#195'O '#201' INDICA' +
                'DA A IMPORTA'#199#195'O.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              Visible = False
            end
            object Label13: TLabel
              Left = 9
              Top = 62
              Width = 65
              Height = 13
              Caption = 'Complemento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 877
              Top = 62
              Width = 79
              Height = 13
              Caption = 'C'#243'digo Munic'#237'pio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl16: TLabel
              Left = 1043
              Top = 62
              Width = 42
              Height = 13
              Caption = 'Telefone'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtDEST_NOME: TcxDBTextEdit
              Left = 9
              Top = 36
              DataBinding.DataField = 'DEST_NOME'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 377
            end
            object dbedtDEST_CNPJ_CPF: TcxDBTextEdit
              Left = 392
              Top = 36
              DataBinding.DataField = 'DEST_CNPJ_CPF'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 146
            end
            object dbedtDEST_IE: TcxDBTextEdit
              Left = 544
              Top = 36
              DataBinding.DataField = 'DEST_IE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 139
            end
            object dbedtDEST_ENDERECO: TcxDBTextEdit
              Left = 689
              Top = 36
              DataBinding.DataField = 'DEST_ENDERECO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 395
            end
            object dbedtDEST_NUMERO: TcxDBTextEdit
              Left = 1089
              Top = 36
              DataBinding.DataField = 'DEST_NUMERO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 75
            end
            object dbedtDEST_BAIRRO: TcxDBTextEdit
              Left = 322
              Top = 78
              DataBinding.DataField = 'DEST_BAIRRO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 6
              Width = 234
            end
            object dbedtDEST_CIDADE: TcxDBTextEdit
              Left = 562
              Top = 78
              DataBinding.DataField = 'DEST_CIDADE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 271
            end
            object dbedtDEST_UF: TcxDBTextEdit
              Left = 839
              Top = 78
              DataBinding.DataField = 'DEST_UF'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 8
              Width = 32
            end
            object dbedtDEST_CEP: TcxDBTextEdit
              Left = 962
              Top = 78
              DataBinding.DataField = 'DEST_CEP'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 10
              Width = 75
            end
            object dbedtDEST_COMPL: TcxDBTextEdit
              Left = 9
              Top = 78
              DataBinding.DataField = 'DEST_COMPL'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 307
            end
            object dbedtDEST_COD_MUNICIPIO: TcxDBTextEdit
              Left = 877
              Top = 78
              DataBinding.DataField = 'DEST_COD_MUNICIPIO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 9
              Width = 79
            end
            object dbedtDEST_TELEFONE: TcxDBTextEdit
              Left = 1043
              Top = 78
              DataBinding.DataField = 'DEST_TELEFONE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_DESTINATARIO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 11
              Width = 121
            end
          end
          object grpEmitente: TGroupBox
            Left = 5
            Top = 68
            Width = 1170
            Height = 151
            Align = alTop
            Caption = '| Dados do Emitente |'
            Color = clBtnFace
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentBackground = False
            ParentColor = False
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 1166
            object Label1: TLabel
              Left = 9
              Top = 18
              Width = 42
              Height = 13
              Caption = 'Emitente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 392
              Top = 18
              Width = 54
              Height = 13
              Caption = 'CNPJ / CPF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 544
              Top = 18
              Width = 87
              Height = 13
              Caption = 'Inscri'#231#227'o Estadual'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 689
              Top = 18
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 1089
              Top = 18
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 322
              Top = 60
              Width = 28
              Height = 13
              Caption = 'Bairro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 562
              Top = 60
              Width = 33
              Height = 13
              Caption = 'Cidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 839
              Top = 60
              Width = 13
              Height = 13
              Caption = 'UF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 962
              Top = 60
              Width = 19
              Height = 13
              Caption = 'CEP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 9
              Top = 60
              Width = 65
              Height = 13
              Caption = 'Complemento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label12: TLabel
              Left = 873
              Top = 60
              Width = 79
              Height = 13
              Caption = 'C'#243'digo Munic'#237'pio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl13: TLabel
              Left = 1043
              Top = 60
              Width = 42
              Height = 13
              Caption = 'Telefone'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtEMI_NOME: TcxDBTextEdit
              Left = 9
              Top = 34
              DataBinding.DataField = 'EMI_NOME'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 377
            end
            object dbedtEMI_CNPJ_CPF: TcxDBTextEdit
              Left = 392
              Top = 34
              DataBinding.DataField = 'EMI_CNPJ_CPF'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 146
            end
            object dbedtEMI_IE: TcxDBTextEdit
              Left = 544
              Top = 34
              DataBinding.DataField = 'EMI_IE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 139
            end
            object dbedtEMI_ENDERECO: TcxDBTextEdit
              Left = 689
              Top = 34
              DataBinding.DataField = 'EMI_ENDERECO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 395
            end
            object dbedtEMI_NUMERO: TcxDBTextEdit
              Left = 1089
              Top = 34
              DataBinding.DataField = 'EMI_NUMERO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 75
            end
            object dbedtEMI_BAIRRO: TcxDBTextEdit
              Left = 322
              Top = 76
              DataBinding.DataField = 'EMI_BAIRRO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 6
              Width = 234
            end
            object dbedtEMI_CIDADE: TcxDBTextEdit
              Left = 562
              Top = 76
              DataBinding.DataField = 'EMI_CIDADE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 271
            end
            object dbedtEMI_UF: TcxDBTextEdit
              Left = 839
              Top = 76
              DataBinding.DataField = 'EMI_UF'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 8
              Width = 32
            end
            object dbedtEMI_CEP: TcxDBTextEdit
              Left = 962
              Top = 76
              DataBinding.DataField = 'EMI_CEP'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 10
              Width = 75
            end
            object dbedtEMI_COMPL: TcxDBTextEdit
              Left = 9
              Top = 76
              DataBinding.DataField = 'EMI_COMPL'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 307
            end
            object dbedtEMI_COD_MUNICIPIO: TcxDBTextEdit
              Left = 877
              Top = 76
              DataBinding.DataField = 'EMI_COD_MUNICIPIO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 9
              Width = 79
            end
            object dbedtEMI_TELEFONE: TcxDBTextEdit
              Left = 1043
              Top = 76
              DataBinding.DataField = 'EMI_TELEFONE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 11
              Width = 121
            end
            object pgcEmitente: TPageControl
              Left = 2
              Top = 103
              Width = 1166
              Height = 46
              ActivePage = tsCliente
              Align = alBottom
              TabOrder = 12
              ExplicitWidth = 1162
              object tsCliente: TTabSheet
                Caption = 'tsCliente'
                TabVisible = False
                object pnlCliente: TPanel
                  Left = 0
                  Top = 0
                  Width = 1158
                  Height = 36
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlCliente'
                  ParentBackground = False
                  ShowCaption = False
                  TabOrder = 0
                  ExplicitWidth = 1154
                  object btnAlterarCliente: TSpeedButton
                    Left = 229
                    Top = 8
                    Width = 25
                    Height = 21
                    Hint = 'Editar Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36060000424D3606000000000000360000002800000020000000100000000100
                      18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                      A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                      69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                      F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                      69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                      BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                      F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                      69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                      A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                      F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                      69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                      7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                      F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                      67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                      81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                      FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                      5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                      ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                      FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                      54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                      C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                      FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                      4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                      CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                      FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                      3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                      8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                      FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                      423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                      D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                      9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                      F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                      F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                      FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                      DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                      FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                      BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                      F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                      D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                      FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                      B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    OnClick = btnAlterarClienteClick
                  end
                  object btnIncluirCliente: TSpeedButton
                    Left = 203
                    Top = 8
                    Width = 25
                    Height = 21
                    Hint = 'Incluir Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36060000424D3606000000000000360000002800000020000000100000000100
                      18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                      6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                      0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                      DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                      76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                      1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                      99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                      76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                      A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                      DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                      08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                      0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                      DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                      6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    OnClick = btnIncluirClienteClick
                  end
                  object lbl11: TLabel
                    Left = 10
                    Top = 11
                    Width = 69
                    Height = 13
                    Caption = 'C'#243'digo Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lblClienteNaoEncontrado: TLabel
                    Left = 293
                    Top = 11
                    Width = 387
                    Height = 16
                    Caption = 'CLIENTE N'#195'O ENCONTRADO, PARA INCLU'#205'-LO CLIQUE NO BOT'#195'O +'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clRed
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    Visible = False
                  end
                  object dbedtEMI_CLIENTE: TcxDBTextEdit
                    Left = 111
                    Top = 8
                    DataBinding.DataField = 'EMI_CLIENTE'
                    DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.TextStyle = []
                    Style.IsFontAssigned = True
                    TabOrder = 0
                    Width = 91
                  end
                end
              end
              object tsFornecedor: TTabSheet
                Caption = 'tsFornecedor'
                ImageIndex = 1
                TabVisible = False
                object pnlFornecedor: TPanel
                  Left = 0
                  Top = 0
                  Width = 1158
                  Height = 36
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlCliente'
                  ParentBackground = False
                  ShowCaption = False
                  TabOrder = 0
                  object btnAlterarFornecedor: TSpeedButton
                    Left = 229
                    Top = 8
                    Width = 25
                    Height = 21
                    Hint = 'Editar Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36060000424D3606000000000000360000002800000020000000100000000100
                      18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                      A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                      69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                      F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                      69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                      BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                      F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                      69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                      A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                      F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                      69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                      7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                      F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                      67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                      81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                      FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                      5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                      ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                      FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                      54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                      C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                      FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                      4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                      CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                      FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                      3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                      8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                      FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                      423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                      D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                      9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                      F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                      F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                      FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                      DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                      FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                      BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                      F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                      D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                      FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                      B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    OnClick = btnAlterarFornecedorClick
                  end
                  object btnIncluirFornecedor: TSpeedButton
                    Left = 203
                    Top = 8
                    Width = 25
                    Height = 21
                    Hint = 'Incluir Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36060000424D3606000000000000360000002800000020000000100000000100
                      18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                      6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                      0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                      DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                      76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                      1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                      99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                      76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                      A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                      DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                      08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                      0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                      DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                      DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                      6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    OnClick = btnIncluirFornecedorClick
                  end
                  object lbl10: TLabel
                    Left = 10
                    Top = 11
                    Width = 91
                    Height = 13
                    Caption = 'C'#243'digo Fornecedor'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lblFornecedorNaoEncontrado: TLabel
                    Left = 278
                    Top = 10
                    Width = 418
                    Height = 16
                    Caption = 'FORNECEDOR N'#195'O ENCONTRADO, PARA INCLU'#205'-LO CLIQUE NO BOT'#195'O +'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clRed
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    Visible = False
                  end
                  object dbedtEMI_FORNECEDOR: TcxDBTextEdit
                    Left = 111
                    Top = 8
                    DataBinding.DataField = 'EMI_FORNECEDOR'
                    DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_EMITENTE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.TextStyle = []
                    Style.IsFontAssigned = True
                    TabOrder = 0
                    Width = 91
                  end
                end
              end
            end
          end
          object grpFrete: TGroupBox
            Left = 5
            Top = 345
            Width = 307
            Height = 63
            Align = alLeft
            Caption = '| Frete |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 3
            ExplicitHeight = 62
            object lbl14: TLabel
              Left = 9
              Top = 21
              Width = 34
              Height = 13
              Caption = 'Seguro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl15: TLabel
              Left = 101
              Top = 21
              Width = 53
              Height = 13
              Caption = 'Valor Frete'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 192
              Top = 21
              Width = 49
              Height = 13
              Caption = 'Tipo Frete'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtXML_VALOR_SEGURO: TJvDBCalcEdit
              Left = 9
              Top = 37
              Width = 86
              Height = 21
              CheckOnExit = True
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = True
              DataField = 'XML_VALOR_SEGURO'
              DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
            end
            object dbedtXML_VALOR_FRETE: TJvDBCalcEdit
              Left = 100
              Top = 37
              Width = 86
              Height = 21
              CheckOnExit = True
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              DecimalPlacesAlwaysShown = True
              DataField = 'XML_VALOR_FRETE'
              DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
            end
            object dbcbbXML_TIPO_FRETE: TJvDBComboBox
              Left = 192
              Top = 37
              Width = 106
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'XML_TIPO_FRETE'
              DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '0 - CIF'
                '1 - FOB'
                '2 - TERCEIROS'
                '9 - SEM FRETE')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1'
                '2'
                '9')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object grpObservacao: TGroupBox
            Left = 312
            Top = 345
            Width = 863
            Height = 63
            Align = alClient
            Caption = '| Observa'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 4
            ExplicitWidth = 859
            ExplicitHeight = 62
            object dbmmoXML_DADOS_ADIC: TcxDBMemo
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'XML_DADOS_ADIC'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              ExplicitWidth = 849
              ExplicitHeight = 39
              Height = 40
              Width = 853
            end
          end
          object grpCabecalho: TGroupBox
            Left = 5
            Top = 2
            Width = 1170
            Height = 66
            Align = alTop
            Caption = '| Cabe'#231'alho |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 1166
            object lbl19: TLabel
              Left = 9
              Top = 21
              Width = 158
              Height = 13
              Caption = 'Descri'#231#227'o Natureza de Opera'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl20: TLabel
              Left = 272
              Top = 21
              Width = 34
              Height = 13
              Caption = 'Modelo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl21: TLabel
              Left = 315
              Top = 21
              Width = 24
              Height = 13
              Caption = 'S'#233'rie'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl22: TLabel
              Left = 358
              Top = 21
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl24: TLabel
              Left = 479
              Top = 21
              Width = 83
              Height = 13
              Caption = 'Chave de Acesso'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl25: TLabel
              Left = 967
              Top = 21
              Width = 52
              Height = 13
              Caption = 'Data Sa'#237'da'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl26: TLabel
              Left = 1075
              Top = 21
              Width = 52
              Height = 13
              Caption = 'Hora Sa'#237'da'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtXML_MODELO: TcxDBTextEdit
              Left = 272
              Top = 37
              DataBinding.DataField = 'XML_MODELO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 37
            end
            object dbedtXML_SERIE: TcxDBTextEdit
              Left = 315
              Top = 37
              DataBinding.DataField = 'XML_SERIE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 37
            end
            object dbedtXML_NUMERO: TJvDBCalcEdit
              Left = 358
              Top = 37
              Width = 115
              Height = 21
              CheckOnExit = True
              DecimalPlaces = 0
              DisplayFormat = ',0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxValue = 999999999.000000000000000000
              ParentFont = False
              TabOrder = 2
              Value = 1.000000000000000000
              DecimalPlacesAlwaysShown = False
              DataField = 'XML_NUMERO'
              DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
            end
            object dbedtXML_CHAVE_ACESSO: TcxDBTextEdit
              Left = 479
              Top = 37
              DataBinding.DataField = 'XML_CHAVE_ACESSO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 482
            end
            object dbedtNF_DATA_SAIDA: TJvDBDateEdit
              Left = 967
              Top = 37
              Width = 102
              Height = 21
              DataField = 'NF_DATA_SAIDA'
              DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              CheckOnExit = True
              DefaultToday = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 4
            end
            object dbtmrXML_HR_SAIDA: TcxDBTimeEdit
              Left = 1075
              Top = 37
              DataBinding.DataField = 'XML_HR_SAIDA'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 89
            end
            object dbedtXML_NAT_OP: TcxDBTextEdit
              Left = 9
              Top = 37
              DataBinding.DataField = 'XML_NAT_OP'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_CABECALHO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 6
              Width = 257
            end
          end
        end
      end
      object tsItens: TTabSheet
        Caption = 'Itens Nota Fiscal'
        ImageIndex = 1
        object pnlItensXML: TPanel
          Left = 0
          Top = 0
          Width = 1180
          Height = 413
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlItensXML'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object cxgrdItensNotaFiscal: TcxGrid
            Left = 2
            Top = 35
            Width = 1176
            Height = 376
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnCustomDrawCell = cxGridDBTableView1CustomDrawCell
              OnEditKeyDown = cxGridDBTableView1EditKeyDown
              OnFocusedItemChanged = cxGridDBTableView1FocusedItemChanged
              DataController.DataSource = DMNotaFiscalRecebida.dsXML_ITENS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'ITEM_SEQ'
                  Column = cxGridDBTableView1ITEM_SEQ
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.ShowEditButtons = gsebAlways
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxGridDBTableView1ITEM_SEQ: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_SEQ'
                Options.Editing = False
                Width = 34
              end
              object cxGridDBTableView1ITEM_COD_PROD: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_COD_PROD'
                Options.Editing = False
                Width = 102
              end
              object cxGridDBTableView1ITEM_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_DESCRICAO'
                Options.Editing = False
                Width = 207
              end
              object cxGridDBTableView1ITEM_NCM: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_NCM'
                OnCustomDrawCell = cxGridDBTableView1ITEM_NCMCustomDrawCell
                Width = 55
              end
              object cxGridDBTableView1ITEM_CEST: TcxGridDBColumn
                Caption = 'CEST'
                DataBinding.FieldName = 'ITEM_CEST'
                OnCustomDrawCell = cxGridDBTableView1ITEM_CESTCustomDrawCell
                Width = 50
              end
              object cxGridDBTableView1ITEM_PROD_ID: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_PROD_ID'
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Action = actPesquisarProduto
                    Default = True
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                      610000000B744558745469746C65005A6F6F6D3BCF09FEBC0000035A49444154
                      785E7D936B4C1C7514C57F33BBB0BBBC7641046A2AD0D242B616ABB605D41462
                      7996F8819268254693A6311AF41BA6180214A4055A959AC6588DB18FB0049342
                      237DA821585B405AB1A948080F53A3B5B42C9447175876766699BF5308899F3C
                      C9B92737B9E7E4DE0F1721C40A01D3C79F77EC38F54D5FFBD9B6FEFB67DB6F8A
                      33E7FA27BF6AE9B950FB514B26100C486BF3D547DB015869720BF759BE7475D7
                      B67D37A88EFE392516BD7E616045476E4F0AD7F9FEC0E1A6F39FEEC8C87500B2
                      E1E1FDDA16D660FAA2F9DAE1CEEE31A16ACBE287BE7F44F5C95FC581DAABA2CA
                      D04BBD7F0BEF922A5ABFFD4594D7B95A011B2095967F0D80FCC9C94BDBA31CF6
                      83BBD236D2E41AA4F3C63D0AD2E229CE4B25608DA2A3D7CDF1D62172B2B6E270
                      D85F2B39F0E11EC0E4F3F901904342EC155B926383AEDE9A60CAE3A766FF76E2
                      9F70101F63E3796734492949B83D1A3FDD9CE099D44482ADF652204851140064
                      1D9196B83E8A1F6F8DB3775722F37EC1AC6F9939839884618064E77A6E0C4FB2
                      31218E40403C07981545E5C25BE9C89AA6AFB35ACD3C58505892830C73803925
                      C0BCA61B5C263C44223A3204AFAA116C09C6AF6A9180E1D3305BACC88AE29F5A
                      F269C6908D2BB73D8CCDAA3C547566D4004B0822224CE8928AC36165EEA11763
                      F579004D0BA0EB3AF2C282B767E48F09763A63989D79C0A8C7CFC8829F2509C2
                      C34D58424CDC754FB32DE9318686FFC2E75B1C00960D1845204FBAC74F5DECFC
                      8DF4CD51C44698718FDFC32C544243C1A72A0C8EDE415AD6D8141B46C7C51E3C
                      3313CD802684BE1220019637DEFDECF453290925050569FC7EDF38C3ED61DAD8
                      22CE6E2525CEC106870D97EB32E18B6344DEF9BEFE83CBC34781C573FB5FD065
                      40FDB9ABB9B4EFFAC089A6136D3AD3D3BCEC5CC77BBB9DE427C7B078779C63C7
                      CE10ED1DA2B67433D9D9CF561CC9771E04425F39DD27AFFD810C583372DECECB
                      2EAAE8CA2D3EA4E4141F12D945556A6661D9B56D19FB4A2AB3363474D7BF2AC4
                      40A3B85EBF5754BF94DC08D8FFFB4C1260066C4038605F2561800588284B7FB2
                      BEABB25088DE32D1539927EAF2B71E917617D5201020745851C12A044820B1DA
                      5FE9689081B0779E8EAB28CCDA549E9F9380CB35E6E5FFD0F2FA4E1A3213A87B
                      319E9A8CF8B55323DE4C7EBCEE78EE16AD714F6ACBBF059CA12764F2DBD90000
                      000049454E44AE426082}
                    Kind = bkGlyph
                  end
                  item
                    Action = actIncluirProduto
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                      610000001B744558745469746C65004164643B506C75733B426172733B526962
                      626F6E3B9506332F0000036349444154785E35927D6C535518C69F73EE6DEB64
                      63A3AEFB60A3A36E33B8C56581E0D8707E21CC1A43A2A22304FE3001512A86C4
                      E900132451FF503367420043B244364C483031465C248B4441C0980C45B4D065
                      CDBA4ECAE82AAC5DBBDE8FF3E1BD27F1397973DE9C3CBFF7233964226FC2D543
                      A53E0280443E3FD752525AB14323FA06685A3381E492F329C6ADF39954E2F8C9
                      C3DBA6018858DE940A9C2C5870C1D51BB6FAF61DBB327860F81A1BFE25297FB8
                      3127C7EFE4E5D5745E9EBB9991239766E481937FE4DE1818DB0DC0EB322EABBA
                      B63FD5EB7D6CCBBE6F1B83FE9E67BA82E084C0E4123697CAE0D109BC94805B0C
                      E7AFCC606A66EEECF75FBCBB753AFAEB2201A0BD3E7861B02914D8DBF34408A9
                      AC0D2181D3672E23319D81AB950D016CEBED824E809A722FC62E4CE17A343130
                      D4DF73507FB9FFAB551E9F6FCF93EB82B879BB088D52504A14FCC9CE4E95F79D
                      B80CD396284A8179C7D3DD1144F29FEC5BE1D73E1BA6BEB2C09BEDCD955A7CCE
                      44D1744C1687C9045C05EBFC686F0DAADCB08413D2098E89B4E1BC5779965687
                      5ED585D03ACBFDA548E7197EFA711C776EDFC5FF12200A7075F4E85975D7D4FA
                      F1F4A635A82C5F02A2956CD46D2EEB1D160B455BC19FEE5E0F4A885A45828071
                      81137D1B61DB0C1E5D43E4C8CF5858E4D0A1810BBA5CB76DEEBDB768C1E604AE
                      EA6B1F40D9121F0A265385BC0E5457530109404A8010E27805EEE60598CDA15B
                      8699C8E7CD4784EEC3F2BA00767C340A4AA9327E79300CE1505BDEFF0E9AA681
                      5082150DD5604CA26858282E1693D428E42F6666B3909068EF68C5E6171FC7E6
                      17BA611A260C93A9029C713CF7FC3A3C1BEE404B5B2398E0989FCBA190FD774C
                      CFA46243B11B4B77ADADF67BB236478E10500AA5D2121D5C48354D3A674108A1
                      56114C201E4BB1D9F86FA70880FB1EDD3E34B0A229B4E7E1350FC2E22E2011BF
                      16C3FCBD050557562DC3CA964608B8B4C4E49F4924A27F1F193F1DD9AF03B0FE
                      1AFDE03D113EDC6431B1A96575089212B4AD6D555F581280D902398343308EC9
                      EB49DC9A981A75E043000CA46D09005A49457059DB4BC78E77EDFCDAEAFDF892
                      DC3B1295EF7C13977D4E444E45E52BCE5BE7AE338555E10FDF0650EE32B30E4B
                      D24C0212A8F210EAAED3D01969BB3FD0BCDDE32BEB06D56AD5D09CCDDA66EE62
                      EED6EF43A9AB2331008603ABCEFF019D3AAD15CCD8D2E00000000049454E44AE
                      426082}
                    Kind = bkGlyph
                  end
                  item
                    Action = actAlterarProduto
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                      6100000020744558745469746C6500456469743B426172733B526962626F6E3B
                      5374616E646172643B3013C3DB0000028449444154785E5D515D48145114FEEE
                      CE9AA662FE942B1499246108D94B106588D24B461914843DD443500FF590D81F
                      F550D443692F86A1A084AB581AD90F124260A4596AB14A96B556AC6192FDA045
                      AEB3BBCE9DB9B77BE732BBEA99F9CEB9C39CEF3BDF9C219C731042B496CEB167
                      9AA6157170C89045BE53C758A286D177F4C0A69D826700801B2A5C42A4E85069
                      2E9CE08B12711EE07DFC6907004DD16202C4B254834119B823C2559297BA092C
                      66D9FD4B05603135832D602BBEE348C134B923B0D40175BE3B4A8AED80280191
                      2D93D9FDAF6E6C4744A70B05542B63311224513A23CA8D26EAE6BC3400482C3C
                      DB6F00A02E47C0A41694650E0680896AC933E1F699886ACCCF636EB419DD97B6
                      FC6A3ABEB10A4092E300865A22989CCA17FF46108648288C89170DC84D1B41CE
                      E17BF0B7579CBAFE3DE88E3A60A6691319531305D462B920EB3AC69FD7211583
                      C8D9530DFAB5067F3E04A045CC93D11D50CA94804CB610E0727184F520023DF5
                      58A5F9B07E5F0DC21FABF1A6B907C8F4E0CBCFC9A69880A5044489EE7D6EF61F
                      C67BEA904986B0E1602D667D573174A70FD64A0FDA6E0FB77AC782179C25C2B2
                      991CC9091A92E25D6086B47D0B19F435F2CA6B31DD7BD19E1C4E4E87D7FBB65D
                      90CF0198761C987A48EFBD7CB3BF880358E34900D7032808FA905F598FA9AE4A
                      8C3E194638291D775BDFDFEF98089F01F0BBDCB3CC74362D9D2C1748115821B0
                      2E6FEB91879D0DD7B83E39C8BB8E65F3F613F9BC6C75FC0300D902EE40DB2EEC
                      CF888314588497D5DB00606D4149C58F77034F794BD5797EA538979766C53F02
                      902310E76F2C81BFB1187B5335B8B12422212A0BF9F67924ABB0AC6F8646FE0E
                      249A531D33A1F96E697B778A464F57F6AA8100FE037C7D7091F11B3976000000
                      0049454E44AE426082}
                    Kind = bkGlyph
                  end>
                Properties.CharCase = ecUpperCase
                Styles.Content = cxstylCor1
                Width = 133
              end
              object cxGridDBTableView1ITEM_PROD_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_PROD_DESCRICAO'
                Options.Editing = False
                Styles.Content = cxstylCor1
                Width = 226
              end
              object cxgrdGridDBTableView1ITEM_PROD_BARRAS: TcxGridDBColumn
                Caption = 'C'#243'd. de Barras'
                DataBinding.FieldName = 'ITEM_COD_BARRAS'
                Width = 90
              end
              object cxGridDBTableView1ITEM_UN: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_UN'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.KeyFieldNames = 'UN_SIGLA'
                Properties.ListColumns = <
                  item
                    FieldName = 'UN_SIGLA'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = DMUnidadeMedida.dsPESQUISA_UNIDADE_MEDIDA
                Styles.Content = cxstylCor1
                Width = 48
              end
              object cxGridDBTableView1ITEM_QTDE: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_QTDE'
                Options.Editing = False
                Width = 68
              end
              object cxGridDBTableView1ITEM_VALOR_UNITARIO: TcxGridDBColumn
                Caption = 'Vlr Unit'#225'rio'
                DataBinding.FieldName = 'ITEM_VALOR_UNITARIO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 67
              end
              object cxGridDBTableView1ITEM_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_VALOR_TOTAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 70
              end
              object cxGridDBTableView1ITEM_VALOR_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_VALOR_DESC'
                Width = 59
              end
              object cxGridDBTableView1ITEM_VALOR_ACRES: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_VALOR_ACRES'
              end
              object cxGridDBTableView1ITEM_TIPO_PRODUTO: TcxGridDBColumn
                Caption = 'Tipo'
                DataBinding.FieldName = 'ITEM_TRIB_TIPO_PROD'
                Width = 29
              end
              object cxGridDBTableView1ITEM_CFOP: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_CFOP'
                Width = 60
              end
              object cxGridDBTableView1ITEM_CFOP_NF: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_CFOP_NF'
                Options.Editing = False
                Width = 66
              end
              object cxGridDBTableView1ITEM_ICMS_CST: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_CST'
                Width = 38
              end
              object cxGridDBTableView1ITEM_ICMS_CSOSN: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_CSOSN'
                Width = 46
              end
              object cxGridDBTableView1ITEM_ICMS_BC: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_BC'
              end
              object cxGridDBTableView1ITEM_ICMS_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_ALIQ'
              end
              object cxGridDBTableView1ITEM_ICMS_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_ICMS_VALOR'
              end
              object cxGridDBTableView1ITEM_PINTAR_NCM: TcxGridDBColumn
                Caption = 'P'
                DataBinding.FieldName = 'ITEM_PINTAR_NCM'
                Visible = False
              end
              object cxGridDBTableView1ITEM_PINTAR_CEST: TcxGridDBColumn
                DataBinding.FieldName = 'ITEM_PINTAR_CEST'
                Visible = False
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
          object pnl2: TPanel
            Tag = 50
            Left = 2
            Top = 2
            Width = 1176
            Height = 33
            Align = alTop
            Alignment = taLeftJustify
            BevelInner = bvLowered
            Caption = '  Visualizando:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object dbedtITEM_PROD_ID: TcxDBTextEdit
              Left = 129
              Top = 7
              DataBinding.DataField = 'ITEM_PROD_ID'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_ITENS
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
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 111
            end
            object dbedtITEM_PROD_DESCRICAO: TcxDBTextEdit
              Left = 246
              Top = 7
              DataBinding.DataField = 'ITEM_PROD_DESCRICAO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsXML_ITENS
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
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 739
            end
          end
        end
      end
      object tsFinceiro: TTabSheet
        Caption = 'Financeiro'
        ImageIndex = 2
        object pnlFinanceiro: TPanel
          Left = 0
          Top = 0
          Width = 1180
          Height = 413
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlFinanceiro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object pnl1: TPanel
            Tag = 50
            Left = 5
            Top = 2
            Width = 1170
            Height = 52
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Duplicatas da Nota Fiscal'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object cxgrdDuplicatas: TcxGrid
            Left = 5
            Top = 54
            Width = 1170
            Height = 354
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvwDuplicatas: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMNotaFiscalRecebida.dsXML_DUPLICATAS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'NFI_SEQUENCIA'
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmnDuplicatasXML_DUP: TcxGridDBColumn
                DataBinding.FieldName = 'XML_DUP'
              end
              object cxgrdbclmnDuplicatasXML_VENCIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'XML_VENCIMENTO'
                Width = 97
              end
              object cxgrdbclmnDuplicatasXML_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'XML_VALOR'
                Styles.Content = cxstylCor3
                Width = 91
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = cxgrdbtblvwDuplicatas
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 104
    Top = 328
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 104
    Top = 272
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 352
    Top = 336
    PixelsPerInch = 96
  end
  object dlgOpen: TOpenDialog
    Left = 168
    Top = 272
  end
  object actlstProduto: TActionList
    Left = 664
    Top = 136
    object actPesquisarProduto: TAction
      Caption = 'actPesquisarProduto'
      OnExecute = actPesquisarProdutoExecute
    end
    object actIncluirProduto: TAction
      Caption = 'actIncluirProduto'
      OnExecute = actIncluirProdutoExecute
    end
    object actAlterarProduto: TAction
      Caption = 'actAlterarProduto'
      OnExecute = actAlterarProdutoExecute
    end
  end
  object XMLDocument1: TXMLDocument
    Left = 1128
    Top = 432
  end
end
