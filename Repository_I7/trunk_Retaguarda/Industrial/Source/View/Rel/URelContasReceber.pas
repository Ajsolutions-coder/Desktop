unit URelContasReceber;

interface

uses
  System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao,
  Vcl.StdCtrls,
  Vcl.ExtCtrls, JvCombobox, IniFiles,


  Vcl.Mask, JvToolEdit, System.DateUtils, JvExMask, JvExStdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxMaskEdit, cxDropDownEdit, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmRelContasReceber = class(TFrmRelPadrao)
    chkDestacarRecAtrasados: TCheckBox;
    pnlDiversos: TPanel;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    grpDataBase: TGroupBox;
    lbl5: TLabel;
    edtDataBase: TJvDateEdit;
    pnlCliente: TPanel;
    grpTipoData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpCliente: TGroupBox;
    edtNomeCliente: TEdit;
    edtCodigoCliente: TJvComboEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnlVendedor: TPanel;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    pnlPeriodo: TPanel;
    grpPeriodo: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtDatainicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpBoletos: TGroupBox;
    cbbListaBoletos: TJvComboBox;
    pnlGrupoCliente: TPanel;
    grpGrupoCliente: TGroupBox;
    edtDescGrupo: TEdit;
    edtGrupoCliente: TJvComboEdit;
    grp1: TGroupBox;
    edtDescricaoRegiao: TEdit;
    edtCodigoRegiao: TJvComboEdit;
    grpQuebra: TGroupBox;
    cbbQuebra: TJvComboBox;
    grpAntecipado: TGroupBox;
    cbbAntecipado: TJvComboBox;
    grpPagCartao: TGroupBox;
    cbbPgCartao: TJvComboBox;
    grpOrdenar: TGroupBox;
    cbbOrdenar: TcxComboBox;
    cbbTipoRec: TJvComboBox;
    pnlAvalista: TPanel;
    grpAvalista: TGroupBox;
    edtNomeAvalista: TEdit;
    edtCodigoAvalista: TJvComboEdit;
    tsAvalista: TTabSheet;
    Panel2: TPanel;
    grpSelecao: TGroupBox;
    lbl4: TLabel;
    Label9: TLabel;
    edtCodigoEscolha: TJvComboEdit;
    edtNomeEscolha: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    btnLimpar: TBitBtn;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    dsSelecao: TDataSource;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure cbbStatusChange(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoRegiaoExit(Sender: TObject);
    procedure cbbTipoRelatorioExit(Sender: TObject);
    procedure edtGrupoClienteButtonClick(Sender: TObject);
    procedure edtGrupoClienteExit(Sender: TObject);
    procedure edtCodigoRegiaoButtonClick(Sender: TObject);
    procedure edtCodigoAvalistaButtonClick(Sender: TObject);
    procedure edtCodigoAvalistaExit(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure edtCodigoEscolhaButtonClick(Sender: TObject);
    procedure edtCodigoEscolhaExit(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorio;
    procedure GerarRelatorio;
    procedure PreencherFiltros;
    procedure CarregarDadosCliente;
    procedure CarregarDadosAvalista;
    procedure CarregarDadosAvalistaEscolha;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosRegiao;
    procedure CarregarDadosGrupoCliente;
    procedure SalvarConfigRelatorio();
    procedure CarregarConfigRelatorio();

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo: Integer; pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteAvalista(pAvalista: integer): Boolean;

  public
    { Public declarations }
  end;

var
  FrmRelContasReceber: TFrmRelContasReceber;
  vLinha: Integer;
  vTipoData, vStatus, vSistema, vCliente, vBoletos, vQuebra, vCartao, vVendedor, vRegiao, vFiltro: string;
  vGrupoCliente, vAntecipado, vOrdem, vTipoRec, vAvalista: string;
  vDataInicial, vDataFinal, vDataBase: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UClassRecebimento, UDMRecebimento, UClassCliente,
  UntPesquisar, UDMCliente, UClassVendedor, UDMVendedor, UClassRegiao, UClassClienteGrupo, UDMClienteGrupo, UDMRegiao;

procedure TFrmRelContasReceber.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataBase <= 0) then
      begin
        edtDataBase.SetFocus;
        raise Exception.Create('Data Base não informada - VERIFIQUE!!!');
      end;

      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      GerarRelatorio;
    finally
      if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
        UClassRecebimento.FecharQueryRelContasReceberSintetico
      else
        UClassRecebimento.FecharQueryRelContasReceberAnalitico;
    end;
    SalvarConfigRelatorio();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceber.CarregarDadosAvalista;
var
  vAvalista: TCliente;
begin
  if (edtCodigoAvalista.Text = EmptyStr) then
  begin
    edtNomeAvalista.Clear;
    Exit;
  end;
  vAvalista := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoAvalista.Text));
  try
    edtCodigoAvalista.Text := IntToStr(vAvalista.CliId);
    edtNomeAvalista.Text := vAvalista.CliRSocialNome;
  finally
    FreeAndNil(vAvalista);
  end;
