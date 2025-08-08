unit UManAlteraVendedorCliente;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  cxContainer,











  cxDBLookupComboBox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons;

type
  TfrmManAlteraVendedorCliente = class(TFrmManPadrao)
    pnlLocal: TPanel;
    pnlVendedor: TPanel;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    grpVendedor: TGroupBox;
    cbbVendedor: TcxLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManAlteraVendedorCliente: TfrmManAlteraVendedorCliente;

implementation

{$R *.dfm}

uses UDMCidade, UDMCliente, UDMVendedor, UClassCidade, UClassVendedor,
  UClassCliente, UClassGlobal;

procedure TfrmManAlteraVendedorCliente.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManAlteraVendedorCliente.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCliente.AtualizarVendedorClientes(DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger, DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger);
    MessageDlg('Vendedor alterado com sucesso.', mtInformation, [mbOK], 0);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManAlteraVendedorCliente.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Fechar Query Pesquisa cidade para Lookup
  UClassCidade.FecharQueryLista;
  // Fechar Query Pesquisa vendedor para Lookup
  UClassVendedor.FecharQueryPesquisa;
end;

procedure TfrmManAlteraVendedorCliente.FormShow(Sender: TObject);
begin
  inherited;
  cbbCidade.SetFocus;
  // Abrir Query Pesquisa cidade para Lookup
  UClassCidade.AbrirQueryLista;
  // Abrir Query Pesquisa vendedor para Lookup
  UClassVendedor.AbrirQueryPesquisa;
end;

end.

