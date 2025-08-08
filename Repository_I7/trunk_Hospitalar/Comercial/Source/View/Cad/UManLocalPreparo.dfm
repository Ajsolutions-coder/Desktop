inherited FrmManLocalPreparo: TFrmManLocalPreparo
  Caption = 'Manuten'#231#227'o de Local de Preparo'
  ClientHeight = 221
  ClientWidth = 411
  ExplicitWidth = 417
  ExplicitHeight = 250
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 175
    Width = 411
    ExplicitTop = 175
    ExplicitWidth = 411
    inherited btnFechar: TBitBtn
      Left = 279
      ExplicitLeft = 279
    end
    inherited btnCancelar: TBitBtn
      Left = 150
      ExplicitLeft = 150
    end
    inherited btnConfirmar: TBitBtn
      Left = 278
      ExplicitLeft = 278
    end
  end
  inherited pnlDados: TPanel
    Width = 411
    Height = 175
    ExplicitWidth = 411
    ExplicitHeight = 175
    inherited pgcManutencao: TPageControl
      Width = 407
      Height = 171
      ExplicitWidth = 407
      ExplicitHeight = 171
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 399
        ExplicitHeight = 143
        inherited pnlDadosPrincipais: TPanel
          Width = 399
          Height = 143
          ExplicitWidth = 399
          ExplicitHeight = 143
          object Label1: TLabel
            Left = 10
            Top = 5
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
          object Label2: TLabel
            Left = 10
            Top = 47
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtLOC_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl37: TLabel
            Left = 119
            Top = 5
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
          object Label3: TLabel
            Left = 10
            Top = 89
            Width = 54
            Height = 13
            Caption = 'Impressora'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl6: TLabel
            Left = 246
            Top = 5
            Width = 91
            Height = 13
            Caption = 'Modelo Impressora'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtLOC_DESCRICAO: TcxDBTextEdit
            Left = 10
            Top = 63
            DataBinding.DataField = 'LOC_DESCRICAO'
            DataBinding.DataSource = DMLocalPrepraro.dsTB_LOCAL_PREPARO
            Properties.Alignment.Horz = taLeftJustify
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 3
            Width = 377
          end
          object dbedtLOC_ID: TcxDBTextEdit
            Left = 10
            Top = 21
            DataBinding.DataField = 'LOC_ID'
            DataBinding.DataSource = DMLocalPrepraro.dsTB_LOCAL_PREPARO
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
            Width = 103
          end
          object dbcbbLOC_STATUS: TJvDBComboBox
            Left = 119
            Top = 21
            Width = 121
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'LOC_STATUS'
            DataSource = DMLocalPrepraro.dsTB_LOCAL_PREPARO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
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
          object dbedtLOC_IMPRESSORA: TJvDBComboEdit
            Left = 10
            Top = 105
            Width = 377
            Height = 21
            CharCase = ecUpperCase
            DataField = 'LOC_IMPRESSORA'
            DataSource = DMLocalPrepraro.dsTB_LOCAL_PREPARO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageKind = ikEllipsis
            ParentFont = False
            TabOrder = 4
            OnButtonClick = dbedtLOC_IMPRESSORAButtonClick
          end
          object dbcbbLOC_MODELO: TJvDBComboBox
            Left = 246
            Top = 21
            Width = 141
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'LOC_MODELO'
            DataSource = DMLocalPrepraro.dsTB_LOCAL_PREPARO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'TEXTO'
              'EPSON'
              'BEMATECH'
              'DARUMA'
              'ELGIN'
              'DIEBOLD')
            ParentFont = False
            TabOrder = 2
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'ppTexto'
              'ppEscPosEpson'
              'ppEscBematech'
              'ppEscDaruma'
              'ppEscElgin'
              'ppEscDiebold')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 16
    Top = 192
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