end;

procedure TFrmRelContasReceber.CarregarDadosAvalistaEscolha;
var
  vAvalista: TCliente;
begin
  if (edtCodigoEscolha.Text = EmptyStr) then
  begin
    edtNomeEscolha.Clear;
    Exit;
  end;
  vAvalista := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoEscolha.Text));
  try
    edtCodigoEscolha.Text := IntToStr(vAvalista.CliId);
    edtNomeEscolha.Text := vAvalista.CliRSocialNome;
  finally
    FreeAndNil(vAvalista);
  end;
end;

procedure TFrmRelContasReceber.CarregarDadosCliente;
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

procedure TFrmRelContasReceber.CarregarDadosGrupoCliente;
var
  vGrupoCliente: TClienteGrupo;
begin
  if (edtGrupoCliente.Text = EmptyStr) then
  begin
    edtDescGrupo.Clear;
    Exit;
  end;
  vGrupoCliente := UClassClienteGrupo.RetornaDadosGrupoCliente(StrToInt(edtGrupoCliente.Text));
  try
    edtGrupoCliente.Text := IntToStr(vGrupoCliente.CGruId);
    edtDescGrupo.Text    := vGrupoCliente.CGruDescricao;
  finally
    FreeAndNil(vGrupoCliente);
  end;
end;

procedure TFrmRelContasReceber.CarregarDadosRegiao;
var
  vRegiao: TRegiao;
begin
  if (edtCodigoRegiao.Text = EmptyStr) Then
  begin
    edtDescricaoRegiao.Clear;
    Exit;
  end;
  vRegiao := UClassRegiao.RetornaDadosRegiao(StrToInt(edtCodigoRegiao.Text));
  try
    edtCodigoRegiao.Text := IntToStr(vRegiao.RegId);
    edtDescricaoRegiao.Text := vRegiao.RegDescricao;
  finally
    FreeAndNil(vRegiao);
  end;
end;

procedure TFrmRelContasReceber.CarregarDadosVendedor;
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

procedure TFrmRelContasReceber.cbbStatusChange(Sender: TObject);
begin
  inherited;
  if (cbbStatus.ItemIndex = 2) then
    grpBoletos.Enabled := False
  else
    grpBoletos.Enabled := True;
end;

procedure TFrmRelContasReceber.cbbTipoRelatorioExit(Sender: TObject);
var
  vOpcoes: TStrings;
begin
  inherited;
  try
    vOpcoes := TStringList.Create;
    if (cbbTipoRelatorio.ItemIndex = 0) then
    begin
      vOpcoes.Add('CLIENTE');
      vOpcoes.Add('VENDEDOR');
      vOpcoes.Add('REGIAO');
      vOpcoes.Add('GRUPO CLIENTE');
      grpOrdenar.Enabled := False;
    end
    else
    begin
      vOpcoes.Add('CLIENTE');
      vOpcoes.Add('VENDEDOR');
      vOpcoes.Add('REGIAO');
      vOpcoes.Add('EMISSAO');
      vOpcoes.Add('VENCIMENTO');
      vOpcoes.Add('GRUPO CLIENTE');
      vOpcoes.Add('LIQUIDACAO');
      grpOrdenar.Enabled := True;
    end;
    cbbQuebra.Items.Clear;
    cbbQuebra.Items.AddStrings(vOpcoes);
    cbbQuebra.ItemIndex := 0;
  finally
    FreeAndNil(vOpcoes);
  end;
end;

procedure TFrmRelContasReceber.edtCodigoAvalistaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Avalistas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoAvalista.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosAvalista;
        edtCodigoCliente.SetFocus;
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

procedure TFrmRelContasReceber.edtCodigoAvalistaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosAvalista;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceber.edtCodigoClienteButtonClick(Sender: TObject);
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
        edtGrupoCliente.SetFocus;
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

procedure TFrmRelContasReceber.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  CarregarDadosCliente;
end;

procedure TFrmRelContasReceber.edtCodigoEscolhaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Avalistas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosAvalistaEscolha;
        edtCodigoEscolha.SetFocus;
      end
      else
        edtCodigoEscolha.SetFocus;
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

procedure TFrmRelContasReceber.edtCodigoEscolhaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosAvalistaEscolha;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceber.edtCodigoVendedorButtonClick(Sender: TObject);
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
        cbbPgCartao.SetFocus;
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

