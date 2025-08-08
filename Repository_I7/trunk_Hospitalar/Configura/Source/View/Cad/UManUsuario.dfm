inherited frmManUsuario: TfrmManUsuario
  Caption = 'Manuten'#231#227'o de Usu'#225'rio'
  ClientHeight = 387
  ClientWidth = 687
  ExplicitWidth = 693
  ExplicitHeight = 416
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 341
    Width = 687
    ExplicitTop = 341
    ExplicitWidth = 687
    inherited btnFechar: TBitBtn
      Left = 553
      ExplicitLeft = 553
    end
    inherited btnCancelar: TBitBtn
      Left = 431
      ExplicitLeft = 431
    end
    inherited btnConfirmar: TBitBtn
      Left = 553
      ExplicitLeft = 553
    end
  end
  inherited pnlDados: TPanel
    Width = 687
    Height = 341
    ExplicitWidth = 687
    ExplicitHeight = 341
    inherited pgcManutencao: TPageControl
      Width = 683
      Height = 337
      ParentFont = False
      ExplicitWidth = 683
      ExplicitHeight = 337
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 675
        ExplicitHeight = 309
        inherited pnlDadosPrincipais: TPanel
          Width = 675
          Height = 309
          ExplicitWidth = 675
          ExplicitHeight = 309
          object Label1: TLabel
            Left = 17
            Top = 18
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
          end
          object Label2: TLabel
            Left = 17
            Top = 60
            Width = 27
            Height = 13
            Caption = 'Nome'
            FocusControl = dbedtUSU_NOME
          end
          object Label3: TLabel
            Left = 17
            Top = 102
            Width = 25
            Height = 13
            Caption = 'Login'
            FocusControl = dbedtUSU_LOGIN
          end
          object Label4: TLabel
            Left = 17
            Top = 144
            Width = 30
            Height = 13
            Caption = 'Senha'
            FocusControl = dbedtUSU_SENHA
          end
          object Label5: TLabel
            Left = 17
            Top = 186
            Width = 24
            Height = 13
            Caption = 'Perfil'
          end
          object dbedtUSU_NOME: TcxDBTextEdit
            Left = 17
            Top = 76
            DataBinding.DataField = 'USU_NOME'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 513
          end
          object dbedtUSU_LOGIN: TcxDBTextEdit
            Left = 17
            Top = 118
            DataBinding.DataField = 'USU_LOGIN'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 2
            Width = 192
          end
          object dbedtUSU_SENHA: TcxDBTextEdit
            Left = 17
            Top = 160
            DataBinding.DataField = 'USU_SENHA'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.EchoMode = eemPassword
            Properties.OEMConvert = True
            Properties.PasswordChar = '*'
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 3
            Width = 192
          end
          object cxDBTextEdit4: TcxDBTextEdit
            Left = 17
            Top = 35
            DataBinding.DataField = 'USU_ID'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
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
            Width = 121
          end
          object dbcbbUSU_PERFIL: TcxDBLookupComboBox
            Left = 17
            Top = 202
            DataBinding.DataField = 'USU_PERFIL'
            DataBinding.DataSource = DMUsuario.dsTB_USUARIO
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'UPL_ID'
            Properties.ListColumns = <
              item
                FieldName = 'UPL_DESCRICAO'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = DMUsuarioPerfil.dsTB_USU_PERFIL_PESQUISA
            TabOrder = 4
            Width = 513
          end
        end
      end
      object tsPermissoes: TTabSheet
        Caption = 'Permiss'#245'es'
        ImageIndex = 1
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object pnlControlePermissoes: TPanel
          Left = 0
          Top = 0
          Width = 675
          Height = 37
          Align = alTop
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlControlePermissoes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object btnIncluir: TBitBtn
            Left = 15
            Top = 6
            Width = 75
            Height = 25
            Caption = 'Incluir [F2]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            OnClick = btnIncluirClick
          end
          object btnAlterar: TBitBtn
            Left = 102
            Top = 6
            Width = 75
            Height = 25
            Caption = 'Alterar [F3]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            OnClick = btnAlterarClick
          end
          object btnExcluir: TBitBtn
            Left = 187
            Top = 6
            Width = 75
            Height = 25
            Caption = 'Excluir [F10]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            OnClick = btnExcluirClick
          end
        end
        object cxgrdPermissoes: TcxGrid
          Left = 0
          Top = 37
          Width = 675
          Height = 272
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object GridAcessoDBTableView: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = DMUsuario.dsLISTA_USU_PERMISSOES
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            FilterRow.InfoText = 'Digite aqui para pesquisar'
            FilterRow.Visible = True
            FilterRow.ApplyChanges = fracDelayed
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
            object GridAcessoDBTableViewEMP_FANTASIA: TcxGridDBColumn
              DataBinding.FieldName = 'EMP_FANTASIA'
              Visible = False
              GroupIndex = 0
            end
            object GridAcessoDBTableViewUPER_FORMULARIO: TcxGridDBColumn
              DataBinding.FieldName = 'UPER_FORMULARIO'
              Width = 60
            end
            object GridAcessoDBTableViewFORM_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'FORM_DESCRICAO'
              Width = 376
            end
            object GridAcessoDBTableViewUPER_INCLUIR: TcxGridDBColumn
              DataBinding.FieldName = 'UPER_INCLUIR'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Width = 44
            end
            object GridAcessoDBTableViewUPER_ALTERAR: TcxGridDBColumn
              DataBinding.FieldName = 'UPER_ALTERAR'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Width = 43
            end
            object GridAcessoDBTableViewUPER_EXCLUIR: TcxGridDBColumn
              DataBinding.FieldName = 'UPER_EXCLUIR'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Width = 40
            end
            object GridAcessoDBTableViewUPER_CANCELAR: TcxGridDBColumn
              DataBinding.FieldName = 'UPER_CANCELAR'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Width = 48
            end
          end
          object cxgrdbtblvwAcessoDBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DetailKeyFieldNames = 'ACESSO_USU'
            DataController.MasterKeyFieldNames = 'USU_ID'
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsView.NoDataToDisplayInfoText = 'N'#225'o h'#225' registros a serem mostrados'
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object cxgrdbclmnAcessoDBTableView1FLkpEmpresa: TcxGridDBColumn
              DataBinding.FieldName = 'FLkpEmpresa'
              Visible = False
              GroupIndex = 0
            end
            object cxgrdbclmnAcessoDBTableView1ACESSO_FORM: TcxGridDBColumn
              DataBinding.FieldName = 'ACESSO_FORM'
            end
            object cxgrdbclmnAcessoDBTableView1FLkpForm: TcxGridDBColumn
              DataBinding.FieldName = 'FLkpForm'
            end
            object cxgrdbclmnAcessoDBTableView1ACESSO_INCLUIR: TcxGridDBColumn
              DataBinding.FieldName = 'ACESSO_INCLUIR'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.ValueChecked = 'V'
              Properties.ValueUnchecked = 'F'
            end
            object cxgrdbclmnAcessoDBTableView1ACESSO_EXCLUIR: TcxGridDBColumn
              DataBinding.FieldName = 'ACESSO_EXCLUIR'
              PropertiesClassName = 'TcxCheckBoxProperties'
            end
            object cxgrdbclmnAcessoDBTableView1ACESSO_ALTERAR: TcxGridDBColumn
              DataBinding.FieldName = 'ACESSO_ALTERAR'
              PropertiesClassName = 'TcxCheckBoxProperties'
            end
          end
          object cxgrdbtblvwAcessoDBTableView2: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DetailKeyFieldNames = 'ACE_USU'
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ACE_EMPRESA'
            DataController.MasterKeyFieldNames = 'USU_ID'
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            FilterRow.ApplyChanges = fracDelayed
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object cxgrdbclmnAcessoDBTableView2FLkpEmpresa: TcxGridDBColumn
              DataBinding.FieldName = 'FLkpEmpresa'
              Visible = False
              GroupIndex = 0
            end
            object cxgrdbclmnAcessoDBTableView2ACESSO_FORM: TcxGridDBColumn
              DataBinding.FieldName = 'ACE_FORM'
            end
            object cxgrdbclmnAcessoDBTableView2FLkpForm: TcxGridDBColumn
              DataBinding.FieldName = 'FLkpForm'
            end
            object cxgrdbclmnAcessoDBTableView2ACESSO_INCLUIR: TcxGridDBColumn
              DataBinding.FieldName = 'ACE_INCLUIR'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.ValueChecked = 'V'
              Properties.ValueUnchecked = 'F'
            end
            object cxgrdbclmnAcessoDBTableView2ACESSO_EXCLUIR: TcxGridDBColumn
              DataBinding.FieldName = 'ACE_EXCLUIR'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.ValueChecked = 'V'
              Properties.ValueUnchecked = 'F'
            end
            object cxgrdbclmnAcessoDBTableView2ACESSO_ALTERAR: TcxGridDBColumn
              DataBinding.FieldName = 'ACE_ALTERAR'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.ValueChecked = 'V'
              Properties.ValueUnchecked = 'F'
            end
          end
          object GridAcessoLevel: TcxGridLevel
            GridView = GridAcessoDBTableView
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 360
    Top = 336
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 248
    Top = 352
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
