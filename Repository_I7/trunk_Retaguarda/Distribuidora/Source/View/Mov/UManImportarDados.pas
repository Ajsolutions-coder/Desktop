unit UManImportarDados;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, cxControls, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, JvExStdCtrls, JvCombobox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxContainer,
  Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxProgressBar, UClassGlobal, UDMBase, cxMaskEdit,
  cxDropDownEdit, ComObj, ActiveX, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations, StrUtils,
  FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.Phys.ODBCBase, cxMemo;

type
  TfrmManImportarDados = class(TFrmManPadrao)
    pgc1: TPageControl;
    tsRepresentada: TTabSheet;
    pnl1: TPanel;
    grpRepresentada: TGroupBox;
    lbl81: TLabel;
    lbl101: TLabel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    btnLimpar: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnItensDBTableViewCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableViewCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    edtDescricaoEscolha: TcxTextEdit;
    edtCodigoEscolha: TJvComboEdit;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    dsSelecao: TDataSource;
    dlgOpen: TOpenDialog;
    pnlConfiguracao: TPanel;
    grpBanco: TGroupBox;
    grpOpcoes: TGroupBox;
    chkCliente: TCheckBox;
    chkVendedor: TCheckBox;
    chkGrupo: TCheckBox;
    pgbStatusCliente: TcxProgressBar;
    pgbStatusVendedor: TcxProgressBar;
    pgbStatusGrupo: TcxProgressBar;
    btnConectar: TcxButton;
    btnDesconectar: TcxButton;
    FDConnection1: TFDConnection;
    FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink;
    edtDriver: TcxMemo;
    lblStatus: TLabel;
    fdtrnsBaseMSSQL: TFDTransaction;
    chkLimparRepresentada: TCheckBox;
    chkProdutos: TCheckBox;
    pgbStatusProdutos: TcxProgressBar;
    procedure edtCodigoEscolhaButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure edtCodigoEscolhaExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConectarClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnDesconectarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosRepresentada;
    procedure CriarTabela;
    procedure LimparTabela();
    procedure HabilitarDesabilitarComponentes(pHabilitar: Boolean);
    procedure ConectarBanco(pConectar: Boolean);
    procedure ConectarTabelaRepresentada;

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo, pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteCodigo(pCodigo: string): Boolean;

    procedure ImportarRepresantada;
    procedure ImportarClientes;
    procedure ImportarVendedor;

    procedure ImportarGrupo;
    procedure ImportarSubGrupo;
    procedure ImportarUnidade;
    procedure ImportarProdutos;

    procedure AtualizarSequenciaTabela;

    var
      Query: TFDQuery;
  public
    { Public declarations }

  end;

var
  frmManImportarDados: TfrmManImportarDados;

implementation

uses
  UntPesquisar, UClassCidade, USplash;

{$R *.dfm}

{ TfrmImportarDados }

procedure TfrmManImportarDados.AtualizarSequenciaTabela;
var
  pID: Integer;
  pQuery: TFDQuery;
begin

  pQuery := TFDQuery.Create(nil);
  pQuery.Connection := DMBase.fdconBase;
  pQuery.Transaction := DMBase.fdtrnsBase;

  pID := TGlobal.GetInstance.proximoID('TB_CLIENTE');

  pQuery.Close;
  pQuery.SQL.Clear;
  pQuery.SQL.Add('UPDATE tb_sequencial SET tb_sequencial.seq_sequencial = (SELECT MAX(TB_CLIENTE.cli_id) FROM TB_CLIENTE) WHERE tb_sequencial.seq_tabela = ''TB_CLIENTE'' ');
  pQuery.ExecSQL;

  pID := TGlobal.GetInstance.proximoID('TB_VENDEDOR');

  pQuery.Close;
  pQuery.SQL.Clear;
  pQuery.SQL.Add('UPDATE tb_sequencial SET tb_sequencial.seq_sequencial = (SELECT MAX(TB_VENDEDOR.vdr_id) FROM TB_VENDEDOR) WHERE tb_sequencial.seq_tabela = ''TB_VENDEDOR'' ');
  pQuery.ExecSQL;

  pID := TGlobal.GetInstance.proximoID('TB_PROD_GRUPO');

  pQuery.Close;
  pQuery.SQL.Clear;
  pQuery.SQL.Add('UPDATE tb_sequencial SET tb_sequencial.seq_sequencial = (SELECT MAX(TB_PROD_GRUPO.pgru_id) FROM TB_PROD_GRUPO) WHERE tb_sequencial.seq_tabela = ''TB_PROD_GRUPO'' ');
  pQuery.ExecSQL;

  pID := TGlobal.GetInstance.proximoID('TB_PROD_SUB_GRUPO');

  pQuery.Close;
  pQuery.SQL.Clear;
  pQuery.SQL.Add('UPDATE tb_sequencial SET tb_sequencial.seq_sequencial = (SELECT MAX(TB_PROD_SUB_GRUPO.psgr_id) FROM TB_PROD_SUB_GRUPO) WHERE tb_sequencial.seq_tabela = ''TB_PROD_SUB_GRUPO'' ');
  pQuery.ExecSQL;

  pID := TGlobal.GetInstance.proximoID('TB_REPRESENTADA');

  pQuery.Close;
  pQuery.SQL.Clear;
  pQuery.SQL.Add('UPDATE tb_sequencial SET tb_sequencial.seq_sequencial = (SELECT MAX(TB_REPRESENTADA.rep_id) FROM TB_REPRESENTADA) WHERE tb_sequencial.seq_tabela = ''TB_REPRESENTADA'' ');
  pQuery.ExecSQL;

  pID := TGlobal.GetInstance.proximoID('TB_PRODUTO');

  pQuery.Close;
  pQuery.SQL.Clear;
  pQuery.SQL.Add('UPDATE tb_sequencial SET tb_sequencial.seq_sequencial = (SELECT MAX(TB_PRODUTO.prd_id) FROM TB_PRODUTO) WHERE tb_sequencial.seq_tabela = ''TB_PRODUTO'' ');
  pQuery.ExecSQL;

  if DMBase.fdtrnsBase.Active then
    DMBase.fdtrnsBase.CommitRetaining;
end;

procedure TfrmManImportarDados.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmManImportarDados.btnConectarClick(Sender: TObject);
begin
  inherited;
  HabilitarDesabilitarComponentes(False);
  ConectarBanco(True);
end;

procedure TfrmManImportarDados.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (fdmSelecao.RecordCount > 0) then
    ImportarRepresantada;

  if (chkCliente.Checked = True) then
    ImportarClientes;

  if (chkVendedor.Checked = True) then
    ImportarVendedor;

  if (chkGrupo.Checked = True) then
  begin
    ImportarGrupo;
    ImportarSubGrupo;
  end;

  if (chkProdutos.Checked = True) then
  begin
    ImportarUnidade;
    ImportarProdutos;
  end;

  AtualizarSequenciaTabela;
end;

procedure TfrmManImportarDados.btnDesconectarClick(Sender: TObject);
begin
  inherited;
  ConectarBanco(False);
end;

procedure TfrmManImportarDados.btnExcluirRegistroClick(Sender: TObject);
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

procedure TfrmManImportarDados.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteCodigo(edtCodigoEscolha.Text) then
  begin
    InserirTabelaSelecao(Trim(edtCodigoEscolha.Text), edtDescricaoEscolha.Text);
    edtCodigoEscolha.Clear;
  end;
  edtCodigoEscolha.SetFocus;
end;

procedure TfrmManImportarDados.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtCodigoEscolha.SetFocus;
end;

procedure TfrmManImportarDados.CarregarDadosRepresentada;
var
  Encontrado: Boolean;
  QueryLocate: TFDQuery;
begin
  edtDescricaoEscolha.Clear;

  IF (edtCodigoEscolha.Text = EmptyStr) then
    Exit;

  QueryLocate := TFDQuery.Create(nil);
  QueryLocate.Connection := FDConnection1;
  QueryLocate.Transaction := fdtrnsBaseMSSQL; // Certifique-se que a transação esteja ativa

  // Cria a tabela temporária
  QueryLocate.Close;
  QueryLocate.SQL.Clear;
  QueryLocate.SQL.Add('SELECT [repCodigo] ,[repRazaoSocial] FROM [BDAGENT].[dbo].[tblRepresentadas] WHERE [repCodigo] = ' + edtCodigoEscolha.Text);
  try
    QueryLocate.Open();

    if (QueryLocate.RecordCount > 0) then
      edtDescricaoEscolha.Text := QueryLocate.FieldByName('repRazaoSocial').AsString
    else
    begin
      MessageDlg('Registro não encontrado.', mtWarning, [mbOK], 0);
      edtCodigoEscolha.Clear;
      edtCodigoEscolha.SetFocus;
    end;
  finally
    QueryLocate.Close
  end;
end;

procedure TfrmManImportarDados.ConectarBanco(pConectar: Boolean);
var
  i: Integer;
begin
  if (pConectar = True) then
  begin
    FDConnection1.Connected := False;
    FDConnection1.Params.Clear;

    for i := 0 to edtDriver.Lines.Count - 1 do
      FDConnection1.Params.Add(edtDriver.Lines[i]);

    try
      FDConnection1.Connected := True;
      lblStatus.Caption := 'Conectado';
      lblStatus.Refresh;
      MessageDlg('Conexão bem-sucedida!', mtInformation, [mbOK], 0);
      HabilitarDesabilitarComponentes(True);
      ConectarTabelaRepresentada;
      edtCodigoEscolha.SetFocus;
    except
      on E: Exception do
        MessageDlg('Erro ao conectar: ' + E.Message, mtError, [mbOK], 0);
    end;
  end
  else
  begin
    lblStatus.Caption := 'Desconectado';
    lblStatus.Refresh;
    FDConnection1.Connected := False; //Encerra a conexão com o banco de dados
    HabilitarDesabilitarComponentes(False);
  end;
