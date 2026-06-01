inherited frmManRecebimentoConf: TfrmManRecebimentoConf
  Caption = 'Configura'#231#227'o de Recebimento'
  ClientHeight = 243
  ClientWidth = 745
  ExplicitWidth = 761
  ExplicitHeight = 282
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 183
    Width = 745
    ExplicitTop = 265
    ExplicitWidth = 745
    inherited btnCancelar: TcxButton
      Left = 440
      LookAndFeel.SkinName = ''
      ExplicitLeft = 440
    end
    inherited btnConfirmar: TcxButton
      Left = 541
      LookAndFeel.SkinName = ''
      ExplicitLeft = 541
    end
    inherited btnFechar: TcxButton
      Left = 642
      LookAndFeel.SkinName = ''
      ExplicitLeft = 642
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 745
    Height = 183
    ExplicitWidth = 745
    ExplicitHeight = 265
    inherited pgcManutencao: TPageControl
      Width = 741
      Height = 179
      ExplicitWidth = 741
      ExplicitHeight = 261
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 733
        ExplicitHeight = 151
        inherited pnlDadosPrincipais: TPanel
          Width = 733
          Height = 151
          ExplicitWidth = 733
          ExplicitHeight = 233
          object Panel4: TPanel
            Left = 2
            Top = 2
            Width = 729
            Height = 147
            Align = alClient
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBackground = False
            TabOrder = 0
            ExplicitHeight = 229
            object pnlInfProduto: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 4
              Width = 715
              Height = 139
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alClient
              Caption = '| Configura'#231#227'o grupo da grid |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitTop = 87
              ExplicitHeight = 138
              object grp1: TGroupBox
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 287
                Height = 116
                Align = alLeft
                Caption = '| Quebra |'
                TabOrder = 0
                ExplicitHeight = 115
                object Label2: TLabel
                  Left = 10
                  Top = 20
                  Width = 59
                  Height = 13
                  Caption = 'Quebrar por'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label7: TLabel
                  Left = 10
                  Top = 68
                  Width = 72
                  Height = 13
                  Caption = 'Grid expandida'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbcbbRCO_QUEBRAR: TJvDBComboBox
                  Left = 10
                  Top = 36
                  Width = 263
                  Height = 21
                  Style = csOwnerDrawFixed
                  DataField = 'RCO_QUEBRAR'
                  DataSource = DMRecebimento.dsRECEBIMENTO_CONFIG
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  Items.Strings = (
                    'PADRAO'
                    'CLIENTE'
                    'DATA EMISSAO'
                    'DATA VENCIMENTO')
                  ParentFont = False
                  TabOrder = 0
                  UpdateFieldImmediatelly = True
                  Values.Strings = (
                    '0'
                    '1'
                    '2'
                    '3')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                end
                object dbcbbRCO_EXPANDIR: TJvDBComboBox
                  Left = 10
                  Top = 84
                  Width = 91
                  Height = 21
                  Style = csOwnerDrawFixed
                  DataField = 'RCO_EXPANDIR'
                  DataSource = DMRecebimento.dsRECEBIMENTO_CONFIG
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  Items.Strings = (
                    'SIM'
                    'NAO')
                  ParentFont = False
                  TabOrder = 1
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
              end
              object grp2: TGroupBox
                AlignWithMargins = True
                Left = 298
                Top = 18
                Width = 412
                Height = 116
                Align = alClient
                Caption = '| Cores |'
                TabOrder = 1
                ExplicitHeight = 115
                object Label1: TLabel
                  Left = 10
                  Top = 20
                  Width = 115
                  Height = 13
                  Caption = 'Cor do fundo da quebra'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label3: TLabel
                  Left = 10
                  Top = 68
                  Width = 115
                  Height = 13
                  Caption = 'Cor da Fonte da quebra'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label4: TLabel
                  Left = 207
                  Top = 20
                  Width = 124
                  Height = 13
                  Caption = 'Cor do fonte de destaque'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object cxDBColorComboBox2: TcxDBColorComboBox
                  Left = 10
                  Top = 36
                  DataBinding.DataField = 'RCO_FUNDO_QUEBRA_COR'
                  DataBinding.DataSource = DMRecebimento.dsRECEBIMENTO_CONFIG
                  Properties.AllowSelectColor = True
                  Properties.ColorDialogShowFull = True
                  Properties.CustomColors = <>
                  Properties.DropDownListStyle = lsEditList
                  Properties.ImmediatePost = True
                  TabOrder = 0
                  Width = 191
                end
                object cxDBColorComboBox1: TcxDBColorComboBox
                  Left = 10
                  Top = 84
                  DataBinding.DataField = 'RCO_FONTE_QUEBRA_COR'
                  DataBinding.DataSource = DMRecebimento.dsRECEBIMENTO_CONFIG
                  Properties.AllowSelectColor = True
                  Properties.ColorDialogShowFull = True
                  Properties.CustomColors = <>
                  Properties.DropDownListStyle = lsEditList
                  Properties.ImmediatePost = True
                  TabOrder = 1
                  Width = 191
                end
                object cxDBColorComboBox3: TcxDBColorComboBox
                  Left = 207
                  Top = 36
                  DataBinding.DataField = 'RCO_FONTE_DESTAQUE_COR'
                  DataBinding.DataSource = DMRecebimento.dsRECEBIMENTO_CONFIG
                  Properties.AllowSelectColor = True
                  Properties.ColorDialogShowFull = True
                  Properties.CustomColors = <>
                  Properties.DropDownListStyle = lsEditList
                  Properties.ImmediatePost = True
                  TabOrder = 2
                  Width = 191
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 432
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 280
    Top = 408
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 352
    Top = 408
    PixelsPerInch = 96
  end
  object dlgOpenPicPicture: TOpenPictureDialog
    Filter = 'All (*.fr3)|*.fr3'
    Left = 466
    Top = 434
  end
end