procedure TFrmRelContasReceber.edtCodigoVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceber.edtGrupoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClienteGrupo.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo Cliente';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtGrupoCliente.Text := DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTECLIG_ID.AsString;
        CarregarDadosVendedor;
        edtCodigoVendedor.SetFocus;
      end
      else
        edtGrupoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassClienteGrupo.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceber.edtGrupoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupoCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceber.edtCodigoRegiaoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassRegiao.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Região';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoRegiao.Text := DMRegiao.fdqryPESQUISA_REGIAOREG_ID.AsString;
        CarregarDadosRegiao;
        edtCodigoVendedor.SetFocus;
      end
      else
        edtCodigoRegiao.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassRegiao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceber.edtCodigoRegiaoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegiao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelContasReceber.FecharTabelaSelecao;
begin

end;

procedure TFrmRelContasReceber.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
  FecharTabelaSelecao;
end;

procedure TFrmRelContasReceber.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes

  CarregarConfigRelatorio();

  edtDataBase.Date := getNow;

  cbbTipoRelatorio.SetFocus;

  PreparaTabelaSelecao;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;
  cbbQuebra.ItemIndex := 0;
end;

procedure TFrmRelContasReceber.GerarRelatorio;
var
  vNomeFantasia: string;
begin
  try
    //Abrir Query Filtrando
    vNomeFantasia := TGlobal.GetInstance.EmpFantasia;
    if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
    begin
      UClassRecebimento.AbrirQueryRelContasReceberSintetico(vStatus,
                                                            vSistema,
                                                            vCliente,
                                                            vTipoData,
                                                            vBoletos,
                                                            vCartao,
                                                            vQuebra,
                                                            vVendedor,
                                                            vRegiao,
                                                            vGrupoCliente,
                                                            vAntecipado,
                                                            vAvalista,
                                                            vDataBase,
                                                            vDataInicial,
                                                            vDataFinal,
                                                            vTipoRec);

      if (DMRecebimento.fdqryRel_Contas_Receber_Sintetico.RecordCount > 0) then
      begin
        if (vQuebra <> EmptyStr) then
          DMRecebimento.frxrprtRel_Contas_Receber_Sintetico_Quebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Sintético por ' + vQuebra)
        else
          DMRecebimento.frxrprtRel_Contas_Receber_Sintetico_Quebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Sintético');
        DMRecebimento.frxrprtRel_Contas_Receber_Sintetico_Quebra.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMRecebimento.frxrprtRel_Contas_Receber_Sintetico_Quebra.variables['vDescFiltros']     := QuotedStr(vFiltro);
        DMRecebimento.frxrprtRel_Contas_Receber_Sintetico_Quebra.variables['vQuebra']          := QuotedStr(vQuebra);
        DMRecebimento.frxrprtRel_Contas_Receber_Sintetico_Quebra.ShowReport();
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    end
    else
    begin
      UClassRecebimento.AbrirQueryRelContasReceberAnalitico(vStatus,
                                                            vSistema,
                                                            vCliente,
                                                            vTipoData,
                                                            vBoletos,
                                                            vCartao,
                                                            vQuebra,
                                                            vVendedor,
                                                            vRegiao,
                                                            vGrupoCliente,
                                                            vAntecipado,
                                                            vOrdem,
                                                            vAvalista,
                                                            vDataBase,
                                                            vDataInicial,
                                                            vDataFinal,
                                                            vTipoRec);
      if (DMRecebimento.fdqryRel_Contas_Receber_Analitico.RecordCount > 0) then
      begin
//        if (vQuebra = 'CLIENTE') then
//        begin
//          DMRecebimento.frxrprtRel_Contas_Receber_Analitico.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
//          DMRecebimento.frxrprtRel_Contas_Receber_Analitico.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Analítico');
//          DMRecebimento.frxrprtRel_Contas_Receber_Analitico.variables['vDescFiltros']     := QuotedStr(vFiltro);
//          DMRecebimento.frxrprtRel_Contas_Receber_Analitico.ShowReport();
//        end
//        else
//        begin
          if (vQuebra <> EmptyStr) then
            DMRecebimento.frxrprtRel_Contas_Rec_Analitico_quebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Analítico por ' + vQuebra)
          else
            DMRecebimento.frxrprtRel_Contas_Rec_Analitico_quebra.variables['vTituloRelatorio'] := QuotedStr('Listagem Contas a Receber Analítico');

          DMRecebimento.frxrprtRel_Contas_Rec_Analitico_quebra.variables['vDescFiltros']     := QuotedStr(vFiltro);
          DMRecebimento.frxrprtRel_Contas_Rec_Analitico_quebra.variables['vQuebra']          := QuotedStr(vQuebra);
          DMRecebimento.frxrprtRel_Contas_Rec_Analitico_quebra.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
          DMRecebimento.frxrprtRel_Contas_Rec_Analitico_quebra.ShowReport();