end;

procedure TfrmManImportarDados.ConectarTabelaRepresentada;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := FDConnection1;
  Query.Transaction := fdtrnsBaseMSSQL; // Certifique-se que a transação esteja ativa

  // Cria a tabela temporária
  Query.SQL.Add('SELECT [repCodigo] ,[repRazaoSocial] FROM [BDAGENT].[dbo].[tblRepresentadas] order by [repRazaoSocial]');
  try
    Query.ExecSQL;
  except

  end;
end;

procedure TfrmManImportarDados.CriarTabela;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase; // Certifique-se que a transação esteja ativa

  // Cria a tabela temporária
  Query.SQL.Text :=
    'CREATE GLOBAL TEMPORARY TABLE TMP_REPRESENTADA (' +
    '  ID INTEGER, ' +
    '  NOME VARCHAR(255)' +
    ') ON COMMIT PRESERVE ROWS'; // ou DELETE ROWS
  try
    Query.ExecSQL;

    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.Commit;
  except

  end;
end;

procedure TfrmManImportarDados.edtCodigoEscolhaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, Query, 965, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Representadas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := Query.FieldByName('repCodigo').AsString;
        CarregarDadosRepresentada;
        if (Trim(edtCodigoEscolha.Text) <> EmptyStr) then
          btnIncluirRegistro.Click;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManImportarDados.edtCodigoEscolhaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRepresentada;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManImportarDados.FecharTabelaSelecao;
begin

end;

procedure TfrmManImportarDados.FormDestroy(Sender: TObject);
begin
  inherited;
  ConectarBanco(False);
end;

procedure TfrmManImportarDados.FormShow(Sender: TObject);
begin
  inherited;
  //Prepara selecao
  PreparaTabelaSelecao;
  CriarTabela;
  HabilitarDesabilitarComponentes(False);
  lblStatus.Caption := 'Desconectado';
  lblStatus.Refresh
end;

procedure TfrmManImportarDados.HabilitarDesabilitarComponentes(
  pHabilitar: Boolean);
begin
  if (pHabilitar = True) then
  begin
    btnDesconectar.Enabled := True;
    btnConectar.Enabled := False;
    grpOpcoes.Enabled := True;
    grpRepresentada.Enabled := True;
  end
  else
  begin
    btnDesconectar.Enabled := False;
    btnConectar.Enabled := True;
    grpOpcoes.Enabled := False;
    grpRepresentada.Enabled := False;
  end;
end;

procedure TfrmManImportarDados.ImportarGrupo;
var
  QueryGrupo, pQuery: TFDQuery;
  Linha: Integer;
