unit UFrmManNotaFiscalSerieDItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Buttons,
  JvDBControls, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  cxTextEdit, cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  TFrmManNotaFiscalSerieDItem = class(TFrmManPadrao)
    grpDadosItem: TGroupBox;
    lbl9: TLabel;
    lbl8: TLabel;
    lbl7: TLabel;
    lbl1: TLabel;
    lbl13: TLabel;
    lbl10: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtCFII_SEQUENCIAL: TcxDBTextEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtCFII_UNIDADE: TcxDBTextEdit;
    dbedtCFII_QUANTIDADE: TJvDBCalcEdit;
    dbedtCFII_VALOR_UNITARIO: TJvDBCalcEdit;
    dbedtCFII_DESCONTO_ITEM: TJvDBCalcEdit;
    dbedtCFII_VALOR_TOTAL: TJvDBCalcEdit;
    dbedtCFII_TRIBUTACAO: TcxDBTextEdit;
    dbedtPRD_NCM: TJvDBComboEdit;
    btnIncluirNCM: TSpeedButton;
    btnAlterarNCM: TSpeedButton;
    dbedtCFII_VALOR_TOTAL1: TJvDBCalcEdit;
    lbl2: TLabel;
    dbedtNFI_CFOP: TJvDBComboEdit;
    lbl4: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalSerieDItem: TFrmManNotaFiscalSerieDItem;

implementation

uses
  UClassGlobal, UDMNotaSerieD;

{$R *.dfm}

end.