//        end;
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmRelContasReceber.ImprimirRelatorio;
var
  vTotalAberto, vTotalPago, vValorTotal: Currency;
  vCor: TColor; // Variavel pra receber cor vermelha caso recebimento esteja em aberto e vencido
  procedure IncrementaLinha();
  begin
    if (vLinha = 65) then
      //RDprint.Novapagina
    else
      vLinha := vLinha + 1;
  end;
begin
//  vTotalAberto := 0;
//  vTotalPago   := 0;
//  vValorTotal  := 0;
//  RDprint.Abrir;
//  DMRecebimento.fdqryRel_Contas_Receber_Sintetico.First;
//  while not(DMRecebimento.fdqryRel_Contas_Receber_Sintetico.Eof) do
//  begin
//    // imprime Cabeçalho das colunas se for o primeiro produto a ser impresso
//    // ou relatorio for do tipo analitico
//    if (DMRecebimento.fdqryRel_Contas_Receber_Sintetico.Bof) or (cbbTipoRelatorio.ItemIndex = 1) then
//    begin
//      RDprint.ImpF(vLinha, 01, 'COD CLIENTE NOME CLIENTE                                      VLR ABERTO VLR BAIXADO VALOR TOTAL', [negrito]);
//      IncrementaLinha;
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//    end;
//    // imprime código cliente
//    RDprint.ImpVal(vLinha, 01, '00000000000',  DMRecebimento.fdqryRel_Contas_Receber_SinteticoCLI_ID.AsInteger, []);
//    // Inprime razão social / nome
//    RDprint.ImpF(vLinha, 13, Copy(DMRecebimento.fdqryRel_Contas_Receber_SinteticoCLI_RSOCIAL_NOME.AsString, 01, 47), []);
//    // Imprimir Valor em Aberto
//    RDprint.ImpVal(vLinha, 62, '###,##0.00',  DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_ABERTO.AsCurrency, []);
//    // Imprimir Valor Baixado
//    RDprint.ImpVal(vLinha, 75, '###,##0.00',  DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_PAGO.AsCurrency, []);
//    // Imprimir Valor total
//    RDprint.ImpVal(vLinha, 85, '#,###,##0.00',  DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_DOCUMENTO.AsCurrency, []);
//
//    // Imprimir parte Anlitica do Relatório
//    if (cbbTipoRelatorio.ItemIndex = 1) then
//    begin
//      UClassRecebimento.AbrirQueryRelContasReceberAnalitico(vStatus, vSistema, DMRecebimento.fdqryRel_Contas_Receber_SinteticoCLI_ID.AsString, vTipoData, vBoletos, vCartao, vQuebra, vVendedor, vRegiao, vGrupoCliente, vAntecipado, vOrdem, vAvalista, vDataBase, vDataInicial, vDataFinal);
//      DMRecebimento.fdqryRel_Contas_Receber_Analitico.First;
//      while not(DMRecebimento.fdqryRel_Contas_Receber_Analitico.Eof) do
//      begin
//        IncrementaLinha;
//        // imprime Cabeçalho das colunas se for a primeiro recebimento a ser impresso
//        if (DMRecebimento.fdqryRel_Contas_Receber_Analitico.Bof) then
//        begin
//          RDprint.LinhaH(vLinha, 04, 90, 0, false);
//          IncrementaLinha;
//          RDprint.ImpF(vLinha, 04, 'STATUS  TIPO    COD REC DOCUMENTO DT.EMISSAO DT.VENCTO  VLR ABERTO VLR BAIX.  VLR TOTAL', [negrito]);
//          IncrementaLinha;
//          RDprint.LinhaH(vLinha, 04, 90, 0, false);
//          IncrementaLinha;
//        end;
//        // Se Destacar Recebimentos Atrasados estiver marcado colore impressão de vermelho
//        // para todos os recebimentos atrasados
//        if (chkDestacarRecAtrasados.Checked) and (DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_DT_VENCIMENTO.AsDateTime < Date)
//          and ((DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_STATUS.AsString = 'ABERTO')
//          or (DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_STATUS.AsString = 'PARC.BX'))
//        then
//          vCor := clRed
//        else
//          vCor := clBlack;
//
//        // Imprimie Status do Recebimento
//        RDprint.ImpF(vLinha, 04, Copy(DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_STATUS.AsString, 01, 07), [], vCor);
//        // Imprimie Tipo do Recebimento
//        RDprint.ImpF(vLinha, 12, Copy(DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_TIPO.AsString, 01, 07), [], vCor);
//        // Imprimie Código do Recebimento
//        RDprint.ImpVal(vLinha, 20, '0000000',DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_ID.AsInteger, [], vCor);
//        // Imprime Documento
//        RDprint.ImpF(vLinha, 28, Copy(DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_DOCUMENTO.AsString, 01, 11), [], vCor);
//        // Imprime Data de Emissão
//        RDprint.ImpF(vLinha, 38, FormatDateTime('dd/mm/yyyy', DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_DT_EMISSAO.AsDateTime), [], vCor);
//        // Imprime Data de Vencimento
//        RDprint.ImpF(vLinha, 49, FormatDateTime('dd/mm/yyyy', DMRecebimento.fdqryRel_Contas_Receber_AnaliticoREC_DT_VENCIMENTO.AsDateTime), [], vCor);
//
//        DMRecebimento.fdqryRel_Contas_Receber_Analitico.Next;
//      end;
//      // Fechar Query RelContasReceberAnalitico
//      UClassRecebimento.FecharQueryRelContasReceberAnalitico;
//      IncrementaLinha;
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//    end;
//    IncrementaLinha;
//    // Alimentar totalizdores
//    vTotalAberto := vTotalAberto + DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_ABERTO.AsCurrency;
//    vTotalPago   := vTotalPago   + DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_PAGO.AsCurrency;
//    vValorTotal  := vValorTotal  + DMRecebimento.fdqryRel_Contas_Receber_SinteticoVALOR_DOCUMENTO.AsCurrency;
//    DMRecebimento.fdqryRel_Contas_Receber_Sintetico.Next;
//  end;
//  // Imprimir Total Geral
//  if (cbbTipoRelatorio.ItemIndex = 0) then
//  begin
//    RDprint.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//  end;
//
//  RDprint.ImpF(vLinha, 04, 'TOTAL GERAL ->  VLR ABERTO:               VLR BAIXADO:               VLR TOTAL: ', [negrito]);
//  RDprint.ImpVal(vLinha, 32, ',0.00', vTotalAberto, []);
//  RDprint.ImpVal(vLinha, 59, ',0.00', vTotalPago, []);
//  RDprint.ImpVal(vLinha, 84, ',0.00', vValorTotal, []);
//  IncrementaLinha;
//  RDprint.LinhaH(vLinha, 01, 96, 0, false);
//
//  RDprint.Fechar;
end;

