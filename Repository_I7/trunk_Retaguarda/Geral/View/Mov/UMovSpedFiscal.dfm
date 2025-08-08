inherited FrmMovSpedFiscal: TFrmMovSpedFiscal
  Caption = 'Sistema de Gest'#227'o - Doscumentos Fiscais'
  ClientHeight = 561
  ClientWidth = 889
  OnClose = FormClose
  ExplicitWidth = 905
  ExplicitHeight = 600
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 889
    Height = 561
    ExplicitWidth = 889
    ExplicitHeight = 561
    inherited pnlControles: TPanel
      Top = 496
      Width = 879
      ExplicitTop = 496
      ExplicitWidth = 879
      inherited btnFiltrar: TBitBtn
        Left = 655
        Top = 74
        Enabled = False
        Visible = False
        ExplicitLeft = 655
        ExplicitTop = 74
      end
      inherited btnVisualizar: TBitBtn
        Left = 170
        ExplicitLeft = 170
      end
      inherited btnIncluir: TBitBtn
        Left = 273
        ExplicitLeft = 273
      end
      inherited btnAlterar: TBitBtn
        Left = 376
        ExplicitLeft = 376
      end
      inherited btnExcluir: TBitBtn
        Left = 479
        ExplicitLeft = 479
      end
      inherited btnCancelar: TBitBtn
        Left = 655
        Top = 74
        Enabled = False
        Visible = False
        ExplicitLeft = 655
        ExplicitTop = 74
      end
      inherited btnImprimir: TBitBtn
        Left = 655
        Top = 74
        Enabled = False
        Visible = False
        ExplicitLeft = 655
        ExplicitTop = 74
      end
      inherited btnSair: TBitBtn
        Left = 685
        ExplicitLeft = 685
      end
      inherited btnOpcoes: TcxButton
        Left = 582
        ExplicitLeft = 582
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 879
      Height = 394
      ExplicitWidth = 879
      ExplicitHeight = 394
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMSpedFiscal.dsLISTA_SPED_FISCAL
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'SPF_ID'
            Column = cxgrdCadastroDBTableView1SPF_MES
          end>
        object cxgrdCadastroDBTableView1SPF_MES: TcxGridDBColumn
          DataBinding.FieldName = 'SPF_MES'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taLeftJustify
          Properties.Items = <
            item
              Description = 'JANEIRO'
              ImageIndex = 0
              Value = '1'
            end
            item
              Description = 'FEVEREIRO'
              Value = '2'
            end
            item
              Description = 'MAR'#199'O'
              Value = '3'
            end
            item
              Description = 'ABRIL'
              Value = '4'
            end
            item
              Description = 'MAIO'
              Value = '5'
            end
            item
              Description = 'JUNHO'
              Value = '6'
            end
            item
              Description = 'JULHO'
              Value = '7'
            end
            item
              Description = 'AGOSTO'
              Value = '8'
            end
            item
              Description = 'SETEMBRO'
              Value = '9'
            end
            item
              Description = 'OUTUBRO'
              Value = '10'
            end
            item
              Description = 'NOVEMBRO'
              Value = '11'
            end
            item
              Description = 'DEZEMBRO'
              Value = '12'
            end>
          FooterAlignmentHorz = taCenter
          Width = 102
        end
        object cxgrdCadastroDBTableView1SPF_ANO: TcxGridDBColumn
          DataBinding.FieldName = 'SPF_ANO'
        end
        object cxgrdCadastroDBTableView1SPF_DT_GERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'SPF_DT_GERACAO'
          Width = 70
        end
        object cxgrdCadastroDBTableView1SPF_DT_LANCAMENTO: TcxGridDBColumn
          Caption = 'Data Hora Lan'#231'amento'
          DataBinding.FieldName = 'SPF_DT_LANCAMENTO'
          Width = 127
        end
        object cxgrdCadastroDBTableView1SPF_DT_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'SPF_DT_INICIO'
        end
        object cxgrdCadastroDBTableView1SPF_DT_FIM: TcxGridDBColumn
          DataBinding.FieldName = 'SPF_DT_FIM'
        end
        object cxgrdCadastroDBTableView1SPF_DT_INVENTARIO: TcxGridDBColumn
          Caption = 'Dt. Invent'#225'rio'
          DataBinding.FieldName = 'SPF_DT_INVENTARIO'
          Width = 85
        end
        object gridItensDBTableViewCadastroDBTableView1Column1: TcxGridDBColumn
          DataBinding.FieldName = 'SPF_GERAR_BLOCO_H'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 41
        end
        object gridItensDBTableViewCadastroDBTableView1Column2: TcxGridDBColumn
          DataBinding.FieldName = 'SPF_GERAR_BLOCO_K'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 40
        end
        object cxgrdCadastroDBTableView1SPF_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'SPF_USUARIO'
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 125
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 879
      Caption = 'Movimenta'#231#227'o de Sped Fiscal'
      ExplicitWidth = 879
      object btnConfNFe: TBitBtn
        Left = 842
        Top = 5
        Width = 30
        Height = 30
        Hint = 'Configura'#231#245'es NF-e'
        Anchors = [akRight]
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Glyph.Data = {
          56050000424D5605000000000000160300002800000018000000180000000100
          08000000000040020000120B0000120B0000B8000000B8000000FF00FF00E3C2
          C600B68E8A0092695900E9DCD400735E4C00958A7800726B4B00C6C0A4004D5C
          35002D461600234612003E6A3000124508004E87420096B79000094102004F8B
          49000546020007490300024300000084000000830000007D0000007500000074
          000000520000005100000049000000480000004400000040000000350000018E
          0100176B1600018B030001830400035404000F5F100003930900039009000B95
          1100086C0D0006990F00079812000C7413000A9F19000D97180001680D00028A
          12000CA01C000A6B1400117B1C000EA323000FA924000D911F00017513000167
          12000A741C000D8F230011B12C000AA1250011B12D0011B02D0011A92C000B6A
          1C0013B02F00159D2D0018A432001CAF3B0017B43A001CBB41000256170030E3
          5F00076520000B9630001EC14A002ED55B0037DC650047FE7B001ACC510020C7
          520024C9550026CE5A0028D15C0035E76B0034E0670037E56B003AEA6F003FF2
          760041F4750046FF7F0014B2460023D15B002BD763002DD5620030DE680030DD
          690035E76F003CF0760041FB7E0041F4790043F87E0045FB7E0047FE81001C9E
          4A0032DC6C0047FF86004DFF8A0051FF930002532200047E3500035323001FC0
          5F002BCF6A002ACB6E0032CA750027BB6C0036BA74000968370034CC7E000F6D
          430022AA6F0040D493000F8F6300179D720044C1990021A17F0054CCB500CAFB
          FF00D8FBFF0066B0BA00A7E5F00096EDFE0095EAFB00B7F0FB00CAF6FF0011D0
          FF002ED7FF0036D7FC004EDEFF004CBDD80070E2FF00A4EDFE00C5F4FF000FCE
          FF0013C9FC0019B1DA0065D7F70064CEEB0095DEF200C0F0FE000CC0FB0049C9
          F20048C6EF005BD3F7000AB2EB0036AAD1003CB7E3000BB7F8000FB4F4000FAC
          E9001C9ED30023A3D80030B0E6001195CF0016A1E0001DA1DA0026A9E200CFF0
          FF000FA1E9001598DA0018A0E60020A4E90032B4F60013A1ED00004B8200004A
          810000477B0000467A000045790000427300FFFFFF0000000000000000000000
          1C1C00000000000000000000000000000000000000001C1C1A1C1C1C00000000
          0000000000000000000000001C1C1815151C24181C1C1C000000000000000000
          000000001C242321211C23161719301CB000000000000000000000001C272827
          271C316F481B38B1AEB2200000000000000000001C2C2C2B2B1C7DB1B5706EB2
          ADB1391DB0B00000000000001C322E2E2E1C7FB08BB3B3A1A6A2B0B094B00000
          000000001C363536361C3DB29A8A919FAAACA89E9DB00000000000001C42403F
          3F1C4B79B28C93B2B1B0ABA8B0000000000000001C46463C6983B1B2869BB32A
          293BB0ACA3B0B000000000001C4C473E76B082888795B433372FB1AFA7A499B0
          000000001C514C4C4C1CB0B0878FB34A4177B2A0A5B0B000000000001C535253
          531C507AB08196B3B4B39298B0000000000000001C5E545E531C78B09797888F
          8E8C8A919CB00000000000001C605F61611C80B097B0B084858DB0B089B00000
          000000001C555662611C7BB0B07175B090B05C7CB0B00000000000001C635763
          631C6473724974B0A9B05D1C00000000000000001C66656B6B1C6D4F5A586A7E
          B078551C00000000000000001C665647341C454D5A6866586157591C00000000
          000000001C66260C0F0F11223A434D595B66671C0000000000000000101F0505
          0201B604080E222D444E6C1C000000000000000000001012100B090601040803
          0A251C1C00000000000000000000000000001E100D0907100000000000000000
          0000000000000000000000000010141300000000000000000000}
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = btnConfNFeClick
      end
    end
    inherited pnlLegenda: TPanel
      Top = 440
      Width = 879
      Visible = False
      ExplicitTop = 440
      ExplicitWidth = 879
      inherited grpLegenda: TGroupBox
        Width = 869
        ExplicitWidth = 869
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.622848356490000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
