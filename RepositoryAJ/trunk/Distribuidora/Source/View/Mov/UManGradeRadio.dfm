inherited frmManGradeRadio: TfrmManGradeRadio
  Caption = 'Grade da Programa'#231#227'o'
  ClientHeight = 635
  ClientWidth = 1502
  ExplicitWidth = 1514
  ExplicitHeight = 673
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 575
    Width = 1502
    inherited btnCancelar: TcxButton
      Left = 1298
      LookAndFeel.SkinName = ''
    end
    inherited btnConfirmar: TcxButton
      Left = 1197
      LookAndFeel.SkinName = ''
    end
    inherited btnFechar: TcxButton
      Left = 1399
      LookAndFeel.SkinName = ''
    end
  end
  inherited pnlDados: TPanel
    Width = 1502
    Height = 575
    inherited pgcManutencao: TPageControl
      Width = 1498
      Height = 571
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1490
        ExplicitHeight = 543
        inherited pnlDadosPrincipais: TPanel
          Width = 1490
          Height = 543
          object pnlTopo: TPanel
            Left = 2
            Top = 2
            Width = 1486
            Height = 151
            Align = alTop
            TabOrder = 0
            ExplicitLeft = 0
            ExplicitTop = 0
            object imgApresentador: TcxDBImage
              Left = 141
              Top = 1
              Align = alLeft
              TabOrder = 0
              ExplicitLeft = 688
              ExplicitTop = 51
              ExplicitHeight = 100
              Height = 149
              Width = 140
            end
            object imgPrograma: TcxDBImage
              Left = 1
              Top = 1
              Align = alLeft
              TabOrder = 1
              ExplicitLeft = 688
              ExplicitTop = 51
              Height = 149
              Width = 140
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