procedure TFrmRelContasReceber.InserirTabelaSelecao(pCodigo: Integer;
  pDescricao: string);
begin
  fdmSelecao.Insert;
    fdqrySelecaoSEL_CODIGO.AsInteger := pCodigo;
    fdqrySelecaoSEL_NOME.AsString  := pDescricao;
  fdmSelecao.Post;
  fdmSelecao.Refresh;
  fdmSelecao.Last;
  edtCodigoEscolha.Clear;
  edtNomeEscolha.Clear;
end;

function TFrmRelContasReceber.MontaSqlSelecao: string;
var
  vSql: string;
begin
  vSql := EmptyStr;
  if (fdmSelecao.RecordCount > 0) then
  begin
    fdmSelecao.First;
    vSql := 'and (';
    while not(fdmSelecao.Eof) do
    begin
      vSql := vSql + '(tb_recebimento.rec_avalista = ' + fdqrySelecaoSEL_CODIGO.AsString + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TFrmRelContasReceber.PreencherFiltros;
begin
  vStatus       := EmptyStr;
  vSistema      := EmptyStr;
  vTipoData     := EmptyStr;
  vCliente      := EmptyStr;
  vBoletos      := EmptyStr;
  vQuebra       := EmptyStr;
  vGrupoCliente := EmptyStr;
  vAvalista     := EmptyStr;
  vAntecipado   := EmptyStr;
  vDataInicial  := 0;
  vDataFinal    := 0;
  vDataBase     := 0;

  case cbbTipoData.ItemIndex of
    0 : vTipoData := 'E';
    1 : vTipoData := 'V';
    2 : vTipoData := 'L';
    3 : vTipoData := 'P';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'B';
    3 : vStatus := 'BL';
    4 : vStatus := 'PC';
  end;

  case cbbSistema.ItemIndex of
    0 : vSistema := EmptyStr;
    1 : vSistema := 'S';
    2 : vSistema := 'N';
  end;

  case cbbAntecipado.ItemIndex of
    0 : vAntecipado := EmptyStr;
    1 : vAntecipado := 'S';
    2 : vAntecipado := 'N';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vDataBase    := edtDataBase.Date;
  if (vDataBase < getDate) then
    vFiltro := 'Data Base: ' + edtDataBase.Text + ' ';

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
  vFiltro := vFiltro + ' - Status: ' + cbbStatus.Text;
  if (vSistema <> EmptyStr) then
    vFiltro := vFiltro + ' - Sistema: ' + cbbSistema.Text;


  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente   := edtCodigoCliente.Text;
    vFiltro := vFiltro + ' - Cliente: ' + edtNomeCliente.Text;
  end
  else
    vCliente := EmptyStr;

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor   := edtCodigoVendedor.Text;
    vFiltro := vFiltro + ' - Vendedor: ' + edtNomeVendedor.Text;
  end
  else
    vVendedor := EmptyStr;

  if (edtCodigoRegiao.Text <> EmptyStr) then
  begin
    vRegiao   := edtCodigoRegiao.Text;
    vFiltro := vFiltro + ' - Regiao: ' + edtDescricaoRegiao.Text;
  end
  else
    vRegiao := EmptyStr;

  if (edtCodigoAvalista.Text <> EmptyStr) then
  begin
    vAvalista := ' and (tb_recebimento.rec_avalista = ' + edtCodigoAvalista.Text + ')';
    PreparaTabelaSelecao;
    vFiltro := vFiltro + ' - Avalista: ' + edtNomeAvalista.Text;
  end
  else
  begin
    if (fdmSelecao.RecordCount > 0) then
      vAvalista := MontaSqlSelecao
  end;

  case cbbListaBoletos.ItemIndex of
    0 : vBoletos := 'T';
    1 : vBoletos := 'S';
    2 : vBoletos := 'N';
  end;

  case cbbPgCartao.ItemIndex of
    0 : vCartao := 'N';
    1 : vCartao := 'S';
  end;

  case cbbTipoRec.ItemIndex of
    0 : vTipoRec := EmptyStr;
    1 : vTipoRec := 'CHQ.REC';
  end;

  if (cbbTipoRelatorio.ItemIndex = 0) then
  begin
    case cbbQuebra.ItemIndex of
      0 : vQuebra := 'CLIENTE';
      1 : vQuebra := 'VENDEDOR';
      2 : vQuebra := 'REGIAO';
      3 : vQuebra := 'GRUPO CLIENTE';
    end;

    if (edtGrupoCliente.Text <> EmptyStr) then
    begin
      vGrupoCliente := edtGrupoCliente.Text;
      vFiltro       := vFiltro + ' - Grupo Cliente: ' + edtDescGrupo.Text;
    end
    else
      vGrupoCliente := EmptyStr;
  end
  else
  begin
    case cbbQuebra.ItemIndex of
      0 : vQuebra := 'CLIENTE';
      1 : vQuebra := 'VENDEDOR';
      2 : vQuebra := 'REGIAO';
      3 : vQuebra := 'EMISSAO';
      4 : vQuebra := 'VENCIMENTO';
      5 : vQuebra := 'GRUPO CLIENTE';
      6 : vQuebra := 'LIQUIDACAO';
    end;

    if (edtGrupoCliente.Text <> EmptyStr) then
    begin
      vGrupoCliente := edtGrupoCliente.Text;
      vFiltro       := vFiltro + ' - Grupo Cliente: ' + edtDescGrupo.Text;
    end
    else
      vGrupoCliente := EmptyStr;
  end;

  case cbbOrdenar.ItemIndex of
    0 : vOrdem := 'EMISSAO';
    1 : vOrdem := 'VENCIMENTO';
    2 : vOrdem := 'DOCUMENTO';
    3 : vOrdem := 'VALOR DCTO';
  end;