begin
  Linha := 0;

  QueryGrupo := TFDQuery.Create(nil);
  QueryGrupo.Connection := FDConnection1;
  QueryGrupo.Transaction := fdtrnsBaseMSSQL; // Certifique-se que a transação esteja ativa

  pQuery := TFDQuery.Create(nil);
  pQuery.Connection := DMBase.fdconBase;
  pQuery.Transaction := DMBase.fdtrnsBase;

  pQuery.Close;
  pQuery.SQL.Clear;
  pQuery.SQL.Add('Delete from TB_PROD_SUB_GRUPO');
  pQuery.ExecSQL;

  if DMBase.fdtrnsBase.Active then
    DMBase.fdtrnsBase.CommitRetaining;

  pQuery.Close;
  pQuery.SQL.Clear;
  pQuery.SQL.Add('Delete from TB_PROD_GRUPO');
  pQuery.ExecSQL;

  if DMBase.fdtrnsBase.Active then
    DMBase.fdtrnsBase.CommitRetaining;

  try
    // Cria a tabela temporária
    QueryGrupo.Close;
    QueryGrupo.SQL.Clear;
    QueryGrupo.SQL.Add('SELECT * FROM [BDAGENT].[dbo].[tblGruposProdutos] where [gprNivel] = ''G''');
    try
      QueryGrupo.Open();
      QueryGrupo.FetchAll;

      if (QueryGrupo.RecordCount > 0) then
      begin
        // Configura a barra de progresso
        pgbStatusGrupo.Position := 1;
        pgbStatusGrupo.Properties.Min := 1;
        pgbStatusGrupo.Properties.Max := QueryGrupo.RecordCount;

        while not(QueryGrupo.Eof) do
        begin
          pQuery.Close;
          pQuery.SQL.Clear;
          pQuery.SQL.Add(' update or insert into TB_PROD_GRUPO (PGRU_EMPRESA,                    ');
          pQuery.SQL.Add('                                     PGRU_ID,                          ');
          pQuery.SQL.Add('                                     PGRU_DESCRICAO,                   ');
          pQuery.SQL.Add('                                     PGRU_FOTO,                        ');
          pQuery.SQL.Add('                                     PGRU_MOSTRAR,                     ');
          pQuery.SQL.Add('                                     PGRU_ORDEM,                       ');
          pQuery.SQL.Add('                                     PGRU_EXPORTAR,                    ');
          pQuery.SQL.Add('                                     PGRU_EXPORTAR_PEDIDO)             ');
          pQuery.SQL.Add(' Values (:PGRU_EMPRESA,                                                ');
          pQuery.SQL.Add('        :PGRU_ID,                                                      ');
          pQuery.SQL.Add('        :PGRU_DESCRICAO,                                               ');
          pQuery.SQL.Add('        :PGRU_FOTO,                                                    ');
          pQuery.SQL.Add('        :PGRU_MOSTRAR,                                                 ');
          pQuery.SQL.Add('        :PGRU_ORDEM,                                                   ');
          pQuery.SQL.Add('        :PGRU_EXPORTAR,                                                ');
          pQuery.SQL.Add('        :PGRU_EXPORTAR_PEDIDO)                                         ');
          pQuery.SQL.Add(' Matching (PGRU_EMPRESA, PGRU_ID)                                      ');

          pQuery.ParamByName('PGRU_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          pQuery.ParamByName('PGRU_ID').AsInteger := QueryGrupo.FieldByName('gprCodigo').AsInteger;
          pQuery.ParamByName('PGRU_DESCRICAO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryGrupo.FieldByName('gprNome').AsString, True)));

          pQuery.ExecSQL;

          Inc(Linha);
          pgbStatusGrupo.Position := Linha;
          pgbStatusGrupo.Refresh;

          QueryGrupo.Next;
        end;
      end;
    finally
      QueryGrupo.Close
    end;

    // Commit da transação
    if DMBase.fdtrnsBase.Active then
      DMBase.fdtrnsBase.CommitRetaining;

    btnCancelar.Enabled := True;
  finally
    FreeAndNil(pQuery);
  end;
end;

procedure TfrmManImportarDados.ImportarProdutos;
var
  QueryProdutos, pQuery: TFDQuery;
  vCidade: TCidade;
  Linha, pCodigoProduto: Integer;
begin
  Linha := 0;
  pCodigoProduto := 0;

  QueryProdutos := TFDQuery.Create(nil);
  QueryProdutos.Connection := FDConnection1;
  QueryProdutos.Transaction := fdtrnsBaseMSSQL; // Certifique-se que a transação esteja ativa

  pQuery := TFDQuery.Create(nil);
  pQuery.Connection := DMBase.fdconBase;
  pQuery.Transaction := DMBase.fdtrnsBase;

  if (chkLimparRepresentada.Checked = True) then
  begin
    pQuery.Close;
    pQuery.SQL.Clear;
    pQuery.SQL.Add('Delete from TB_PRODUTO_NUTRICIONAL');
    pQuery.ExecSQL;

    if DMBase.fdtrnsBase.Active then
      DMBase.fdtrnsBase.CommitRetaining;

    pQuery.Close;
    pQuery.SQL.Clear;
    pQuery.SQL.Add('Delete from TB_PRODUTO_TRIBUTO');
    pQuery.ExecSQL;

    if DMBase.fdtrnsBase.Active then
      DMBase.fdtrnsBase.CommitRetaining;

    pQuery.Close;
    pQuery.SQL.Clear;
    pQuery.SQL.Add('Delete from TB_PRODUTO');
    pQuery.ExecSQL;

    if DMBase.fdtrnsBase.Active then
      DMBase.fdtrnsBase.CommitRetaining;
  end;

  try
    fdmSelecao.First;
    while not (fdmSelecao.Eof) do
    begin
      // Cria a tabela temporária
      QueryProdutos.Close;
      QueryProdutos.SQL.Clear;
      QueryProdutos.SQL.Add('SELECT * FROM [BDAGENT].[dbo].[tblProdutos] where [proAtivo] = 1 and [proCodRepresentada] = ' + fdqrySelecaoSEL_CODIGO.AsString);
      try
        QueryProdutos.Open();
        QueryProdutos.FetchAll;

        // Configura a barra de progresso
        pgbStatusProdutos.Position := 1;
        pgbStatusProdutos.Properties.Min := 1;
        pgbStatusProdutos.Properties.Max := QueryProdutos.RecordCount;

        Linha := 0;

        if (QueryProdutos.RecordCount > 0) then
        begin
          chkProdutos.Caption := 'Produto/Unidade ' + 'Importando produtos representada: ' + fdqrySelecaoSEL_CODIGO.AsString;
          chkProdutos.Refresh;
          while not(QueryProdutos.Eof) do
          begin
            pQuery.Close;
            pQuery.SQL.Clear;
            pQuery.SQL.Add('update or insert into TB_PRODUTO (PRD_EMPRESA,                            ');
            pQuery.SQL.Add('                                  PRD_ID,                                 ');
            pQuery.SQL.Add('                                  PRD_STATUS,                             ');
            pQuery.SQL.Add('                                  PRD_DESCRICAO,                          ');
            pQuery.SQL.Add('                                  PRD_GRUPO,                              ');
            pQuery.SQL.Add('                                  PRD_SUBGRUPO,                           ');
            pQuery.SQL.Add('                                  PRD_UN_COMPRA,                          ');
            pQuery.SQL.Add('                                  PRD_PRECO_CUSTO,                        ');
            pQuery.SQL.Add('                                  PRD_UN_VENDA,                           ');
            pQuery.SQL.Add('                                  PRD_LUCRO,                              ');
            pQuery.SQL.Add('                                  PRD_PRECO_VENDA,                        ');
            pQuery.SQL.Add('                                  PRD_PESO_LIQUIDO,                       ');
            pQuery.SQL.Add('                                  PRD_PESO_BRUTO,                         ');
            pQuery.SQL.Add('                                  PRD_CONTROLA_ESTOQUE,                   ');
            pQuery.SQL.Add('                                  PRD_TIPO_PRODUTO,                       ');
            pQuery.SQL.Add('                                  PRD_LOCAL,                              ');
            pQuery.SQL.Add('                                  PRD_CALCULA_COMISSAO,                   ');
            pQuery.SQL.Add('                                  PRD_APLICA_DESCONTO,                    ');
            pQuery.SQL.Add('                                  PRD_CAIXA_MASTER,                       ');
            pQuery.SQL.Add('                                  PRD_QTDE_CAIXA,                         ');
            pQuery.SQL.Add('                                  PRD_DT_CADASTRO,                        ');
            pQuery.SQL.Add('                                  PRD_REFERENCIA,                         ');
            pQuery.SQL.Add('                                  PRD_OBSERVACAO,                         ');
            pQuery.SQL.Add('                                  PRD_FATOR_VOLUME,                       ');
            pQuery.SQL.Add('                                  PRD_VOLUME,                             ');
            pQuery.SQL.Add('                                  PRD_REPRESENTADA,                       ');
            pQuery.SQL.Add('                                  PRD_DADOS_TECNICOS,                     ');
            pQuery.SQL.Add('                                  PRD_COMISSAO_FATURAMENTO,               ');
            pQuery.SQL.Add('                                  PRD_COMISSAO_RECBTO,                    ');
            pQuery.SQL.Add('                                  PRD_CODIGO,                             ');
            pQuery.SQL.Add('                                  PRD_PRODUTO_REPRESENTADA)               ');
            pQuery.SQL.Add('Values (:PRD_EMPRESA,                                                     ');
            pQuery.SQL.Add('        :PRD_ID,                                                          ');
            pQuery.SQL.Add('        :PRD_STATUS,                                                      ');
            pQuery.SQL.Add('        :PRD_DESCRICAO,                                                   ');
            pQuery.SQL.Add('        :PRD_GRUPO,                                                       ');
            pQuery.SQL.Add('        :PRD_SUBGRUPO,                                                    ');
            pQuery.SQL.Add('        :PRD_UN_COMPRA,                                                   ');
            pQuery.SQL.Add('        :PRD_PRECO_CUSTO,                                                 ');
            pQuery.SQL.Add('        :PRD_UN_VENDA,                                                    ');
            pQuery.SQL.Add('        :PRD_LUCRO,                                                       ');
            pQuery.SQL.Add('        :PRD_PRECO_VENDA,                                                 ');
            pQuery.SQL.Add('        :PRD_PESO_LIQUIDO,                                                ');
            pQuery.SQL.Add('        :PRD_PESO_BRUTO,                                                  ');
            pQuery.SQL.Add('        :PRD_CONTROLA_ESTOQUE,                                            ');
            pQuery.SQL.Add('        :PRD_TIPO_PRODUTO,                                                ');
            pQuery.SQL.Add('        :PRD_LOCAL,                                                       ');
            pQuery.SQL.Add('        :PRD_CALCULA_COMISSAO,                                            ');
            pQuery.SQL.Add('        :PRD_APLICA_DESCONTO,                                             ');
            pQuery.SQL.Add('        :PRD_CAIXA_MASTER,                                                ');
            pQuery.SQL.Add('        :PRD_QTDE_CAIXA,                                                  ');
            pQuery.SQL.Add('        :PRD_DT_CADASTRO,                                                 ');
            pQuery.SQL.Add('        :PRD_REFERENCIA,                                                  ');
            pQuery.SQL.Add('        :PRD_OBSERVACAO,                                                  ');
            pQuery.SQL.Add('        :PRD_FATOR_VOLUME,                                                ');
            pQuery.SQL.Add('        :PRD_VOLUME,                                                      ');
            pQuery.SQL.Add('        :PRD_REPRESENTADA,                                                ');
            pQuery.SQL.Add('        :PRD_DADOS_TECNICOS,                                              ');
            pQuery.SQL.Add('        :PRD_COMISSAO_FATURAMENTO,                                        ');
            pQuery.SQL.Add('        :PRD_COMISSAO_RECBTO,                                             ');
            pQuery.SQL.Add('        :PRD_CODIGO,                                                      ');
            pQuery.SQL.Add('        :PRD_PRODUTO_REPRESENTADA)                                        ');
            pQuery.SQL.Add('Matching (PRD_EMPRESA, PRD_ID)                                            ');

            pCodigoProduto := TGlobal.GetInstance.proximoID('TB_PRODUTO');

            pQuery.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            pQuery.ParamByName('PRD_ID').AsInteger := pCodigoProduto;
            pQuery.ParamByName('PRD_STATUS').AsString := 'A';
            pQuery.ParamByName('PRD_DESCRICAO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryProdutos.FieldByName('proNome').AsString, True)));

            if (QueryProdutos.FieldByName('proCodGrupo').AsInteger > 0) then
              pQuery.ParamByName('PRD_GRUPO').AsInteger := QueryProdutos.FieldByName('proCodGrupo').AsInteger;

            if (QueryProdutos.FieldByName('proCodSubGrupo').AsInteger > 0) then
              pQuery.ParamByName('PRD_SUBGRUPO').AsInteger := QueryProdutos.FieldByName('proCodSubGrupo').AsInteger;

            pQuery.ParamByName('PRD_UN_COMPRA').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryProdutos.FieldByName('proUnidadeVenda').AsString, True)));
            pQuery.ParamByName('PRD_UN_VENDA').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryProdutos.FieldByName('proUnidadeVenda').AsString, True)));
            pQuery.ParamByName('PRD_PRECO_VENDA').AsCurrency := QueryProdutos.FieldByName('proPreco').AsCurrency;
            pQuery.ParamByName('PRD_PESO_LIQUIDO').AsCurrency := QueryProdutos.FieldByName('proPesoLiquido').AsCurrency;
            pQuery.ParamByName('PRD_PESO_BRUTO').AsCurrency := QueryProdutos.FieldByName('proPesoBruto').AsCurrency;
            pQuery.ParamByName('PRD_CONTROLA_ESTOQUE').AsString := 'S';
            pQuery.ParamByName('PRD_TIPO_PRODUTO').AsString := 'N';
            pQuery.ParamByName('PRD_CALCULA_COMISSAO').AsString := 'S';
            pQuery.ParamByName('PRD_APLICA_DESCONTO').AsString := 'S';
            pQuery.ParamByName('PRD_CAIXA_MASTER').AsCurrency := QueryProdutos.FieldByName('proQtdUnidadeVenda').AsCurrency;
            pQuery.ParamByName('PRD_DT_CADASTRO').AsDateTime := QueryProdutos.FieldByName('proDataInclusao').AsDateTime;
            pQuery.ParamByName('PRD_OBSERVACAO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryProdutos.FieldByName('proDadosTecnicos').AsString, True)));
            pQuery.ParamByName('PRD_REPRESENTADA').AsInteger := QueryProdutos.FieldByName('proCodRepresentada').AsInteger;
            pQuery.ParamByName('PRD_COMISSAO_FATURAMENTO').AsCurrency := QueryProdutos.FieldByName('proComissaoFatura').AsCurrency;
            pQuery.ParamByName('PRD_COMISSAO_RECBTO').AsCurrency := QueryProdutos.FieldByName('proComissaoRecbto').AsCurrency;
            pQuery.ParamByName('PRD_CODIGO').AsString := QueryProdutos.FieldByName('proCodigo').AsString;
            pQuery.ParamByName('PRD_PRODUTO_REPRESENTADA').AsString := QueryProdutos.FieldByName('proProdutoRepresentada').AsString;
            pQuery.ExecSQL;

            // Commit da transação
            if DMBase.fdtrnsBase.Active then
              DMBase.fdtrnsBase.CommitRetaining;

            pQuery.Close;
            pQuery.SQL.Clear;
            pQuery.SQL.Add('    update or insert into TB_PRODUTO_TRIBUTO (PRDT_EMPRESA,                ');
            pQuery.SQL.Add('                                              PRDT_PRODUTO,                ');
            pQuery.SQL.Add('                                              PRDT_ICMS_MVA,               ');
            pQuery.SQL.Add('                                              PRDT_IPI_ALIQ)               ');
            pQuery.SQL.Add('    values (:PRDT_EMPRESA, :PRDT_PRODUTO, :PRDT_ICMS_MVA, :PRDT_IPI_ALIQ)  ');
            pQuery.SQL.Add('    matching (PRDT_EMPRESA, PRDT_PRODUTO)                                  ');
            pQuery.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            pQuery.ParamByName('PRDT_PRODUTO').AsInteger := pCodigoProduto;
            pQuery.ParamByName('PRDT_ICMS_MVA').AsCurrency := QueryProdutos.FieldByName('proFatorST').AsCurrency;
            pQuery.ParamByName('PRDT_IPI_ALIQ').AsCurrency := QueryProdutos.FieldByName('proAliquotaIpi').AsCurrency;
            pQuery.ExecSQL;

            // Commit da transação
            if DMBase.fdtrnsBase.Active then
              DMBase.fdtrnsBase.CommitRetaining;

            pQuery.Close;
            pQuery.SQL.Clear;
            pQuery.SQL.Add('    update or insert into TB_PRODUTO_NUTRICIONAL (PRDN_EMPRESA, PRDN_PRODUTO)                ');
            pQuery.SQL.Add('    values (:PRDN_EMPRESA, :PRDN_PRODUTO)                                                    ');
            pQuery.SQL.Add('    matching (PRDN_EMPRESA, PRDN_PRODUTO)                                                    ');
            pQuery.ParamByName('PRDN_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            pQuery.ParamByName('PRDN_PRODUTO').AsInteger := pCodigoProduto;
            pQuery.ExecSQL;

            // Commit da transação
            if DMBase.fdtrnsBase.Active then
              DMBase.fdtrnsBase.CommitRetaining;

            Inc(Linha);
            pgbStatusProdutos.Position := Linha;
            pgbStatusProdutos.Refresh;

            QueryProdutos.Next;
          end;
        end;
      finally
        QueryProdutos.Close
      end;
      fdmSelecao.Next;
    end;

    // Commit da transação
    if DMBase.fdtrnsBase.Active then
      DMBase.fdtrnsBase.CommitRetaining;

    btnCancelar.Enabled := True;
  finally
    FreeAndNil(pQuery);
  end;
end;

procedure TfrmManImportarDados.ImportarRepresantada;
var
  QueryRepresentada, pQuery: TFDQuery;
  vCidade: TCidade;
  Linha: Integer;
begin
  Linha := 0;

  QueryRepresentada := TFDQuery.Create(nil);
  QueryRepresentada.Connection := FDConnection1;
  QueryRepresentada.Transaction := fdtrnsBaseMSSQL; // Certifique-se que a transação esteja ativa

  pQuery := TFDQuery.Create(nil);
  pQuery.Connection := DMBase.fdconBase;
  pQuery.Transaction := DMBase.fdtrnsBase;

  if (chkLimparRepresentada.Checked = True) then
  begin
    pQuery.Close;
    pQuery.SQL.Clear;
    pQuery.SQL.Add('Delete from TB_REPRESENTADA  ');
    pQuery.ExecSQL;

    if DMBase.fdtrnsBase.Active then
      DMBase.fdtrnsBase.CommitRetaining;
  end;

  try
    ConstruiSplash('Aguarde... Importando dados das representadas.', 'V', True);
    fdmSelecao.First;

    // Configura a barra de progresso
    FrmSplash.pbProgresso.Position := 1;
    FrmSplash.pbProgresso.Properties.Min := 1;
    FrmSplash.pbProgresso.Properties.Max := fdmSelecao.RecordCount;

    while not (fdmSelecao.Eof) do
    begin
      // Cria a tabela temporária
      QueryRepresentada.Close;
      QueryRepresentada.SQL.Clear;
      QueryRepresentada.SQL.Add('SELECT * FROM [BDAGENT].[dbo].[tblRepresentadas] WHERE [repCodigo] = ' + fdqrySelecaoSEL_CODIGO.AsString);
      try
        QueryRepresentada.Open();
        QueryRepresentada.FetchAll;
        if (QueryRepresentada.RecordCount > 0) then
        begin
          while not(QueryRepresentada.Eof) do
          begin
            pQuery.Close;
            pQuery.SQL.Clear;
            pQuery.SQL.Add('update or insert into TB_REPRESENTADA (REP_EMPRESA,              ');
            pQuery.SQL.Add('                                       REP_ID,                   ');
            pQuery.SQL.Add('                                       REP_TIPO_PESSOA,          ');
            pQuery.SQL.Add('                                       REP_RSOCIAL_NOME,         ');
            pQuery.SQL.Add('                                       REP_FANTASIA_APELIDO,     ');
            pQuery.SQL.Add('                                       REP_CNPJ_CPF,             ');
            pQuery.SQL.Add('                                       REP_IE_RG,                ');
            pQuery.SQL.Add('                                       REP_ENDERECO,             ');
            pQuery.SQL.Add('                                       REP_COMPLEMENTO,          ');
            pQuery.SQL.Add('                                       REP_NUMERO,               ');
            pQuery.SQL.Add('                                       REP_BAIRRO,               ');
            pQuery.SQL.Add('                                       REP_CIDADE,               ');
            pQuery.SQL.Add('                                       REP_CEP,                  ');
            pQuery.SQL.Add('                                       REP_TELEFONE,             ');
            pQuery.SQL.Add('                                       REP_FAX,                  ');
            pQuery.SQL.Add('                                       REP_CELULAR,              ');
            pQuery.SQL.Add('                                       REP_EMAIL,                ');
            pQuery.SQL.Add('                                       REP_CONTATO,              ');
            pQuery.SQL.Add('                                       REP_OBSERVACAO,           ');
            pQuery.SQL.Add('                                       REP_DT_CADASTRO,          ');
            pQuery.SQL.Add('                                       REP_DT_INSTITUICAO,       ');
            pQuery.SQL.Add('                                       REP_STATUS,               ');
            pQuery.SQL.Add('                                       REP_COMISSAO_FATURAMENTO, ');
            pQuery.SQL.Add('                                       REP_COMISSAO_RECEBIMENTO, ');
            pQuery.SQL.Add('                                       REP_COMISSAO_IPI,         ');
            pQuery.SQL.Add('                                       REP_COMERCIALIZACAO,      ');
            pQuery.SQL.Add('                                       REP_PRAZO_ENTREGA,        ');
            pQuery.SQL.Add('                                       REP_BANCO,                ');
            pQuery.SQL.Add('                                       REP_AGENCIA,              ');
            pQuery.SQL.Add('                                       REP_NUMERO_CONTA,         ');
            pQuery.SQL.Add('                                       REP_INSC_MUNICIPAL,       ');
            pQuery.SQL.Add('                                       REP_TELEFONE2,            ');
            pQuery.SQL.Add('                                       REP_TITULAR_CONTA)        ');
            pQuery.SQL.Add('values (                               :REP_EMPRESA,              ');
            pQuery.SQL.Add('                                       :REP_ID,                   ');
            pQuery.SQL.Add('                                       :REP_TIPO_PESSOA,          ');
            pQuery.SQL.Add('                                       :REP_RSOCIAL_NOME,         ');
            pQuery.SQL.Add('                                       :REP_FANTASIA_APELIDO,     ');
            pQuery.SQL.Add('                                       :REP_CNPJ_CPF,             ');
            pQuery.SQL.Add('                                       :REP_IE_RG,                ');
            pQuery.SQL.Add('                                       :REP_ENDERECO,             ');
            pQuery.SQL.Add('                                       :REP_COMPLEMENTO,          ');
            pQuery.SQL.Add('                                       :REP_NUMERO,               ');
            pQuery.SQL.Add('                                       :REP_BAIRRO,               ');
            pQuery.SQL.Add('                                       :REP_CIDADE,               ');
            pQuery.SQL.Add('                                       :REP_CEP,                  ');
            pQuery.SQL.Add('                                       :REP_TELEFONE,             ');
            pQuery.SQL.Add('                                       :REP_FAX,                  ');
            pQuery.SQL.Add('                                       :REP_CELULAR,              ');
            pQuery.SQL.Add('                                       :REP_EMAIL,                ');
            pQuery.SQL.Add('                                       :REP_CONTATO,              ');
            pQuery.SQL.Add('                                       :REP_OBSERVACAO,           ');
            pQuery.SQL.Add('                                       :REP_DT_CADASTRO,          ');
            pQuery.SQL.Add('                                       :REP_DT_INSTITUICAO,       ');
            pQuery.SQL.Add('                                       :REP_STATUS,               ');
            pQuery.SQL.Add('                                       :REP_COMISSAO_FATURAMENTO, ');
            pQuery.SQL.Add('                                       :REP_COMISSAO_RECEBIMENTO, ');
            pQuery.SQL.Add('                                       :REP_COMISSAO_IPI,         ');
            pQuery.SQL.Add('                                       :REP_COMERCIALIZACAO,      ');
            pQuery.SQL.Add('                                       :REP_PRAZO_ENTREGA,        ');
            pQuery.SQL.Add('                                       :REP_BANCO,                ');
            pQuery.SQL.Add('                                       :REP_AGENCIA,              ');
            pQuery.SQL.Add('                                       :REP_NUMERO_CONTA,         ');
            pQuery.SQL.Add('                                       :REP_INSC_MUNICIPAL,       ');
            pQuery.SQL.Add('                                       :REP_TELEFONE2,            ');
            pQuery.SQL.Add('                                       :REP_TITULAR_CONTA)        ');
            pQuery.SQL.Add('matching (REP_EMPRESA, REP_ID)                                                                                        ');

            pQuery.ParamByName('REP_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            pQuery.ParamByName('REP_ID').AsInteger := QueryRepresentada.FieldByName('repCodigo').AsInteger;
            pQuery.ParamByName('REP_TIPO_PESSOA').AsString := 'J';
            pQuery.ParamByName('REP_RSOCIAL_NOME').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryRepresentada.FieldByName('repRazaoSocial').AsString, True)));
            pQuery.ParamByName('REP_FANTASIA_APELIDO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryRepresentada.FieldByName('repNomeFantasia').AsString, True)));
            pQuery.ParamByName('REP_CNPJ_CPF').AsString := Trim(TGlobal.GetInstance.RemoveMascara(QueryRepresentada.FieldByName('repCnpj').AsString));
            pQuery.ParamByName('REP_IE_RG').AsString := Trim(TGlobal.GetInstance.RemoveMascara(QueryRepresentada.FieldByName('repInscricaoEstadual').AsString));
            pQuery.ParamByName('REP_ENDERECO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryRepresentada.FieldByName('repEndereco').AsString, True)));
            pQuery.ParamByName('REP_BAIRRO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryRepresentada.FieldByName('repBairro').AsString, True)));

            vCidade := UClassCidade.RetornarDadosCidade(0,
                                                        EmptyStr,
                                                        QueryRepresentada.FieldByName('repNomeCidade').AsString,
                                                        QueryRepresentada.FieldByName('repUf').AsString);
            try
              pQuery.ParamByName('REP_CIDADE').AsInteger := vCidade.CidId;
            finally
              FreeAndNil(vCidade);
            end;

            pQuery.ParamByName('REP_CEP').AsString := Trim(TGlobal.GetInstance.RemoveMascara(QueryRepresentada.FieldByName('repCep').AsString));
            pQuery.ParamByName('REP_TELEFONE').AsString := QueryRepresentada.FieldByName('repTelefone1').AsString;
            pQuery.ParamByName('REP_FAX').AsString := QueryRepresentada.FieldByName('repFax').AsString;
            pQuery.ParamByName('REP_CELULAR').AsString := QueryRepresentada.FieldByName('repCelular').AsString;
            pQuery.ParamByName('REP_EMAIL').AsString := QueryRepresentada.FieldByName('repEmail').AsString;
            pQuery.ParamByName('REP_OBSERVACAO').AsString := Copy(UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryRepresentada.FieldByName('repObs').AsString, True))), 1, 2000);
            pQuery.ParamByName('REP_STATUS').AsString := 'A';
            pQuery.ParamByName('REP_COMISSAO_FATURAMENTO').AsCurrency := QueryRepresentada.FieldByName('repComissaoFatura').AsCurrency;
            pQuery.ParamByName('REP_COMISSAO_RECEBIMENTO').AsCurrency := QueryRepresentada.FieldByName('repComissaoRecbto').AsCurrency;
            pQuery.ParamByName('REP_COMISSAO_IPI').AsString :=  ifthen(QueryRepresentada.FieldByName('repComissaoSobreIPI').AsString = 'False', 'N', 'S');
            pQuery.ParamByName('REP_COMERCIALIZACAO').AsString := TGlobal.GetInstance.SubstituirCaracterEspecial(QueryRepresentada.FieldByName('repComercializacao').AsString, True);
            pQuery.ParamByName('REP_PRAZO_ENTREGA').AsInteger := StrToIntDef(QueryRepresentada.FieldByName('repPrazoEntrega').AsString, 0);
            pQuery.ParamByName('REP_BANCO').AsString := QueryRepresentada.FieldByName('repCodBanco').AsString;
            pQuery.ParamByName('REP_AGENCIA').AsString := QueryRepresentada.FieldByName('repAgencia').AsString;
            pQuery.ParamByName('REP_NUMERO_CONTA').AsString := QueryRepresentada.FieldByName('repNumeroConta').AsString;
            pQuery.ParamByName('REP_TITULAR_CONTA').AsString := QueryRepresentada.FieldByName('repTitular').AsString;
            pQuery.ParamByName('REP_INSC_MUNICIPAL').AsString := TGlobal.GetInstance.RemoveMascara(QueryRepresentada.FieldByName('repInscricaoMunicipal').AsString);
            pQuery.ParamByName('REP_TELEFONE2').AsString := QueryRepresentada.FieldByName('repTelefone2').AsString;;
            pQuery.ExecSQL;

            Inc(Linha);
            FrmSplash.pbProgresso.Position := Linha;
            FrmSplash.Refresh;

            QueryRepresentada.Next;
          end;
        end;
      finally
        QueryRepresentada.Close
      end;
      fdmSelecao.Next;
    end;

    // Commit da transação
    if DMBase.fdtrnsBase.Active then
      DMBase.fdtrnsBase.CommitRetaining;

    btnCancelar.Enabled := True;
  finally
    DestruirSplash;
    FreeAndNil(pQuery);
  end;
