unit URelVendas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, RDprint, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmRelVendas = class(TFrmRelPadrao)
    pnlFiltro1: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipoData: TGroupBox;
    cbbTipodata: TJvComboBox;
    pnlFiltro2: TPanel;
    grpCliente: TGroupBox;
    edtNomeCliente: TEdit;
    edtCodigoCliente: TJvComboEdit;
    pnlFiltro3: TPanel;
    pnl1: TPanel;
    grp2: TGroupBox;
    edtNomeVendedor: TEdit;
    edtCodigoVendedor: TJvComboEdit;
    grp1: TGroupBox;
    edtDescricaoFormaPgto: TEdit;
    edtCodigoFormaPgto: TJvComboEdit;
    grpLocal: TGroupBox;
    cbbLocal: TJvComboBox;
    grpTipoVenda: TGroupBox;
    cbbTipoVenda: TJvComboBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure cbbTipodataChange(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoFormaPgtoExit(Sender: TObject);
    procedure edtCodigoFormaPgtoButtonClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
  private
    { Private declarations }
    procedure GerarRelatorio;
    procedure PreencherFiltros;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosFormaPgto;
    procedure CarregarDadosCliente;
  public
    { Public declarations }
  end;

var
  frmRelVendas: TfrmRelVendas;
  vTipoData, vStatus, vLocal, vEspecial: string;
  vDataInicial, vDataFinal: TDate;
  vFormaPgto, vVendedor, vCliente: Integer;

implementation

{$R *.dfm}

uses UDMPDV, UClassGlobal, UClassPDV, UClassVendedor, UDMVendedor, UntPesquisar,
  UClassFormaPagto, UDMFormaPagto, UClassCliente, UDMCliente;

procedure TfrmRelVendas.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    //Preencher as variaveis
    PreencherFiltros;
    if (vDataFinal < vDataInicial) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
      end;
    try
      //Gerar Relatório
      GerarRelatorio;
    finally
      UClassPDV.FecharQueryRelatorioVendas
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendas.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmRelVendas.CarregarDadosFormaPgto;
var
  vFormaPgto: TFormaPagto;
begin
  if (edtCodigoFormaPgto.Text = EmptyStr) then
  begin
    edtDescricaoFormaPgto.Clear;
    Exit;
  end;
  vFormaPgto := UClassFormaPagto.RetornarDadosFormaPagto(StrToInt(edtCodigoFormaPgto.Text));
  try
    edtCodigoFormaPgto.Text := IntToStr(vFormaPgto.FpgId);
    edtDescricaoFormaPgto.Text := vFormaPgto.FpgDescricao;
  finally
    FreeAndNil(vFormaPgto);
  end;
end;

procedure TfrmRelVendas.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtCodigoVendedor.Text = EmptyStr) then
  begin
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmRelVendas.cbbTipodataChange(Sender: TObject);
begin
  inherited;
  if (cbbTipodata.Text = 'FATURAMENTO') then
    grpStatus.Enabled := False
  else
    grpStatus.Enabled := True;
end;

procedure TfrmRelVendas.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendas.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  CarregarDadosCliente;
end;

procedure TfrmRelVendas.edtCodigoFormaPgtoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma de Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFormaPgto.Text := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsString;
        CarregarDadosFormaPgto;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoFormaPgto.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendas.edtCodigoFormaPgtoExit(Sender: TObject);
begin
  inherited;
  CarregarDadosFormaPgto;
end;

procedure TfrmRelVendas.edtCodigoVendedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendas.edtCodigoVendedorExit(Sender: TObject);
begin
  inherited;
  CarregarDadosVendedor;
end;

procedure TfrmRelVendas.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TfrmRelVendas.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := getNow;
  edtDataFinal.Date := getNow;
  tsConfRDPrint.TabVisible := False;
  cbbTipodata.SetFocus;
end;

procedure TfrmRelVendas.GerarRelatorio;
begin
  try
  //Abrir Query Filtrando
    AbrirQueryRelatorioVendas(vTipoData, vStatus, vLocal, vEspecial, vDataInicial, vDataFinal, vFormaPgto, vVendedor, vCliente);

    if (DMPDV.fdqryRELATORIO_VENDAS.RecordCount > 0) then
    begin
      //Filtro as visitas
      UClassPDV.FiltrarVisitasVendedor(vTipoData, vStatus, vLocal, vEspecial, vDataInicial, vDataFinal, vFormaPgto, vVendedor, vCliente);

      DMPDV.frxrprtRELATORIO_VENDAS.variables['vTituloRelatorio'] := QuotedStr('Listagem de vendas');
      DMPDV.frxrprtRELATORIO_VENDAS.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
      DMPDV.frxrprtRELATORIO_VENDAS.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMPDV.frxrprtRELATORIO_VENDAS.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMPDV.frxrprtRELATORIO_VENDAS.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                     '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                     '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      if (cbbTipodata.Text = 'FATURAMENTO') then
        DMPDV.frxrprtRELATORIO_VENDAS.variables['vTituloEmissao']   := QuotedStr('Faturamento')
      else
        DMPDV.frxrprtRELATORIO_VENDAS.variables['vTituloEmissao']   := QuotedStr('Dt Emissão');

      DMPDV.frxrprtRELATORIO_VENDAS.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelVendas.PreencherFiltros;
begin

  vTipoData := '';
  vStatus := '';
  vLocal := '';
  vEspecial := '';
  vCliente := 0;
  vVendedor := 0;
  vFormaPgto := 0;

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  //Tipo da data se é faturamento ou emissao
  if (cbbTipodata.Text = 'FATURAMENTO') then
    vTipoData := 'F'
  else
    vTipoData := 'E';

  //Status da venda se é aberto ou faturado
  if ((cbbStatus.Text <> EmptyStr) And (cbbStatus.Text <> 'TODOS')) then
    if (cbbStatus.Text = 'ABERTO') then
      vStatus := 'A'
    else
      vStatus := 'F';

  //Especide da venda se é Loja ou tablet
  if ((cbbLocal.Text <> EmptyStr) And (cbbLocal.Text <> 'TODOS')) then
    if (cbbLocal.Text = 'LOJA') then
      vLocal := 'L'
    else
      vLocal := 'T';

  //Tipo da venda se é Normal ou especial
  if ((cbbTipoVenda.Text <> EmptyStr) And (cbbTipoVenda.Text <> 'TODOS')) then
    if (cbbTipoVenda.Text = 'NORMAL') then
      vEspecial := 'N'
    else
      vEspecial := 'S';

  //Pego código do cliente
  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente := StrToInt(edtCodigoCliente.Text)
  else
    vCliente := 0;

  //Pego código do vendedor
  if (edtCodigoVendedor.Text <> EmptyStr) then
    vVendedor := StrToInt(edtCodigoVendedor.Text)
  else
    vVendedor := 0;

  //Pego código da forma de pagamento
  if (edtCodigoFormaPgto.Text <> EmptyStr) then
    vFormaPgto := StrToInt(edtCodigoFormaPgto.Text)
  else
    vFormaPgto := 0;

end;

end.
