unit UFrmManNotaFiscalSerieD;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxTextEdit,
  cxContainer, cxCurrencyEdit, cxDBEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  JvToolEdit, JvBaseEdits, JvDBControls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfrmManNotaFiscalSerieD = class(TFrmManPadrao)
    pnlGrade: TPanel;
    cxgrdGrade: TcxGrid;
    cxgrdbtblvwCores: TcxGridDBTableView;
    cxgrdlvl3: TcxGridLevel;
    pnl9: TPanel;
    btnIncluirGrade: TBitBtn;
    btnAlterarGrade: TBitBtn;
    btnExcluirGrade: TBitBtn;
    btnVisualizarGrade: TBitBtn;
    pnl8: TPanel;
    lbl47: TLabel;
    dbedtNFC_ID: TcxDBTextEdit;
    pnlTotais: TPanel;
    grpTotalizadores: TGroupBox;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    cxdbcrncydtNF_VALOR_TOTAL: TcxDBCurrencyEdit;
    cxdbcrncydtFC_TOTAL_PRODUTOS: TcxDBCurrencyEdit;
    cxdbcrncydtNF_VALOR_DESCONTO: TcxDBCurrencyEdit;
    cxdbcrncydtFC_BC_ICMS: TcxDBCurrencyEdit;
    cxdbcrncydtFC_VALOR_ICMS: TcxDBCurrencyEdit;
    dbedtNFC_NUMERO: TcxDBTextEdit;
    dbcbbNFC_SITUACAO: TJvDBComboBox;
    lbl37: TLabel;
    lbl1: TLabel;
    dbedtNFC_DT_VENDA: TJvDBDateEdit;
    lbl2: TLabel;
    dbedtNFC_USUARIO: TcxDBTextEdit;
    lbl4: TLabel;
    edtUsuario: TcxTextEdit;
    lblUsuario: TLabel;
    cxgrdbtblvwCoresNFCI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_TRIBUTACAO: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_ALIQUOTA: TcxGridDBColumn;
    cxgrdbtblvwCoresNFCI_ICMS_VALOR: TcxGridDBColumn;
    cxgrdbtblvwCoresPRD_DESCRICAO: TcxGridDBColumn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManNotaFiscalSerieD: TfrmManNotaFiscalSerieD;

implementation

uses
  UDMNotaSerieD;

{$R *.dfm}

end.