end;

procedure TfrmManImportarDados.ImportarSubGrupo;
var
  QuerySubGrupo, pQuery: TFDQuery;
  Linha: Integer;
begin
  Linha := 0;

  QuerySubGrupo := TFDQuery.Create(nil);
  QuerySubGrupo.Connection := FDConnection1;
  QuerySubGrupo.Transaction := fdtrnsBaseMSSQL; // Certifique-se que a transação esteja ativa

  pQuery := TFDQuery.Create(nil);
  pQuery.Connection := DMBase.fdconBase;
  pQuery.Transaction := DMBase.fdtrnsBase;

  try
    // Cria a tabela temporária
    QuerySubGrupo.Close;
    QuerySubGrupo.SQL.Clear;
    QuerySubGrupo.SQL.Add('SELECT * FROM [BDAGENT].[dbo].[tblGruposProdutos] where [gprNivel] = ''S''');
    try
      QuerySubGrupo.Open();
      QuerySubGrupo.FetchAll;

      if (QuerySubGrupo.RecordCount > 0) then
      begin
        // Configura a barra de progresso
        pgbStatusGrupo.Position := 1;
        pgbStatusGrupo.Properties.Min := 1;
        pgbStatusGrupo.Properties.Max := QuerySubGrupo.RecordCount;

        while not(QuerySubGrupo.Eof) do
        begin
          pQuery.Close;
          pQuery.SQL.Clear;
          pQuery.SQL.Add(' update or insert into TB_PROD_SUB_GRUPO (PSGR_EMPRESA,    ');
          pQuery.SQL.Add('                                         PSGR_ID,          ');
          pQuery.SQL.Add('                                         PSGR_DESCRICAO,   ');
          pQuery.SQL.Add('                                         PSGR_GRUPO)       ');
          pQuery.SQL.Add(' Values (:PSGR_EMPRESA,                                    ');
          pQuery.SQL.Add('        :PSGR_ID,                                          ');
          pQuery.SQL.Add('        :PSGR_DESCRICAO,                                   ');
          pQuery.SQL.Add('        :PSGR_GRUPO)                                       ');
          pQuery.SQL.Add(' Matching (PSGR_EMPRESA, PSGR_ID)                          ');

          pQuery.ParamByName('PSGR_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          pQuery.ParamByName('PSGR_ID').AsInteger := QuerySubGrupo.FieldByName('gprCodigo').AsInteger;
          pQuery.ParamByName('PSGR_DESCRICAO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QuerySubGrupo.FieldByName('gprNome').AsString, True)));
          pQuery.ParamByName('PSGR_GRUPO').AsInteger := QuerySubGrupo.FieldByName('gprCodGrupo').AsInteger;

          try
            pQuery.ExecSQL;
          except

          end;

          Inc(Linha);
          pgbStatusGrupo.Position := Linha;
          pgbStatusGrupo.Refresh;

          QuerySubGrupo.Next;
        end;
      end;
    finally
      QuerySubGrupo.Close
    end;

    // Commit da transação
    if DMBase.fdtrnsBase.Active then
      DMBase.fdtrnsBase.CommitRetaining;

    btnCancelar.Enabled := True;
  finally
    FreeAndNil(pQuery);
  end;
end;

procedure TfrmManImportarDados.ImportarUnidade;
var
  QueryUnid, pQuery: TFDQuery;
  Linha: Integer;
begin
  Linha := 0;

  QueryUnid := TFDQuery.Create(nil);
  QueryUnid.Connection := FDConnection1;
  QueryUnid.Transaction := fdtrnsBaseMSSQL; // Certifique-se que a transação esteja ativa

  pQuery := TFDQuery.Create(nil);
  pQuery.Connection := DMBase.fdconBase;
  pQuery.Transaction := DMBase.fdtrnsBase;

  pQuery.Close;
  pQuery.SQL.Clear;
  pQuery.SQL.Add('Delete from TB_UNIDADE_MEDIDA');
  pQuery.ExecSQL;

  if DMBase.fdtrnsBase.Active then
    DMBase.fdtrnsBase.CommitRetaining;

  try
    // Cria a tabela temporária
    QueryUnid.Close;
    QueryUnid.SQL.Clear;
    QueryUnid.SQL.Add('SELECT * FROM [BDAGENT].[dbo].[tblUnidades]');
    try
      QueryUnid.Open();
      QueryUnid.FetchAll;

      if (QueryUnid.RecordCount > 0) then
      begin
        // Configura a barra de progresso
        pgbStatusProdutos.Position := 1;
        pgbStatusProdutos.Properties.Min := 1;
        pgbStatusProdutos.Properties.Max := QueryUnid.RecordCount;

        while not(QueryUnid.Eof) do
        begin
          pQuery.Close;
          pQuery.SQL.Clear;
          pQuery.SQL.Add(' update or insert into TB_UNIDADE_MEDIDA (UN_SIGLA,        ');
          pQuery.SQL.Add('                                          UN_DESCRICAO,    ');
          pQuery.SQL.Add('                                          UN_FRACIONADO)   ');
          pQuery.SQL.Add(' values (:UN_SIGLA,                                        ');
          pQuery.SQL.Add('         :UN_DESCRICAO,                                    ');
          pQuery.SQL.Add('         :UN_FRACIONADO)                                   ');
          pQuery.SQL.Add(' matching (UN_SIGLA)                                       ');

          pQuery.ParamByName('UN_SIGLA').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryUnid.FieldByName('uniCodigo').AsString, True)));
          pQuery.ParamByName('UN_DESCRICAO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryUnid.FieldByName('uniNome').AsString, True)));

          pQuery.ExecSQL;

          Inc(Linha);
          pgbStatusProdutos.Position := Linha;
          pgbStatusProdutos.Refresh;

          QueryUnid.Next;
        end;
      end;
    finally
      QueryUnid.Close
    end;

    // Commit da transação
    if DMBase.fdtrnsBase.Active then
      DMBase.fdtrnsBase.CommitRetaining;

    btnCancelar.Enabled := True;
  finally
    FreeAndNil(pQuery);
  end;
end;

procedure TfrmManImportarDados.ImportarVendedor;
var
  QueryVendedor, pQuery: TFDQuery;
  vCidade: TCidade;
  Linha: Integer;
begin
  Linha := 0;

  QueryVendedor := TFDQuery.Create(nil);
  QueryVendedor.Connection := FDConnection1;
  QueryVendedor.Transaction := fdtrnsBaseMSSQL; // Certifique-se que a transação esteja ativa

  pQuery := TFDQuery.Create(nil);
  pQuery.Connection := DMBase.fdconBase;
  pQuery.Transaction := DMBase.fdtrnsBase;

  pQuery.Close;
  pQuery.SQL.Clear;
  pQuery.SQL.Add('Delete from TB_VENDEDOR');
  pQuery.ExecSQL;

  if DMBase.fdtrnsBase.Active then
    DMBase.fdtrnsBase.CommitRetaining;

  try
    // Cria a tabela temporária
    QueryVendedor.Close;
    QueryVendedor.SQL.Clear;
    QueryVendedor.SQL.Add('SELECT * FROM [BDAGENT].[dbo].[tblVendedores] WHERE [venAtivo] = 1');
    try
      QueryVendedor.Open();
      QueryVendedor.FetchAll;

      if (QueryVendedor.RecordCount > 0) then
      begin
        // Configura a barra de progresso
        pgbStatusVendedor.Position := 1;
        pgbStatusVendedor.Properties.Min := 1;
        pgbStatusVendedor.Properties.Max := QueryVendedor.RecordCount;

        while not(QueryVendedor.Eof) do
        begin
          pQuery.Close;
          pQuery.SQL.Clear;
          pQuery.SQL.Add(' update or insert into TB_VENDEDOR (VDR_EMPRESA,                        ');
          pQuery.SQL.Add('                                   VDR_ID,                              ');
          pQuery.SQL.Add('                                   VDR_TIPO_PESSOA,                     ');
          pQuery.SQL.Add('                                   VDR_RSOCIAL_NOME,                    ');
          pQuery.SQL.Add('                                   VDR_FANTASIA_APELIDO,                ');
          pQuery.SQL.Add('                                   VDR_CNPJ_CPF,                        ');
          pQuery.SQL.Add('                                   VDR_IE_RG,                           ');
          pQuery.SQL.Add('                                   VDR_ENDERECO,                        ');
          pQuery.SQL.Add('                                   VDR_COMPLEMENTO,                     ');
          pQuery.SQL.Add('                                   VDR_NUMERO,                          ');
          pQuery.SQL.Add('                                   VDR_BAIRRO,                          ');
          pQuery.SQL.Add('                                   VDR_CIDADE,                          ');
          pQuery.SQL.Add('                                   VDR_CEP,                             ');
          pQuery.SQL.Add('                                   VDR_TELEFONE,                        ');
          pQuery.SQL.Add('                                   VDR_FAX,                             ');
          pQuery.SQL.Add('                                   VDR_CELULAR,                         ');
          pQuery.SQL.Add('                                   VDR_EMAIL,                           ');
          pQuery.SQL.Add('                                   VDR_CONTATO,                         ');
          pQuery.SQL.Add('                                   VDR_OBSERVACAO,                      ');
          pQuery.SQL.Add('                                   VDR_DT_CADASTRO,                     ');
          pQuery.SQL.Add('                                   VDR_DT_NASCIMENTO,                   ');
          pQuery.SQL.Add('                                   VDR_STATUS,                          ');
          pQuery.SQL.Add('                                   VDR_COMISSAO,                        ');
          pQuery.SQL.Add('                                   VDR_SUPERVISOR,                      ');
          pQuery.SQL.Add('                                   VDR_SENHA,                           ');
          pQuery.SQL.Add('                                   VDR_LOGIN,                           ');
          pQuery.SQL.Add('                                   VDR_OBJETIVO_VENDA,                  ');
          pQuery.SQL.Add('                                   VDR_PREMIO_OBJ_VENDA,                ');
          pQuery.SQL.Add('                                   VDR_ADIMPLENCIA,                     ');
          pQuery.SQL.Add('                                   VDR_PREMIO_ADIMPLENCIA,              ');
          pQuery.SQL.Add('                                   VDR_FORNECEDOR,                      ');
          pQuery.SQL.Add('                                   VDR_COD_SUPERVISOR,                  ');
          pQuery.SQL.Add('                                   VDR_SALDO_FLEX_CONCEDIDO,            ');
          pQuery.SQL.Add('                                   VDR_SALDO_FLEX_CONSOLIDADO,          ');
          pQuery.SQL.Add('                                   VDR_UTILIZA_SALDO_FLEX,              ');
          pQuery.SQL.Add('                                   VDR_BANCO,                           ');
          pQuery.SQL.Add('                                   VDR_AGENCIA,                         ');
          pQuery.SQL.Add('                                   VDR_NUMERO_CONTA)                    ');
          pQuery.SQL.Add(' Values (:VDR_EMPRESA,                                                  ');
          pQuery.SQL.Add('        :VDR_ID,                                                        ');
          pQuery.SQL.Add('        :VDR_TIPO_PESSOA,                                               ');
          pQuery.SQL.Add('        :VDR_RSOCIAL_NOME,                                              ');
          pQuery.SQL.Add('        :VDR_FANTASIA_APELIDO,                                          ');
          pQuery.SQL.Add('        :VDR_CNPJ_CPF,                                                  ');
          pQuery.SQL.Add('        :VDR_IE_RG,                                                     ');
          pQuery.SQL.Add('        :VDR_ENDERECO,                                                  ');
          pQuery.SQL.Add('        :VDR_COMPLEMENTO,                                               ');
          pQuery.SQL.Add('        :VDR_NUMERO,                                                    ');
          pQuery.SQL.Add('        :VDR_BAIRRO,                                                    ');
          pQuery.SQL.Add('        :VDR_CIDADE,                                                    ');
          pQuery.SQL.Add('        :VDR_CEP,                                                       ');
          pQuery.SQL.Add('        :VDR_TELEFONE,                                                  ');
          pQuery.SQL.Add('        :VDR_FAX,                                                       ');
          pQuery.SQL.Add('        :VDR_CELULAR,                                                   ');
          pQuery.SQL.Add('        :VDR_EMAIL,                                                     ');
          pQuery.SQL.Add('        :VDR_CONTATO,                                                   ');
          pQuery.SQL.Add('        :VDR_OBSERVACAO,                                                ');
          pQuery.SQL.Add('        :VDR_DT_CADASTRO,                                               ');
          pQuery.SQL.Add('        :VDR_DT_NASCIMENTO,                                             ');
          pQuery.SQL.Add('        :VDR_STATUS,                                                    ');
          pQuery.SQL.Add('        :VDR_COMISSAO,                                                  ');
          pQuery.SQL.Add('        :VDR_SUPERVISOR,                                                ');
          pQuery.SQL.Add('        :VDR_SENHA,                                                     ');
          pQuery.SQL.Add('        :VDR_LOGIN,                                                     ');
          pQuery.SQL.Add('        :VDR_OBJETIVO_VENDA,                                            ');
          pQuery.SQL.Add('        :VDR_PREMIO_OBJ_VENDA,                                          ');
          pQuery.SQL.Add('        :VDR_ADIMPLENCIA,                                               ');
          pQuery.SQL.Add('        :VDR_PREMIO_ADIMPLENCIA,                                        ');
          pQuery.SQL.Add('        :VDR_FORNECEDOR,                                                ');
          pQuery.SQL.Add('        :VDR_COD_SUPERVISOR,                                            ');
          pQuery.SQL.Add('        :VDR_SALDO_FLEX_CONCEDIDO,                                      ');
          pQuery.SQL.Add('        :VDR_SALDO_FLEX_CONSOLIDADO,                                    ');
          pQuery.SQL.Add('        :VDR_UTILIZA_SALDO_FLEX,                                        ');
          pQuery.SQL.Add('        :VDR_BANCO,                                                     ');
          pQuery.SQL.Add('        :VDR_AGENCIA,                                                   ');
          pQuery.SQL.Add('        :VDR_NUMERO_CONTA)                                              ');
          pQuery.SQL.Add(' Matching (VDR_EMPRESA, VDR_ID)                                         ');

          pQuery.ParamByName('VDR_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          pQuery.ParamByName('VDR_ID').AsInteger := QueryVendedor.FieldByName('venCodigo').AsInteger;
          pQuery.ParamByName('VDR_TIPO_PESSOA').AsString := IfThen(QueryVendedor.FieldByName('venPessoa').AsString = 'PJ', 'J', 'F');
          pQuery.ParamByName('VDR_RSOCIAL_NOME').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryVendedor.FieldByName('venRazaoSocial').AsString, True)));
          pQuery.ParamByName('VDR_FANTASIA_APELIDO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryVendedor.FieldByName('venRazaoSocial').AsString, True)));

          pQuery.ParamByName('VDR_CNPJ_CPF').AsString := IfThen(QueryVendedor.FieldByName('venPessoa').AsString = 'PJ',
                                                                Trim(TGlobal.GetInstance.RemoveMascara(QueryVendedor.FieldByName('venCnpj').AsString)),
                                                                Trim(TGlobal.GetInstance.RemoveMascara(QueryVendedor.FieldByName('venCpf').AsString)));

          pQuery.ParamByName('VDR_IE_RG').AsString := IfThen(QueryVendedor.FieldByName('venPessoa').AsString = 'PJ',
                                                             Trim(TGlobal.GetInstance.RemoveMascara(QueryVendedor.FieldByName('venInscricaoEstadual').AsString)),
                                                             '');

          pQuery.ParamByName('VDR_ENDERECO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryVendedor.FieldByName('venEndereco').AsString, True)));
          pQuery.ParamByName('VDR_COMPLEMENTO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryVendedor.FieldByName('venComplemento').AsString, True)));
          pQuery.ParamByName('VDR_BAIRRO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryVendedor.FieldByName('venBairro').AsString, True)));

          vCidade := UClassCidade.RetornarDadosCidade(0, EmptyStr, QueryVendedor.FieldByName('venNomeCidade').AsString, QueryVendedor.FieldByName('venUF').AsString);
          try
            if vCidade.CidId > 0 then
              pQuery.ParamByName('VDR_CIDADE').AsInteger := vCidade.CidId;
          finally
            FreeAndNil(vCidade);
          end;

          pQuery.ParamByName('VDR_CEP').AsString := Trim(TGlobal.GetInstance.RemoveMascara(QueryVendedor.FieldByName('venCEP').AsString));
          pQuery.ParamByName('VDR_TELEFONE').AsString := QueryVendedor.FieldByName('venTelefone').AsString;
          pQuery.ParamByName('VDR_FAX').AsString := QueryVendedor.FieldByName('venFax').AsString;
          pQuery.ParamByName('VDR_CELULAR').AsString := QueryVendedor.FieldByName('venCelular').AsString;
          pQuery.ParamByName('VDR_EMAIL').AsString := QueryVendedor.FieldByName('venEmail').AsString;
          pQuery.ParamByName('VDR_CONTATO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryVendedor.FieldByName('venContato').AsString, True)));
          pQuery.ParamByName('VDR_OBSERVACAO').AsString := Trim(Copy(UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryVendedor.FieldByName('venObs').AsString, True))), 1,2000));
          pQuery.ParamByName('VDR_STATUS').AsString := IfThen(QueryVendedor.FieldByName('venAtivo').AsBoolean = True, 'A', 'I');
          pQuery.ParamByName('VDR_COMISSAO').AsCurrency := QueryVendedor.FieldByName('venComissaoPadrao').AsCurrency;
          pQuery.ParamByName('VDR_BANCO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryVendedor.FieldByName('venCodBanco').AsString, True)));
          pQuery.ParamByName('VDR_AGENCIA').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryVendedor.FieldByName('venNumAgencia').AsString, True)));
          pQuery.ParamByName('VDR_NUMERO_CONTA').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryVendedor.FieldByName('venNumConta').AsString, True)));

          pQuery.ExecSQL;

          Inc(Linha);
          pgbStatusVendedor.Position := Linha;
          pgbStatusVendedor.Refresh;

          QueryVendedor.Next;
        end;
      end;
    finally
      QueryVendedor.Close
    end;

    // Commit da transação
    if DMBase.fdtrnsBase.Active then
      DMBase.fdtrnsBase.CommitRetaining;

    btnCancelar.Enabled := True;
  finally
    FreeAndNil(pQuery);
  end;
