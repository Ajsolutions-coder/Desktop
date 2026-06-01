inherited frmManPesquisaProdutoConfig: TfrmManPesquisaProdutoConfig
  Caption = 'Configura'#231#227'o Pesquisa Item'
  ClientHeight = 305
  ClientWidth = 453
  ExplicitWidth = 469
  ExplicitHeight = 344
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 245
    Width = 453
    ExplicitTop = 172
    ExplicitWidth = 318
    inherited btnCancelar: TcxButton
      Left = 249
      LookAndFeel.SkinName = ''
      ExplicitLeft = 114
    end
    inherited btnConfirmar: TcxButton
      Left = 148
      LookAndFeel.SkinName = ''
      ExplicitLeft = 13
    end
    inherited btnFechar: TcxButton
      Left = 350
      LookAndFeel.SkinName = ''
      ExplicitLeft = 215
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 453
    Height = 245
    ExplicitWidth = 318
    ExplicitHeight = 172
    inherited pgcManutencao: TPageControl
      Width = 449
      Height = 241
      ExplicitWidth = 314
      ExplicitHeight = 168
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 441
        ExplicitHeight = 213
        inherited pnlDadosPrincipais: TPanel
          Width = 441
          Height = 213
          ExplicitWidth = 306
          ExplicitHeight = 140
          object chk1: TcxCheckGroup
            Left = 2
            Top = 2
            Align = alClient
            Caption = '| Marque as op'#231#245'es |'
            ParentFont = False
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = 'Normal'
              end
              item
                Caption = 'Ve'#237'ulos'
              end
              item
                Caption = 'Servi'#231'os'
              end
              item
                Caption = 'Grade'
              end
              item
                Caption = 'Mat'#233'ira Prima'
              end
              item
                Caption = 'Balan'#231'a'
              end
              item
                Caption = 'Produto Acabado'
              end
              item
                Caption = 'Uso e Consumo'
              end
              item
                Caption = 'Restaurante'
              end
              item
                Caption = 'G'#225's/Combust'#237'vel'
              end
              item
                Caption = 'Medicamentos'
              end>
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
            ExplicitLeft = 30
            ExplicitTop = 24
            ExplicitWidth = 185
            ExplicitHeight = 105
            Height = 209
            Width = 437
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 336
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 40
    Top = 328
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 328
    PixelsPerInch = 96
  end
end