end;

procedure TFrmRelContasReceber.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

procedure TFrmRelContasReceber.RDprintNewPage(Sender: TObject; Pagina: Integer);
begin
  inherited;
//         10        20        30        40        50        60        70        80        90    96
//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
//                                   RAZAO SOCIAL DA EMPRESA
// LISTAGEM DE CONTAS A RECEBER - ABERTOS - ANALITICO
// PERIODO DE DD/MM/AAAA A DD/MM/AAAA                         EMISSAO: 01/01/9999         PAG: 999
//------------------------------------------------------------------------------------------------
//COD CLIENTE NOME CLIENTE                                     VLR ABERTO VLR BAIXADO VALOR TOTAL
//------------------------------------------------------------------------------------------------
//00000000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXxxxxxxx  000.000,00  000.000,00 0.000.000,00
//   ---------------------------------------------------------------------------------------
//   STATUS  TIPO    COD REC DOCUMENTO DT.EMISSAO DT.VENCTO  VLR ABERTO VLR BAIX.  VLR TOTAL
//   ---------------------------------------------------------------------------------------
//   PARC.BX CREDITO 0000001 0123-1    DD/MM/AAAA DD/MM/AAAA  00.000,00 00.000,00 000.000,00
//   BAIXADO JUROS   0000001 0123-2    DD/MM/AAAA DD/MM/AAAA  00.000,00 00.000,00 000.000,00
//   ABERTO  DEBITO  0000001 4561-1    DD/MM/AAAA DD/MM/AAAA  00.000,00 00.000,00 000.000,00
//   PG.CC   DEBITO  0000001 4561-2    DD/MM/AAAA DD/MM/AAAA  00.000,00 00.000,00 000.000,00
//------------------------------------------------------------------------------------------------
//   TOTAL GERAL ->  VLR ABERTO: 0.000.000,00  VLR BAIXADO: 0.000.000,00  VLR TOTAL: 0.000.000,00
//------------------------------------------------------------------------------------------------

