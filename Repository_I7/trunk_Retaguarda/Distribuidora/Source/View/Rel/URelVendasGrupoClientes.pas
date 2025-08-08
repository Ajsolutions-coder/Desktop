unit URelVendasGrupoClientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils,
  dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmRelVendasGrupoClientes = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl2: TPanel;
    grpGrupoCliente: TGroupBox;
    edtCodigoGrupoCliente: TJvComboEdit;
    edtGrupoCliente: TcxTextEdit;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoGrupoClienteButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoGrupoClienteExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
    procedure CarregarDadosCliente;
    procedure CarregarClienteGrupo;
  public
    { Public declarations }
  end;

var
  frmRelVendasGrupoClientes: TfrmRelVendasGrupoClientes;
  vFiltro, vGrupoCliente, vCliente: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UntPesquisar, UClassGlobal, UDMClienteGrupo, UClassClienteGrupo,
  UDMCliente, UClassCliente, UDMPedidoVenda, UClassPedidoVenda;

procedure TfrmRelVendasGrupoClientes.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    //Preencher as variaveis
    PreencherFiltros;
    if (edtCodigoGrupoCliente.Text = EmptyStr) then
    begin
       edtCodigoGrupoCliente.SetFocus;
       raise Exception.Create('Grupo de Cliente não pode vazio - VERIFIQUE!!!');
    end;
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    try
      //Gerar Relatório
      //Abrir Query Filtrando
      UclassPedidoVenda.AbrirQueryRelatorioVendaGrupoCliente(vCliente, vGrupoCliente, vDataInicial, vDataFinal);
      GerarRelatorio;
    finally
      UClassPedidoVenda.FecharQueryRelatorioVendaGrupoCliente;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasGrupoClientes.CarregarClienteGrupo;
var
  vClienteGrupo: TClienteGrupo;
begin
  if (edtCodigoGrupoCliente.Text = EmptyStr) then
  begin
    edtGrupoCliente.Clear;
    Exit;
  end;
  vClienteGrupo := UClassClienteGrupo.RetornaDadosGrupoCliente(StrToInt(edtCodigoGrupoCliente.Text));
  try
    if (vClienteGrupo.CGruId = 0) then
    begin
      edtGrupoCliente.Clear;
      edtCodigoGrupoCliente.Clear;
      edtCodigoGrupoCliente.SetFocus;
      raise Exception.Create('Grupo do Clilente informado não existe.');
    end;
    edtGrupoCliente.Text := vClienteGrupo.CGruDescricao;
  finally
    FreeAndNil(vClienteGrupo);
  end;
end;

procedure TfrmRelVendasGrupoClientes.CarregarDadosCliente;
begin

end;

procedure TfrmRelVendasGrupoClientes.edtCodigoClienteButtonClick(Sender: TObject);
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

procedure TfrmRelVendasGrupoClientes.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasGrupoClientes.edtCodigoGrupoClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoGrupoCliente.Text := DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPOCLIG_ID.AsString;
        CarregarClienteGrupo;
        edtCodigoCliente.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasGrupoClientes.edtCodigoGrupoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarClienteGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasGrupoClientes.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TfrmRelVendasGrupoClientes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassClienteGrupo.FecharQueryLista;
end;

procedure TfrmRelVendasGrupoClientes.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  tsConfRDPrint.TabVisible := False;
  edtDataInicial.SetFocus;
  UClassClienteGrupo.AbrirQueryLista;
end;

procedure TfrmRelVendasGrupoClientes.GerarRelatorio;
begin
  try
    if (DMPedidoVenda.fdqryREL_GRUPO_CLIENTE.RecordCount > 0) then
    begin
      DMPedidoVenda.frxrprtREL_GRUPO_CLIENTE.variables['vTituloRelatorio'] := QuotedStr('Listagem de Vendas de Grupo de Clientes');
      DMPedidoVenda.frxrprtREL_GRUPO_CLIENTE.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMPedidoVenda.frxrprtREL_GRUPO_CLIENTE.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMPedidoVenda.frxrprtREL_GRUPO_CLIENTE.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMPedidoVenda.frxrprtREL_GRUPO_CLIENTE.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                     '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                     '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      DMPedidoVenda.frxrprtREL_GRUPO_CLIENTE.ShowReport();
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

procedure TfrmRelVendasGrupoClientes.PreencherFiltros;
begin
  vFiltro       := EmptyStr;
  vGrupoCliente := EmptyStr;
  vCliente      := EmptyStr;
  vDataInicial  := 0;
  vDataFinal    := 0;

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  //Pego código do cliente
  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente := edtCodigoCliente.Text;
    vFiltro := vFiltro + ' \\ Cliente: ' + edtNomeCliente.Text;
  end;

  //Pego código do grupo do cliente
  if (edtCodigoGrupoCliente.Text <> EmptyStr) then
  begin
    vGrupoCliente := edtCodigoGrupoCliente.Text;
    vFiltro := vFiltro + ' \\ Grupo: ' + edtGrupoCliente.Text;
  end;

end;

end.
