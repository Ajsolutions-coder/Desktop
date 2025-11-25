unit UFtrRecepcaoPedidoCompra;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,











  cxEdit,
  JvCombobox,
  cxTextEdit, Vcl.Mask, JvToolEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, JvExMask, JvExStdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons;

type
  TFrmFtrRecepcaoPedidoCompra = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    grpDataRecebimento: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtRecInicial: TJvDateEdit;
    edtRecFinal: TJvDateEdit;
    cbbStatus: TJvComboBox;
    grpCodPedido: TGroupBox;
    edtCodigo: TcxTextEdit;
    pnl2: TPanel;
    grpDestino: TGroupBox;
    cbbDestino: TJvComboBox;
    grpFornecedor: TGroupBox;
    edtCodFornecedor: TJvComboEdit;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbbDestinoChange(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodFornecedorButtonClick(Sender: TObject);
    procedure edtCodFornecedorExit(Sender: TObject);
    procedure edtCodFornecedorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure AjustarControleTela();
    procedure CarregarDadosFornecedor;
  public
    { Public declarations }
  end;

var
  FrmFtrRecepcaoPedidoCompra: TFrmFtrRecepcaoPedidoCompra;
  vPedido, vStatus, vDestino, vFornecedor: string;
  vRecInicial, vRecFinal: TDate;

implementation

{$R *.dfm}

uses UntPesquisar, UDMFornecedor, UClassFornecedor, UClassRecepcaoPedidoCompra,
  UClassGlobal;

procedure TFrmFtrRecepcaoPedidoCompra.AjustarControleTela;
begin
  if (cbbDestino.ItemIndex = 3) then
  begin
    grpFornecedor.Enabled := True;
  end
  else
  begin
    grpFornecedor.Enabled := False;
    edtCodFornecedor.Clear;
    edtFor_Nome_RazaoSocial.Clear;
  end;
end;

procedure TFrmFtrRecepcaoPedidoCompra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrRecepcaoPedidoCompra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vRecFinal < vRecInicial) then
    begin
      edtRecFinal.SetFocus;
      raise Exception.Create('Data Recebimento Final não pode ser menor que a Data Recebimento Inicial - VERIFIQUE!!!');
    end;
    UClassRecepcaoPedidoCompra.FiltrarQueryRecepcaoPedidoCompra(vStatus, vPedido, vDestino, vFornecedor, vRecInicial, vRecFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrRecepcaoPedidoCompra.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (edtCodFornecedor.Text = EmptyStr) then
  begin
    edtFor_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtCodFornecedor.Text));
  try
    edtFor_Nome_RazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtCodFornecedor.Clear;
      edtFor_Nome_RazaoSocial.Clear;
      edtCodFornecedor.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmFtrRecepcaoPedidoCompra.cbbDestinoChange(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
end;

procedure TFrmFtrRecepcaoPedidoCompra.edtCodFornecedorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 840, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodFornecedor.Text := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsString;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrRecepcaoPedidoCompra.edtCodFornecedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrRecepcaoPedidoCompra.edtCodFornecedorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
 // if (Key = VK_RETURN) and (edtCodFornecedor.text = EmptyStr) then
 //   edtCodFornecedorButtonClick(self);
end;

procedure TFrmFtrRecepcaoPedidoCompra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFornecedor.FecharQueryPesquisa;
end;

procedure TFrmFtrRecepcaoPedidoCompra.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vStatus          := EmptyStr;
  vPedido          := EmptyStr;
  vDestino         := EmptyStr;
  vFornecedor      := EmptyStr;

  vRecInicial      := 0;
  vRecFinal        := 0;

  edtRecInicial.SetFocus;
  // Abrir Query Pesquisa Fornecedor para Lookup
  UClassFornecedor.AbrirQueryPesquisa;

  AjustarControleTela;
end;

procedure TFrmFtrRecepcaoPedidoCompra.PreencherFiltros;
begin
  vPedido := Trim(edtCodigo.Text);

  case (cbbStatus.ItemIndex) of
    0: vStatus := EmptyStr;
    1: vStatus := 'D';
    2: vStatus := 'E';
    3: vStatus := 'P';
    4: vStatus := 'R';
    5: vStatus := 'C';
  end;

  case (cbbDestino.ItemIndex) of
    0: vDestino := EmptyStr;
    1: vDestino := 'MAT';
    2: vDestino := 'FIL';
    3: vDestino := 'FOR';
  end;

  if (edtCodFornecedor.Text <> EmptyStr) then
    vFornecedor   := edtCodFornecedor.Text
  else
    vFornecedor   := EmptyStr;

  vRecInicial     := edtRecInicial.Date;
  vRecFinal       := edtRecFinal.Date;
end;

end.