//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [negrito]);
//  RDprint.ImpF(03, 02, 'LISTAGEM DE CONTAS A RECEBER - ' + cbbStatus.Text + ' - '+ TGlobal.GetInstance.iif(cbbTipoRelatorio.ItemIndex = 0, 'SINTETICO', 'ANALITICO'), [negrito]);
//  RDprint.ImpF(04, 02, 'PERIODO: ' + cbbTipoData.Text + ' DE ' + FormatDateTime('dd/mm/yyyy', edtDataInicial.Date) + ' A ' + FormatDateTime('dd/mm/yyyy', edtDataFinal.Date), []);
//
//  RDprint.ImpF(04, 60, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 88, 'PAG: ' + IntToStr(Pagina), []);
//  RDprint.LinhaH(05, 01, 96, 0, false);
  vLinha := 6;
end;

procedure TFrmRelContasReceber.SalvarConfigRelatorio;
var
  vendedor, regiao, grupoCliente, cliente, nomeCliente, grupo, nomeGrupo, nomeRegiao, nomeVendedor, caminhoPasta : string;
  tipoRel, status, sistema, filtro, boletos, quebra, cartao, ordem, tiporec: Integer;
  dataInicial, dataFinal, dataBase: TDate;
  arquivo : string;
  ini : TIniFile;
begin
  tipoRel        := cbbTipoRelatorio.ItemIndex;
  dataBase       := edtDataBase.Date;
  status         := cbbStatus.ItemIndex;
  sistema        := cbbSistema.ItemIndex;
  filtro         := cbbTipoData.ItemIndex;
  dataInicial    := edtDatainicial.Date;
  dataFinal      := edtDataFinal.Date;
  boletos        := cbbListaBoletos.ItemIndex;
  quebra         := cbbQuebra.ItemIndex;
  ordem          := cbbOrdenar.ItemIndex;
  cliente        := edtCodigoCliente.Text;
  nomeCliente    := edtNomeCliente.Text;
  grupo          := edtGrupoCliente.Text;
  nomeGrupo      := edtDescGrupo.Text;
  regiao         := edtCodigoRegiao.Text;
  nomeRegiao     := edtDescricaoRegiao.Text;
  vendedor       := edtCodigoVendedor.Text;
  nomeVendedor   := edtNomeVendedor.Text;
  cartao         := cbbPgCartao.ItemIndex;
  tiporec        := cbbTipoRec.ItemIndex;

  arquivo := ExtractFilePath(Application.ExeName);

  caminhoPasta := ExtractFileDir(arquivo);
  //se o diretório não existe crio
  if not(DirectoryExists(arquivo + '\ConfRel')) then
    CreateDir(caminhoPasta+ '\ConfRel');

  arquivo := ExtractFilePath(Application.ExeName) + 'ConfRel\RelContasReceber.ini';

  try
    try
      Ini := TIniFile.Create(arquivo);

      Ini.WriteInteger('CONF', 'TIPO', tipoRel);
      Ini.WriteDate('CONF', 'DATA_BASE', dataBase);
      Ini.WriteInteger('CONF', 'STATUS', status);
      Ini.WriteInteger('CONF', 'SISTEMA', sistema);
      Ini.WriteInteger('CONF', 'FILTRAR_POR', filtro);
      Ini.WriteDate('CONF', 'DATA_INICIAL', dataInicial);
      Ini.WriteDate('CONF', 'DATA_FINAL', dataFinal);
      Ini.WriteInteger('CONF', 'LISTAR_BOLETOS', boletos);
      Ini.WriteInteger('CONF', 'QUEBRA', quebra);
      Ini.WriteInteger('CONF', 'ORDEM', ordem);
      Ini.WriteString('CONF', 'CLIENTE_ID', cliente);
      Ini.WriteString('CONF', 'CLIENTE_NOME', nomeCliente);
      Ini.WriteString('CONF', 'GRUPO_CLIENTE', grupo);
      Ini.WriteString('CONF', 'GRUPO_NOME', nomeGrupo);
      Ini.WriteString('CONF', 'REGIAO_CLIENTE', regiao);
      Ini.WriteString('CONF', 'REGIAO_NOME', nomeRegiao);
      Ini.WriteString('CONF', 'VENDEDOR', vendedor);
      Ini.WriteString('CONF', 'VENDEDOR_NOME', nomeVendedor);
      Ini.WriteInteger('CONF', 'LISTAR_PAG_CARTAO', cartao);
      Ini.WriteInteger('CONF', 'TIPO RECEBIMENTO', tiporec);
    finally
      Ini.Free;
    end;
  except
    //
  end;
