inherited FrmMovSpedPisCofins: TFrmMovSpedPisCofins
  Caption = 'SPED Contribui'#231'oes (PIS/COFINS)'
  ClientHeight = 561
  ClientWidth = 964
  OnClose = FormClose
  ExplicitWidth = 980
  ExplicitHeight = 600
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 964
    Height = 520
    ExplicitWidth = 964
    ExplicitHeight = 520
    inherited pnlControles: TPanel
      Top = 455
      Width = 954
      ExplicitTop = 455
      ExplicitWidth = 954
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 106
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 207
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 5
      end
      inherited btnExcluir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 308
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 308
      end
      inherited btnImprimir: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 510
      end
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 611
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 711
      end
    end
    inherited pnlFiltro: TPanel
      Width = 954
      ExplicitWidth = 954
      inherited lb1: TLabel
        Left = 6
        ExplicitLeft = 6
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 31
        Width = 31
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 853
        Style.IsFontAssigned = True
        ExplicitLeft = 853
        ExplicitHeight = 21
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 180
        Width = 180
      end
      inherited btnFiltrar: TcxButton
        Left = 871
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 871
        ExplicitTop = 3
      end
      inherited btnConfigura: TcxButton
        Left = 911
        LookAndFeel.SkinName = ''
        OnClick = btnConfiguraClick
        ExplicitLeft = 911
        ExplicitTop = 3
        ExplicitHeight = 40
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 954
      Height = 377
      ExplicitTop = 51
      ExplicitWidth = 954
      ExplicitHeight = 377
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMSpedPisCofins.dsLISTA_SPED_PIS_COFINS
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'SPPC_ID'
            Column = cxgrdCadastroDBTableView1SPPC_MES
          end>
        object cxgrdCadastroDBTableView1SPPC_MES: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_MES'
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
              Description = 'MARCO'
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
          Width = 102
        end
        object cxgrdCadastroDBTableView1SPPC_ANO: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_ANO'
          Width = 64
        end
        object cxgrdCadastroDBTableView1SPPC_DT_GERACAO: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_DT_GERACAO'
          Width = 70
        end
        object cxgrdCadastroDBTableView1SPPC_DT_LANCAMENTO: TcxGridDBColumn
          Caption = 'Data Hora Lan'#231'amento'
          DataBinding.FieldName = 'SPPC_DT_LANCAMENTO'
          Width = 127
        end
        object cxgrdCadastroDBTableView1SPPC_DT_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_DT_INICIO'
          Width = 64
        end
        object cxgrdCadastroDBTableView1SPPC_DT_FIM: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_DT_FIM'
          Width = 64
        end
        object cxgrdCadastroDBTableView1SPPC_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'SPPC_USUARIO'
          Width = 64
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 361
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 428
      Width = 954
      ExplicitTop = 428
      ExplicitWidth = 954
      inherited acttb1: TActionToolBar
        Width = 952
        ExplicitWidth = 952
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 964
    Caption = 'Movimenta'#231#227'o Sped PIS COFINS'
    ExplicitWidth = 964
    object btnConfSped: TBitBtn
      Left = 909
      Top = 2
      Width = 53
      Height = 37
      Hint = 'Configura'#231#245'es NF-e'
      Align = alRight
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
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited pmOpcoes: TPopupMenu
    object N1: TMenuItem
      Caption = '-'
    end
    object PlanodeContasContbeis1: TMenuItem
      Caption = 'Plano de Contas Cont'#225'beis - Registro 0500'
      OnClick = PlanodeContasContbeis1Click
    end
    object mniCorrigirAlquotaPisCofinsNFCe1: TMenuItem
      Caption = 'Corrigir Al'#237'quota Pis/Cofins NFC-e'
      OnClick = mniCorrigirAlquotaPisCofinsNFCe1Click
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.622879756940000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
