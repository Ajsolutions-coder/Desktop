inherited frmImportacaoWgestor: TfrmImportacaoWgestor
  Caption = 'Migra'#231#227'o'
  ClientHeight = 575
  ClientWidth = 1163
  ExplicitWidth = 1179
  ExplicitHeight = 614
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 515
    Width = 1163
    ExplicitTop = 515
    ExplicitWidth = 1163
    object Label3: TLabel [0]
      Left = 16
      Top = 15
      Width = 602
      Height = 16
      Caption = 
        'Para realizar a importa'#231#227'o de dados '#233' necess'#225'rio cadastrar Empre' +
        'sa e Usu'#225'rio previamente.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    inherited btnCancelar: TcxButton
      Left = 959
      LookAndFeel.SkinName = ''
      ExplicitLeft = 959
    end
    inherited btnConfirmar: TcxButton
      Left = 858
      LookAndFeel.SkinName = ''
      Visible = False
      ExplicitLeft = 858
    end
    inherited btnFechar: TcxButton
      Left = 1060
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1060
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 1163
    Height = 515
    ExplicitWidth = 1163
    ExplicitHeight = 515
    inherited pgcManutencao: TcxPageControl
      Width = 1159
      Height = 511
      ExplicitWidth = 1159
      ExplicitHeight = 511
      ClientRectBottom = 511
      ClientRectRight = 1159
      inherited tsDadosPrincipais: TcxTabSheet
        Caption = 'Importa'#231#227'o Dados WGESTOR'
        ExplicitWidth = 1151
        ExplicitHeight = 483
        inherited pnlDadosPrincipais: TPanel
          Width = 1151
          Height = 483
          ExplicitWidth = 1151
          ExplicitHeight = 483
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 1147
            Height = 175
            Align = alTop
            Color = clWhite
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            TabOrder = 0
            object lblCaminhoBanco: TLabel
              Left = 8
              Top = 3
              Width = 278
              Height = 16
              Caption = 'Caminho do Banco Parmasoft (BDCOMERC):'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lblTotalRegistros: TLabel
              Left = 476
              Top = 153
              Width = 71
              Height = 16
              Caption = 'Registros :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object spbParmasoft: TSpeedButton
              Left = 416
              Top = 24
              Width = 23
              Height = 22
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              OnClick = spbParmasoftClick
            end
            object lblImportando: TLabel
              Left = 553
              Top = 153
              Width = 80
              Height = 16
              Caption = 'Aguardando'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label1: TLabel
              Left = 445
              Top = 3
              Width = 269
              Height = 16
              Caption = 'Lan'#231'ar dados de importa'#231#227'o na empresa:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label2: TLabel
              Left = 709
              Top = 60
              Width = 105
              Height = 16
              Caption = 'Processamento:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lblStatus: TLabel
              Left = 8
              Top = 153
              Width = 52
              Height = 16
              Caption = 'Status :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object btnConectar: TBitBtn
              Left = 784
              Top = 10
              Width = 161
              Height = 36
              Caption = 'Conectar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              OnClick = btnConectarClick
            end
            object edtCaminhoParmasoft: TEdit
              Left = 8
              Top = 25
              Width = 402
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
            end
            object cxLookupComboBox1: TcxLookupComboBox
              Left = 445
              Top = 25
              Properties.KeyFieldNames = 'EMP_ID'
              Properties.ListColumns = <
                item
                  Caption = 'Razao Social'
                  FieldName = 'EMP_RAZAO_SOCIAL'
                end
                item
                  Caption = 'CNPJ'
                  FieldName = 'EMP_CNPJ'
                end>
              Properties.ListOptions.SyncMode = True
              TabOrder = 2
              Width = 325
            end
            object grpImportacaoParmasoft: TGroupBox
              Left = 8
              Top = 65
              Width = 681
              Height = 82
              Caption = ' | Op'#231#245'es de Importa'#231#227'o | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object chkClienteParmasoft: TCheckBox
                Left = 8
                Top = 24
                Width = 97
                Height = 17
                Caption = 'Cliente'
                TabOrder = 0
              end
              object chkFornecedorParmasoft: TCheckBox
                Left = 8
                Top = 47
                Width = 97
                Height = 17
                Caption = 'Fornecedor'
                TabOrder = 1
              end
              object chkGrupoParmasoft: TCheckBox
                Left = 111
                Top = 24
                Width = 97
                Height = 17
                Caption = 'Grupo'
                TabOrder = 2
              end
              object chkMarcaParmasoft: TCheckBox
                Left = 111
                Top = 47
                Width = 97
                Height = 17
                Caption = 'Marca'
                TabOrder = 3
              end
              object chkProdutoParmasoft: TCheckBox
                Left = 188
                Top = 24
                Width = 97
                Height = 17
                Caption = 'Produto'
                TabOrder = 4
              end
              object chkFinanceiroParmasoft: TCheckBox
                Left = 188
                Top = 47
                Width = 97
                Height = 17
                Caption = 'Financeiro'
                TabOrder = 5
              end
              object btnImportacaoParmasoft: TButton
                Left = 507
                Top = 12
                Width = 161
                Height = 29
                Caption = 'Importar'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 6
                OnClick = btnImportacaoParmasoftClick
              end
              object btnLimparParmasoft: TBitBtn
                Left = 507
                Top = 47
                Width = 161
                Height = 29
                Caption = 'Limpar dados importados'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 7
                OnClick = btnLimparParmasoftClick
              end
              object chkLigacaoParmasoft: TCheckBox
                Left = 291
                Top = 24
                Width = 97
                Height = 17
                Caption = 'Liga'#231#227'o'
                TabOrder = 8
              end
              object chkVendedorParmasoft: TCheckBox
                Left = 291
                Top = 47
                Width = 97
                Height = 17
                Caption = 'Vendedor'
                TabOrder = 9
              end
              object chkComposicaoParmasoft: TCheckBox
                Left = 394
                Top = 24
                Width = 97
                Height = 17
                Caption = 'Composi'#231#227'o'
                TabOrder = 10
              end
            end
            object btnProcessamento: TBitBtn
              Left = 870
              Top = 109
              Width = 75
              Height = 25
              Caption = 'Executar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              OnClick = btnProcessamentoClick
            end
            object dtpDataProcessamento: TDateTimePicker
              Left = 709
              Top = 109
              Width = 155
              Height = 21
              Date = 42268.000000000000000000
              Time = 0.430030497700499800
              TabOrder = 5
            end
            object cbbProcessamento: TcxComboBox
              Left = 709
              Top = 82
              Properties.Items.Strings = (
                'ATUALIZA ESTOQUE REAL'
                'ATUALIZA ESTOQUE FISCAL'
                'ATUALIZA DATA ULTIMA ENTRADA ARMOL'
                'ATUALIZA QUANTIDADE CAIXA MASTER'
                'ATUALIZA PRODUTO DE LIGA'#199#195'O'
                'ATUALIZA FINANCEIRO TEK SYSTEM'
                'ATUALIZA PRE'#199'O DE VENDA')
              TabOrder = 6
              Width = 236
            end
          end
          object gridImportacao: TDBGrid
            Left = 2
            Top = 177
            Width = 1147
            Height = 304
            Align = alClient
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
        end
      end
    end
    object tsSimpleSoft: TTabSheet
      Caption = 'SimpleSoft/Somar'
      ImageIndex = 1
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnl6: TPanel
        Left = 0
        Top = 0
        Width = 1151
        Height = 177
        Align = alTop
        TabOrder = 0
        object GroupBox3: TGroupBox
          AlignWithMargins = True
          Left = 4
          Top = 4
          Width = 1143
          Height = 166
          Align = alTop
          Caption = 'Caminho Banco de Dados'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          DesignSize = (
            1151
            166)
          object Label31: TLabel
            Left = 8
            Top = 20
            Width = 40
            Height = 13
            Caption = 'Servidor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label32: TLabel
            Left = 10
            Top = 65
            Width = 117
            Height = 13
            Caption = 'Arquivo Banco de Dados'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label34: TLabel
            Left = 10
            Top = 108
            Width = 90
            Height = 13
            Caption = 'Dll banco de dados'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label35: TLabel
            Left = 181
            Top = 20
            Width = 26
            Height = 13
            Caption = 'Porta'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edtServidor: TcxTextEdit
            Left = 8
            Top = 36
            ParentFont = False
            TabOrder = 0
            Text = 'LOCALHOST'
            Width = 167
          end
          object edtPorta: TcxTextEdit
            Left = 181
            Top = 36
            ParentFont = False
            TabOrder = 1
            Text = '3050'
            Width = 76
          end
          object edtDll: TJvComboEdit
            Left = 10
            Top = 124
            Width = 791
            Height = 21
            ImageIndex = 134
            Images = DMBase.ilImagensPrincipal
            TabOrder = 3
            Text = ''
            OnButtonClick = edtDllButtonClick
          end
          object edtBancoDados: TJvComboEdit
            Left = 10
            Top = 81
            Width = 791
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageIndex = 161
            Images = DMBase.ilImagensPrincipal
            ParentFont = False
            TabOrder = 2
            Text = 'edtBancoDados'
            OnButtonClick = edtBancoDadosButtonClick
          end
          object btnTestar: TBitBtn
            Left = 1213
            Top = 33
            Width = 122
            Height = 30
            Anchors = [akRight, akBottom]
            Caption = 'Conectar [F9]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Glyph.Data = {
              76060000424D7606000000000000360400002800000018000000180000000100
              0800000000004002000000000000000000000001000000000000FF00FF000066
              000000680000007000000076000000790000037E0300027B0400067609000673
              0D0008750D000A7913000F7F17000E7F190001674E000167530001677D000083
              000004850500058B0700098F0E000096000000990000089E0D00098710000B8B
              14000C9116000AA310001086200015882200138C270016922D001F98320012A1
              240017A02B0018A22D001FB82F0019A032001CA3370022A8340020AF3F0029AE
              490021B0410023BB470025B44B002BBE550034B954002CC057002FC65E0035CB
              51003BC05B0034CC68003CD16D0040D9620045DE690051E97A00016782000268
              D000056BD300066CD300086ED300086ED6000B71D9001277DF00177DE2001A7F
              E200187DE50052EA860059EE89001C82E8002288E2002187ED002388ED00248A
              ED003298ED00369BED00379DED00248AF0002B90F6002C91F6002F94F6003095
              F6003196FC003499FF003DA3F60043A8F60045ABF60047ADF60040A5FF0042A8
              FF0044A9FF0047ADFF0049AFFF004BB0F6004BB1FF004DB3FF0050B5FF0053B9
              FF0000CCFF0011EEED005DC2FF005EC4FF0061C7FF0000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000003942000000000000000000000000000000
              000000000039393D3F3900000000000000000000000000000000000039424639
              390000000062626200000000000000000000003940615A3F3900000063636362
              0000000000000000000039404A5C4E3900000000000063626262000039393939
              393940545C4539000000000000006363630000393D394E5F65655F394E390000
              00000000000000000000393E5249395D655F5853390000000000000000000000
              000A38394E5A4A3C555A53533900000000000000000000000A1E0B38395D664A
              3D4E535339000000000000000000000A0D33340D103D5D5F49394D5339000000
              000000000000000A0A2943440B0F394E5349394739000000000000000000000A
              210A323731080E394E53473939000000000000000000000A2B2C0A272417030E
              394E523D39000000000000000000000A302F260A131615030E393E3900000000
              000000000000000A2D2A23190A111615030E390000000000000000000000000A
              28221A11060A061503020062626200000000000000000A26011A111811060102
              010063636362000000000000000A203618010101010101010000000063626262
              000000000A2E3614020100000000000000000000636363000000000A1E351B06
              0100000000000000000000000000000000000001010603010000000000000000
              000000000000000000000A1C0801010000000000000000000000000000000000
              0000001F0A000000000000000000000000000000000000000000}
            ParentFont = False
            TabOrder = 4
            OnClick = btnTestarClick
            ExplicitLeft = 1205
          end
        end
      end
      object grp3: TGroupBox
        Left = 0
        Top = 177
        Width = 211
        Height = 334
        Align = alLeft
        Caption = '| SimpleSoft |'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        ExplicitHeight = 306
        object btnImportaProdutosSimpleSoft: TButton
          AlignWithMargins = True
          Left = 5
          Top = 62
          Width = 201
          Height = 38
          Align = alTop
          Caption = 'Produtos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnImportaProdutosSimpleSoftClick
        end
        object btnImportarPagamento: TButton
          AlignWithMargins = True
          Left = 5
          Top = 150
          Width = 201
          Height = 38
          Align = alTop
          Caption = 'Pagamentos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = btnImportarPagamentoClick
        end
        object btnImportarFornecedor: TButton
          AlignWithMargins = True
          Left = 5
          Top = 194
          Width = 201
          Height = 38
          Align = alTop
          Caption = 'Fornecedor'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          OnClick = btnImportarFornecedorClick
        end
        object btnImportaRecebimentosSimpleSoft: TButton
          AlignWithMargins = True
          Left = 5
          Top = 106
          Width = 201
          Height = 38
          Align = alTop
          Caption = 'Recebimentos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          OnClick = btnImportaRecebimentosSimpleSoftClick
        end
        object btnImportaClientesSimpleSoft: TButton
          AlignWithMargins = True
          Left = 5
          Top = 18
          Width = 201
          Height = 38
          Align = alTop
          Caption = 'Clientes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
          OnClick = btnImportaClientesSimpleSoftClick
        end
      end
      object GroupBox4: TGroupBox
        Left = 211
        Top = 177
        Width = 211
        Height = 334
        Align = alLeft
        Caption = '| Somar |'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        ExplicitHeight = 306
        object btnImportaProdutosSomar: TButton
          AlignWithMargins = True
          Left = 5
          Top = 106
          Width = 201
          Height = 38
          Align = alTop
          Caption = 'Produtos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
        end
        object btnImportarFornecedorSomar: TButton
          AlignWithMargins = True
          Left = 5
          Top = 62
          Width = 201
          Height = 38
          Align = alTop
          Caption = 'Fornecedor'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = btnImportarFornecedorSomarClick
        end
        object btnImportaClientesSomar: TButton
          AlignWithMargins = True
          Left = 5
          Top = 18
          Width = 201
          Height = 38
          Align = alTop
          Caption = 'Clientes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnImportaClientesSomarClick
        end
      end
    end
    object ts1: TTabSheet
      Caption = 'Importar Excel'
      ImageIndex = 1
      ExplicitWidth = 0
      ExplicitHeight = 0
      object lbl14: TLabel
        Left = 16
        Top = 191
        Width = 381
        Height = 52
        Caption = 
          'Banco em DBF. S'#243' entrar no Excel e mandar abr'#237'-lo. Pronto, j'#225' te' +
          'nho um arquivo em Excel. Tendo o arquivo j'#225' em Excel, j'#225' posso u' +
          'tilizar esta exporta'#231#227'o. N'#227'o esque'#231'a de conferir se as colunas d' +
          'o Excel est'#227'o na ordem da numera'#231#227'o do Fonte.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
        WordWrap = True
      end
      object gpbImportacaoChipII1: TGroupBox
        Left = 728
        Top = 440
        Width = 186
        Height = 78
        Caption = 'Hot'#233'is Excel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        Visible = False
        object btnImportaClienteFornecedorHotel: TButton
          Left = 10
          Top = 25
          Width = 162
          Height = 32
          Caption = 'Clientes/Fornecedores'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnImportaClienteFornecedorHotelClick
        end
        object btnImportaProdutoHotel: TButton
          Left = 18
          Top = 84
          Width = 162
          Height = 32
          Caption = 'Produtos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = btnImportaProdutoHotelClick
        end
      end
      object Memo1: TMemo
        Left = 0
        Top = 147
        Width = 1151
        Height = 336
        Align = alClient
        BevelEdges = [beLeft, beTop, beBottom]
        TabOrder = 2
      end
      object gpb1: TGroupBox
        Left = 729
        Top = 524
        Width = 186
        Height = 80
        Caption = 'Aliber (DBF)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
        Visible = False
        object btnImportaClientesAliber: TButton
          Left = 10
          Top = 25
          Width = 162
          Height = 38
          Caption = 'Clientes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnImportaClientesAliberClick
        end
        object btnImportaFornecedoresAliber: TButton
          Left = 5
          Top = 93
          Width = 84
          Height = 38
          Caption = 'Fornecedores'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = btnImportaFornecedoresAliberClick
        end
        object btnImportaProdutosAliber: TButton
          Left = 5
          Top = 156
          Width = 84
          Height = 38
          Caption = 'Produtos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          OnClick = btnImportaProdutosAliberClick
        end
      end
      object grp1: TGroupBox
        Left = 918
        Top = 440
        Width = 186
        Height = 78
        Caption = 'RN Distrib. (DBF)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
        Visible = False
        object btnImportaClientesRNDistribuidora: TButton
          Left = 10
          Top = 25
          Width = 162
          Height = 38
          Caption = 'Clientes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnImportaClientesRNDistribuidoraClick
        end
        object btnImportaFornecedoresRNDistribuidora: TButton
          Left = 3
          Top = 76
          Width = 84
          Height = 38
          Caption = 'Fornecedores'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = btnImportaFornecedoresRNDistribuidoraClick
        end
        object btnImportaProdutosRNDistribuidora: TButton
          Left = 3
          Top = 120
          Width = 84
          Height = 38
          Caption = 'Produtos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          OnClick = btnImportaProdutosRNDistribuidoraClick
        end
      end
      object grp2: TGroupBox
        Left = 932
        Top = 0
        Width = 209
        Height = 433
        Caption = 'Exporta'#231#227'o Padr'#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
        Visible = False
        object btnImportarClientesPadrao: TButton
          Left = 3
          Top = 33
          Width = 193
          Height = 32
          Caption = 'Clientes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          Visible = False
          OnClick = btnImportarClientesPadraoClick
        end
        object btnImportarFornecedoresPadrao: TButton
          Left = 3
          Top = 109
          Width = 193
          Height = 32
          Caption = 'Fornecedores'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          Visible = False
          OnClick = btnImportarFornecedoresPadraoClick
        end
        object btnCodigoBarrasPadrao: TButton
          Left = 7
          Top = 322
          Width = 193
          Height = 32
          Caption = 'Incluir Movimenta'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          Visible = False
          OnClick = btnCodigoBarrasPadraoClick
        end
        object btnPuxarPrecoColetor: TButton
          Left = 7
          Top = 356
          Width = 193
          Height = 32
          Caption = 'Puxar TXT Coletor'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          Visible = False
          OnClick = btnPuxarPrecoColetorClick
        end
        object btnCodigoBarras: TButton
          Left = 7
          Top = 287
          Width = 193
          Height = 32
          Caption = 'C'#243'digo de barras'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
          Visible = False
          OnClick = btnCodigoBarrasClick
        end
        object btnBuscaCnpj: TButton
          Left = 3
          Top = 71
          Width = 193
          Height = 32
          Caption = 'Acrescentar CNPJ/Inscri'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 5
          Visible = False
          OnClick = btnBuscaCnpjClick
        end
        object btnDados: TButton
          Left = 7
          Top = 394
          Width = 193
          Height = 32
          Caption = 'Acrescentar alguns dados'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 6
          Visible = False
          OnClick = btnDadosClick
        end
      end
      object pnl7: TPanel
        Left = 0
        Top = 0
        Width = 1151
        Height = 147
        Align = alTop
        TabOrder = 0
        object gpbImportacaoChipII2: TGroupBox
          Left = 16
          Top = 16
          Width = 926
          Height = 57
          Caption = ' | Arquivo Excel Fiscal | '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          DesignSize = (
            926
            57)
          object bAbrir: TButton
            Left = 877
            Top = 15
            Width = 39
            Height = 35
            Anchors = [akTop, akRight]
            Caption = 'Abrir'
            TabOrder = 0
            OnClick = bAbrirClick
          end
          object edtArqExcelFiscal: TEdit
            Left = 17
            Top = 22
            Width = 854
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 1
          end
        end
        object GroupBox2: TGroupBox
          Left = 16
          Top = 79
          Width = 926
          Height = 57
          Caption = ' | Arquivo Excel N'#227'o Fiscal | '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          DesignSize = (
            926
            57)
          object btnAbrirNao: TButton
            Left = 877
            Top = 16
            Width = 39
            Height = 35
            Anchors = [akTop, akRight]
            Caption = 'Abrir'
            TabOrder = 0
            OnClick = btnAbrirNaoClick
          end
          object edtArqExcelNaoFiscal: TEdit
            Left = 17
            Top = 22
            Width = 854
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 1
          end
        end
        object btnImportarProdutosPadrao: TButton
          Left = 948
          Top = 41
          Width = 193
          Height = 32
          Caption = 'Produtos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          OnClick = btnImportarProdutosPadraoClick
        end
        object btnImportarProdutosFaltaram: TButton
          Left = 948
          Top = 79
          Width = 193
          Height = 32
          Caption = 'Itens que Faltaram'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          OnClick = btnImportarProdutosFaltaramClick
        end
      end
    end
    object tsExportacaoCadastros: TTabSheet
      Caption = 'Exporta'#231#227'o de Cadastros'
      ImageIndex = 1
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnl2: TPanel
        Left = 0
        Top = 0
        Width = 1151
        Height = 158
        Align = alTop
        TabOrder = 0
        object Label4: TLabel
          Left = 7
          Top = 19
          Width = 124
          Height = 16
          Caption = 'Empresa de Origem'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 463
          Top = 19
          Width = 128
          Height = 16
          Caption = 'Empresa de Destino'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cxLookupComboBox2: TcxLookupComboBox
          Left = 7
          Top = 41
          Properties.KeyFieldNames = 'EMP_ID'
          Properties.ListColumns = <
            item
              Caption = 'Razao Social'
              FieldName = 'EMP_RAZAO_SOCIAL'
            end
            item
              Caption = 'CNPJ'
              FieldName = 'EMP_CNPJ'
            end>
          Properties.ListOptions.SyncMode = True
          TabOrder = 0
          Width = 450
        end
        object cxLookupComboBox3: TcxLookupComboBox
          Left = 463
          Top = 41
          Properties.KeyFieldNames = 'EMP_ID'
          Properties.ListColumns = <
            item
              Caption = 'Razao Social'
              FieldName = 'EMP_RAZAO_SOCIAL'
            end
            item
              Caption = 'CNPJ'
              FieldName = 'EMP_CNPJ'
            end>
          Properties.ListOptions.SyncMode = True
          TabOrder = 1
          Width = 450
        end
        object GroupBox1: TGroupBox
          Left = 7
          Top = 68
          Width = 906
          Height = 82
          Caption = ' | Op'#231#245'es de Importa'#231#227'o | '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          object CheckBox1: TCheckBox
            Left = 24
            Top = 32
            Width = 65
            Height = 17
            Caption = 'Cliente'
            Enabled = False
            TabOrder = 0
          end
          object CheckBox2: TCheckBox
            Left = 101
            Top = 31
            Width = 97
            Height = 17
            Caption = 'Fornecedor'
            Enabled = False
            TabOrder = 1
          end
          object CheckBox3: TCheckBox
            Left = 204
            Top = 32
            Width = 58
            Height = 17
            Caption = 'Grupo'
            Checked = True
            State = cbChecked
            TabOrder = 2
          end
          object CheckBox4: TCheckBox
            Left = 393
            Top = 31
            Width = 67
            Height = 17
            Caption = 'Marca'
            Checked = True
            State = cbChecked
            TabOrder = 3
          end
          object CheckBox5: TCheckBox
            Left = 492
            Top = 32
            Width = 82
            Height = 17
            Caption = 'Produto'
            Checked = True
            State = cbChecked
            TabOrder = 4
          end
          object btnExportarCadastros: TButton
            Left = 723
            Top = 28
            Width = 161
            Height = 29
            Caption = 'Exportar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 5
            OnClick = btnExportarCadastrosClick
          end
          object chkSubGrupo: TCheckBox
            Left = 283
            Top = 32
            Width = 82
            Height = 17
            Caption = 'Sub Grupo'
            Checked = True
            State = cbChecked
            TabOrder = 6
          end
        end
      end
      object gridExportacao: TDBGrid
        Left = 0
        Top = 158
        Width = 1151
        Height = 325
        Align = alClient
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
    object tsImportaçãoDigisat: TTabSheet
      Caption = 'Importa'#231#227'o Dados CHIP'
      ImageIndex = 2
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 1159
        Height = 161
        Align = alTop
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1151
        object Label6: TLabel
          Left = 10
          Top = 4
          Width = 258
          Height = 16
          Caption = 'Caminho do Banco Digisat (DADOS.FDB):'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label7: TLabel
          Left = 479
          Top = 129
          Width = 71
          Height = 16
          Caption = 'Registros :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object spbDigisat: TSpeedButton
          Left = 418
          Top = 24
          Width = 39
          Height = 22
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Glyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            0800000000000001000000000000000000000001000000000000FF00FF006E55
            55007350500053626D0051627E005B667E005F697E006C6A6E00706C7D007F7B
            7A00986D63009A6C6700986C6B00847876009E7F7A00987D7D00BB8A7200BD96
            7D00EFAD6A00F0B875000766920005669500086B9A000274A9000479AF00767F
            83004579AB001165C1000F6FD700106CD3000484BF00708E98004392AB000791
            C5001CAAD3002CA7D30032AFD8002DB6DD0031B5D3003C9AF0003C9CF300359D
            F800309FFF0035A3FF004093D30012CBFE0030C9E90022CBFA0020CEFE003FE3
            FE005BC7E10054DEFF0074DEF70055F6FE005FFEFF0074E0F80068F6FF0073FA
            FE007FFAFB0078FBFE008F878200A3898700B08F8100B6998A0088B5B600C4A5
            8A00C6A98C00DCBD9600EEBB8100CCB4A100F6C28300F4C48300E7C49700E9C5
            9600F3CF9600F6D89E00F2D6A000FEE3A600FFEEAB00FFF6B500FBF0BF0083FA
            FB0092FFFF009FFBFE0098FFFF00A7E9F300A3F3FF00A0FFFF00B6F2FF00B7FF
            FF00E5D4C000E1D3CA00F4EECB00FBF4C500FFFAC700F7F3CA00FFFFC900FEFB
            CF00FFFFCD00FFF4D700FFFFD200FCFBD700FFFFD400FFFFDA00FFFFDC00C6FF
            FF00DCFFFF00F7F3EE00FFFFEE00EDFAFC00F0FFFF00FBFFFF00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000040300001515151515150000000000051C2C00172E2D3033
            372315000000061D2B271739312D303334241E1500081B2A27001739312D3032
            0E3E3F0A021A2B2A00001739312D250E5A61685C410A2A000000175356583D5B
            6C61615E4E1000000000175522210D656161655046490C0000001726312D3C68
            6161654A124C0C0000001739312D095F615E4B444D430C0000001739312D2042
            4F4613636B0C000000001739312D301F11494C450C0C00000000173B3835363B
            40190701000000000000176F6E6957535352351500000000000000186D6A5953
            523B160000000000000000001717171717170000000000000000}
          ParentFont = False
          OnClick = spbDigisatClick
        end
        object Label9: TLabel
          Left = 10
          Top = 99
          Width = 269
          Height = 16
          Caption = 'Lan'#231'ar dados de importa'#231#227'o na empresa:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label11: TLabel
          Left = 479
          Top = 107
          Width = 52
          Height = 16
          Caption = 'Status :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label10: TLabel
          Left = 10
          Top = 48
          Width = 130
          Height = 16
          Caption = 'Tipo de Importa'#231#227'o:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblImportandoDigisat: TLabel
          Left = 556
          Top = 129
          Width = 80
          Height = 16
          Caption = 'Aguardando'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label8: TLabel
          Left = 238
          Top = 48
          Width = 130
          Height = 16
          Caption = 'Tipo de Importa'#231#227'o:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label19: TLabel
          Left = 659
          Top = 104
          Width = 105
          Height = 16
          Caption = 'Processamento:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object btnConectarDigisat: TBitBtn
          Left = 344
          Top = 104
          Width = 113
          Height = 36
          Caption = 'Conectar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnConectarDigisatClick
        end
        object edtCaminhoDigisat: TEdit
          Left = 10
          Top = 25
          Width = 402
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object lkpEmpresaParmasoft: TcxLookupComboBox
          Left = 10
          Top = 119
          Properties.KeyFieldNames = 'EMP_ID'
          Properties.ListColumns = <
            item
              Caption = 'Razao Social'
              FieldName = 'EMP_RAZAO_SOCIAL'
            end
            item
              Caption = 'CNPJ'
              FieldName = 'EMP_CNPJ'
            end>
          Properties.ListOptions.SyncMode = True
          TabOrder = 2
          Width = 325
        end
        object gpbImportacaoDigisat: TGroupBox
          Left = 471
          Top = 8
          Width = 481
          Height = 92
          Caption = ' | Op'#231#245'es de Importa'#231#227'o | '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          object chkClienteDigisat: TCheckBox
            Left = 8
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Cliente'
            TabOrder = 0
          end
          object chkFornecedorDigisat: TCheckBox
            Left = 8
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Fornecedor'
            TabOrder = 1
          end
          object chkGrupoDigisat: TCheckBox
            Left = 111
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Grupo'
            Enabled = False
            TabOrder = 2
          end
          object chkMarcaDigisat: TCheckBox
            Left = 111
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Marca'
            Enabled = False
            TabOrder = 3
          end
          object chkProdutoDigisat: TCheckBox
            Left = 188
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Produto'
            TabOrder = 4
          end
          object btnImportacaoDigisat: TButton
            Left = 305
            Top = 53
            Width = 161
            Height = 29
            Caption = 'Importar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 5
            OnClick = btnImportacaoDigisatClick
          end
          object btnLimparDigisat: TBitBtn
            Left = 305
            Top = 18
            Width = 161
            Height = 29
            Caption = 'Limpar dados importados'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 6
          end
          object chkVendedorDigisat: TCheckBox
            Left = 188
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Vendedor'
            Enabled = False
            TabOrder = 7
          end
        end
        object cbbTipoImportacao: TComboBox
          Left = 10
          Top = 70
          Width = 222
          Height = 21
          TabOrder = 4
          Text = 'GERA'#199#195'O 4'
          Items.Strings = (
            'GERA'#199#195'O 4'
            'GERA'#199#195'O 5'
            'SIA'
            'DJ')
        end
        object cbbTipoCliente: TComboBox
          Left = 238
          Top = 70
          Width = 219
          Height = 21
          ItemIndex = 0
          TabOrder = 5
          Text = 'CONSUMIDOR FINAL'
          Items.Strings = (
            'CONSUMIDOR FINAL'
            'MICRO EMPREENDEDOR'
            'INDUSTRIA'
            'SIMPLES NACIONAL'
            'PRODUTOR RURAL'
            'NORMAL')
        end
        object cxComboBox1: TcxComboBox
          Left = 659
          Top = 126
          Properties.Items.Strings = (
            'ATUALIZA NUTRICIONAL')
          TabOrder = 6
          Width = 215
        end
        object btnProcessa: TBitBtn
          Left = 880
          Top = 124
          Width = 72
          Height = 25
          Caption = 'Executar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 7
          OnClick = btnProcessaClick
        end
      end
      object gridImportacaoDigisat: TDBGrid
        Left = 0
        Top = 161
        Width = 1159
        Height = 350
        Align = alClient
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
    object tsImportacaoGDOR: TTabSheet
      Caption = 'Importa'#231#227'o GDOR'
      ImageIndex = 3
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1159
        Height = 153
        Align = alTop
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1151
        object Label12: TLabel
          Left = 10
          Top = 4
          Width = 291
          Height = 16
          Caption = 'Caminho do Banco GDOR (Arquivo DATAGES):'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label13: TLabel
          Left = 479
          Top = 129
          Width = 71
          Height = 16
          Caption = 'Registros :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object spbGDOR: TSpeedButton
          Left = 418
          Top = 24
          Width = 39
          Height = 22
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Glyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            0800000000000001000000000000000000000001000000000000FF00FF006E55
            55007350500053626D0051627E005B667E005F697E006C6A6E00706C7D007F7B
            7A00986D63009A6C6700986C6B00847876009E7F7A00987D7D00BB8A7200BD96
            7D00EFAD6A00F0B875000766920005669500086B9A000274A9000479AF00767F
            83004579AB001165C1000F6FD700106CD3000484BF00708E98004392AB000791
            C5001CAAD3002CA7D30032AFD8002DB6DD0031B5D3003C9AF0003C9CF300359D
            F800309FFF0035A3FF004093D30012CBFE0030C9E90022CBFA0020CEFE003FE3
            FE005BC7E10054DEFF0074DEF70055F6FE005FFEFF0074E0F80068F6FF0073FA
            FE007FFAFB0078FBFE008F878200A3898700B08F8100B6998A0088B5B600C4A5
            8A00C6A98C00DCBD9600EEBB8100CCB4A100F6C28300F4C48300E7C49700E9C5
            9600F3CF9600F6D89E00F2D6A000FEE3A600FFEEAB00FFF6B500FBF0BF0083FA
            FB0092FFFF009FFBFE0098FFFF00A7E9F300A3F3FF00A0FFFF00B6F2FF00B7FF
            FF00E5D4C000E1D3CA00F4EECB00FBF4C500FFFAC700F7F3CA00FFFFC900FEFB
            CF00FFFFCD00FFF4D700FFFFD200FCFBD700FFFFD400FFFFDA00FFFFDC00C6FF
            FF00DCFFFF00F7F3EE00FFFFEE00EDFAFC00F0FFFF00FBFFFF00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000040300001515151515150000000000051C2C00172E2D3033
            372315000000061D2B271739312D303334241E1500081B2A27001739312D3032
            0E3E3F0A021A2B2A00001739312D250E5A61685C410A2A000000175356583D5B
            6C61615E4E1000000000175522210D656161655046490C0000001726312D3C68
            6161654A124C0C0000001739312D095F615E4B444D430C0000001739312D2042
            4F4613636B0C000000001739312D301F11494C450C0C00000000173B3835363B
            40190701000000000000176F6E6957535352351500000000000000186D6A5953
            523B160000000000000000001717171717170000000000000000}
          ParentFont = False
          OnClick = spbGDORClick
        end
        object Label14: TLabel
          Left = 10
          Top = 99
          Width = 269
          Height = 16
          Caption = 'Lan'#231'ar dados de importa'#231#227'o na empresa:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblStatusGDOR: TLabel
          Left = 479
          Top = 107
          Width = 52
          Height = 16
          Caption = 'Status :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblImportandoGDOR: TLabel
          Left = 556
          Top = 129
          Width = 80
          Height = 16
          Caption = 'Aguardando'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label18: TLabel
          Left = 10
          Top = 50
          Width = 130
          Height = 16
          Caption = 'Tipo de Importa'#231#227'o:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object btnConectarGDOR: TBitBtn
          Left = 344
          Top = 104
          Width = 113
          Height = 36
          Caption = 'Conectar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnConectarGDORClick
        end
        object edtCaminhoGDOR: TEdit
          Left = 10
          Top = 25
          Width = 402
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object lkpEmpresaGDOR: TcxLookupComboBox
          Left = 10
          Top = 119
          Properties.KeyFieldNames = 'EMP_ID'
          Properties.ListColumns = <
            item
              Caption = 'Razao Social'
              FieldName = 'EMP_RAZAO_SOCIAL'
            end
            item
              Caption = 'CNPJ'
              FieldName = 'EMP_CNPJ'
            end>
          Properties.ListOptions.SyncMode = True
          TabOrder = 2
          Width = 325
        end
        object gpbImportacaoGDOR: TGroupBox
          Left = 471
          Top = 8
          Width = 481
          Height = 92
          Caption = ' | Op'#231#245'es de Importa'#231#227'o | '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          object chkClienteGDOR: TCheckBox
            Left = 8
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Cliente'
            TabOrder = 0
          end
          object chkFornecedorGDOR: TCheckBox
            Left = 8
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Fornecedor'
            TabOrder = 1
          end
          object chkGrupoGDOR: TCheckBox
            Left = 111
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Grupo'
            Enabled = False
            TabOrder = 2
          end
          object chkMarcaGDOR: TCheckBox
            Left = 111
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Marca'
            Enabled = False
            TabOrder = 3
          end
          object chkProdutoGDOR: TCheckBox
            Left = 188
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Produto'
            TabOrder = 4
          end
          object btnImportarGDOR: TButton
            Left = 305
            Top = 53
            Width = 161
            Height = 29
            Caption = 'Importar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 5
            OnClick = btnImportarGDORClick
          end
          object btnLimparDadosGDOR: TBitBtn
            Left = 305
            Top = 18
            Width = 161
            Height = 29
            Caption = 'Limpar dados importados'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 6
          end
          object chkFinanceiroGDOR: TCheckBox
            Left = 188
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Financeiro'
            TabOrder = 7
          end
        end
        object cbbTipoClienteGDOR: TComboBox
          Left = 10
          Top = 72
          Width = 447
          Height = 21
          ItemIndex = 0
          TabOrder = 4
          Text = 'CONSUMIDOR FINAL'
          Items.Strings = (
            'CONSUMIDOR FINAL'
            'MICRO EMPREENDEDOR'
            'INDUSTRIA'
            'SIMPLES NACIONAL'
            'PRODUTOR RURAL'
            'NORMAL')
        end
      end
      object gridGDOR: TDBGrid
        Left = 0
        Top = 153
        Width = 1159
        Height = 358
        Align = alClient
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
    object tsImportacaoDATAC: TTabSheet
      Caption = 'Importa'#231#227'o DATA C'
      ImageIndex = 4
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 1159
        Height = 153
        Align = alTop
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1151
        object Label15: TLabel
          Left = 10
          Top = 4
          Width = 170
          Height = 16
          Caption = 'Caminho do Banco DATAC:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label16: TLabel
          Left = 479
          Top = 129
          Width = 71
          Height = 16
          Caption = 'Registros :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object SpeedButton1: TSpeedButton
          Left = 418
          Top = 24
          Width = 39
          Height = 22
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Glyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            0800000000000001000000000000000000000001000000000000FF00FF006E55
            55007350500053626D0051627E005B667E005F697E006C6A6E00706C7D007F7B
            7A00986D63009A6C6700986C6B00847876009E7F7A00987D7D00BB8A7200BD96
            7D00EFAD6A00F0B875000766920005669500086B9A000274A9000479AF00767F
            83004579AB001165C1000F6FD700106CD3000484BF00708E98004392AB000791
            C5001CAAD3002CA7D30032AFD8002DB6DD0031B5D3003C9AF0003C9CF300359D
            F800309FFF0035A3FF004093D30012CBFE0030C9E90022CBFA0020CEFE003FE3
            FE005BC7E10054DEFF0074DEF70055F6FE005FFEFF0074E0F80068F6FF0073FA
            FE007FFAFB0078FBFE008F878200A3898700B08F8100B6998A0088B5B600C4A5
            8A00C6A98C00DCBD9600EEBB8100CCB4A100F6C28300F4C48300E7C49700E9C5
            9600F3CF9600F6D89E00F2D6A000FEE3A600FFEEAB00FFF6B500FBF0BF0083FA
            FB0092FFFF009FFBFE0098FFFF00A7E9F300A3F3FF00A0FFFF00B6F2FF00B7FF
            FF00E5D4C000E1D3CA00F4EECB00FBF4C500FFFAC700F7F3CA00FFFFC900FEFB
            CF00FFFFCD00FFF4D700FFFFD200FCFBD700FFFFD400FFFFDA00FFFFDC00C6FF
            FF00DCFFFF00F7F3EE00FFFFEE00EDFAFC00F0FFFF00FBFFFF00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000040300001515151515150000000000051C2C00172E2D3033
            372315000000061D2B271739312D303334241E1500081B2A27001739312D3032
            0E3E3F0A021A2B2A00001739312D250E5A61685C410A2A000000175356583D5B
            6C61615E4E1000000000175522210D656161655046490C0000001726312D3C68
            6161654A124C0C0000001739312D095F615E4B444D430C0000001739312D2042
            4F4613636B0C000000001739312D301F11494C450C0C00000000173B3835363B
            40190701000000000000176F6E6957535352351500000000000000186D6A5953
            523B160000000000000000001717171717170000000000000000}
          ParentFont = False
          OnClick = SpeedButton1Click
        end
        object Label17: TLabel
          Left = 10
          Top = 99
          Width = 269
          Height = 16
          Caption = 'Lan'#231'ar dados de importa'#231#227'o na empresa:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblStatusDATAC: TLabel
          Left = 479
          Top = 107
          Width = 52
          Height = 16
          Caption = 'Status :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblImportandoDATAC: TLabel
          Left = 556
          Top = 129
          Width = 80
          Height = 16
          Caption = 'Aguardando'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label21: TLabel
          Left = 10
          Top = 50
          Width = 130
          Height = 16
          Caption = 'Tipo de Importa'#231#227'o:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object btnConectarDATAC: TBitBtn
          Left = 344
          Top = 104
          Width = 113
          Height = 36
          Caption = 'Conectar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnConectarDATACClick
        end
        object edtCaminhoDATAC: TEdit
          Left = 10
          Top = 25
          Width = 402
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object lkpEmpresaDATAC: TcxLookupComboBox
          Left = 10
          Top = 119
          Properties.KeyFieldNames = 'EMP_ID'
          Properties.ListColumns = <
            item
              Caption = 'Razao Social'
              FieldName = 'EMP_RAZAO_SOCIAL'
            end
            item
              Caption = 'CNPJ'
              FieldName = 'EMP_CNPJ'
            end>
          Properties.ListOptions.SyncMode = True
          TabOrder = 2
          Width = 325
        end
        object gpbImportacaoDATAC: TGroupBox
          Left = 471
          Top = 8
          Width = 481
          Height = 92
          Caption = ' | Op'#231#245'es de Importa'#231#227'o | '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          object ckbClienteDATAC: TCheckBox
            Left = 8
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Cliente'
            TabOrder = 0
          end
          object ckbFornecedorDATAC: TCheckBox
            Left = 8
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Fornecedor'
            TabOrder = 1
          end
          object ckbGrupoDATAC: TCheckBox
            Left = 111
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Grupo'
            TabOrder = 2
          end
          object ckbVendedorDATAC: TCheckBox
            Left = 111
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Vendedor'
            TabOrder = 3
          end
          object ckbProdutoDATAC: TCheckBox
            Left = 197
            Top = 24
            Width = 88
            Height = 17
            Caption = 'Produto'
            TabOrder = 4
          end
          object btnImportarDATAC: TButton
            Left = 305
            Top = 53
            Width = 161
            Height = 29
            Caption = 'Importar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 5
            OnClick = btnImportarDATACClick
          end
          object btnLimparDadosDATAC: TBitBtn
            Left = 305
            Top = 18
            Width = 161
            Height = 29
            Caption = 'Limpar dados importados'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 6
          end
        end
        object cbbTipoClienteDATAC: TComboBox
          Left = 10
          Top = 72
          Width = 447
          Height = 21
          ItemIndex = 0
          TabOrder = 4
          Text = 'CONSUMIDOR FINAL'
          Items.Strings = (
            'CONSUMIDOR FINAL'
            'MICRO EMPREENDEDOR'
            'INDUSTRIA'
            'SIMPLES NACIONAL'
            'PRODUTOR RURAL'
            'NORMAL')
        end
      end
      object dbgrdDATAC: TDBGrid
        Left = 0
        Top = 153
        Width = 1159
        Height = 358
        Align = alClient
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
    object tsImportacaoMOSAICO: TTabSheet
      Caption = 'Importa'#231#227'o MOSAICO'
      ImageIndex = 5
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnl3: TPanel
        Left = 0
        Top = 0
        Width = 1159
        Height = 153
        Align = alTop
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1151
        object lbl1: TLabel
          Left = 10
          Top = 4
          Width = 60
          Height = 16
          Caption = 'Servidor:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl2: TLabel
          Left = 479
          Top = 129
          Width = 71
          Height = 16
          Caption = 'Registros :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl3: TLabel
          Left = 10
          Top = 99
          Width = 269
          Height = 16
          Caption = 'Lan'#231'ar dados de importa'#231#227'o na empresa:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl4: TLabel
          Left = 479
          Top = 107
          Width = 52
          Height = 16
          Caption = 'Status :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblImportandoMosaico: TLabel
          Left = 556
          Top = 129
          Width = 80
          Height = 16
          Caption = 'Aguardando'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl6: TLabel
          Left = 306
          Top = 53
          Width = 130
          Height = 16
          Caption = 'Tipo de Importa'#231#227'o:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl7: TLabel
          Left = 10
          Top = 53
          Width = 92
          Height = 16
          Caption = 'Autentica'#231#227'o:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl8: TLabel
          Left = 119
          Top = 53
          Width = 34
          Height = 16
          Caption = 'User:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl9: TLabel
          Left = 218
          Top = 53
          Width = 43
          Height = 16
          Caption = 'MARS:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl10: TLabel
          Left = 239
          Top = 4
          Width = 44
          Height = 16
          Caption = 'Banco:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object btnConectarMosaico: TBitBtn
          Left = 344
          Top = 104
          Width = 113
          Height = 36
          Caption = 'Conectar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 7
          OnClick = btnConectarMosaicoClick
        end
        object edtServidorMosaico: TEdit
          Left = 10
          Top = 25
          Width = 223
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object cbbEmpresaMosaico: TcxLookupComboBox
          Left = 10
          Top = 119
          Properties.KeyFieldNames = 'EMP_ID'
          Properties.ListColumns = <
            item
              Caption = 'Razao Social'
              FieldName = 'EMP_RAZAO_SOCIAL'
            end
            item
              Caption = 'CNPJ'
              FieldName = 'EMP_CNPJ'
            end>
          Properties.ListOptions.SyncMode = True
          TabOrder = 6
          OnEnter = cbbEmpresaMosaicoEnter
          Width = 325
        end
        object gpbImportacaoMosaico: TGroupBox
          Left = 471
          Top = 8
          Width = 481
          Height = 92
          Caption = ' | Op'#231#245'es de Importa'#231#227'o | '
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 8
          object ckbClienteMosaico: TCheckBox
            Left = 8
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Cliente'
            TabOrder = 0
          end
          object ckbFornecedorMosaico: TCheckBox
            Left = 8
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Fornecedor'
            TabOrder = 1
          end
          object ckbGrupoMosaico: TCheckBox
            Left = 111
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Grupo'
            TabOrder = 2
          end
          object ckbVendedorMosaico: TCheckBox
            Left = 111
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Vendedor'
            TabOrder = 3
          end
          object ckbProdutoMosaico: TCheckBox
            Left = 203
            Top = 47
            Width = 88
            Height = 17
            Caption = 'Produto'
            TabOrder = 4
          end
          object btnImportarMosaico: TButton
            Left = 297
            Top = 36
            Width = 161
            Height = 29
            Caption = 'Importar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 5
            OnClick = btnImportarMosaicoClick
          end
          object ckbMarcaMosaico: TCheckBox
            Left = 203
            Top = 24
            Width = 88
            Height = 17
            Caption = 'Marca'
            TabOrder = 6
          end
        end
        object cbbTipoImportacaoMosaico: TComboBox
          Left = 306
          Top = 75
          Width = 151
          Height = 21
          ItemIndex = 0
          TabOrder = 5
          Text = 'CONSUMIDOR FINAL'
          Items.Strings = (
            'CONSUMIDOR FINAL'
            'MICRO EMPREENDEDOR'
            'INDUSTRIA'
            'SIMPLES NACIONAL'
            'PRODUTOR RURAL'
            'NORMAL')
        end
        object cbb2: TComboBox
          Left = 10
          Top = 75
          Width = 103
          Height = 21
          ItemIndex = 0
          TabOrder = 2
          Text = 'USUARIO'
          Items.Strings = (
            'USUARIO'
            'WA')
        end
        object cbb3: TComboBox
          Left = 119
          Top = 75
          Width = 95
          Height = 21
          ItemIndex = 0
          TabOrder = 3
          Text = 'WA'
          Items.Strings = (
            'WA'
            'SA')
        end
        object cbb4: TComboBox
          Left = 218
          Top = 75
          Width = 82
          Height = 21
          ItemIndex = 0
          TabOrder = 4
          Text = 'SIM'
          Items.Strings = (
            'SIM'
            'NAO')
        end
        object edtBancoMosaico: TEdit
          Left = 239
          Top = 26
          Width = 218
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
      end
      object dbgrdMosaico: TDBGrid
        Left = 0
        Top = 153
        Width = 1159
        Height = 358
        Align = alClient
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
    object tsImportacaoTecmar: TTabSheet
      Caption = 'TECMAR'
      ImageIndex = 6
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 1159
        Height = 113
        Align = alTop
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1151
        object Label20: TLabel
          Left = 10
          Top = 4
          Width = 178
          Height = 16
          Caption = 'Caminho do Banco TECMAR:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object SpeedButton2: TSpeedButton
          Left = 418
          Top = 24
          Width = 39
          Height = 22
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Glyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            0800000000000001000000000000000000000001000000000000FF00FF006E55
            55007350500053626D0051627E005B667E005F697E006C6A6E00706C7D007F7B
            7A00986D63009A6C6700986C6B00847876009E7F7A00987D7D00BB8A7200BD96
            7D00EFAD6A00F0B875000766920005669500086B9A000274A9000479AF00767F
            83004579AB001165C1000F6FD700106CD3000484BF00708E98004392AB000791
            C5001CAAD3002CA7D30032AFD8002DB6DD0031B5D3003C9AF0003C9CF300359D
            F800309FFF0035A3FF004093D30012CBFE0030C9E90022CBFA0020CEFE003FE3
            FE005BC7E10054DEFF0074DEF70055F6FE005FFEFF0074E0F80068F6FF0073FA
            FE007FFAFB0078FBFE008F878200A3898700B08F8100B6998A0088B5B600C4A5
            8A00C6A98C00DCBD9600EEBB8100CCB4A100F6C28300F4C48300E7C49700E9C5
            9600F3CF9600F6D89E00F2D6A000FEE3A600FFEEAB00FFF6B500FBF0BF0083FA
            FB0092FFFF009FFBFE0098FFFF00A7E9F300A3F3FF00A0FFFF00B6F2FF00B7FF
            FF00E5D4C000E1D3CA00F4EECB00FBF4C500FFFAC700F7F3CA00FFFFC900FEFB
            CF00FFFFCD00FFF4D700FFFFD200FCFBD700FFFFD400FFFFDA00FFFFDC00C6FF
            FF00DCFFFF00F7F3EE00FFFFEE00EDFAFC00F0FFFF00FBFFFF00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000040300001515151515150000000000051C2C00172E2D3033
            372315000000061D2B271739312D303334241E1500081B2A27001739312D3032
            0E3E3F0A021A2B2A00001739312D250E5A61685C410A2A000000175356583D5B
            6C61615E4E1000000000175522210D656161655046490C0000001726312D3C68
            6161654A124C0C0000001739312D095F615E4B444D430C0000001739312D2042
            4F4613636B0C000000001739312D301F11494C450C0C00000000173B3835363B
            40190701000000000000176F6E6957535352351500000000000000186D6A5953
            523B160000000000000000001717171717170000000000000000}
          ParentFont = False
          OnClick = SpeedButton2Click
        end
        object Label23: TLabel
          Left = 10
          Top = 59
          Width = 126
          Height = 16
          Caption = 'Importar dados de:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object BitBtn1: TBitBtn
          Left = 352
          Top = 71
          Width = 113
          Height = 36
          Caption = 'Conectar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = BitBtn1Click
        end
        object edtCaminhoTecmar: TEdit
          Left = 10
          Top = 25
          Width = 402
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object lkpEmpresaTecmar: TcxLookupComboBox
          Left = 216
          Top = 81
          Enabled = False
          Properties.KeyFieldNames = 'EMP_ID'
          Properties.ListColumns = <
            item
              Caption = 'Razao Social'
              FieldName = 'EMP_RAZAO_SOCIAL'
            end
            item
              Caption = 'CNPJ'
              FieldName = 'EMP_CNPJ'
            end>
          Properties.ListOptions.SyncMode = True
          TabOrder = 2
          Visible = False
          Width = 63
        end
        object gpbImportacaoTECMAR: TGroupBox
          Left = 471
          Top = 8
          Width = 481
          Height = 92
          Caption = ' | Op'#231#245'es de Importa'#231#227'o | '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          object ckbClienteTECMAR: TCheckBox
            Left = 8
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Cliente'
            TabOrder = 0
          end
          object ckbFornecedorTECMAR: TCheckBox
            Left = 8
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Fornecedor'
            TabOrder = 1
          end
          object ckbChequeRecebidoTECMAR: TCheckBox
            Left = 225
            Top = 24
            Width = 137
            Height = 17
            Caption = 'Cheques Recebidos'
            TabOrder = 2
          end
          object ckbContasReceberTECMAR: TCheckBox
            Left = 97
            Top = 24
            Width = 122
            Height = 17
            Caption = 'Contas '#224' Receber'
            TabOrder = 3
          end
          object Button1: TButton
            Left = 368
            Top = 35
            Width = 98
            Height = 29
            Caption = 'Importar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
            OnClick = Button1Click
          end
          object ckbContasPagarTECMAR: TCheckBox
            Left = 97
            Top = 47
            Width = 122
            Height = 17
            Caption = 'Contas '#224' Pagar'
            TabOrder = 5
          end
          object chkChequeEmitidoTECMAR: TCheckBox
            Left = 225
            Top = 47
            Width = 137
            Height = 17
            Caption = 'Cheques Emitidos'
            TabOrder = 6
          end
          object chkTransportadorTECMAR: TCheckBox
            Left = 225
            Top = 70
            Width = 137
            Height = 17
            Caption = 'Transportadores'
            TabOrder = 7
          end
        end
        object cbbEmpresa: TComboBox
          Left = 10
          Top = 81
          Width = 178
          Height = 21
          ItemIndex = 0
          TabOrder = 4
          Text = 'TECMAR'
          Items.Strings = (
            'TECMAR'
            'PROTEC')
        end
      end
      object dbgrdtecmar: TDBGrid
        Left = 0
        Top = 113
        Width = 1159
        Height = 398
        Align = alClient
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
    object tsImportacaoTekSystemMulti: TTabSheet
      Caption = 'TekSystem Multi Camadas'
      ImageIndex = 7
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 1151
        Height = 113
        Align = alTop
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        object Label22: TLabel
          Left = 10
          Top = 3
          Width = 122
          Height = 16
          Caption = 'Caminho do Banco:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object SpeedButton3: TSpeedButton
          Left = 418
          Top = 24
          Width = 39
          Height = 22
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Glyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            0800000000000001000000000000000000000001000000000000FF00FF006E55
            55007350500053626D0051627E005B667E005F697E006C6A6E00706C7D007F7B
            7A00986D63009A6C6700986C6B00847876009E7F7A00987D7D00BB8A7200BD96
            7D00EFAD6A00F0B875000766920005669500086B9A000274A9000479AF00767F
            83004579AB001165C1000F6FD700106CD3000484BF00708E98004392AB000791
            C5001CAAD3002CA7D30032AFD8002DB6DD0031B5D3003C9AF0003C9CF300359D
            F800309FFF0035A3FF004093D30012CBFE0030C9E90022CBFA0020CEFE003FE3
            FE005BC7E10054DEFF0074DEF70055F6FE005FFEFF0074E0F80068F6FF0073FA
            FE007FFAFB0078FBFE008F878200A3898700B08F8100B6998A0088B5B600C4A5
            8A00C6A98C00DCBD9600EEBB8100CCB4A100F6C28300F4C48300E7C49700E9C5
            9600F3CF9600F6D89E00F2D6A000FEE3A600FFEEAB00FFF6B500FBF0BF0083FA
            FB0092FFFF009FFBFE0098FFFF00A7E9F300A3F3FF00A0FFFF00B6F2FF00B7FF
            FF00E5D4C000E1D3CA00F4EECB00FBF4C500FFFAC700F7F3CA00FFFFC900FEFB
            CF00FFFFCD00FFF4D700FFFFD200FCFBD700FFFFD400FFFFDA00FFFFDC00C6FF
            FF00DCFFFF00F7F3EE00FFFFEE00EDFAFC00F0FFFF00FBFFFF00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000040300001515151515150000000000051C2C00172E2D3033
            372315000000061D2B271739312D303334241E1500081B2A27001739312D3032
            0E3E3F0A021A2B2A00001739312D250E5A61685C410A2A000000175356583D5B
            6C61615E4E1000000000175522210D656161655046490C0000001726312D3C68
            6161654A124C0C0000001739312D095F615E4B444D430C0000001739312D2042
            4F4613636B0C000000001739312D301F11494C450C0C00000000173B3835363B
            40190701000000000000176F6E6957535352351500000000000000186D6A5953
            523B160000000000000000001717171717170000000000000000}
          ParentFont = False
          OnClick = SpeedButton3Click
        end
        object BitBtn2: TBitBtn
          Left = 344
          Top = 59
          Width = 113
          Height = 36
          Caption = 'Conectar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = BitBtn2Click
        end
        object edtCaminhoDECOR: TEdit
          Left = 10
          Top = 25
          Width = 402
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object gpbImportacaoDECOR: TGroupBox
          Left = 471
          Top = 8
          Width = 481
          Height = 92
          Caption = ' | Op'#231#245'es de Importa'#231#227'o | '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          object ckbCienteDECOR: TCheckBox
            Left = 16
            Top = 41
            Width = 97
            Height = 17
            Caption = 'Cliente'
            TabOrder = 0
          end
          object ckbFornecedorDECOR: TCheckBox
            Left = 111
            Top = 41
            Width = 97
            Height = 17
            Caption = 'Fornecedor'
            TabOrder = 1
          end
          object Button2: TButton
            Left = 232
            Top = 35
            Width = 98
            Height = 29
            Caption = 'Importar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            OnClick = Button2Click
          end
        end
      end
      object dbgridMultiCamadas: TDBGrid
        Left = 0
        Top = 113
        Width = 1151
        Height = 370
        Align = alClient
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
    object TabSheet1: TTabSheet
      Caption = 'Chip II'
      ImageIndex = 8
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel6: TPanel
        Left = 0
        Top = 0
        Width = 1159
        Height = 153
        Align = alTop
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1151
        object Label24: TLabel
          Left = 10
          Top = 3
          Width = 205
          Height = 16
          Caption = 'Caminho do Banco a ser puxado'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label25: TLabel
          Left = 479
          Top = 129
          Width = 71
          Height = 16
          Caption = 'Registros :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object spbChipII: TSpeedButton
          Left = 418
          Top = 24
          Width = 39
          Height = 22
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Glyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            0800000000000001000000000000000000000001000000000000FF00FF006E55
            55007350500053626D0051627E005B667E005F697E006C6A6E00706C7D007F7B
            7A00986D63009A6C6700986C6B00847876009E7F7A00987D7D00BB8A7200BD96
            7D00EFAD6A00F0B875000766920005669500086B9A000274A9000479AF00767F
            83004579AB001165C1000F6FD700106CD3000484BF00708E98004392AB000791
            C5001CAAD3002CA7D30032AFD8002DB6DD0031B5D3003C9AF0003C9CF300359D
            F800309FFF0035A3FF004093D30012CBFE0030C9E90022CBFA0020CEFE003FE3
            FE005BC7E10054DEFF0074DEF70055F6FE005FFEFF0074E0F80068F6FF0073FA
            FE007FFAFB0078FBFE008F878200A3898700B08F8100B6998A0088B5B600C4A5
            8A00C6A98C00DCBD9600EEBB8100CCB4A100F6C28300F4C48300E7C49700E9C5
            9600F3CF9600F6D89E00F2D6A000FEE3A600FFEEAB00FFF6B500FBF0BF0083FA
            FB0092FFFF009FFBFE0098FFFF00A7E9F300A3F3FF00A0FFFF00B6F2FF00B7FF
            FF00E5D4C000E1D3CA00F4EECB00FBF4C500FFFAC700F7F3CA00FFFFC900FEFB
            CF00FFFFCD00FFF4D700FFFFD200FCFBD700FFFFD400FFFFDA00FFFFDC00C6FF
            FF00DCFFFF00F7F3EE00FFFFEE00EDFAFC00F0FFFF00FBFFFF00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000040300001515151515150000000000051C2C00172E2D3033
            372315000000061D2B271739312D303334241E1500081B2A27001739312D3032
            0E3E3F0A021A2B2A00001739312D250E5A61685C410A2A000000175356583D5B
            6C61615E4E1000000000175522210D656161655046490C0000001726312D3C68
            6161654A124C0C0000001739312D095F615E4B444D430C0000001739312D2042
            4F4613636B0C000000001739312D301F11494C450C0C00000000173B3835363B
            40190701000000000000176F6E6957535352351500000000000000186D6A5953
            523B160000000000000000001717171717170000000000000000}
          ParentFont = False
          OnClick = spbChipIIClick
        end
        object Label26: TLabel
          Left = 10
          Top = 99
          Width = 269
          Height = 16
          Caption = 'Lan'#231'ar dados de importa'#231#227'o na empresa:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblStatusChipII: TLabel
          Left = 479
          Top = 107
          Width = 52
          Height = 16
          Caption = 'Status :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblImportandoChipII: TLabel
          Left = 556
          Top = 129
          Width = 80
          Height = 16
          Caption = 'Aguardando'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label29: TLabel
          Left = 10
          Top = 50
          Width = 130
          Height = 16
          Caption = 'Tipo de Importa'#231#227'o:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object btnConectarChipII: TBitBtn
          Left = 341
          Top = 104
          Width = 113
          Height = 36
          Caption = 'Conectar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnConectarChipIIClick
        end
        object edtCaminhoChipII: TEdit
          Left = 10
          Top = 23
          Width = 402
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object lkpEmpresaChipII: TcxLookupComboBox
          Left = 10
          Top = 119
          Properties.KeyFieldNames = 'EMP_ID'
          Properties.ListColumns = <
            item
              Caption = 'Razao Social'
              FieldName = 'EMP_RAZAO_SOCIAL'
            end
            item
              Caption = 'CNPJ'
              FieldName = 'EMP_CNPJ'
            end>
          Properties.ListOptions.SyncMode = True
          TabOrder = 2
          Width = 325
        end
        object gpbImportacaoChipII: TGroupBox
          Left = 471
          Top = 8
          Width = 481
          Height = 92
          Caption = ' | Op'#231#245'es de Importa'#231#227'o | '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          object chkClienteChipII: TCheckBox
            Left = 8
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Cliente'
            TabOrder = 0
          end
          object chkFornecedorChipII: TCheckBox
            Left = 8
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Fornecedor'
            TabOrder = 1
          end
          object chkGrupoChipII: TCheckBox
            Left = 111
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Grupo'
            Enabled = False
            TabOrder = 2
          end
          object chkMarcaChipII: TCheckBox
            Left = 111
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Marca'
            Enabled = False
            TabOrder = 3
          end
          object chkProdutoChipII: TCheckBox
            Left = 188
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Produto'
            TabOrder = 4
          end
          object btnImportarChipII: TButton
            Left = 305
            Top = 53
            Width = 161
            Height = 29
            Caption = 'Importar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 5
            OnClick = btnImportarChipIIClick
          end
          object btnLimparDadosChipII: TBitBtn
            Left = 305
            Top = 18
            Width = 161
            Height = 29
            Caption = 'Limpar dados importados'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 6
          end
          object chkFinanceiroChipII: TCheckBox
            Left = 188
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Financeiro'
            TabOrder = 7
          end
        end
        object cbbTipoClienteChipII: TComboBox
          Left = 10
          Top = 72
          Width = 447
          Height = 21
          ItemIndex = 0
          TabOrder = 4
          Text = 'CONSUMIDOR FINAL'
          Items.Strings = (
            'CONSUMIDOR FINAL'
            'MICRO EMPREENDEDOR'
            'INDUSTRIA'
            'SIMPLES NACIONAL'
            'PRODUTOR RURAL'
            'NORMAL')
        end
      end
      object gridChipII: TDBGrid
        Left = 0
        Top = 153
        Width = 1159
        Height = 358
        Align = alClient
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
    object ts2: TTabSheet
      Caption = 'Pad. Ubaense'
      ImageIndex = 10
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnl4: TPanel
        Left = 0
        Top = 0
        Width = 1159
        Height = 153
        Align = alTop
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1151
        object Label27: TLabel
          Left = 10
          Top = 4
          Width = 170
          Height = 16
          Caption = 'Caminho do Banco DATAC:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label28: TLabel
          Left = 479
          Top = 129
          Width = 71
          Height = 16
          Caption = 'Registros :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object SpeedButton4: TSpeedButton
          Left = 418
          Top = 24
          Width = 39
          Height = 22
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Glyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            0800000000000001000000000000000000000001000000000000FF00FF006E55
            55007350500053626D0051627E005B667E005F697E006C6A6E00706C7D007F7B
            7A00986D63009A6C6700986C6B00847876009E7F7A00987D7D00BB8A7200BD96
            7D00EFAD6A00F0B875000766920005669500086B9A000274A9000479AF00767F
            83004579AB001165C1000F6FD700106CD3000484BF00708E98004392AB000791
            C5001CAAD3002CA7D30032AFD8002DB6DD0031B5D3003C9AF0003C9CF300359D
            F800309FFF0035A3FF004093D30012CBFE0030C9E90022CBFA0020CEFE003FE3
            FE005BC7E10054DEFF0074DEF70055F6FE005FFEFF0074E0F80068F6FF0073FA
            FE007FFAFB0078FBFE008F878200A3898700B08F8100B6998A0088B5B600C4A5
            8A00C6A98C00DCBD9600EEBB8100CCB4A100F6C28300F4C48300E7C49700E9C5
            9600F3CF9600F6D89E00F2D6A000FEE3A600FFEEAB00FFF6B500FBF0BF0083FA
            FB0092FFFF009FFBFE0098FFFF00A7E9F300A3F3FF00A0FFFF00B6F2FF00B7FF
            FF00E5D4C000E1D3CA00F4EECB00FBF4C500FFFAC700F7F3CA00FFFFC900FEFB
            CF00FFFFCD00FFF4D700FFFFD200FCFBD700FFFFD400FFFFDA00FFFFDC00C6FF
            FF00DCFFFF00F7F3EE00FFFFEE00EDFAFC00F0FFFF00FBFFFF00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000040300001515151515150000000000051C2C00172E2D3033
            372315000000061D2B271739312D303334241E1500081B2A27001739312D3032
            0E3E3F0A021A2B2A00001739312D250E5A61685C410A2A000000175356583D5B
            6C61615E4E1000000000175522210D656161655046490C0000001726312D3C68
            6161654A124C0C0000001739312D095F615E4B444D430C0000001739312D2042
            4F4613636B0C000000001739312D301F11494C450C0C00000000173B3835363B
            40190701000000000000176F6E6957535352351500000000000000186D6A5953
            523B160000000000000000001717171717170000000000000000}
          ParentFont = False
          OnClick = SpeedButton4Click
        end
        object Label30: TLabel
          Left = 10
          Top = 99
          Width = 269
          Height = 16
          Caption = 'Lan'#231'ar dados de importa'#231#227'o na empresa:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblStatusPadUbaense: TLabel
          Left = 479
          Top = 107
          Width = 52
          Height = 16
          Caption = 'Status :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblImportandoPadUbaense: TLabel
          Left = 556
          Top = 131
          Width = 80
          Height = 16
          Caption = 'Aguardando'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label33: TLabel
          Left = 10
          Top = 50
          Width = 130
          Height = 16
          Caption = 'Tipo de Importa'#231#227'o:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl5: TLabel
          Left = 831
          Top = 106
          Width = 243
          Height = 23
          Caption = '"BANCO ERA DA ALIBER"'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object btnConectarPadUbaense: TBitBtn
          Left = 344
          Top = 104
          Width = 113
          Height = 36
          Caption = 'Conectar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnConectarPadUbaenseClick
        end
        object edtCaminhoPadUbaense: TEdit
          Left = 10
          Top = 25
          Width = 402
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object lkpEmpresaPadUbaense: TcxLookupComboBox
          Left = 13
          Top = 121
          Properties.KeyFieldNames = 'EMP_ID'
          Properties.ListColumns = <
            item
              Caption = 'Razao Social'
              FieldName = 'EMP_RAZAO_SOCIAL'
            end
            item
              Caption = 'CNPJ'
              FieldName = 'EMP_CNPJ'
            end>
          Properties.ListOptions.SyncMode = True
          TabOrder = 2
          Width = 325
        end
        object gpbImportacaoPadUbaense: TGroupBox
          Left = 471
          Top = 8
          Width = 481
          Height = 92
          Caption = ' | Op'#231#245'es de Importa'#231#227'o | '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          object chkClientePadUbaense: TCheckBox
            Left = 8
            Top = 24
            Width = 97
            Height = 17
            Caption = 'Cliente'
            TabOrder = 0
          end
          object chkProdutoPadUbaense: TCheckBox
            Left = 198
            Top = 19
            Width = 88
            Height = 17
            Caption = 'Produto'
            TabOrder = 1
          end
          object btnImportarPadUbaense: TButton
            Left = 305
            Top = 53
            Width = 161
            Height = 29
            Caption = 'Importar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            OnClick = btnImportarPadUbaenseClick
          end
          object btnLimparDadosPadUbaense: TBitBtn
            Left = 305
            Top = 18
            Width = 161
            Height = 29
            Caption = 'Limpar dados importados'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
        end
        object cbbTipoClientePadUbaense: TComboBox
          Left = 10
          Top = 72
          Width = 447
          Height = 21
          ItemIndex = 0
          TabOrder = 4
          Text = 'CONSUMIDOR FINAL'
          Items.Strings = (
            'CONSUMIDOR FINAL'
            'MICRO EMPREENDEDOR'
            'INDUSTRIA'
            'SIMPLES NACIONAL'
            'PRODUTOR RURAL'
            'NORMAL')
        end
      end
      object dbgrdPadUbaense: TDBGrid
        Left = 0
        Top = 153
        Width = 1159
        Height = 358
        Align = alClient
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
    object CompuFor: TTabSheet
      Caption = 'CompuFor'
      ImageIndex = 11
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnl5: TPanel
        Left = 0
        Top = 0
        Width = 1159
        Height = 153
        Align = alTop
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1151
        object lbl11: TLabel
          Left = 10
          Top = 4
          Width = 170
          Height = 16
          Caption = 'Caminho do Banco DATAC:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl12: TLabel
          Left = 479
          Top = 129
          Width = 71
          Height = 16
          Caption = 'Registros :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object SpeedButton5: TSpeedButton
          Left = 418
          Top = 24
          Width = 39
          Height = 22
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Glyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            0800000000000001000000000000000000000001000000000000FF00FF006E55
            55007350500053626D0051627E005B667E005F697E006C6A6E00706C7D007F7B
            7A00986D63009A6C6700986C6B00847876009E7F7A00987D7D00BB8A7200BD96
            7D00EFAD6A00F0B875000766920005669500086B9A000274A9000479AF00767F
            83004579AB001165C1000F6FD700106CD3000484BF00708E98004392AB000791
            C5001CAAD3002CA7D30032AFD8002DB6DD0031B5D3003C9AF0003C9CF300359D
            F800309FFF0035A3FF004093D30012CBFE0030C9E90022CBFA0020CEFE003FE3
            FE005BC7E10054DEFF0074DEF70055F6FE005FFEFF0074E0F80068F6FF0073FA
            FE007FFAFB0078FBFE008F878200A3898700B08F8100B6998A0088B5B600C4A5
            8A00C6A98C00DCBD9600EEBB8100CCB4A100F6C28300F4C48300E7C49700E9C5
            9600F3CF9600F6D89E00F2D6A000FEE3A600FFEEAB00FFF6B500FBF0BF0083FA
            FB0092FFFF009FFBFE0098FFFF00A7E9F300A3F3FF00A0FFFF00B6F2FF00B7FF
            FF00E5D4C000E1D3CA00F4EECB00FBF4C500FFFAC700F7F3CA00FFFFC900FEFB
            CF00FFFFCD00FFF4D700FFFFD200FCFBD700FFFFD400FFFFDA00FFFFDC00C6FF
            FF00DCFFFF00F7F3EE00FFFFEE00EDFAFC00F0FFFF00FBFFFF00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000040300001515151515150000000000051C2C00172E2D3033
            372315000000061D2B271739312D303334241E1500081B2A27001739312D3032
            0E3E3F0A021A2B2A00001739312D250E5A61685C410A2A000000175356583D5B
            6C61615E4E1000000000175522210D656161655046490C0000001726312D3C68
            6161654A124C0C0000001739312D095F615E4B444D430C0000001739312D2042
            4F4613636B0C000000001739312D301F11494C450C0C00000000173B3835363B
            40190701000000000000176F6E6957535352351500000000000000186D6A5953
            523B160000000000000000001717171717170000000000000000}
          ParentFont = False
          OnClick = SpeedButton4Click
        end
        object lbl13: TLabel
          Left = 10
          Top = 99
          Width = 269
          Height = 16
          Caption = 'Lan'#231'ar dados de importa'#231#227'o na empresa:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblStatusCompuFor: TLabel
          Left = 479
          Top = 107
          Width = 52
          Height = 16
          Caption = 'Status :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblImportandoCompuFor: TLabel
          Left = 556
          Top = 131
          Width = 80
          Height = 16
          Caption = 'Aguardando'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl16: TLabel
          Left = 10
          Top = 50
          Width = 130
          Height = 16
          Caption = 'Tipo de Importa'#231#227'o:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object btnConectarCompuFor: TBitBtn
          Left = 341
          Top = 104
          Width = 113
          Height = 36
          Caption = 'Conectar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnConectarPadUbaenseClick
        end
        object edtCaminhoCompuFor: TEdit
          Left = 10
          Top = 25
          Width = 402
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object lkpEmpresaCompuFor: TcxLookupComboBox
          Left = 10
          Top = 119
          Properties.KeyFieldNames = 'EMP_ID'
          Properties.ListColumns = <
            item
              Caption = 'Razao Social'
              FieldName = 'EMP_RAZAO_SOCIAL'
            end
            item
              Caption = 'CNPJ'
              FieldName = 'EMP_CNPJ'
            end>
          Properties.ListOptions.SyncMode = True
          TabOrder = 2
          Width = 325
        end
        object gpbImportacaoCompuFor: TGroupBox
          Left = 471
          Top = 8
          Width = 481
          Height = 92
          Caption = ' | Op'#231#245'es de Importa'#231#227'o | '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          object chkClienteCompuFor: TCheckBox
            Left = 3
            Top = 19
            Width = 97
            Height = 17
            Caption = 'Cliente'
            TabOrder = 0
          end
          object chkProdutoCompuFor: TCheckBox
            Left = 198
            Top = 19
            Width = 88
            Height = 17
            Caption = 'Produto'
            TabOrder = 1
          end
          object btnImportarCompuFor: TButton
            Left = 305
            Top = 53
            Width = 161
            Height = 29
            Caption = 'Importar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            OnClick = btnImportarPadUbaenseClick
          end
          object btnLimparDadosCompuFor: TBitBtn
            Left = 305
            Top = 18
            Width = 161
            Height = 29
            Caption = 'Limpar dados importados'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
          object chkFornecedorCompuFor: TCheckBox
            Left = 96
            Top = 53
            Width = 97
            Height = 17
            Caption = 'Fornecedor'
            TabOrder = 4
          end
        end
        object cbbTipoClienteCompuFor: TComboBox
          Left = 10
          Top = 72
          Width = 447
          Height = 21
          ItemIndex = 0
          TabOrder = 4
          Text = 'CONSUMIDOR FINAL'
          Items.Strings = (
            'CONSUMIDOR FINAL'
            'MICRO EMPREENDEDOR'
            'INDUSTRIA'
            'SIMPLES NACIONAL'
            'PRODUTOR RURAL'
            'NORMAL')
        end
      end
      object dbgrdCompuFor: TDBGrid
        Left = 0
        Top = 153
        Width = 1159
        Height = 358
        Align = alClient
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 24
    Top = 552
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 96
    Top = 560
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 32
    Top = 560
    PixelsPerInch = 96
  end
  object dlgOpen1: TOpenDialog
    Left = 40
    Top = 552
  end
  object dlgOpen2: TOpenDialog
    Left = 64
    Top = 544
  end
  object dlgOpen3: TOpenDialog
    Left = 208
    Top = 512
  end
  object JvSelectDirectory1: TJvSelectDirectory
    Left = 306
    Top = 493
  end
  object dlgOpen: TOpenDialog
    DefaultExt = 'ret'
    Left = 200
    Top = 553
  end
end
