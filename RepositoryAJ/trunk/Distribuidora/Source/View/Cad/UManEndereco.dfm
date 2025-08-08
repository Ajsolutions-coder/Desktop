inherited FrmManEndereco: TFrmManEndereco
  Caption = 'Manuten'#231#227'o Endere'#231'o'
  ClientHeight = 228
  ClientWidth = 720
  ExplicitWidth = 726
  ExplicitHeight = 257
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 182
    Width = 720
    ExplicitTop = 182
    ExplicitWidth = 720
    inherited btnFechar: TBitBtn
      Left = 587
      ExplicitLeft = 587
    end
    inherited btnCancelar: TBitBtn
      Left = 462
      ExplicitLeft = 462
    end
    inherited btnConfirmar: TBitBtn
      Left = 587
      ExplicitLeft = 587
    end
  end
  inherited pnlDados: TPanel
    Width = 720
    Height = 182
    ExplicitWidth = 720
    ExplicitHeight = 182
    inherited pgcManutencao: TPageControl
      Width = 716
      Height = 178
      ExplicitWidth = 722
      ExplicitHeight = 178
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 708
          Height = 150
          ExplicitWidth = 708
          ExplicitHeight = 150
          object Panel6: TPanel
            Left = 2
            Top = 2
            Width = 704
            Height = 146
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlEndereco'
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            ExplicitLeft = 0
            ExplicitTop = 4
            ExplicitWidth = 710
            object Label33: TLabel
              Left = 10
              Top = 52
              Width = 65
              Height = 13
              Caption = 'Complemento'
              FocusControl = dbedtEND_COMPLEMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label34: TLabel
              Left = 568
              Top = 10
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = dbedtEND_NUMERO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label35: TLabel
              Left = 333
              Top = 52
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = dbedtEND_BAIRRO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label36: TLabel
              Left = 10
              Top = 94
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
            object Label37: TLabel
              Left = 472
              Top = 94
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
            object Label38: TLabel
              Left = 333
              Top = 94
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
            object Label40: TLabel
              Left = 369
              Top = 94
              Width = 79
              Height = 13
              Caption = 'C'#243'digo Municipio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label52: TLabel
              Left = 123
              Top = 10
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label26: TLabel
              Left = 568
              Top = 94
              Width = 25
              Height = 13
              Caption = 'CNPJ'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label1: TLabel
              Left = 10
              Top = 10
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtEND_ENDERECO: TcxDBTextEdit
              Left = 123
              Top = 26
              DataBinding.DataField = 'END_ENDERECO'
              DataBinding.DataSource = DMEndereco.dsTB_ENDERECO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              Width = 439
            end
            object dbedtEND_COMPLEMENTO: TcxDBTextEdit
              Left = 10
              Top = 68
              DataBinding.DataField = 'END_COMPLEMENTO'
              DataBinding.DataSource = DMEndereco.dsTB_ENDERECO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              Width = 317
            end
            object dbedtEND_NUMERO: TcxDBTextEdit
              Left = 568
              Top = 26
              DataBinding.DataField = 'END_NUMERO'
              DataBinding.DataSource = DMEndereco.dsTB_ENDERECO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              Width = 126
            end
            object dbedtEND_BAIRRO: TcxDBTextEdit
              Left = 333
              Top = 68
              DataBinding.DataField = 'END_BAIRRO'
              DataBinding.DataSource = DMEndereco.dsTB_ENDERECO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              Width = 361
            end
            object dbcbbEND_CIDADE: TcxDBLookupComboBox
              Left = 10
              Top = 110
              DataBinding.DataField = 'END_CIDADE'
              DataBinding.DataSource = DMEndereco.dsTB_ENDERECO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'CID_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'CID_NOME'
                end
                item
                  FieldName = 'est_sigla'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMCidade.dsLISTA_CIDADE
              TabOrder = 4
              OnExit = dbcbbEND_CIDADEExit
              Width = 317
            end
            object dbmskEND_CEP: TcxDBMaskEdit
              Left = 472
              Top = 110
              DataBinding.DataField = 'END_CEP'
              DataBinding.DataSource = DMEndereco.dsTB_ENDERECO
              ParentFont = False
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.IncrementalSearch = False
              Properties.EditMask = '00000\-999;0;_'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 90
            end
            object dbmskEND_CNPJ: TcxDBMaskEdit
              Left = 568
              Top = 110
              DataBinding.DataField = 'END_CNPJ'
              DataBinding.DataSource = DMEndereco.dsTB_ENDERECO
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.EditMask = '00\.000\.000/0000-00;0;_'
              Style.TextStyle = []
              TabOrder = 6
              Width = 126
            end
            object dbedtEND_ID: TcxDBTextEdit
              Left = 10
              Top = 26
              DataBinding.DataField = 'END_ID'
              DataBinding.DataSource = DMEndereco.dsTB_ENDERECO
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 107
            end
            object edtUF: TcxTextEdit
              Left = 333
              Top = 110
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 8
              Width = 30
            end
            object edtCodMunicipio: TcxTextEdit
              Left = 369
              Top = 110
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 9
              Width = 96
            end
          end
        end
      end
      object tsAuditoria: TTabSheet
        Caption = 'Auditoria'
        ImageIndex = 1
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 714
        ExplicitHeight = 0
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 708
          Height = 150
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          ExplicitWidth = 723
          ExplicitHeight = 481
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 2
            Width = 704
            Height = 146
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            ExplicitLeft = 5
            ExplicitTop = 5
            ExplicitHeight = 84
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'AUD_SEQUENCIA'
                  Column = cxgrdbclmnCadastroDBTableView1AUD_ACAO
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
              object cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_ACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMAuditoria.ilAuditoria
                Properties.Items = <
                  item
                    Description = 'INCLUS'#195'O'
                    ImageIndex = 0
                    Value = 'I'
                  end
                  item
                    Description = 'ALTERA'#199#195'O'
                    ImageIndex = 1
                    Value = 'A'
                  end
                  item
                    Description = 'EXCLUS'#195'O'
                    ImageIndex = 2
                    Value = 'E'
                  end
                  item
                    Description = 'CANCELAMENTO'
                    ImageIndex = 3
                    Value = 'C'
                  end>
                Properties.ShowDescriptions = False
                Width = 45
              end
              object cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_DT_LANCAMENTO'
                Width = 149
              end
              object cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_USUARIO'
                Width = 82
              end
              object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 320
              end
            end
            object cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO_ITEM
              DataController.DetailKeyFieldNames = 'AUDI_EMPRESA; AUDI_AUDITORIA'
              DataController.KeyFieldNames = 'AUDI_AUDITORIA'
              DataController.MasterKeyFieldNames = 'AUD_EMPRESA; AUD_SEQUENCIA'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              Styles.Content = cxstylCor2
              Styles.ContentEven = cxstylCor1
              object cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_CAMPO_DESC'
                Width = 200
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_ANTIGO'
                Width = 235
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_NOVO'
                Width = 235
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdCadastroDBTableView1
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView2
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 216
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