end;

procedure TfrmManImportarDados.InserirTabelaSelecao(pCodigo, pDescricao: string);
begin
  if not(pCodigo = EmptyStr) then
  begin
    fdmSelecao.Insert;
      fdqrySelecaoSEL_CODIGO.AsString := pCodigo;
      fdqrySelecaoSEL_NOME.AsString  := pDescricao;
    fdmSelecao.Post;
    fdmSelecao.Refresh;
    fdmSelecao.Last;
  end;
  edtCodigoEscolha.Clear;
  edtDescricaoEscolha.Clear
end;

procedure TfrmManImportarDados.LimparTabela;
var
  pTabela: TFDQuery;
begin
  pTabela := TFDQuery.Create(nil);
  pTabela.Connection := DMBase.fdconBase;
  pTabela.Transaction := DMBase.fdtrnsBase; // Certifique-se que a transação esteja ativa
  pTabela.Close;
  pTabela.SQL.Clear;
  pTabela.SQL.Text := 'DELETE FROM TMP_REPRESENTADA';
  pTabela.ExecSQL;
end;

function TfrmManImportarDados.MontaSqlSelecao: string;
begin

end;

procedure TfrmManImportarDados.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

function TfrmManImportarDados.VerificaSeExisteCodigo(pCodigo: string): Boolean;
begin
 Result := False;

  If fdmSelecao.Locate('SEL_CODIGO', pCodigo, []) then
  begin
    Result := True;
  end;