end;

function TFrmRelContasReceber.VerificaSeExisteAvalista(
  pAvalista: integer): Boolean;
begin
  Result := False;
  If fdmSelecao.Locate('SEL_CODIGO', VarArrayOf([pAvalista]), []) then
  begin
    Result := True;
  end;
end;

procedure TFrmRelContasReceber.btnExcluirRegistroClick(Sender: TObject);
begin
  inherited;
  if (fdmSelecao.RecordCount > 0) then
  begin
    if (MessageDlg('Deseja excluir o registro selecionado?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      fdmSelecao.Delete;
      fdmSelecao.Refresh;
    end;
  end;
end;

procedure TFrmRelContasReceber.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if VerificaSeExisteAvalista(StrToIntDef(edtCodigoEscolha.Text, 0)) then
  begin
    edtCodigoEscolha.Clear;
    edtNomeEscolha.Clear;
  end
  else
  begin
    edtCodigoAvalista.Clear;
    edtNomeAvalista.Clear;
    InserirTabelaSelecao(StrToIntDef(edtCodigoEscolha.Text, 0), Trim(edtNomeEscolha.Text));
  end;
  edtCodigoEscolha.SetFocus;
end;

procedure TFrmRelContasReceber.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtCodigoEscolha.SetFocus;
end;

procedure TFrmRelContasReceber.CarregarConfigRelatorio;
var
  ini: TIniFile;
  caminhoINI: String;
begin
  caminhoINI  := ExtractFilePath(Application.ExeName) + '\ConfRel\RelContasReceber.ini';
  ini := TIniFile.Create(caminhoINI);
  try
    edtCodigoCliente.Text      := ini.ReadString('CONF', 'CLIENTE_ID', edtCodigoCliente.Text);
    cbbTipoRelatorio.ItemIndex := ini.ReadInteger('CONF', 'TIPO', cbbTipoRelatorio.ItemIndex);
    edtDataBase.Date           := Ini.ReadDate('CONF', 'DATA_BASE', edtDataBase.Date);
    cbbStatus.ItemIndex        := Ini.ReadInteger('CONF', 'STATUS', cbbStatus.ItemIndex);
    cbbSistema.ItemIndex       := Ini.ReadInteger('CONF', 'SISTEMA', cbbSistema.ItemIndex);
    cbbTipoData.ItemIndex      := Ini.ReadInteger('CONF', 'FILTRAR_POR', cbbTipoData.ItemIndex);
    edtDatainicial.Date        := Ini.ReadDate('CONF', 'DATA_INICIAL', edtDatainicial.Date);
    edtDataFinal.Date          := Ini.ReadDate('CONF', 'DATA_FINAL', edtDataFinal.Date);
    cbbListaBoletos.ItemIndex  := Ini.ReadInteger('CONF', 'LISTAR_BOLETOS', cbbListaBoletos.ItemIndex);
    cbbQuebra.ItemIndex        := Ini.ReadInteger('CONF', 'QUEBRA', cbbQuebra.ItemIndex);
    cbbOrdenar.ItemIndex       := Ini.ReadInteger('CONF', 'ORDEM', cbbOrdenar.ItemIndex);
    edtCodigoCliente.Text      := ini.ReadString('CONF', 'CLIENTE_ID', edtCodigoCliente.Text);
    edtNomeCliente.Text        := Ini.ReadString('CONF', 'CLIENTE_NOME', edtNomeCliente.Text);
    edtGrupoCliente.Text       := Ini.ReadString('CONF', 'GRUPO_CLIENTE', edtGrupoCliente.Text);
    edtDescGrupo.Text          := Ini.ReadString('CONF', 'GRUPO_NOME', edtDescGrupo.Text);
    edtCodigoRegiao.Text       := Ini.ReadString('CONF', 'REGIAO_CLIENTE', edtCodigoRegiao.Text);
    edtDescricaoRegiao.Text    := Ini.ReadString('CONF', 'REGIAO_NOME', edtDescricaoRegiao.Text);
    edtCodigoVendedor.Text     := Ini.ReadString('CONF', 'VENDEDOR', edtCodigoVendedor.Text);
    edtNomeVendedor.Text       := Ini.ReadString('CONF', 'VENDEDOR_NOME', edtNomeVendedor.Text);
    cbbPgCartao.ItemIndex      := Ini.ReadInteger('CONF', 'LISTAR_PAG_CARTAO', cbbPgCartao.ItemIndex);
    cbbTipoRec.ItemIndex       := Ini.ReadInteger('CONF', 'TIPO RECEBIMENTO', cbbTipoRec.ItemIndex);
  finally
    ini.Free;
  end;
end;

end.
