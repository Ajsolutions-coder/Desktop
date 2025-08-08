inherited frmImportacaoWgestor: TfrmImportacaoWgestor
  Caption = 'Importa'#231#227'o de dados do Parmasoft WGestor - Arquivos .MDB'
  ClientHeight = 576
  ClientWidth = 977
  ExplicitWidth = 983
  ExplicitHeight = 605
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 530
    Width = 977
    ExplicitTop = 530
    ExplicitWidth = 977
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
    inherited btnFechar: TBitBtn
      Left = 845
      Top = 6
      TabOrder = 2
      ExplicitLeft = 845
      ExplicitTop = 6
    end
    inherited btnCancelar: TBitBtn
      Left = 677
      Top = 6
      TabOrder = 0
      ExplicitLeft = 677
      ExplicitTop = 6
    end
    inherited btnConfirmar: TBitBtn
      Left = 717
      Top = 6
      TabOrder = 1
      Visible = False
      ExplicitLeft = 717
      ExplicitTop = 6
    end
  end
  inherited pnlDados: TPanel
    Width = 977
    Height = 530
    ExplicitWidth = 977
    ExplicitHeight = 530
    inherited pgcManutencao: TPageControl
      Width = 973
      Height = 526
      ActivePage = tsImportaçãoDigisat
      ExplicitWidth = 973
      ExplicitHeight = 526
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Importa'#231#227'o Dados WGESTOR'
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 965
        ExplicitHeight = 498
        inherited pnlDadosPrincipais: TPanel
          Width = 965
          Height = 498
          ExplicitWidth = 965
          ExplicitHeight = 498
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 961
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
              Properties.ListSource = DMImportacaoWGestor.dtsEmpresa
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
                TabOrder = 1
              end
              object chkFornecedorParmasoft: TCheckBox
                Left = 8
                Top = 47
                Width = 97
                Height = 17
                Caption = 'Fornecedor'
                TabOrder = 6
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
                TabOrder = 7
              end
              object chkProdutoParmasoft: TCheckBox
                Left = 188
                Top = 24
                Width = 97
                Height = 17
                Caption = 'Produto'
                TabOrder = 3
              end
              object chkFinanceiroParmasoft: TCheckBox
                Left = 188
                Top = 47
                Width = 97
                Height = 17
                Caption = 'Financeiro'
                TabOrder = 8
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
                TabOrder = 0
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
                TabOrder = 10
                OnClick = btnLimparParmasoftClick
              end
              object chkLigacaoParmasoft: TCheckBox
                Left = 291
                Top = 24
                Width = 97
                Height = 17
                Caption = 'Liga'#231#227'o'
                TabOrder = 4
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
                TabOrder = 5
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
              TabOrder = 6
              OnClick = btnProcessamentoClick
            end
            object dtpDataProcessamento: TDateTimePicker
              Left = 709
              Top = 109
              Width = 155
              Height = 21
              Date = 42268.430030497700000000
              Time = 42268.430030497700000000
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
              TabOrder = 4
              Width = 236
            end
          end
          object gridImportacao: TDBGrid
            Left = 2
            Top = 177
            Width = 961
            Height = 319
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
      object tsExportacaoCadastros: TTabSheet
        Caption = 'Exporta'#231#227'o de Cadastros'
        ImageIndex = 1
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object pnl2: TPanel
          Left = 0
          Top = 0
          Width = 965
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
            Properties.ListSource = DMImportacaoWGestor.dtsEmpresa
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
            Properties.ListSource = DMImportacaoWGestor.dtsEmpresaDestino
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
              TabOrder = 3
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
              TabOrder = 4
            end
            object CheckBox4: TCheckBox
              Left = 393
              Top = 31
              Width = 67
              Height = 17
              Caption = 'Marca'
              Checked = True
              State = cbChecked
              TabOrder = 2
            end
            object CheckBox5: TCheckBox
              Left = 492
              Top = 32
              Width = 82
              Height = 17
              Caption = 'Produto'
              Checked = True
              State = cbChecked
              TabOrder = 6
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
              TabOrder = 0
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
              TabOrder = 5
            end
          end
        end
        object gridExportacao: TDBGrid
          Left = 0
          Top = 158
          Width = 965
          Height = 340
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
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 965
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
            TabOrder = 4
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
            Properties.ListSource = DMImportacaoWGestor.dtsEmpresa
            TabOrder = 5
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
            TabOrder = 0
            object chkClienteDigisat: TCheckBox
              Left = 8
              Top = 24
              Width = 97
              Height = 17
              Caption = 'Cliente'
              TabOrder = 1
            end
            object chkFornecedorDigisat: TCheckBox
              Left = 8
              Top = 47
              Width = 97
              Height = 17
              Caption = 'Fornecedor'
              TabOrder = 4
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
              TabOrder = 5
            end
            object chkProdutoDigisat: TCheckBox
              Left = 188
              Top = 24
              Width = 97
              Height = 17
              Caption = 'Produto'
              TabOrder = 3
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
              TabOrder = 7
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
              TabOrder = 0
            end
            object chkVendedorDigisat: TCheckBox
              Left = 188
              Top = 47
              Width = 97
              Height = 17
              Caption = 'Vendedor'
              Enabled = False
              TabOrder = 6
            end
          end
          object cbbTipoImportacao: TComboBox
            Left = 10
            Top = 70
            Width = 222
            Height = 21
            ItemIndex = 0
            TabOrder = 2
            Text = 'GERA'#199#195'O 4'
            Items.Strings = (
              'GERA'#199#195'O 4'
              'GERA'#199#195'O 5')
          end
          object cbbTipoCliente: TComboBox
            Left = 238
            Top = 70
            Width = 219
            Height = 21
            ItemIndex = 0
            TabOrder = 3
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
        object gridImportacaoDigisat: TDBGrid
          Left = 0
          Top = 153
          Width = 965
          Height = 345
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
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 965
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
            TabOrder = 3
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
            TabOrder = 4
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
            TabOrder = 0
            object chkClienteGDOR: TCheckBox
              Left = 8
              Top = 24
              Width = 97
              Height = 17
              Caption = 'Cliente'
              TabOrder = 1
            end
            object chkFornecedorGDOR: TCheckBox
              Left = 8
              Top = 47
              Width = 97
              Height = 17
              Caption = 'Fornecedor'
              TabOrder = 4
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
              TabOrder = 5
            end
            object chkProdutoGDOR: TCheckBox
              Left = 188
              Top = 24
              Width = 97
              Height = 17
              Caption = 'Produto'
              TabOrder = 3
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
              TabOrder = 7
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
              TabOrder = 0
            end
            object chkFinanceiroGDOR: TCheckBox
              Left = 188
              Top = 47
              Width = 97
              Height = 17
              Caption = 'Financeiro'
              TabOrder = 6
            end
          end
          object cbbTipoClienteGDOR: TComboBox
            Left = 10
            Top = 72
            Width = 447
            Height = 21
            ItemIndex = 0
            TabOrder = 2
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
          Width = 965
          Height = 345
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
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 965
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
            TabOrder = 3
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
            Properties.ListSource = DMImportacaoDATAC.dsEmpresa
            TabOrder = 4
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
            TabOrder = 0
            object ckbClienteDATAC: TCheckBox
              Left = 8
              Top = 24
              Width = 97
              Height = 17
              Caption = 'Cliente'
              TabOrder = 1
            end
            object ckbFornecedorDATAC: TCheckBox
              Left = 8
              Top = 47
              Width = 97
              Height = 17
              Caption = 'Fornecedor'
              TabOrder = 4
            end
            object ckbGrupoDATAC: TCheckBox
              Left = 111
              Top = 47
              Width = 97
              Height = 17
              Caption = 'Grupo'
              TabOrder = 5
            end
            object ckbVendedorDATAC: TCheckBox
              Left = 111
              Top = 24
              Width = 97
              Height = 17
              Caption = 'Vendedor'
              TabOrder = 2
            end
            object ckbProdutoDATAC: TCheckBox
              Left = 197
              Top = 24
              Width = 88
              Height = 17
              Caption = 'Produto'
              TabOrder = 3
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
              TabOrder = 6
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
              TabOrder = 0
            end
          end
          object cbbTipoClienteDATAC: TComboBox
            Left = 10
            Top = 72
            Width = 447
            Height = 21
            ItemIndex = 0
            TabOrder = 2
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
          Width = 965
          Height = 345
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
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object pnl3: TPanel
          Left = 0
          Top = 0
          Width = 965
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
            TabOrder = 1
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
            Properties.ListSource = DMImportacaoMOSAICO.dsEmpresa
            TabOrder = 8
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
            TabOrder = 0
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
              TabOrder = 4
            end
            object ckbGrupoMosaico: TCheckBox
              Left = 111
              Top = 47
              Width = 97
              Height = 17
              Caption = 'Grupo'
              TabOrder = 5
            end
            object ckbVendedorMosaico: TCheckBox
              Left = 111
              Top = 24
              Width = 97
              Height = 17
              Caption = 'Vendedor'
              TabOrder = 1
            end
            object ckbProdutoMosaico: TCheckBox
              Left = 203
              Top = 47
              Width = 88
              Height = 17
              Caption = 'Produto'
              TabOrder = 6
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
              TabOrder = 3
              OnClick = btnImportarMosaicoClick
            end
            object ckbMarcaMosaico: TCheckBox
              Left = 203
              Top = 24
              Width = 88
              Height = 17
              Caption = 'Marca'
              TabOrder = 2
            end
          end
          object cbbTipoImportacaoMosaico: TComboBox
            Left = 306
            Top = 75
            Width = 151
            Height = 21
            ItemIndex = 0
            TabOrder = 6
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
            TabOrder = 3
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
            TabOrder = 4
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
            TabOrder = 5
            Text = 'SIM'
            Items.Strings = (
              'SIM'
              'NAO')
          end
          object edtBancoMosaico: TEdit
            Left = 239
            Top = 25
            Width = 218
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
          end
        end
        object dbgrdMosaico: TDBGrid
          Left = 0
          Top = 153
          Width = 965
          Height = 345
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
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  object dlgOpen1: TOpenDialog
    Left = 800
    Top = 216
  end
  object dlgOpen2: TOpenDialog
    Left = 880
    Top = 216
  end
end