end;

procedure TfrmManImportarDados.ImportarClientes;
var
  QueryCliente, pQuery: TFDQuery;
  vCidade: TCidade;
  Linha: Integer;
begin
  Linha := 0;

  QueryCliente := TFDQuery.Create(nil);
  QueryCliente.Connection := FDConnection1;
  QueryCliente.Transaction := fdtrnsBaseMSSQL; // Certifique-se que a transação esteja ativa

  pQuery := TFDQuery.Create(nil);
  pQuery.Connection := DMBase.fdconBase;
  pQuery.Transaction := DMBase.fdtrnsBase;

  pQuery.Close;
  pQuery.SQL.Clear;
  pQuery.SQL.Add('Delete from TB_CLIENTE');
  pQuery.ExecSQL;

  if DMBase.fdtrnsBase.Active then
    DMBase.fdtrnsBase.CommitRetaining;

  try
    // Cria a tabela temporária
    QueryCliente.Close;
    QueryCliente.SQL.Clear;
    QueryCliente.SQL.Add('SELECT * FROM [BDAGENT].[dbo].[tblClientes] WHERE [cliInativo] = 0');
    try
      QueryCliente.Open();
      QueryCliente.FetchAll;

      if (QueryCliente.RecordCount > 0) then
      begin
        // Configura a barra de progresso
        pgbStatusCliente.Position := 1;
        pgbStatusCliente.Properties.Min := 1;
        pgbStatusCliente.Properties.Max := QueryCliente.RecordCount;

        while not(QueryCliente.Eof) do
        begin
          pQuery.Close;
          pQuery.SQL.Clear;
          pQuery.SQL.Add('update or insert into TB_CLIENTE (CLI_EMPRESA,                                    ');
          pQuery.SQL.Add('                                  CLI_ID,                                         ');
          pQuery.SQL.Add('                                  CLI_TIPO_PESSOA,                                ');
          pQuery.SQL.Add('                                  CLI_RSOCIAL_NOME,                               ');
          pQuery.SQL.Add('                                  CLI_FANTASIA_APELIDO,                           ');
          pQuery.SQL.Add('                                  CLI_CNPJ_CPF,                                   ');
          pQuery.SQL.Add('                                  CLI_IE_RG,                                      ');
          pQuery.SQL.Add('                                  CLI_ENDERECO,                                   ');
          pQuery.SQL.Add('                                  CLI_COMPLEMENTO,                                ');
          pQuery.SQL.Add('                                  CLI_NUMERO,                                     ');
          pQuery.SQL.Add('                                  CLI_BAIRRO,                                     ');
          pQuery.SQL.Add('                                  CLI_CIDADE,                                     ');
          pQuery.SQL.Add('                                  CLI_CEP,                                        ');
          pQuery.SQL.Add('                                  CLI_TELEFONE,                                   ');
          pQuery.SQL.Add('                                  CLI_FAX,                                        ');
          pQuery.SQL.Add('                                  CLI_CELULAR,                                    ');
          pQuery.SQL.Add('                                  CLI_EMAIL,                                      ');
          pQuery.SQL.Add('                                  CLI_CONTATO,                                    ');
          pQuery.SQL.Add('                                  CLI_OBSERVACAO,                                 ');
          pQuery.SQL.Add('                                  CLI_MENSAGEM_ALERTA,                            ');
          pQuery.SQL.Add('                                  CLI_DT_CADASTRO,                                ');
          pQuery.SQL.Add('                                  CLI_DT_NASCIMENTO,                              ');
          pQuery.SQL.Add('                                  CLI_STATUS,                                     ');
          pQuery.SQL.Add('                                  CLI_LIMITE_CREDITO,                             ');
          pQuery.SQL.Add('                                  CLI_COMPRADOR_AUTORIZADO_1,                     ');
          pQuery.SQL.Add('                                  CLI_TEL_COMP_AUTORIZADO_1,                      ');
          pQuery.SQL.Add('                                  CLI_VENDEDOR,                                   ');
          pQuery.SQL.Add('                                  CLI_BLOQUEADO,                                  ');
          pQuery.SQL.Add('                                  CLI_TABELA_PRECO,                               ');
          pQuery.SQL.Add('                                  CLI_NR_PARCELAS,                                ');
          pQuery.SQL.Add('                                  CLI_INTERVALO,                                  ');
          pQuery.SQL.Add('                                  CLI_REGIAO,                                     ');
          pQuery.SQL.Add('                                  CLI_REDE,                                       ');
          pQuery.SQL.Add('                                  CLI_PREPOSTO)                                   ');
          pQuery.SQL.Add('                         values (:CLI_EMPRESA,                                    ');
          pQuery.SQL.Add('                                 :CLI_ID,                                         ');
          pQuery.SQL.Add('                                 :CLI_TIPO_PESSOA,                                ');
          pQuery.SQL.Add('                                 :CLI_RSOCIAL_NOME,                               ');
          pQuery.SQL.Add('                                 :CLI_FANTASIA_APELIDO,                           ');
          pQuery.SQL.Add('                                 :CLI_CNPJ_CPF,                                   ');
          pQuery.SQL.Add('                                 :CLI_IE_RG,                                      ');
          pQuery.SQL.Add('                                 :CLI_ENDERECO,                                   ');
          pQuery.SQL.Add('                                 :CLI_COMPLEMENTO,                                ');
          pQuery.SQL.Add('                                 :CLI_NUMERO,                                     ');
          pQuery.SQL.Add('                                 :CLI_BAIRRO,                                     ');
          pQuery.SQL.Add('                                 :CLI_CIDADE,                                     ');
          pQuery.SQL.Add('                                 :CLI_CEP,                                        ');
          pQuery.SQL.Add('                                 :CLI_TELEFONE,                                   ');
          pQuery.SQL.Add('                                 :CLI_FAX,                                        ');
          pQuery.SQL.Add('                                 :CLI_CELULAR,                                    ');
          pQuery.SQL.Add('                                 :CLI_EMAIL,                                      ');
          pQuery.SQL.Add('                                 :CLI_CONTATO,                                    ');
          pQuery.SQL.Add('                                 :CLI_OBSERVACAO,                                 ');
          pQuery.SQL.Add('                                 :CLI_MENSAGEM_ALERTA,                            ');
          pQuery.SQL.Add('                                 :CLI_DT_CADASTRO,                                ');
          pQuery.SQL.Add('                                 :CLI_DT_NASCIMENTO,                              ');
          pQuery.SQL.Add('                                 :CLI_STATUS,                                     ');
          pQuery.SQL.Add('                                 :CLI_LIMITE_CREDITO,                             ');
          pQuery.SQL.Add('                                 :CLI_COMPRADOR_AUTORIZADO_1,                     ');
          pQuery.SQL.Add('                                 :CLI_TEL_COMP_AUTORIZADO_1,                      ');
          pQuery.SQL.Add('                                 :CLI_VENDEDOR,                                   ');
          pQuery.SQL.Add('                                 :CLI_BLOQUEADO,                                  ');
          pQuery.SQL.Add('                                 :CLI_TABELA_PRECO,                               ');
          pQuery.SQL.Add('                                 :CLI_NR_PARCELAS,                                ');
          pQuery.SQL.Add('                                 :CLI_INTERVALO,                                  ');
          pQuery.SQL.Add('                                 :CLI_REGIAO,                                     ');
          pQuery.SQL.Add('                                 :CLI_REDE,                                       ');
          pQuery.SQL.Add('                                 :CLI_PREPOSTO)                                   ');
          pQuery.SQL.Add(' Matching (CLI_EMPRESA, CLI_ID)                                                   ');

          pQuery.ParamByName('CLI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          pQuery.ParamByName('CLI_ID').AsInteger := QueryCliente.FieldByName('cliCodigo').AsInteger;
          pQuery.ParamByName('CLI_TIPO_PESSOA').AsString := IfThen(QueryCliente.FieldByName('cliPessoa').AsString = 'PJ', 'J', 'F');
          pQuery.ParamByName('CLI_RSOCIAL_NOME').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryCliente.FieldByName('cliRazaoSocial').AsString, True)));
          pQuery.ParamByName('CLI_FANTASIA_APELIDO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryCliente.FieldByName('cliFantasia').AsString, True)));

          pQuery.ParamByName('CLI_CNPJ_CPF').AsString := IfThen(QueryCliente.FieldByName('cliPessoa').AsString = 'PJ',
                                                                Trim(TGlobal.GetInstance.RemoveMascara(QueryCliente.FieldByName('cliCnpj').AsString)),
                                                                Trim(TGlobal.GetInstance.RemoveMascara(QueryCliente.FieldByName('cliCpf').AsString)));

          pQuery.ParamByName('CLI_IE_RG').AsString := IfThen(QueryCliente.FieldByName('cliPessoa').AsString = 'PJ',
                                                             Trim(TGlobal.GetInstance.RemoveMascara(QueryCliente.FieldByName('cliInscricaoEstadual').AsString)),
                                                             Trim(TGlobal.GetInstance.RemoveMascara(QueryCliente.FieldByName('cliRG').AsString)));

          pQuery.ParamByName('CLI_ENDERECO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryCliente.FieldByName('cliEndereco').AsString, True)));
          pQuery.ParamByName('CLI_COMPLEMENTO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryCliente.FieldByName('cliComplemento').AsString, True)));
          pQuery.ParamByName('CLI_BAIRRO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryCliente.FieldByName('cliBairro').AsString, True)));

          vCidade := UClassCidade.RetornarDadosCidade(0, EmptyStr, QueryCliente.FieldByName('cliNomeCidade').AsString, QueryCliente.FieldByName('cliUF').AsString);
          try
            if vCidade.CidId > 0 then
              pQuery.ParamByName('CLI_CIDADE').AsInteger := vCidade.CidId;
          finally
            FreeAndNil(vCidade);
          end;

          pQuery.ParamByName('CLI_CEP').AsString := Trim(TGlobal.GetInstance.RemoveMascara(QueryCliente.FieldByName('cliCEP').AsString));
          pQuery.ParamByName('CLI_TELEFONE').AsString := QueryCliente.FieldByName('cliTelefone').AsString;
          pQuery.ParamByName('CLI_FAX').AsString := QueryCliente.FieldByName('cliFax').AsString;
          pQuery.ParamByName('CLI_CELULAR').AsString := QueryCliente.FieldByName('cliCelular').AsString;
          pQuery.ParamByName('CLI_EMAIL').AsString := QueryCliente.FieldByName('cliEmail').AsString;
          pQuery.ParamByName('CLI_CONTATO').AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryCliente.FieldByName('cliComprador').AsString, True)));
          pQuery.ParamByName('CLI_OBSERVACAO').AsString := Trim(Copy(UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryCliente.FieldByName('cliObs').AsString, True))), 1,2000));
          pQuery.ParamByName('CLI_MENSAGEM_ALERTA').AsString := Trim(Copy(UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(QueryCliente.FieldByName('cliObsPedido').AsString, True))), 1,2000));
          pQuery.ParamByName('CLI_DT_CADASTRO').AsDateTime := QueryCliente.FieldByName('cliDataCadastro').AsDateTime;
          pQuery.ParamByName('CLI_DT_NASCIMENTO').AsDateTime := QueryCliente.FieldByName('cliDataFundacao').AsCurrency;
          pQuery.ParamByName('CLI_STATUS').AsString := IfThen(QueryCliente.FieldByName('cliInativo').AsBoolean = False, 'A', 'I');
          pQuery.ParamByName('CLI_LIMITE_CREDITO').AsCurrency := QueryCliente.FieldByName('cliLimiteCredito').AsCurrency;

          if (QueryCliente.FieldByName('cliCodVendedor1').AsInteger > 0) then
            pQuery.ParamByName('CLI_VENDEDOR').AsInteger := QueryCliente.FieldByName('cliCodVendedor1').AsInteger;

          if (QueryCliente.FieldByName('cliCodVendedor2').AsInteger > 0) then
            pQuery.ParamByName('CLI_PREPOSTO').AsInteger := QueryCliente.FieldByName('cliCodVendedor2').AsInteger;

          pQuery.ExecSQL;

          Inc(Linha);
          pgbStatusCliente.Position := Linha;
          pgbStatusCliente.Refresh;

          QueryCliente.Next;
        end;
      end;
    finally
      QueryCliente.Close
    end;

    // Commit da transação
    if DMBase.fdtrnsBase.Active then
      DMBase.fdtrnsBase.CommitRetaining;

    btnCancelar.Enabled := True;
  finally
    FreeAndNil(pQuery);
  end;
end;

end.
