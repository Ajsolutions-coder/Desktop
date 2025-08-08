unit URelContrato;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.DBCtrls, ACBrEnterTab,
  Vcl.DBGrids, JvBaseEdits, ACBrBase, Vcl.Grids, JvExMask, JvToolEdit, Vcl.Mask,
  Data.DB, Vcl.ExtCtrls;

type
  TfrmContratoCompraVenda = class(TForm)
    Label1: TLabel;
    grpCliente: TGroupBox;
    dbedtCliente: TDBEdit;
    Label5: TLabel;
    dbedtEndedreco: TDBEdit;
    Label8: TLabel;
    dbedtCNPJ: TDBEdit;
    Label6: TLabel;
    dbedtRG: TDBEdit;
    Label7: TLabel;
    Label9: TLabel;
    dbedtComplemento: TDBEdit;
    Label10: TLabel;
    dbedtBairro: TDBEdit;
    Label11: TLabel;
    dbedtCidade: TDBEdit;
    Label12: TLabel;
    dbedtCEP: TDBEdit;
    Label13: TLabel;
    dbedtUF: TDBEdit;
    grpNF: TGroupBox;
    Label3: TLabel;
    dbedtDataSaida: TDBEdit;
    Label4: TLabel;
    dbedtDataEmissao: TDBEdit;
    Label14: TLabel;
    dbedtTotalNota: TDBEdit;
    edtNumNfe: TEdit;
    btnOK: TBitBtn;
    Label15: TLabel;
    GroupBox1: TGroupBox;
    btnImprimir: TBitBtn;
    ACBrEnterTab1: TACBrEnterTab;
    dbgrdProduto: TDBGrid;
    GroupBox2: TGroupBox;
    DBGrid1: TDBGrid;
    btnImprimirTermoGarantia: TBitBtn;
    GroupBox3: TGroupBox;
    DBGrid2: TDBGrid;
    lbl1: TLabel;
    edtMesesGarantia: TJvCalcEdit;
    procedure btnOKClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnImprimirTermoGarantiaClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmContratoCompraVenda: TfrmContratoCompraVenda;

implementation

{$R *.dfm}

uses UClassContrato, UClassGlobal;

procedure TfrmContratoCompraVenda.btnImprimirClick(Sender: TObject);
begin
  try
    UClassContrato.PreencheContrato;
  except
    on E : Exception do
    begin
      MessageDlg('Erro ao preencher contrato:' + E.Message, mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmContratoCompraVenda.btnImprimirTermoGarantiaClick(Sender: TObject);
begin
  try
    if not(edtMesesGarantia.Value > 0) then
    begin
      MessageDlg('Para emitir Termo é necessário informar os Meses de Garantia - Verifique!', mtWarning, [mbOK], 0);
      edtMesesGarantia.SetFocus;
      Exit;
    end;
    //UClassContrato.GerarTermoGarantia(edtMesesGarantia.AsInteger);
  except
    on E : Exception do
    begin
      MessageDlg('Erro ao gerar termo de garantia' + E.Message, mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmContratoCompraVenda.btnOKClick(Sender: TObject);
var
  NumNFe : TParametro;
begin
  NumNFe.pInteger01 := StrToInt(edtNumNfe.Text);

  UClassContrato.AbrirQueryNOTA_FISCAL(NumNFe);
  UClassContrato.AbrirQueryITEM_NOTA_FISCAL(NumNFe);
  UClassContrato.AbrirQueryCHEQUE(NumNFe);
  UClassContrato.AbrirQueryRECEBIMENTO(NumNFe);
end;

procedure TfrmContratoCompraVenda.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  UClassContrato.FecharQuerys;
end;

procedure TfrmContratoCompraVenda.FormShow(Sender: TObject);
begin
  edtNumNfe.Clear;
  edtNumNfe.SetFocus;
end;

end.
