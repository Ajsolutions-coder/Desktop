unit UManAtualizarDadosProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.Buttons, Vcl.StdCtrls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.ExtCtrls, FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, System.Win.ComObj, UClassProduto, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, ACBrCTe, ACBrDFe, ACBrNFe, Data.DB, FireDAC.Comp.DataSet, pcteConversaoCTe, ACBrUtil, cxLabel;

type
  TfrmManAtualizarDadosProduto = class(TFrmManPadrao)
    pnl2: TPanel;
    dlgOpen2: TOpenDialog;
    lblStatus: TLabel;
    lblStatus2: TLabel;
    Panel1: TPanel;
    grpSubGrupo: TGroupBox;
    edtSubGrupo: TJvComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    GroupBox1: TGroupBox;
    edtCaminho: TEdit;
    spbParmasoft: TSpeedButton;
    chkIncluir: TCheckBox;
    tsAtualizaCST: TTabSheet;
    Panel2: TPanel;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    lbl1: TLabel;
    tsRR: TTabSheet;
    Panel3: TPanel;
    Panel4: TPanel;
    grpCaminhoRR: TGroupBox;
    btnArquivoRR: TSpeedButton;
    edtCaminhoArquivoRR: TEdit;
    chkPreco: TCheckBox;
    tsBuscaPreco: TTabSheet;
    pnl1: TPanel;
    grpCaminhoRR1: TGroupBox;
    btnArquivoRR1: TSpeedButton;
    edtCaminhoArquivoBuscaPreco: TEdit;
    chkPrecoZerado: TCheckBox;
    edtSubGrupoAtualizar: TJvComboEdit;
    lbl2: TLabel;
    chkCodigoInterno: TCheckBox;
    tsCte: TTabSheet;
    grpCaminhoRR11: TGroupBox;
    btnArquivoRR11: TSpeedButton;
    btnCte: TButton;
    ACBrNFeNota: TACBrNFe;
    ACBrCTe: TACBrCTe;
    lbl5: TLabel;
    lbl6: TcxLabel;
    lbl7: TcxLabel;
    lbl8: TcxLabel;
    lbl9: TcxLabel;
    lbl10: TcxLabel;
    lbl11: TcxLabel;
    lbl12: TcxLabel;
    lbl13: TcxLabel;
    pnl3: TPanel;
    grp1: TGroupBox;
    edtSubGrupo1: TJvComboEdit;
    edtDescricaoSubGrupo1: TcxTextEdit;
    tsImportarPlanilhaProdutosGHT: TTabSheet;
    Panel5: TPanel;
    GroupBox2: TGroupBox;
    btnArquivoGHT: TSpeedButton;
    edtCaminhoArquivoGHT: TEdit;
    tsUnificarBancos: TTabSheet;
    Panel6: TPanel;
    Panel7: TPanel;
    GroupBox3: TGroupBox;
    btnBancoImportar: TSpeedButton;
    edtCaminhoBancoImportar: TEdit;
    chkProdutoImportar: TCheckBox;
    chkClienteImportar: TCheckBox;
    chkInativaProdutos: TCheckBox;
    chkApenasPreco: TCheckBox;
    procedure spbParmasoftClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtSubGrupoButtonClick(Sender: TObject);
    procedure edtSubGrupoExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnArquivoRRClick(Sender: TObject);
    procedure chkIncluirClick(Sender: TObject);
    procedure edtSubGrupoAtualizarButtonClick(Sender: TObject);
    procedure btnCteClick(Sender: TObject);
    procedure edtSubGrupo1ButtonClick(Sender: TObject);
    procedure edtSubGrupo1Exit(Sender: TObject);
    procedure btnArquivoGHTClick(Sender: TObject);
    procedure btnBancoImportarClick(Sender: TObject);
    procedure chkApenasPrecoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirConexaoOrigem(pCaminho: string; pTipo: string = '');
    procedure FiltarDadosDestino();
    procedure AtualizarDadosDestino(pContador: Integer);
    procedure CarregarDadosSubGrupo;
    procedure CarregarDadosSubGrupo1;
    procedure CarregarDadosSubGrupoAtualizar;
    procedure IncluirItemDestino();
    procedure IncluirDadosDestino(pContador: Integer);
    procedure AtualizarDadosFiscais();
    procedure AtualizarProdutosRR();
    procedure AtualizarPeloBuscaPreco();
    procedure AtualizarProdutosGHT();

    procedure AtualizarDadosFiscaisProdutosRR(objProduto : TProduto; objProdutoTributo : TProdutoTributo);
    procedure AtualizarDadosBuscaPreco(objProduto: TProduto);
    procedure AtualizarPrecoProdutos(objProduto: TProduto);
    procedure IncluirDadosBuscaPreco(objProduto: TProduto);
    function SequencialCodigoBarras(pProduto: Integer): Integer;

    procedure UnificarBancosDados;
    procedure DuplicarProduto(pIdProduto: integer);
    procedure IncluirDadosDuplicar(pContador: Integer);

  public
    { Public declarations }
  end;

  // Classe para tratar o arquivo
  TImportarTexto = Class
    LinhaEntrada: String;
    Delimitador: Char;
    Registro: TStringList;
    Constructor Create;
    Destructor Destroy;
    Procedure Clear;
    Procedure Execute;
  end;

var
  frmManAtualizarDadosProduto: TfrmManAtualizarDadosProduto;
  qryProdutoOrigem: TFDQuery;

implementation

uses
  UDMBase, UDmAtualizarDadosProdutos, UClassGlobal, UClassProdSubGrupo, UDMProdSubGrupo, UntPesquisar,
  UDMProduto, UClassProdGrupo, UClassProdMarca, UClassProdLigacao, UDMProdGrupo, UDMProdMarca, UDMProdLigacao, UClassCliente, UDMPromocao;

{$R *.dfm}

{ TImportarTexto }

procedure TImportarTexto.Clear;
begin
  LinhaEntrada := '';
  Delimitador  := '|'; // Não utilizado
end;

constructor TImportarTexto.Create;
begin
Inherited Create;
  Registro := TStringList.Create;
end;

destructor TImportarTexto.Destroy;
begin
Inherited Destroy;
end;

procedure TImportarTexto.Execute;
var nPos: Integer;
begin
  Registro.Clear;
  nPos := 1;
  while (nPos > 0) do
  begin
    nPos := Pos('|', LinhaEntrada);
    if nPos>0 then
    begin
      Registro.Add(Copy(LinhaEntrada,1,nPos-1));
      LinhaEntrada := Copy(LinhaEntrada,nPos+1,Length(LinhaEntrada)-nPos);
    end;
  end;
  Registro.Add(LinhaEntrada);
end;

procedure TfrmManAtualizarDadosProduto.AbrirConexaoOrigem(pCaminho: string; pTipo: string = '');
begin
  try
    DMAtualizarDadosProdutos.conOrigem.Params.Values['Database'] := trim(pCaminho);
    DMAtualizarDadosProdutos.conOrigem.Params.Values['Server'] := DMBase.fdconBase.Params.Values['Server'];
    DMAtualizarDadosProdutos.FDPhysFBDriverLink1.VendorLib := dmbase.fdlnkBase.VendorLib;
    DMAtualizarDadosProdutos.conOrigem.Connected := True;
    btnConfirmar.Enabled := True;
    btnCancelar.Enabled := False;
  except
    if (pTipo = EmptyStr) then
      ShowMessage('Falha ao concectao ao banco de dados de ORIGEM.')
    else
      ShowMessage('Falha ao concectao ao banco de dados de ' +  pTipo + '.');

  end;
  if (DMAtualizarDadosProdutos.conOrigem.Connected = true) then
  begin
    //ShowMessage('Base de ORIGEM conectada com sucesso! - Pronto para iniciar atualização.');
    if (pTipo = EmptyStr) then
    begin
      lblStatus.Caption := 'Base de ORIGEM conectada com sucesso!' +
                           sLineBreak +
                           'Pronto para iniciar atualização.';
    end
    else
    begin
      lblStatus.Caption := 'Base de ' + pTipo + ' conectada com sucesso!' +
                           sLineBreak +
                           'Pronto para iniciar atualização.';
    end;

    lblStatus.Refresh;
    btnConfirmar.SetFocus;
  end;
end;

procedure TfrmManAtualizarDadosProduto.AtualizarDadosBuscaPreco(objProduto: TProduto);
var
  Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update TB_PRODUTO                                            ');
    Query.SQL.Add('set PRD_STATUS = :PRD_STATUS,                                ');
    Query.SQL.Add('    PRD_DESCRICAO = :PRD_DESCRICAO,                          ');
//    Query.SQL.Add('    PRD_SUBGRUPO = :PRD_SUBGRUPO,                            ');
    Query.SQL.Add('    PRD_PRECO_VENDA = :PRD_PRECO_VENDA,                      ');
    Query.SQL.Add('    PRD_DT_ULTIMO_LANCAMENTO = :PRD_DT_ULTIMO_LANCAMENTO     ');
    Query.SQL.Add('where (PRD_EMPRESA = :PRD_EMPRESA) and                       ');
    Query.SQL.Add('      (PRD_ID = :PRD_ID)                                     ');

    Query.ParamByName('PRD_EMPRESA').AsInteger := UClassGlobal.TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRD_ID').AsInteger := objProduto.PrdID;
    Query.ParamByName('PRD_STATUS').AsString := 'A';
    Query.ParamByName('PRD_DESCRICAO').AsString := objProduto.PrdDescricao;
//    Query.ParamByName('PRD_SUBGRUPO').AsInteger := 9999;
    Query.ParamByName('PRD_PRECO_VENDA').AsCurrency := objProduto.PrdPrecoVenda;
    Query.ParamByName('PRD_DT_ULTIMO_LANCAMENTO').AsDate := getDate;

    Query.ExecSQL;

    if DMBase.fdtrnsBase.Active then
      dmbase.fdtrnsBase.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TfrmManAtualizarDadosProduto.AtualizarDadosDestino(pContador: Integer);
var
  QueryTrib, QueryProd, QueryInsert: TFDQuery;
begin
  try
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Close;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.ParamByName('prdc_cod_barras').AsString := Trim(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINOPRDC_COD_BARRAS.AsString);
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Open();

    if (DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.RecordCount > 0) then
    begin
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Last;
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.First;
      while not(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Eof) do
      begin
        lblStatus2.Caption := 'Destino: ' + DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINOPRDC_PRODUTO.AsString +
                              sLineBreak +
                              'Origem: ' + DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDC_PRODUTO.AsString;
        lblStatus2.Refresh;

        //Atualiza tabela tributação
        try
          try
            QueryTrib := TFDQuery.Create(nil);
            QueryTrib.Connection := DMBase.fdconBase;
            QueryTrib.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryTrib.Close;
            QueryTrib.SQL.Clear;
            QueryTrib.SQL.Add(' update TB_PRODUTO_TRIBUTO                                 ');
            QueryTrib.SQL.Add(' set PRDT_TIPO_PRODUTO = :PRDT_TIPO_PRODUTO,               ');
            QueryTrib.SQL.Add('     PRDT_ICMS_CST = :PRDT_ICMS_CST,                       ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ALIQ = :PRDT_ICMS_ALIQ,                     ');
            QueryTrib.SQL.Add('     PRDT_IPI_CST = :PRDT_IPI_CST,                         ');
            QueryTrib.SQL.Add('     PRDT_IPI_ALIQ = :PRDT_IPI_ALIQ,                       ');
            QueryTrib.SQL.Add('     PRDT_PIS_CST_SAI = :PRDT_PIS_CST_SAI,                 ');
            QueryTrib.SQL.Add('     PRDT_PIS_NAT = :PRDT_PIS_NAT,                         ');
            QueryTrib.SQL.Add('     PRDT_PIS_ALIQ_SAI = :PRDT_PIS_ALIQ_SAI,               ');
            QueryTrib.SQL.Add('     PRDT_PIS_CST_ENT = :PRDT_PIS_CST_ENT,                 ');
            QueryTrib.SQL.Add('     PRDT_PIS_ALIQ_ENT = :PRDT_PIS_ALIQ_ENT,               ');
            QueryTrib.SQL.Add('     PRDT_CONFINS_CST_SAI = :PRDT_CONFINS_CST_SAI,         ');
            QueryTrib.SQL.Add('     PRDT_CONFINS_NAT = :PRDT_CONFINS_NAT,                 ');
            QueryTrib.SQL.Add('     PRDT_CONFINS_ALIQ_SAI = :PRDT_CONFINS_ALIQ_SAI,       ');
            QueryTrib.SQL.Add('     PRDT_CONFINS_CST_ENT = :PRDT_CONFINS_CST_ENT,         ');
            QueryTrib.SQL.Add('     PRDT_CONFINS_ALIQ_ENT = :PRDT_CONFINS_ALIQ_ENT,       ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ORIGEM = :PRDT_ICMS_ORIGEM,                 ');
            QueryTrib.SQL.Add('     PRDT_ICMS_CSOSN = :PRDT_ICMS_CSOSN,                   ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ALIQ_CRED = :PRDT_ICMS_ALIQ_CRED,           ');
            QueryTrib.SQL.Add('     PRDT_ICMS_MVA = :PRDT_ICMS_MVA,                       ');
            QueryTrib.SQL.Add('     PRDT_TRIBUTACAO_ECF = :PRDT_TRIBUTACAO_ECF,           ');
            QueryTrib.SQL.Add('     PRDT_ICMS_MOD_BC = :PRDT_ICMS_MOD_BC,                 ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ST_MOD_BC = :PRDT_ICMS_ST_MOD_BC,           ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ST_ALIQ = :PRDT_ICMS_ST_ALIQ,               ');
            QueryTrib.SQL.Add('     PRDT_ICMS_ST_RED_BC = :PRDT_ICMS_ST_RED_BC,           ');
            QueryTrib.SQL.Add('     PRDT_ICMS_RED_BC = :PRDT_ICMS_RED_BC,                 ');
            QueryTrib.SQL.Add('     PRDT_CEST = :PRDT_CEST,                               ');
            QueryTrib.SQL.Add('     PRDT_CEST_NCM = :PRDT_CEST_NCM,                       ');
            QueryTrib.SQL.Add('     PRDT_CALCULA_FCI = :PRDT_CALCULA_FCI,                 ');
            QueryTrib.SQL.Add('     PRDT_CODIGO_FCI = :PRDT_CODIGO_FCI,                   ');
            QueryTrib.SQL.Add('     PRDT_CONTEUDO_IMPORTACAO = :PRDT_CONTEUDO_IMPORTACAO, ');
            QueryTrib.SQL.Add('     PRDT_FCP_ALIQ = :PRDT_FCP_ALIQ,                       ');
            QueryTrib.SQL.Add('     PRDT_FCP_ST_ALIQ = :PRDT_FCP_ST_ALIQ,                 ');
            QueryTrib.SQL.Add('     PRDT_FCP_ST_BC_RET = :PRDT_FCP_ST_BC_RET,             ');
            QueryTrib.SQL.Add('     PRDT_FCP_ST_VALOR_RET = :PRDT_FCP_ST_VALOR_RET,       ');
            QueryTrib.SQL.Add('     PRDT_ST_BC_RET = :PRDT_ST_BC_RET,                     ');
            QueryTrib.SQL.Add('     PRDT_ST_VALOR_RET = :PRDT_ST_VALOR_RET,               ');
            QueryTrib.SQL.Add('     PRDT_ICMS_VALOR_RET = :PRDT_ICMS_VALOR_RET,           ');
            QueryTrib.SQL.Add('     PRDT_FCP_ST_ALIQ_RET = :PRDT_FCP_ST_ALIQ_RET,         ');
            QueryTrib.SQL.Add('     PRDT_MOT_DESON = :PRDT_MOT_DESON,                     ');
            QueryTrib.SQL.Add('     PRDT_COD_BENEF = :PRDT_COD_BENEF,                     ');
            QueryTrib.SQL.Add('     PRDT_DIF_ALIQ = :PRDT_DIF_ALIQ                        ');
            QueryTrib.SQL.Add(' where (PRDT_EMPRESA = :PRDT_EMPRESA) and                  ');
            QueryTrib.SQL.Add('       (PRDT_PRODUTO = :PRDT_PRODUTO)                      ');
            QueryTrib.ParamByName('PRDT_TIPO_PRODUTO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_TIPO_PRODUTO.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_CST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_CST.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_IPI_CST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_IPI_CST.AsString;
            QueryTrib.ParamByName('PRDT_IPI_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_IPI_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_PIS_CST_SAI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_CST_SAI.AsString;
            QueryTrib.ParamByName('PRDT_PIS_NAT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_NAT.AsString;
            QueryTrib.ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_ALIQ_SAI.AsCurrency;
            QueryTrib.ParamByName('PRDT_PIS_CST_ENT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_CST_ENT.AsString;
            QueryTrib.ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_ALIQ_ENT.AsCurrency;
            QueryTrib.ParamByName('PRDT_CONFINS_CST_SAI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_CST_SAI.AsString;
            QueryTrib.ParamByName('PRDT_CONFINS_NAT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_NAT.AsString;
            QueryTrib.ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_ALIQ_SAI.AsCurrency;
            QueryTrib.ParamByName('PRDT_CONFINS_CST_ENT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_CST_ENT.AsString;
            QueryTrib.ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_ALIQ_ENT.AsCurrency;
            QueryTrib.ParamByName('PRDT_ICMS_ORIGEM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ORIGEM.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_CSOSN').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_CSOSN.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_ALIQ_CRED').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ALIQ_CRED.AsCurrency;
            QueryTrib.ParamByName('PRDT_ICMS_MVA').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_MVA.AsCurrency;
            QueryTrib.ParamByName('PRDT_TRIBUTACAO_ECF').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_TRIBUTACAO_ECF.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_MOD_BC').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_MOD_BC.AsString;
            QueryTrib.ParamByName('PRDT_ICMS_ST_MOD_BC').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_MOD_BC.AsInteger;
            QueryTrib.ParamByName('PRDT_ICMS_ST_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_ICMS_ST_RED_BC').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_RED_BC.AsCurrency;
            QueryTrib.ParamByName('PRDT_ICMS_RED_BC').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_RED_BC.AsCurrency;
            QueryTrib.ParamByName('PRDT_CEST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CEST.AsString;
            QueryTrib.ParamByName('PRDT_CEST_NCM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CEST_NCM.AsString;
            QueryTrib.ParamByName('PRDT_CALCULA_FCI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CALCULA_FCI.AsString;
            QueryTrib.ParamByName('PRDT_CODIGO_FCI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CODIGO_FCI.AsString;
            QueryTrib.ParamByName('PRDT_CONTEUDO_IMPORTACAO').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_CONTEUDO_IMPORTACAO.AsCurrency;
            QueryTrib.ParamByName('PRDT_FCP_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_FCP_ST_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_FCP_ST_BC_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_BC_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_FCP_ST_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_VALOR_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_ST_BC_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ST_BC_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_ST_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ST_VALOR_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_ICMS_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_VALOR_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_FCP_ST_ALIQ_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_ALIQ_RET.AsCurrency;
            QueryTrib.ParamByName('PRDT_MOT_DESON').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_MOT_DESON.AsInteger;
            QueryTrib.ParamByName('PRDT_COD_BENEF').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_COD_BENEF.AsString;
            QueryTrib.ParamByName('PRDT_DIF_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRDT_DIF_ALIQ.AsCurrency;
            QueryTrib.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryTrib.ParamByName('PRDT_PRODUTO').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINOPRDC_PRODUTO.AsInteger;
            QueryTrib.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
            QueryTrib.ExecSQL;
            QueryTrib.Close;
          finally
            FreeAndNil(QueryTrib);
          end;

          //Atualiza tabela produto
          try
            QueryProd := TFDQuery.Create(nil);
            QueryProd.Connection := DMBase.fdconBase;
            QueryProd.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryProd.Close;
            QueryProd.SQL.Clear;
            QueryProd.SQL.Add(' update TB_PRODUTO                                         ');
            QueryProd.SQL.Add(' set PRD_NCM = :PRD_NCM                                    ');

            if (chkPreco.Checked = True) then
            begin
              QueryProd.SQL.Add(' ,PRD_PRECO_CUSTO = :PRD_PRECO_CUSTO                     ');
              QueryProd.SQL.Add(' ,PRD_PRECO_VENDA = :PRD_PRECO_VENDA                     ');
              QueryProd.ParamByName('PRD_PRECO_CUSTO').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_CUSTO.AsCurrency;
              QueryProd.ParamByName('PRD_PRECO_VENDA').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_VENDA.AsCurrency;
            end;

            QueryProd.SQL.Add(' where (PRD_EMPRESA = :PRD_EMPRESA) and                    ');
            QueryProd.SQL.Add('       (PRD_ID = :PRD_PRODUTO)                               ');
            QueryProd.ParamByName('PRD_NCM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEMPRD_NCM.AsString;
            QueryProd.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryProd.ParamByName('PRD_PRODUTO').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINOPRDC_PRODUTO.AsInteger;
            QueryProd.ExecSQL;
            QueryProd.Close;
          finally
            FreeAndNil(QueryProd);
          end;

        except
          on E : Exception do
          begin
            MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO), mtWarning, [mbOK], 0);
          end;
        end;

        DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Next
      end;
    end
    else
    begin
      //Atualiza tabela produto
      try
        QueryProd := TFDQuery.Create(nil);
        QueryProd.Connection := DMBase.fdconBase;
        QueryProd.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
        QueryProd.Close;
        QueryProd.SQL.Clear;
        QueryProd.SQL.Add(' update TB_PRODUTO                                         ');
        QueryProd.SQL.Add(' set PRD_SUBGRUPO = :PRD_SUBGRUPO                          ');
        QueryProd.SQL.Add(' where (PRD_EMPRESA = :PRD_EMPRESA) and                    ');
        QueryProd.SQL.Add('       (PRD_ID = :PRD_PRODUTO)                               ');
        QueryProd.ParamByName('PRD_SUBGRUPO').AsInteger := StrToIntDef(edtSubGrupo.Text, 0);
        QueryProd.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        QueryProd.ParamByName('PRD_PRODUTO').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINOPRDC_PRODUTO.AsInteger;
        QueryProd.ExecSQL;
        QueryProd.Close;
      finally
        FreeAndNil(QueryProd);
      end;
    end;
  finally
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_ORIGEM.Close;
  end;
end;

procedure TfrmManAtualizarDadosProduto.AtualizarDadosFiscais;
var
  QueryNotaItem, QueryTrib, QueryProd: TFDQuery;
begin
  lblStatus.Caption := 'Aguarde... Filtrando os dados.';
  lblStatus.Refresh;

  QueryNotaItem := TFDQuery.Create(nil);
  try
    QueryNotaItem.Connection := DMBase.fdconBase;
    QueryNotaItem.Transaction := DMBase.fdtrnsBase;
    QueryNotaItem.Close;
    QueryNotaItem.SQL.Clear;
    QueryNotaItem.SQL.Add(' select                                                                          ');
    QueryNotaItem.SQL.Add('     tb_nota_fiscal_item.nfi_produto,                                            ');
    QueryNotaItem.SQL.Add('     tb_nota_fiscal_item.nfi_cfop,                                               ');
    QueryNotaItem.SQL.Add('     tb_nota_fiscal_item.nfi_ncm,                                                ');
    QueryNotaItem.SQL.Add('     tb_nota_fiscal_item.nfi_cest,                                               ');
    QueryNotaItem.SQL.Add('     case when tb_nota_fiscal_item.nfi_cfop = ''1102'' then ''102''              ');
    QueryNotaItem.SQL.Add('          when tb_nota_fiscal_item.nfi_cfop = ''1403'' then ''500''              ');
    QueryNotaItem.SQL.Add('          when tb_nota_fiscal_item.nfi_cfop = ''2102'' then ''102''              ');
    QueryNotaItem.SQL.Add('          when tb_nota_fiscal_item.nfi_cfop = ''2403'' then ''500''              ');
    QueryNotaItem.SQL.Add('     end as csosn,                                                               ');
    QueryNotaItem.SQL.Add('     count(*) as qtde                                                            ');
    QueryNotaItem.SQL.Add(' from tb_nota_fiscal_item                                                        ');
    QueryNotaItem.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
    QueryNotaItem.SQL.Add(' where                                                                           ');
    QueryNotaItem.SQL.Add('     (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                            ');
    QueryNotaItem.SQL.Add('   and                                                                           ');
    QueryNotaItem.SQL.Add('     (tb_nota_fiscal.nf_dt_emissao between :data1 and :data2)                    ');
    QueryNotaItem.SQL.Add('   and                                                                           ');
    QueryNotaItem.SQL.Add('     (tb_nota_fiscal.nf_entrada_saida = ''E'')                                   ');
    QueryNotaItem.SQL.Add('   and                                                                           ');
    QueryNotaItem.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''2949'')                                  ');
    QueryNotaItem.SQL.Add(' and                                                                           ');
    QueryNotaItem.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''2910'')                                  ');
    QueryNotaItem.SQL.Add('   and                                                                           ');
    QueryNotaItem.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''1949'')                                  ');
    QueryNotaItem.SQL.Add('   and                                                                           ');
    QueryNotaItem.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''1353'')                                  ');
    QueryNotaItem.SQL.Add('   and                                                                           ');
    QueryNotaItem.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''2353'')                                  ');
    QueryNotaItem.SQL.Add('   and                                                                           ');
    QueryNotaItem.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''1556'')                                  ');
    QueryNotaItem.SQL.Add('   and                                                                           ');
    QueryNotaItem.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''1411'')                                  ');
    QueryNotaItem.SQL.Add(' group by tb_nota_fiscal_item.nfi_produto,                                       ');
    QueryNotaItem.SQL.Add('     tb_nota_fiscal_item.nfi_cfop,                                               ');
    QueryNotaItem.SQL.Add('     tb_nota_fiscal_item.nfi_ncm,                                                ');
    QueryNotaItem.SQL.Add('     tb_nota_fiscal_item.nfi_cest                                                ');

    QueryNotaItem.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QueryNotaItem.ParamByName('data1').AsDate := edtDataInicial.Date;
    QueryNotaItem.ParamByName('data2').AsDate := edtDataFinal.Date;
    QueryNotaItem.Open;
    if (QueryNotaItem.RecordCount > 0) then
    begin
      QueryNotaItem.Last;
      QueryNotaItem.First;
      while not(QueryNotaItem.Eof) do
      begin

        lblStatus.Caption := 'Aguarde... Atualizando o produto ' + QueryNotaItem.FieldByName('nfi_produto').AsString;
        lblStatus.Refresh;

        try
          QueryProd := TFDQuery.Create(nil);
          QueryProd.Connection := DMBase.fdconBase;
          QueryProd.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
          QueryProd.Close;
          QueryProd.SQL.Clear;
          QueryProd.SQL.Add(' update tb_produto_tributo set                                   ');
          QueryProd.SQL.Add('     tb_produto_tributo.prdt_icms_csosn = :prdt_icms_csosn,      ');
          QueryProd.SQL.Add('     tb_produto_tributo.prdt_cest = :prdt_cest                   ');
          QueryProd.SQL.Add(' where (tb_produto_tributo.prdt_empresa = :prdt_empresa) and     ');
          QueryProd.SQL.Add('       (tb_produto_tributo.prdt_produto = :prdt_produto)         ');
          QueryProd.ParamByName('prdt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
          QueryProd.ParamByName('prdt_produto').AsInteger := QueryNotaItem.FieldByName('nfi_produto').AsInteger;
          QueryProd.ParamByName('prdt_icms_csosn').AsString := QueryNotaItem.FieldByName('csosn').AsString;
          QueryProd.ParamByName('prdt_cest').AsString := QueryNotaItem.FieldByName('nfi_cest').AsString;
          QueryProd.ExecSQL;

          QueryProd.Close;
          QueryProd.SQL.Clear;
          QueryProd.SQL.Add(' update tb_produto set                                 ');
          QueryProd.SQL.Add('     tb_produto.prd_ncm = :prd_ncm                     ');
          QueryProd.SQL.Add(' where (tb_produto.prd_empresa = :prd_empresa) and     ');
          QueryProd.SQL.Add('       (tb_produto.prd_id = :prd_id)                   ');
          QueryProd.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
          QueryProd.ParamByName('prd_id').AsInteger := QueryNotaItem.FieldByName('nfi_produto').AsInteger;
          QueryProd.ParamByName('prd_ncm').AsString := QueryNotaItem.FieldByName('nfi_ncm').AsString;
          QueryProd.ExecSQL;
          QueryProd.Close;
        finally
          FreeAndNil(QueryProd);
        end;

        lblStatus.Caption := 'Aguarde... identificando produto atualizado ' + QueryNotaItem.FieldByName('nfi_produto').AsString;
        lblStatus.Refresh;

        try
          QueryProd := TFDQuery.Create(nil);
          QueryProd.Connection := DMBase.fdconBase;
          QueryProd.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
          QueryProd.Close;
          QueryProd.SQL.Clear;
          QueryProd.SQL.Add(' update tb_produto set                                   ');
          QueryProd.SQL.Add('     tb_produto.prd_subgrupo = :subgrupo                  ');
          QueryProd.SQL.Add(' where (tb_produto.prd_empresa = :prd_empresa) and       ');
          QueryProd.SQL.Add('       (tb_produto.prd_id = :prd_id)                     ');
          QueryProd.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
          QueryProd.ParamByName('prd_id').AsInteger := QueryNotaItem.FieldByName('nfi_produto').AsInteger;
          QueryProd.ParamByName('subgrupo').AsString := edtSubGrupo1.Text;;
          QueryProd.ExecSQL;
          QueryProd.Close;
        finally
          FreeAndNil(QueryProd);
        end;

        QueryNotaItem.Next
      end;
    end;
    QueryNotaItem.Close;

    if DMBase.fdtrnsBase.Active then
      dmbase.fdtrnsBase.CommitRetaining;

    lblStatus.Caption := 'Pronto. Atualização realizada.';
    lblStatus.Refresh;
  finally
    FreeAndNil(QueryNotaItem);
  end;
end;

procedure TfrmManAtualizarDadosProduto.AtualizarPeloBuscaPreco;
var
  TXT, vArqErro : TextFile;
  Entrada, vCodigo, vNome, vPreco, vNomeArqErro, vLinhaEntrada: String;
  Tamanho, i, j, vTamCodigo, x:Integer;
  objProduto : TProduto;
  objBarras: TProdutoCodBarras;
  Query : TFDQuery;
begin
  inherited;
  x := 0;

  if FileExists((ExtractFilePath(Application.ExeName) + '\ErroImportacao.txt')) then
    DeleteFile((ExtractFilePath(Application.ExeName) + '\ErroImportacao.txt'));

  vNomeArqErro := (ExtractFilePath(Application.ExeName) + '\ErroImportacao.txt');      //Coloque o endereço a ser salvo
  AssignFile(vArqErro, vNomeArqErro);

  Rewrite(vArqErro);

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  if (chkInativaProdutos.Checked = False) then
  begin
    if (chkPrecoZerado.Checked = False) then
    begin
      lblStatus.Caption := 'Aguarde... Intativando os produtos...';
      lblStatus.Refresh;

      try
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update TB_PRODUTO                  ');
        Query.SQL.Add(' set PRD_STATUS = :PRD_STATUS       ');
        Query.SQL.Add(' where (PRD_EMPRESA = :PRD_EMPRESA) ');

        Query.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('PRD_STATUS').AsString := 'I';

        Query.ExecSQL;

        if DMBase.fdtrnsBase.Active then
          dmbase.fdtrnsBase.CommitRetaining;
      finally
        FreeAndNil(Query);
      end;
    end;
  end;

  AssignFile(TXT,edtCaminhoArquivoBuscaPreco.Text); // Diretorio onde se encontra o arquivo .TXT

  Reset(TXT);
  While not Eof(TXT) do
  Begin
    ReadLn(TXT, Entrada); //Variável que vai receber linha a linha as informações do arquivo TXT

    vLinhaEntrada := Entrada;

    tamanho := Length(entrada);

    j := 1;
    i := Pos('|',entrada);
    vCodigo := Copy(Entrada, j, (i - j));

    j:= (j + i);
    i := Pos('|', copy(entrada, j, Tamanho));
    vNome := UpperCase(Trim(Copy(Entrada, j, i - 1)));

    j:= (j + i);
    i:= Pos(('|'), copy(entrada, j, Tamanho));
    vPreco := Copy(Entrada,j, i - 1);

    {Inicializando Objeto Produto (Instanciado da Classe Produto)}
    objProduto := TProduto.Create;
    objBarras := TProdutoCodBarras.Create;

    if (chkApenasPreco.Checked = True ) then
    begin
      inc(x);
      lblStatus.Caption := 'Aguarde... Atualizando o produto ' + vCodigo + ' - ' + inttostr(x) ;
      lblStatus.Refresh;

      vTamCodigo := Length(vCodigo);

      if (vTamCodigo < 8) then
      begin
        objProduto := UClassProduto.RetornarDadosProduto(StrToIntDef(vCodigo, 0))
      end
      else
      begin
        objBarras := UClassProduto.RetonarProdutoCodBarras(vCodigo, True);

        if (objBarras.PrdcProduto > 0) then
          objProduto := UClassProduto.RetornarDadosProduto(objBarras.PrdcProduto)
      end;

      try
        if (objProduto.PrdID > 0) then
        begin
          objProduto.PrdDescricao := vNome;
          objProduto.PrdPrecoVenda := StrToCurrDef(vPreco, 0);

          if (chkPrecoZerado.Checked = False) then
            AtualizarPrecoProdutos(objProduto)
          else
          begin
            if not(objProduto.PrdPrecoVenda > 0) then
            begin
              AtualizarPrecoProdutos(objProduto);
              Writeln(vArqErro, vLinhaEntrada); // escreve no arquivo e desce uma linha
            end;
          end;
        end
        else
        begin
          if (vTamCodigo > 7) then
          begin
            objProduto.PrdID := TGlobal.GetInstance.proximoID('TB_PRODUTO');
            objProduto.PrdCodBarras := vCodigo;
          end
          else
          begin
            objProduto.PrdID := StrToIntDef(vCodigo, 0);
            objProduto.PrdCodBarras := vCodigo;
          end;

          objProduto.PrdDescricao := vNome;
          objProduto.PrdPrecoVenda := StrToCurrDef(vPreco, 0);

          if (objProduto.PrdID > 0) then
            IncluirDadosBuscaPreco(objProduto);
        end;
      finally
        FreeAndNil(objProduto);
        FreeAndNil(objBarras);
      end;
    end;

    if (chkApenasPreco.Checked = False ) then
    begin
      if not(vNome = EmptyStr) then
      begin
        lblStatus.Caption := 'Aguarde... Atualizando o produto ' + vCodigo;
        lblStatus.Refresh;

        vTamCodigo := Length(vCodigo);

        if (vTamCodigo < 8) then
        begin
          objProduto := UClassProduto.RetornarDadosProduto(StrToIntDef(vCodigo, 0))
        end
        else
        begin
          objBarras := UClassProduto.RetonarProdutoCodBarras(vCodigo, True);

          if (objBarras.PrdcProduto > 0) then
            objProduto := UClassProduto.RetornarDadosProduto(objBarras.PrdcProduto)
        end;

        try
          if (objProduto.PrdID > 0) then
          begin
            objProduto.PrdDescricao := vNome;
            objProduto.PrdPrecoVenda := StrToCurrDef(vPreco, 0);

            if (chkPrecoZerado.Checked = False) then
              AtualizarDadosBuscaPreco(objProduto)
            else
            begin
              if not(objProduto.PrdPrecoVenda > 0) then
              begin
                AtualizarDadosBuscaPreco(objProduto);
                Writeln(vArqErro, vLinhaEntrada); // escreve no arquivo e desce uma linha
              end;
            end;
          end
          else
          begin
            if (vTamCodigo > 7) then
            begin
              objProduto.PrdID := TGlobal.GetInstance.proximoID('TB_PRODUTO');
              objProduto.PrdCodBarras := vCodigo;
            end
            else
            begin
              objProduto.PrdID := StrToIntDef(vCodigo, 0);
              objProduto.PrdCodBarras := vCodigo;
            end;

            objProduto.PrdDescricao := vNome;
            objProduto.PrdPrecoVenda := StrToCurrDef(vPreco, 0);

            if (objProduto.PrdID > 0) then
              IncluirDadosBuscaPreco(objProduto);
          end;
        finally
          FreeAndNil(objProduto);
          FreeAndNil(objBarras);
        end;
      end;
    end;
  End;
  CloseFile(TXT);
  Closefile(vArqErro); //fecha o handle de arquivo

  lblStatus.Caption := 'Pronto. Atualização realizada. Atualizados - ' + inttostr(x);
  lblStatus.Refresh;

  btnCancelar.Enabled := True;
end;

procedure TfrmManAtualizarDadosProduto.AtualizarPrecoProdutos(objProduto: TProduto);
var
  Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update TB_PRODUTO                                            ');
    Query.SQL.Add(' set   PRD_PRECO_VENDA = :PRD_PRECO_VENDA,                   ');
    Query.SQL.Add('       PRD_DT_ULTIMO_LANCAMENTO = :DATA_ALTERACAO,           ');
    Query.SQL.Add('       PRD_STATUS = ''A''                                    ');
    Query.SQL.Add('where (PRD_EMPRESA = :PRD_EMPRESA) and                       ');
    Query.SQL.Add('      (PRD_ID = :PRD_ID)                                     ');

    Query.ParamByName('PRD_EMPRESA').AsInteger := UClassGlobal.TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRD_ID').AsInteger := objProduto.PrdID;
    Query.ParamByName('DATA_ALTERACAO').AsDate := getNow;
    Query.ParamByName('PRD_PRECO_VENDA').AsCurrency := objProduto.PrdPrecoVenda;

    Query.ExecSQL;

    if DMBase.fdtrnsBase.Active then
      dmbase.fdtrnsBase.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TfrmManAtualizarDadosProduto.AtualizarProdutosGHT;
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r         : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  vContador: Integer;
  vCod, vDesc, vNCM, vCST, vCEST, vAliquota, vCSOSN: string;
  vAbertura: TParametro;
  Query : TFDQuery;
  vProduto: TProduto;
begin
  inherited;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update TB_PRODUTO                                            ');
    Query.SQL.Add('set PRD_STATUS = ''I''                                       ');
    Query.SQL.Add('where (PRD_EMPRESA = :PRD_EMPRESA)                           ');
    Query.ParamByName('PRD_EMPRESA').AsInteger := UClassGlobal.TGlobal.GetInstance.EmpId;

    Query.ExecSQL;

    if DMBase.fdtrnsBase.Active then
      dmbase.fdtrnsBase.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoArquivoGHT.Text;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    vContador := 0;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := '';

      for r := 1 to NrColunas do
      begin
        if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
        begin
          case (r) of
            // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
            // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
            1: vNCM       := VarToStr(RangeMatrix[K, r]);
            2: vCST       := VarToStr(RangeMatrix[K, r]);
            3 : vCod      := VarToStr(RangeMatrix[K, r]);
            4: vCEST      := VarToStr(RangeMatrix[K, r]);
            5: vDesc      := VarToStr(RangeMatrix[K, r]);
            6: vAliquota  := VarToStr(RangeMatrix[K, r]);
            7: vCSOSN     := VarToStr(RangeMatrix[K, r]);
          end;
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      vContador := vContador + 1;
      //Carregar o objeto
      if k >= 2 then
      begin
        lblStatus.Caption := vCod +
                             sLineBreak +
                             vDesc;
        lblStatus.Refresh;



        vProduto := UClassProduto.RetornarDadosProduto(StrToIntDef(vCod, 0));
        try
          if (vProduto.PrdID > 0) then
          begin
            vAbertura.pInteger01 := vProduto.PrdID;
            UClassProduto.IniciarCadastro('A', vAbertura);
              DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString := vDesc;
              DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString := 'A';
            UClassProduto.FinalizarCadastro('CON', 'A');
          end;
        finally
          FreeAndNil(vProduto);
        end;
      end;
    end;
  finally
    // Destruir Objetos
    ShowMessage('FIM DO PROCESSO.');
    btnCancelar.Enabled := True;
    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManAtualizarDadosProduto.AtualizarProdutosRR;
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r         : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objProduto, vProduto : TProduto;
  objProdutoTributo : TProdutoTributo;

  vContador: Integer;
  vCod, vDesc, vNCM, vCST, vCEST, vAliquota, vCSOSN: string;
begin
  inherited;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objProduto := TProduto.Create;
  objProdutoTributo := TProdutoTributo.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoArquivoRR.Text;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    vContador := 0;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := '';

      for r := 1 to NrColunas do
      begin
        if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
        begin
          case (r) of
            // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
            // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
            1 : vCod      := VarToStr(RangeMatrix[K, r]);
            2 : vDesc     := VarToStr(RangeMatrix[K, r]);
            3 : vNCM      := VarToStr(RangeMatrix[K, r]);
            4 : vCST      := VarToStr(RangeMatrix[K, r]);
            5 : vCEST     := VarToStr(RangeMatrix[K, r]);
            6 : vAliquota := VarToStr(RangeMatrix[K, r]);
            7 : vCSOSN    := VarToStr(RangeMatrix[K, r]);
          end;
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      vContador := vContador + 1;
      //Carregar o objeto
      if k >= 2 then
      begin
        lblStatus.Caption := vCod +
                             sLineBreak +
                             vDesc;
        lblStatus.Refresh;

        with objProduto do
        begin
          PrdID := StrToInt(vCod);

          if (vNcm <> EmptyStr) then
          begin
            PrdNCM := vNcm;
          end;
        end;

        with objProdutoTributo do
        begin
          PrdtIcmsCst   := vCST;
          PrdtProduto   := StrToInt(vCod);
          PrdtIcmsAliq  := StrToCurrDef(vAliquota, 0);
          PrdtCest      := UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(vCEST, False));
          PrdtIcmsCsosn := UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(vCSOSN, False));
        end;
        //Alterar o produto

        if vCod = '126' then
          Sleep(10);


        vProduto := UClassProduto.RetornarDadosProduto(StrToInt(vCod));
        try
          if (vProduto.PrdID > 0) then
          begin
            try
              AtualizarDadosFiscaisProdutosRR(objProduto, objProdutoTributo);
            except
              on E : Exception do
              begin
                MessageDlg('ERRO AO GRAVAR O REGISTRO ' + vCod, mtWarning, [mbOK], 0);
                Exit;
              end;
            end;
          end;
        finally
          FreeAndNil(vProduto);
        end;
      end;
    end;
  finally
    // Destruir Objetos
    FreeAndNil(objProduto);
    ShowMessage('FIM DO PROCESSO.');
    btnCancelar.Enabled := True;
    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManAtualizarDadosProduto.btnArquivoGHTClick(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsBuscaPreco) then
  begin
    dlgOpen2.DefaultExt := '*.xls';
    dlgOpen2.Filter := 'Arquivos (*.xls)|*.xls|';
  end;

  if dlgOpen2.execute then
  begin
      edtCaminhoArquivoGHT.Text := dlgOpen2.FileName;

    btnConfirmar.Enabled := True;
  end
  else
    ShowMessage('Favor selecionar um arquivo válido!');
end;

procedure TfrmManAtualizarDadosProduto.btnArquivoRRClick(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsBuscaPreco) then
  begin
    dlgOpen2.DefaultExt := '*.txt';
    dlgOpen2.Filter := 'Arquivos (*.txt)|*.txt|';
  end;

  if dlgOpen2.execute then
  begin
    if (pgcManutencao.ActivePage = tsBuscaPreco) then
      edtCaminhoArquivoBuscaPreco.Text := dlgOpen2.FileName
    else
      edtCaminhoArquivoRR.Text := dlgOpen2.FileName;

    btnConfirmar.Enabled := True;
//    btnCancelar.Enabled := False;
  end
  else
    ShowMessage('Favor selecionar um arquivo válido!');
end;

procedure TfrmManAtualizarDadosProduto.btnBancoImportarClick(Sender: TObject);
begin
  inherited;
  if dlgOpen2.execute then
  begin
    edtCaminhoBancoImportar.Text := dlgOpen2.FileName;
    AbrirConexaoOrigem(edtCaminhoBancoImportar.Text, 'IMPORTAÇÃO');
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados FDB válido!');
end;

procedure TfrmManAtualizarDadosProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManAtualizarDadosProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;

  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (edtSubGrupoAtualizar.Text = EmptyStr) then
    begin
      if (edtSubGrupo.Text = EmptyStr) then
      begin
        edtSubGrupo.SetFocus;
        raise Exception.Create('Sub Grupo não informado.');
      end;
    end;

    FiltarDadosDestino;

    if (chkIncluir.Checked = True) then
      IncluirItemDestino;
  end
  else
  if (pgcManutencao.ActivePage = tsAtualizaCST) then
  begin
    try
      if (edtSubGrupo1.Text = EmptyStr) then
      begin
        edtSubGrupo1.SetFocus;
        raise Exception.Create('Sub Grupo não informado.');
      end;

      if (edtDataFinal.Date <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (edtDataInicial.Date > edtDataFinal.Date) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

      pgcManutencao.ActivePage := tsAtualizaCST;

      AtualizarDadosFiscais;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;
  end
  else
  if (pgcManutencao.ActivePage = tsRR) then
    AtualizarProdutosRR
  else
  if (pgcManutencao.ActivePage = tsImportarPlanilhaProdutosGHT) then
    AtualizarProdutosGHT
  else
  if (pgcManutencao.ActivePage = tsBuscaPreco) then
    AtualizarPeloBuscaPreco
  else
  if (pgcManutencao.ActivePage = tsUnificarBancos) then
    UnificarBancosDados;
end;

procedure TfrmManAtualizarDadosProduto.btnCteClick(Sender: TObject);
var
  Query, QueryEdit : TFDQuery;
  pRef: string;
  i: Integer;
begin
  inherited;
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  QueryEdit := TFDQuery.Create(nil);
  QueryEdit.Connection := DMBase.fdconBase;
  QueryEdit.Transaction := DMBase.fdtrnsBase;

  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select *                                                                                                   ');
    Query.SQL.Add('from tb_nota_fiscal                                                                                        ');
    Query.SQL.Add('  left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empresa = tb_nota_fiscal_nfe.nfe_empresa) and   ');
    Query.SQL.Add('                                        (tb_nota_fiscal.nf_id = tb_nota_fiscal_nfe.nfe_notafiscal)         ');
    Query.SQL.Add('where (nf_empresa = :nf_empresa) and                                                                       ');
    Query.SQL.Add('      (nf_modelo = ''57'')                                                                                 ');
    Query.ParamByName('nf_empresa').AsInteger := UClassGlobal.TGlobal.GetInstance.EmpId;
    Query.Open();

    if (Query.RecordCount > 0) then
    begin
      Query.First;
      i := 0;
      while not(Query.Eof) do
      begin
        i := i + 1;

        pRef := EmptyStr;

        // Limpar CTes
        ACBrCTe.Conhecimentos.Clear;

        // Carregar Arquivo
        ACBrCTe.Conhecimentos.LoadFromString(Query.FieldByName('NFE_XML').AsString);

        if (ACBrCTe.Conhecimentos.Count > 0) then
        begin
          with (ACBrCTe.Conhecimentos.Items[0].CTe) do
          begin
            try
              pRef := infCTeNorm.infDoc.infNFe.Items[0].chave;

              QueryEdit.Close;
              QueryEdit.SQL.Clear;
              QueryEdit.SQL.Add('update TB_NOTA_FISCAL                    ');
              QueryEdit.SQL.Add('set NF_NFE_REFERENCIADA = :NF_REF        ');
              QueryEdit.SQL.Add('where (NF_EMPRESA = :NF_EMPRESA) and     ');
              QueryEdit.SQL.Add('      (NF_ID = :NF_ID)                   ');
              QueryEdit.ParamByName('NF_EMPRESA').AsInteger  := UClassGlobal.TGlobal.GetInstance.EmpId;
              QueryEdit.ParamByName('NF_ID').AsInteger  := Query.FieldByName('NF_ID').AsInteger;
              QueryEdit.ParamByName('NF_REF').AsString  := pRef;

              QueryEdit.ExecSQL;
            except
              Sleep(10);
            end;
          end;
        end;

        lbl5.Caption := IntToStr(i) + ' de ' + IntToStr(Query.RecordCount);
        lbl5.Refresh;

        Query.Next;
      end;
    end;

    if DMBase.fdtrnsBase.Active then
      dmbase.fdtrnsBase.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;

end;

procedure TfrmManAtualizarDadosProduto.CarregarDadosSubGrupo;
var
  vSubGrupo: TProdSubGrupo;
begin
  edtDescricaoSubGrupo.Clear;
  if (edtSubGrupo.Text = EmptyStr) then
    Exit;
  vSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(StrToInt(edtSubGrupo.Text));
  try
    edtDescricaoSubGrupo.Text := vSubGrupo.PSubGrupoNome;
    if (vSubGrupo.PSubGrupId = 0) then
    begin
      edtDescricaoSubGrupo.Clear;
      edtDescricaoSubGrupo.SetFocus;
      raise Exception.Create('Sub Grupo informado não existe.');
    end;
  finally
    FreeAndNil(vSubGrupo);
  end;
end;

procedure TfrmManAtualizarDadosProduto.CarregarDadosSubGrupo1;
var
  vSubGrupo: TProdSubGrupo;
begin
  edtDescricaoSubGrupo1.Clear;
  if (edtSubGrupo1.Text = EmptyStr) then
    Exit;
  vSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(StrToInt(edtSubGrupo1.Text));
  try
    edtDescricaoSubGrupo1.Text := vSubGrupo.PSubGrupoNome;
    if (vSubGrupo.PSubGrupId = 0) then
    begin
      edtDescricaoSubGrupo1.Clear;
      edtDescricaoSubGrupo1.SetFocus;
      raise Exception.Create('Sub Grupo informado não existe.');
    end;
  finally
    FreeAndNil(vSubGrupo);
  end;
end;

procedure TfrmManAtualizarDadosProduto.CarregarDadosSubGrupoAtualizar;
var
  vSubGrupo: TProdSubGrupo;
begin
  if (edtSubGrupoAtualizar.Text = EmptyStr) then
    Exit;
  vSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(StrToInt(edtSubGrupoAtualizar.Text));
  try
    if (vSubGrupo.PSubGrupId = 0) then
      raise Exception.Create('Sub Grupo informado não existe.');
  finally
    FreeAndNil(vSubGrupo);
  end;
end;

procedure TfrmManAtualizarDadosProduto.chkApenasPrecoClick(Sender: TObject);
begin
  inherited;
  if (chkApenasPreco.Checked = True) then
    chkInativaProdutos.Checked := True;
end;

procedure TfrmManAtualizarDadosProduto.chkIncluirClick(Sender: TObject);
begin
  inherited;
  if (chkIncluir.Checked = True) then
    edtSubGrupoAtualizar.Enabled := False
  else
    edtSubGrupoAtualizar.Enabled := True;
end;

procedure TfrmManAtualizarDadosProduto.DuplicarProduto(pIdProduto: integer);
var
  vParametro, vParamAtributo: TParametro;
  vIDProduto, I, J: integer;
  objProdutoMov: TProdutoItem;
  vGrade: TProdutoGrade;
  vCampoTemp: TField;
begin
  DMProduto.fdtrnsProduto.StartTransaction;
  try
    vParametro.pInteger01 := pIdProduto;
    vParametro.pInteger02 := TGlobal.GetInstance.EmpId;

    UClassProduto.AbrirQuery(vParametro);
    vIDProduto := TGlobal.GetInstance.proximoID('TB_PRODUTO', False);
    try
      // Duplicar Produto
      TGlobal.GetInstance.DuplicarQuery(DMProduto.fdqryTB_PRODUTO, 'PRD_ID', vIDProduto, DMProduto.fdtrnsProduto);

      // Duplicar Tributação
      TGlobal.GetInstance.DuplicarQuery(DMProduto.fdqryTB_PRODUTO_TRIBUTO, 'PRDT_PRODUTO', vIDProduto, DMProduto.fdtrnsProduto);

      if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B') then
        TGlobal.GetInstance.DuplicarQuery(DMProduto.fdqryTB_PRODUTO_NUTRICIONAL, 'PRDN_PRODUTO', vIDProduto, DMProduto.fdtrnsProduto);

      if (DMProduto.fdtrnsProduto.Active) then
        DMProduto.fdtrnsProduto.CommitRetaining;

      // Duplicar promoção por quantidade
      UClassProduto.AbrirQueryListaPromocao(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      DMPromocao.fdqryLISTA_PRODUTO_PROMOCAO.First;
      while not(DMPromocao.fdqryLISTA_PRODUTO_PROMOCAO.Eof) do
      begin

        TGlobal.GetInstance.DuplicarQuery(DMPromocao.fdqryLISTA_PRODUTO_PROMOCAO,
                                          'PRDM_PRODUTO',
                                          vIDProduto,
                                          DMProduto.fdtrnsProduto);

        if (DMProduto.fdtrnsProduto.Active) then
          DMProduto.fdtrnsProduto.CommitRetaining;

        DMPromocao.fdqryLISTA_PRODUTO_PROMOCAO.Next;
      end;

    finally
      UClassProduto.FecharQuery;
    end;
    DMProduto.fdtrnsProduto.Commit;

  except
    on E: Exception do
    begin
      DMProduto.fdtrnsProduto.Rollback;
      raise Exception.Create(E.Message);
    end;
  end;
end;

procedure TfrmManAtualizarDadosProduto.edtSubGrupo1ButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtSubGrupo1.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      CarregarDadosSubGrupo1;
      edtSubGrupo1.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;

end;

procedure TfrmManAtualizarDadosProduto.edtSubGrupo1Exit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSubGrupo1;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManAtualizarDadosProduto.edtSubGrupoAtualizarButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtSubGrupoAtualizar.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      CarregarDadosSubGrupoAtualizar;
      edtSubGrupoAtualizar.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmManAtualizarDadosProduto.edtSubGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtSubGrupo.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      CarregarDadosSubGrupo;
      edtSubGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmManAtualizarDadosProduto.edtSubGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSubGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManAtualizarDadosProduto.FiltarDadosDestino;
var
  i: Integer;
begin
  try
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Close;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Clear;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add(' select                                                                   ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('    tb_prod_codigo_barras.prdc_produto,                                   ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('    replace(replace(replace(replace(tb_prod_codigo_barras.prdc_cod_barras, '''', ''''), ''-'', ''''), ''.'',''''), '','','''') as prdc_cod_barras, ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('    tb_prod_codigo_barras.prdc_principal                                  ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add(' from tb_prod_codigo_barras                                               ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('    left outer join tb_produto on (tb_prod_codigo_barras.prdc_empresa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id) ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add(' where                                                                    ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('   (                                                                      ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('      (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)                ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('   and                                                                    ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('      ((tb_produto.prd_status <> ''I'') and (tb_produto.prd_status <> ''B'')) ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('   and                                                                    ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('      (replace(replace(replace(replace(tb_prod_codigo_barras.prdc_cod_barras, '''', ''''), ''-'', ''''), ''.'',''''), '','','''') <> '''') ');

    if (edtSubGrupoAtualizar.Text <> EmptyStr) then
    begin
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('   and                                                                    ');
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('      (tb_produto.prd_subgrupo = :pSubGrupo)                              ');
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.ParamByName('pSubGrupo').AsInteger := StrToIntDef(edtSubGrupoAtualizar.Text, 0);
    end;

    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('                                                                          ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add('   )                                                                      ');
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.Add(' order by tb_prod_codigo_barras.prdc_cod_barras                           ');

    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlatualizaaliquota.txt');

    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Open();

    i := 0;

    if (DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.RecordCount > 0) then
    begin
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Last;
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.First;
      while not(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Eof) do
      begin
        i := i + 1;

        lblStatus.Caption := 'Atualizando ' +
                             FormatFloat('########0', i) +
                             ' de ' +
                             FormatFloat('########0', DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.RecordCount);
        lblStatus.Refresh;


        AtualizarDadosDestino(i);

        DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Next
      end;
    end;
  finally
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.Close;
    btnCancelar.Enabled := True;
  end;
end;

procedure TfrmManAtualizarDadosProduto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdSubGrupo.FecharQueryLista;
end;

procedure TfrmManAtualizarDadosProduto.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  btnConfirmar.Enabled := False;
  // Abrir Query Lista Grupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
end;

procedure TfrmManAtualizarDadosProduto.IncluirDadosBuscaPreco(objProduto: TProduto);
var
  QueryTrib, QueryProd, QueryInsert, QueryInsertBar, QueryInsertTrib: TFDQuery;
  vCodProd, vSeq: Integer;
begin
  vCodProd := 0;

  try
    QueryInsert := TFDQuery.Create(nil);
    QueryInsert.Connection := DMBase.fdconBase;
    QueryInsert.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
    QueryInsert.Close;
    QueryInsert.SQL.Clear;
    QueryInsert.SQL.Add(' insert into TB_PRODUTO (PRD_EMPRESA,                      ');
    QueryInsert.SQL.Add('                         PRD_ID,                           ');
    QueryInsert.SQL.Add('                         PRD_STATUS,                       ');
    QueryInsert.SQL.Add('                         PRD_DESCRICAO,                    ');
    QueryInsert.SQL.Add('                         PRD_GRUPO,                        ');
    QueryInsert.SQL.Add('                         PRD_SUBGRUPO,                     ');
    QueryInsert.SQL.Add('                         PRD_MARCA,                        ');
    QueryInsert.SQL.Add('                         PRD_UN_COMPRA,                    ');
    QueryInsert.SQL.Add('                         PRD_UN_VENDA,                     ');
    QueryInsert.SQL.Add('                         PRD_NCM,                          ');
    QueryInsert.SQL.Add('                         PRD_TIPO_PRODUTO,                 ');
    QueryInsert.SQL.Add('                         PRD_PRECO_CUSTO,                  ');
    QueryInsert.SQL.Add('                         PRD_PRECO_VENDA,                  ');
    QueryInsert.SQL.Add('                         PRD_ESTOQUE,                      ');
    QueryInsert.SQL.Add('                         PRD_ESTOQUE_NF,                   ');
    QueryInsert.SQL.Add('                         PRD_DT_CADASTRO)                  ');
    QueryInsert.SQL.Add(' values (:PRD_EMPRESA,                                     ');
    QueryInsert.SQL.Add('         :PRD_ID,                                          ');
    QueryInsert.SQL.Add('         :PRD_STATUS,                                      ');
    QueryInsert.SQL.Add('         :PRD_DESCRICAO,                                   ');
    QueryInsert.SQL.Add('         :PRD_GRUPO,                                       ');
    QueryInsert.SQL.Add('         :PRD_SUBGRUPO,                                    ');
    QueryInsert.SQL.Add('         :PRD_MARCA,                                       ');
    QueryInsert.SQL.Add('         :PRD_UN_COMPRA,                                   ');
    QueryInsert.SQL.Add('         :PRD_UN_VENDA,                                    ');
    QueryInsert.SQL.Add('         :PRD_NCM,                                         ');
    QueryInsert.SQL.Add('         :PRD_TIPO_PRODUTO,                                ');
    QueryInsert.SQL.Add('         :PRD_PRECO_CUSTO,                                 ');
    QueryInsert.SQL.Add('         :PRD_PRECO_VENDA,                                 ');
    QueryInsert.SQL.Add('         :PRD_ESTOQUE,                                     ');
    QueryInsert.SQL.Add('         :PRD_ESTOQUE_NF,                                  ');
    QueryInsert.SQL.Add('         :PRD_DT_CADASTRO)                                 ');

    QueryInsert.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryInsert.ParamByName('PRD_ID').AsInteger := objProduto.PrdID;
    QueryInsert.ParamByName('PRD_STATUS').AsString := 'A';
    QueryInsert.ParamByName('PRD_DESCRICAO').AsString := objProduto.PrdDescricao;
    //QueryInsert.ParamByName('PRD_GRUPO').AsInteger := 1;
    //QueryInsert.ParamByName('PRD_SUBGRUPO').AsInteger := StrToIntDef(edtSubGrupo.Text, 0);
    QueryInsert.ParamByName('PRD_UN_COMPRA').AsString := 'UN';
    QueryInsert.ParamByName('PRD_UN_VENDA').AsString := 'UN';
    QueryInsert.ParamByName('PRD_NCM').AsString := '';
    QueryInsert.ParamByName('PRD_TIPO_PRODUTO').AsString := 'N';
    QueryInsert.ParamByName('PRD_PRECO_CUSTO').AsCurrency := 0;
    QueryInsert.ParamByName('PRD_PRECO_VENDA').AsCurrency := 0;
    QueryInsert.ParamByName('PRD_ESTOQUE').AsCurrency := 0;
    QueryInsert.ParamByName('PRD_ESTOQUE_NF').AsCurrency := 0;
    QueryInsert.ParamByName('PRD_DT_CADASTRO').AsDate := getNow;

    QueryInsert.ExecSQL;
    QueryInsert.Close;
  finally
    FreeAndNil(QueryInsert);
  end;

  try
    QueryInsertBar := TFDQuery.Create(nil);
    QueryInsertBar.Connection := DMBase.fdconBase;
    QueryInsertBar.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
    QueryInsertBar.Close;
    QueryInsertBar.SQL.Clear;

    QueryInsertBar.SQL.Add(' update or insert into TB_PROD_CODIGO_BARRAS (PRDC_EMPRESA,       ');
    QueryInsertBar.SQL.Add('                                              PRDC_PRODUTO,       ');
    QueryInsertBar.SQL.Add('                                              PRDC_COD_BARRAS,    ');
    QueryInsertBar.SQL.Add('                                              PRDC_SEQUENCIA,     ');
    QueryInsertBar.SQL.Add('                                              PRDC_PRINCIPAL,     ');
    QueryInsertBar.SQL.Add('                                              PRDC_CONVERSAO)     ');
    QueryInsertBar.SQL.Add(' values (:PRDC_EMPRESA,                                           ');
    QueryInsertBar.SQL.Add('         :PRDC_PRODUTO,                                           ');
    QueryInsertBar.SQL.Add('         :PRDC_COD_BARRAS,                                        ');
    QueryInsertBar.SQL.Add('         :PRDC_SEQUENCIA,                                         ');
    QueryInsertBar.SQL.Add('         :PRDC_PRINCIPAL,                                         ');
    QueryInsertBar.SQL.Add('         :PRDC_CONVERSAO)                                         ');
    QueryInsertBar.SQL.Add(' matching (PRDC_EMPRESA, PRDC_COD_BARRAS)                         ');

    QueryInsertBar.ParamByName('PRDC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryInsertBar.ParamByName('PRDC_PRODUTO').AsInteger := objProduto.PrdID;
    QueryInsertBar.ParamByName('PRDC_COD_BARRAS').AsString := objProduto.PrdCodBarras;

    vSeq := SequencialCodigoBarras(objProduto.PrdID);

    QueryInsertBar.ParamByName('PRDC_SEQUENCIA').AsInteger := vSeq;

    if (vSeq > 1) then
      QueryInsertBar.ParamByName('PRDC_PRINCIPAL').AsString := 'N'
    else
      QueryInsertBar.ParamByName('PRDC_PRINCIPAL').AsString := 'S';

    QueryInsertBar.ParamByName('PRDC_CONVERSAO').AsString := EmptyStr;

    try
     QueryInsertBar.ExecSQL;
    except

    end;
    QueryInsertBar.Close;
  finally
    FreeAndNil(QueryInsert);
  end;

  try
    QueryInsertTrib := TFDQuery.Create(nil);
    QueryInsertTrib.Connection := DMBase.fdconBase;
    QueryInsertTrib.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
    QueryInsertTrib.Close;
    QueryInsertTrib.SQL.Clear;
    QueryInsertTrib.SQL.Add(' insert into TB_PRODUTO_TRIBUTO(PRDT_EMPRESA,                    ');
    QueryInsertTrib.SQL.Add('                                PRDT_PRODUTO)                    ');
    QueryInsertTrib.SQL.Add('                       values (:PRDT_EMPRESA,                    ');
    QueryInsertTrib.SQL.Add('                               :PRDT_PRODUTO)                    ');
    QueryInsertTrib.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryInsertTrib.ParamByName('PRDT_PRODUTO').AsInteger := objProduto.PrdID;
    try
      QueryInsertTrib.ExecSQL;
    except

    end;
    QueryInsertTrib.Close;
  finally
    FreeAndNil(QueryInsertTrib);
  end;
end;

procedure TfrmManAtualizarDadosProduto.IncluirDadosDestino(pContador: Integer);
var
  QueryTrib, QueryProd, QueryInsert, QueryInsertBar, QueryInsertTrib: TFDQuery;
  vCodProd: Integer;
begin
  try
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Close;
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.ParamByName('prdc_cod_barras').AsString := Trim(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_COD_BARRAS.AsString);
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Open();

    if (DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.RecordCount > 0) then
    begin
      DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Last;
      DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.First;
      while not(DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Eof) do
      begin
        lblStatus2.Caption := 'Destino: ' + DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIRPRDC_PRODUTO.AsString +
                              sLineBreak +
                              'Origem: ' + DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_PRODUTO.AsString;
        lblStatus2.Refresh;

        try
          //Atualiza tabela produto
          try
            QueryProd := TFDQuery.Create(nil);
            QueryProd.Connection := DMBase.fdconBase;
            QueryProd.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryProd.Close;
            QueryProd.SQL.Clear;
            QueryProd.SQL.Add(' update TB_PRODUTO                                         ');
            QueryProd.SQL.Add(' set PRD_DESCRICAO = :PRD_DESCRICAO                        ');
            QueryProd.SQL.Add(' where (PRD_EMPRESA = :PRD_EMPRESA) and                    ');
            QueryProd.SQL.Add('       (PRD_ID = :PRD_PRODUTO)                               ');
            QueryProd.ParamByName('PRD_DESCRICAO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_DESCRICAO.AsString;
            QueryProd.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryProd.ParamByName('PRD_PRODUTO').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIRPRDC_PRODUTO.AsInteger;
            QueryProd.ExecSQL;
            QueryProd.Close;
          finally
            FreeAndNil(QueryProd);
          end;

        except
          on E : Exception do
          begin
            MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR), mtWarning, [mbOK], 0);
          end;
        end;

        DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Next
      end;
    end
    else
    begin
      if (chkIncluir.Checked = True) then
      begin
        if ((DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_TIPO_PRODUTO.AsString <> 'B') and
           (Trim(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_DESCRICAO.AsString) <> EmptyStr))
        then
        begin
          vCodProd := 0;

          try
            QueryInsert := TFDQuery.Create(nil);
            QueryInsert.Connection := DMBase.fdconBase;
            QueryInsert.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryInsert.Close;
            QueryInsert.SQL.Clear;
            QueryInsert.SQL.Add(' insert into TB_PRODUTO (PRD_EMPRESA,                      ');
            QueryInsert.SQL.Add('                         PRD_ID,                           ');
            QueryInsert.SQL.Add('                         PRD_STATUS,                       ');
            QueryInsert.SQL.Add('                         PRD_DESCRICAO,                    ');
            QueryInsert.SQL.Add('                         PRD_GRUPO,                        ');
            QueryInsert.SQL.Add('                         PRD_SUBGRUPO,                     ');
            QueryInsert.SQL.Add('                         PRD_MARCA,                        ');
            QueryInsert.SQL.Add('                         PRD_UN_COMPRA,                    ');
            QueryInsert.SQL.Add('                         PRD_UN_VENDA,                     ');
            QueryInsert.SQL.Add('                         PRD_NCM,                          ');
            QueryInsert.SQL.Add('                         PRD_TIPO_PRODUTO,                 ');
            QueryInsert.SQL.Add('                         PRD_PRECO_CUSTO,                  ');
            QueryInsert.SQL.Add('                         PRD_PRECO_VENDA,                  ');
            QueryInsert.SQL.Add('                         PRD_ESTOQUE,                      ');
            QueryInsert.SQL.Add('                         PRD_ESTOQUE_NF,                   ');
            QueryInsert.SQL.Add('                         PRD_DT_CADASTRO)                  ');
            QueryInsert.SQL.Add(' values (:PRD_EMPRESA,                                     ');
            QueryInsert.SQL.Add('         :PRD_ID,                                          ');
            QueryInsert.SQL.Add('         :PRD_STATUS,                                      ');
            QueryInsert.SQL.Add('         :PRD_DESCRICAO,                                   ');
            QueryInsert.SQL.Add('         :PRD_GRUPO,                                       ');
            QueryInsert.SQL.Add('         :PRD_SUBGRUPO,                                    ');
            QueryInsert.SQL.Add('         :PRD_MARCA,                                       ');
            QueryInsert.SQL.Add('         :PRD_UN_COMPRA,                                   ');
            QueryInsert.SQL.Add('         :PRD_UN_VENDA,                                    ');
            QueryInsert.SQL.Add('         :PRD_NCM,                                         ');
            QueryInsert.SQL.Add('         :PRD_TIPO_PRODUTO,                                ');
            QueryInsert.SQL.Add('         :PRD_PRECO_CUSTO,                                 ');
            QueryInsert.SQL.Add('         :PRD_PRECO_VENDA,                                 ');
            QueryInsert.SQL.Add('         :PRD_ESTOQUE,                                     ');
            QueryInsert.SQL.Add('         :PRD_ESTOQUE_NF,                                  ');
            QueryInsert.SQL.Add('         :PRD_DT_CADASTRO)                                 ');

            vCodProd := TGlobal.GetInstance.proximoID('TB_PRODUTO');

            QueryInsert.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryInsert.ParamByName('PRD_ID').AsInteger := vCodProd;
            QueryInsert.ParamByName('PRD_STATUS').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_STATUS.AsString;
            QueryInsert.ParamByName('PRD_DESCRICAO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_DESCRICAO.AsString;
            QueryInsert.ParamByName('PRD_GRUPO').AsInteger := 1;
            QueryInsert.ParamByName('PRD_SUBGRUPO').AsInteger := StrToIntDef(edtSubGrupo.Text, 0);
            QueryInsert.ParamByName('PRD_UN_COMPRA').AsString := 'UN';
            QueryInsert.ParamByName('PRD_UN_VENDA').AsString := 'UN';
            QueryInsert.ParamByName('PRD_NCM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_NCM.AsString;
            QueryInsert.ParamByName('PRD_TIPO_PRODUTO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_TIPO_PRODUTO.AsString;
            QueryInsert.ParamByName('PRD_PRECO_CUSTO').AsCurrency := 0;
            QueryInsert.ParamByName('PRD_PRECO_VENDA').AsCurrency := 0;
            QueryInsert.ParamByName('PRD_ESTOQUE').AsCurrency := 0;
            QueryInsert.ParamByName('PRD_ESTOQUE_NF').AsCurrency := 0;
            QueryInsert.ParamByName('PRD_DT_CADASTRO').AsDate := getNow;

            QueryInsert.ExecSQL;
            QueryInsert.Close;
          finally
            FreeAndNil(QueryInsert);
          end;

          try
            QueryInsertBar := TFDQuery.Create(nil);
            QueryInsertBar.Connection := DMBase.fdconBase;
            QueryInsertBar.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryInsertBar.Close;
            QueryInsertBar.SQL.Clear;
            QueryInsertBar.SQL.Add(' insert into TB_PROD_CODIGO_BARRAS (PRDC_EMPRESA,          ');
            QueryInsertBar.SQL.Add('                                    PRDC_PRODUTO,          ');
            QueryInsertBar.SQL.Add('                                    PRDC_COD_BARRAS,       ');
            QueryInsertBar.SQL.Add('                                    PRDC_SEQUENCIA,        ');
            QueryInsertBar.SQL.Add('                                    PRDC_PRINCIPAL,        ');
            QueryInsertBar.SQL.Add('                                    PRDC_CONVERSAO)        ');
            QueryInsertBar.SQL.Add(' values (:PRDC_EMPRESA,                                    ');
            QueryInsertBar.SQL.Add('         :PRDC_PRODUTO,                                    ');
            QueryInsertBar.SQL.Add('         :PRDC_COD_BARRAS,                                 ');
            QueryInsertBar.SQL.Add('         :PRDC_SEQUENCIA,                                  ');
            QueryInsertBar.SQL.Add('         :PRDC_PRINCIPAL,                                  ');
            QueryInsertBar.SQL.Add('         :PRDC_CONVERSAO)                                  ');

            QueryInsertBar.ParamByName('PRDC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryInsertBar.ParamByName('PRDC_PRODUTO').AsInteger := vCodProd;
            QueryInsertBar.ParamByName('PRDC_COD_BARRAS').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_COD_BARRAS.AsString;
            QueryInsertBar.ParamByName('PRDC_SEQUENCIA').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_SEQUENCIA.AsInteger;
            QueryInsertBar.ParamByName('PRDC_PRINCIPAL').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_PRINCIPAL.AsString;
            QueryInsertBar.ParamByName('PRDC_CONVERSAO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_CONVERSAO.AsString;

            QueryInsertBar.ExecSQL;
            QueryInsertBar.Close;
          finally
            FreeAndNil(QueryInsert);
          end;

          try
            QueryInsertTrib := TFDQuery.Create(nil);
            QueryInsertTrib.Connection := DMBase.fdconBase;
            QueryInsertTrib.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
            QueryInsertTrib.Close;
            QueryInsertTrib.SQL.Clear;
            QueryInsertTrib.SQL.Add(' insert into TB_PRODUTO_TRIBUTO(PRDT_EMPRESA,                    ');
            QueryInsertTrib.SQL.Add('                                PRDT_PRODUTO,                    ');
            QueryInsertTrib.SQL.Add('                                PRDT_TIPO_PRODUTO,               ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_CST,                   ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ALIQ,                  ');
            QueryInsertTrib.SQL.Add('                                PRDT_IPI_CST,                    ');
            QueryInsertTrib.SQL.Add('                                PRDT_IPI_ALIQ,                   ');
            QueryInsertTrib.SQL.Add('                                PRDT_PIS_CST_SAI,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_PIS_NAT,                    ');
            QueryInsertTrib.SQL.Add('                                PRDT_PIS_ALIQ_SAI,               ');
            QueryInsertTrib.SQL.Add('                                PRDT_PIS_CST_ENT,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_PIS_ALIQ_ENT,               ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_CST_SAI,            ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_NAT,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_ALIQ_SAI,           ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_CST_ENT,            ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_ALIQ_ENT,           ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ORIGEM,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_CSOSN,                 ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ALIQ_CRED,             ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_MVA,                   ');
            QueryInsertTrib.SQL.Add('                                PRDT_TRIBUTACAO_ECF,             ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_MOD_BC,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_MOD_BC,             ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_ALIQ,               ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_RED_BC,             ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_RED_BC,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_CEST,                       ');
            QueryInsertTrib.SQL.Add('                                PRDT_CEST_NCM,                   ');
            QueryInsertTrib.SQL.Add('                                PRDT_CALCULA_FCI,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_CODIGO_FCI,                 ');
            QueryInsertTrib.SQL.Add('                                PRDT_CONTEUDO_IMPORTACAO,        ');
            QueryInsertTrib.SQL.Add('                                PRDT_FCP_ALIQ,                   ');
            QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_ALIQ,                ');
            QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_BC_RET,              ');
            QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_VALOR_RET,           ');
            QueryInsertTrib.SQL.Add('                                PRDT_ST_BC_RET,                  ');
            QueryInsertTrib.SQL.Add('                                PRDT_ST_VALOR_RET,               ');
            QueryInsertTrib.SQL.Add('                                PRDT_ICMS_VALOR_RET,             ');
            QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_ALIQ_RET,            ');
            QueryInsertTrib.SQL.Add('                                PRDT_MOT_DESON,                  ');
            QueryInsertTrib.SQL.Add('                                PRDT_COD_BENEF,                  ');
            QueryInsertTrib.SQL.Add('                                PRDT_DIF_ALIQ)                   ');
            QueryInsertTrib.SQL.Add('                       values (:PRDT_EMPRESA,                    ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PRODUTO,                    ');
            QueryInsertTrib.SQL.Add('                               :PRDT_TIPO_PRODUTO,               ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_CST,                   ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ALIQ,                  ');
            QueryInsertTrib.SQL.Add('                               :PRDT_IPI_CST,                    ');
            QueryInsertTrib.SQL.Add('                               :PRDT_IPI_ALIQ,                   ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PIS_CST_SAI,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PIS_NAT,                    ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PIS_ALIQ_SAI,               ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PIS_CST_ENT,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_PIS_ALIQ_ENT,               ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_CST_SAI,            ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_NAT,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_ALIQ_SAI,           ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_CST_ENT,            ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_ALIQ_ENT,           ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ORIGEM,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_CSOSN,                 ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ALIQ_CRED,             ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_MVA,                   ');
            QueryInsertTrib.SQL.Add('                               :PRDT_TRIBUTACAO_ECF,             ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_MOD_BC,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_MOD_BC,             ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_ALIQ,               ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_RED_BC,             ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_RED_BC,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CEST,                       ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CEST_NCM,                   ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CALCULA_FCI,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CODIGO_FCI,                 ');
            QueryInsertTrib.SQL.Add('                               :PRDT_CONTEUDO_IMPORTACAO,        ');
            QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ALIQ,                   ');
            QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_ALIQ,                ');
            QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_BC_RET,              ');
            QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_VALOR_RET,           ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ST_BC_RET,                  ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ST_VALOR_RET,               ');
            QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_VALOR_RET,             ');
            QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_ALIQ_RET,            ');
            QueryInsertTrib.SQL.Add('                               :PRDT_MOT_DESON,                  ');
            QueryInsertTrib.SQL.Add('                               :PRDT_COD_BENEF,                  ');
            QueryInsertTrib.SQL.Add('                               :PRDT_DIF_ALIQ)                   ');
            QueryInsertTrib.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
            QueryInsertTrib.ParamByName('PRDT_PRODUTO').AsInteger := vCodProd;
            QueryInsertTrib.ParamByName('PRDT_TIPO_PRODUTO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_TIPO_PRODUTO.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_CST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_CST.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ALIQ.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_IPI_CST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_CST.AsString;
            QueryInsertTrib.ParamByName('PRDT_IPI_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_ALIQ.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_PIS_CST_SAI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_CST_SAI.AsString;
            QueryInsertTrib.ParamByName('PRDT_PIS_NAT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_NAT.AsString;
            QueryInsertTrib.ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_ALIQ_SAI.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_PIS_CST_ENT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_CST_ENT.AsString;
            QueryInsertTrib.ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_ALIQ_ENT.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_CONFINS_CST_SAI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_CST_SAI.AsString;
            QueryInsertTrib.ParamByName('PRDT_CONFINS_NAT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_NAT.AsString;
            QueryInsertTrib.ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_ALIQ_SAI.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_CONFINS_CST_ENT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_CST_ENT.AsString;
            QueryInsertTrib.ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_ALIQ_ENT.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ORIGEM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ORIGEM.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_CSOSN').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_CSOSN.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ALIQ_CRED').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ALIQ_CRED.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ICMS_MVA').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_MVA.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_TRIBUTACAO_ECF').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_TRIBUTACAO_ECF.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_MOD_BC').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_MOD_BC.AsString;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ST_MOD_BC').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_MOD_BC.AsInteger;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ST_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_ALIQ.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ICMS_ST_RED_BC').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_RED_BC.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ICMS_RED_BC').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_RED_BC.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_CEST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CEST.AsString;
            QueryInsertTrib.ParamByName('PRDT_CEST_NCM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CEST_NCM.AsString;
            QueryInsertTrib.ParamByName('PRDT_CALCULA_FCI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CALCULA_FCI.AsString;
            QueryInsertTrib.ParamByName('PRDT_CODIGO_FCI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CODIGO_FCI.AsString;
            QueryInsertTrib.ParamByName('PRDT_CONTEUDO_IMPORTACAO').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONTEUDO_IMPORTACAO.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_FCP_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ALIQ.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_FCP_ST_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_ALIQ.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_FCP_ST_BC_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_BC_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_FCP_ST_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_VALOR_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ST_BC_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ST_BC_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ST_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ST_VALOR_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_ICMS_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_VALOR_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_FCP_ST_ALIQ_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_ALIQ_RET.AsCurrency;
            QueryInsertTrib.ParamByName('PRDT_MOT_DESON').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_MOT_DESON.AsInteger;
            QueryInsertTrib.ParamByName('PRDT_COD_BENEF').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_COD_BENEF.AsString;
            QueryInsertTrib.ParamByName('PRDT_DIF_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_DIF_ALIQ.AsCurrency;
            QueryInsertTrib.ExecSQL;
            QueryInsertTrib.Close;
          finally
            FreeAndNil(QueryInsertTrib);
          end;

        end;
      end;
    end;
  finally
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Close;
  end;
end;

procedure TfrmManAtualizarDadosProduto.IncluirDadosDuplicar(pContador: Integer);
var
  QueryTrib, QueryProd, QueryInsert, QueryInsertBar, QueryInsertTrib, QueryInsertNutri: TFDQuery;
  vCodProd: Integer;
  vProdGrupo: TProdGrupo;
  vProdSubGrupo: TProdSubGrupo;
  vProdMarca: TProdMarca;
  vProdLigacao: TProdLigacao;
  vAbertura: TParametro;
begin
  try
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Close;
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.ParamByName('prdc_cod_barras').AsString := Trim(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_COD_BARRAS.AsString);
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Open();

    if not(DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.RecordCount > 0) then
    begin
      vCodProd := 0;

      try
        QueryInsert := TFDQuery.Create(nil);
        QueryInsert.Connection := DMBase.fdconBase;
        QueryInsert.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
        QueryInsert.Close;
        QueryInsert.SQL.Clear;
        QueryInsert.SQL.Add(' insert into TB_PRODUTO (PRD_EMPRESA,                      ');
        QueryInsert.SQL.Add('                         PRD_ID,                           ');
        QueryInsert.SQL.Add('                         PRD_STATUS,                       ');
        QueryInsert.SQL.Add('                         PRD_DESCRICAO,                    ');
        QueryInsert.SQL.Add('                         PRD_GRUPO,                        ');
        QueryInsert.SQL.Add('                         PRD_SUBGRUPO,                     ');
        QueryInsert.SQL.Add('                         PRD_MARCA,                        ');
        QueryInsert.SQL.Add('                         PRD_LIGACAO,                      ');
        QueryInsert.SQL.Add('                         PRD_UN_COMPRA,                    ');
        QueryInsert.SQL.Add('                         PRD_UN_VENDA,                     ');
        QueryInsert.SQL.Add('                         PRD_NCM,                          ');
        QueryInsert.SQL.Add('                         PRD_TIPO_PRODUTO,                 ');
        QueryInsert.SQL.Add('                         PRD_PRECO_CUSTO,                  ');
        QueryInsert.SQL.Add('                         PRD_PRECO_VENDA,                  ');
        QueryInsert.SQL.Add('                         PRD_ESTOQUE,                      ');
        QueryInsert.SQL.Add('                         PRD_ESTOQUE_NF,                   ');
        QueryInsert.SQL.Add('                         PRD_REFERENCIA,                   ');
        QueryInsert.SQL.Add('                         PRD_CAIXA_MASTER,                 ');
        QueryInsert.SQL.Add('                         PRD_PRECO_CUSTO_LIQ,              ');
        QueryInsert.SQL.Add('                         PRD_LUCRO,                        ');
        QueryInsert.SQL.Add('                         PRD_FATOR_VOLUME,                 ');
        QueryInsert.SQL.Add('                         PRD_VOLUME,                       ');
        QueryInsert.SQL.Add('                         PRD_BALANCA_CODIGO,               ');
        QueryInsert.SQL.Add('                         PRD_DT_CADASTRO)                  ');
        QueryInsert.SQL.Add(' values (:PRD_EMPRESA,                                     ');
        QueryInsert.SQL.Add('         :PRD_ID,                                          ');
        QueryInsert.SQL.Add('         :PRD_STATUS,                                      ');
        QueryInsert.SQL.Add('         :PRD_DESCRICAO,                                   ');
        QueryInsert.SQL.Add('         :PRD_GRUPO,                                       ');
        QueryInsert.SQL.Add('         :PRD_SUBGRUPO,                                    ');
        QueryInsert.SQL.Add('         :PRD_MARCA,                                       ');
        QueryInsert.SQL.Add('         :PRD_LIGACAO,                                     ');
        QueryInsert.SQL.Add('         :PRD_UN_COMPRA,                                   ');
        QueryInsert.SQL.Add('         :PRD_UN_VENDA,                                    ');
        QueryInsert.SQL.Add('         :PRD_NCM,                                         ');
        QueryInsert.SQL.Add('         :PRD_TIPO_PRODUTO,                                ');
        QueryInsert.SQL.Add('         :PRD_PRECO_CUSTO,                                 ');
        QueryInsert.SQL.Add('         :PRD_PRECO_VENDA,                                 ');
        QueryInsert.SQL.Add('         :PRD_ESTOQUE,                                     ');
        QueryInsert.SQL.Add('         :PRD_ESTOQUE_NF,                                  ');
        QueryInsert.SQL.Add('         :PRD_REFERENCIA,                                  ');
        QueryInsert.SQL.Add('         :PRD_CAIXA_MASTER,                                ');
        QueryInsert.SQL.Add('         :PRD_PRECO_CUSTO_LIQ,                             ');
        QueryInsert.SQL.Add('         :PRD_LUCRO,                                       ');
        QueryInsert.SQL.Add('         :PRD_FATOR_VOLUME,                                ');
        QueryInsert.SQL.Add('         :PRD_VOLUME,                                      ');
        QueryInsert.SQL.Add('         :PRD_BALANCA_CODIGO,                              ');
        QueryInsert.SQL.Add('         :PRD_DT_CADASTRO)                                 ');

        vCodProd := TGlobal.GetInstance.proximoID('TB_PRODUTO');

        QueryInsert.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        QueryInsert.ParamByName('PRD_ID').AsInteger := vCodProd;
        QueryInsert.ParamByName('PRD_STATUS').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_STATUS.AsString;
        QueryInsert.ParamByName('PRD_DESCRICAO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_DESCRICAO.AsString;

        vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(0, DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPGRU_DESCRICAO.AsString);
        try
          if not(vProdGrupo.PGruId > 0) then
          begin
            UClassProdGrupo.IniciarCadastro('I', vAbertura);
              DMProdGrupo.fdqryTB_GRUPOPGRU_DESCRICAO.AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPGRU_DESCRICAO.AsString;
              vAbertura.pInteger01 := DMProdGrupo.fdqryTB_GRUPOPGRU_ID.AsInteger;
            UClassProdGrupo.FinalizarCadastro('CON', 'I');
          end
          else
           vAbertura.pInteger01 := vProdGrupo.PGruId;

          QueryInsert.ParamByName('PRD_GRUPO').AsInteger := vAbertura.pInteger01;
        finally
          FreeAndNil(vProdGrupo);
        end;

        vProdSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(0, DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPSGR_DESCRICAO.AsString);
        try
          if not(vProdGrupo.PGruId > 0) then
          begin
            UClassProdSubGrupo.IniciarCadastro('I', vAbertura);
              DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_DESCRICAO.AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPSGR_DESCRICAO.AsString;
              vAbertura.pInteger01 := DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_ID.AsInteger;
            UClassProdSubGrupo.FinalizarCadastro('CON', 'I');
          end
          else
           vAbertura.pInteger01 := vProdSubGrupo.PSubGrupId;

          QueryInsert.ParamByName('PRD_SUBGRUPO').AsInteger := vAbertura.pInteger01;
        finally
          FreeAndNil(vProdSubGrupo);
        end;

        vProdMarca := UClassProdMarca.RetornaDadosMarca(0, DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPMAR_DESCRICAO.AsString);
        try
          if not(vProdMarca.PMarId > 0) then
          begin
            UClassProdMarca.IniciarCadastro('I', vAbertura);
              DMProdMarca.fdqryTB_MARCAPMAR_DESCRICAO.AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPMAR_DESCRICAO.AsString;
              vAbertura.pInteger01 := DMProdMarca.fdqryTB_MARCAPMAR_ID.AsInteger;
            UClassProdMarca.FinalizarCadastro('CON', 'I');
          end
          else
           vAbertura.pInteger01 := vProdMarca.PMarId;

           QueryInsert.ParamByName('PRD_MARCA').AsInteger := vAbertura.pInteger01;
        finally
          FreeAndNil(vProdMarca);
        end;

        vProdLigacao := UClassProdLigacao.RetornarDadosLigacao(0, DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPLIG_DESCRICAO.AsString);
        try
          if not(vProdLigacao.PLigId > 0) then
          begin
            UClassProdLigacao.IniciarCadastro('I', vAbertura);
              DMProdLigacao.fdqryTB_LIGACAOPLIG_DESCRICAO.AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPLIG_DESCRICAO.AsString;
              vAbertura.pInteger01 := DMProdLigacao.fdqryTB_LIGACAOPLIG_ID.AsInteger;
            UClassProdLigacao.FinalizarCadastro('CON', 'I');
          end
          else
           vAbertura.pInteger01 := vProdLigacao.PLigId;

           QueryInsert.ParamByName('PRD_LIGACAO').AsInteger := vAbertura.pInteger01;
        finally
          FreeAndNil(vProdLigacao);
        end;

        QueryInsert.ParamByName('PRD_UN_COMPRA').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_UN_COMPRA.AsString;
        QueryInsert.ParamByName('PRD_UN_VENDA').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_UN_VENDA.AsString;
        QueryInsert.ParamByName('PRD_NCM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_NCM.AsString;
        QueryInsert.ParamByName('PRD_TIPO_PRODUTO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_TIPO_PRODUTO.AsString;
        QueryInsert.ParamByName('PRD_PRECO_CUSTO').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_CUSTO.AsCurrency;
        QueryInsert.ParamByName('PRD_PRECO_VENDA').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_VENDA.AsCurrency;
        QueryInsert.ParamByName('PRD_ESTOQUE').AsCurrency := 0;
        QueryInsert.ParamByName('PRD_ESTOQUE_NF').AsCurrency := 0;
        QueryInsert.ParamByName('PRD_REFERENCIA').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_REFERENCIA.AsString;
        QueryInsert.ParamByName('PRD_CAIXA_MASTER').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_CAIXA_MASTER.AsCurrency;
        QueryInsert.ParamByName('PRD_PRECO_CUSTO_LIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_CUSTO_LIQ.AsCurrency;
        QueryInsert.ParamByName('PRD_LUCRO').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_LUCRO.AsCurrency;
        QueryInsert.ParamByName('PRD_FATOR_VOLUME').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_FATOR_VOLUME.AsString;
        QueryInsert.ParamByName('PRD_VOLUME').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_VOLUME.AsInteger;
        QueryInsert.ParamByName('PRD_DT_CADASTRO').AsDate := getNow;

        if (DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_TIPO_PRODUTO.AsString = 'B') then
          QueryInsert.ParamByName('PRD_BALANCA_CODIGO').AsInteger := TGlobal.GetInstance.proximoID('TB_PRODUTO_BALANCA');

        QueryInsert.ExecSQL;
        QueryInsert.Close;
      finally
        FreeAndNil(QueryInsert);
      end;

      try
        QueryInsertBar := TFDQuery.Create(nil);
        QueryInsertBar.Connection := DMBase.fdconBase;
        QueryInsertBar.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
        QueryInsertBar.Close;
        QueryInsertBar.SQL.Clear;
        QueryInsertBar.SQL.Add(' insert into TB_PROD_CODIGO_BARRAS (PRDC_EMPRESA,          ');
        QueryInsertBar.SQL.Add('                                    PRDC_PRODUTO,          ');
        QueryInsertBar.SQL.Add('                                    PRDC_COD_BARRAS,       ');
        QueryInsertBar.SQL.Add('                                    PRDC_SEQUENCIA,        ');
        QueryInsertBar.SQL.Add('                                    PRDC_PRINCIPAL,        ');
        QueryInsertBar.SQL.Add('                                    PRDC_CONVERSAO)        ');
        QueryInsertBar.SQL.Add(' values (:PRDC_EMPRESA,                                    ');
        QueryInsertBar.SQL.Add('         :PRDC_PRODUTO,                                    ');
        QueryInsertBar.SQL.Add('         :PRDC_COD_BARRAS,                                 ');
        QueryInsertBar.SQL.Add('         :PRDC_SEQUENCIA,                                  ');
        QueryInsertBar.SQL.Add('         :PRDC_PRINCIPAL,                                  ');
        QueryInsertBar.SQL.Add('         :PRDC_CONVERSAO)                                  ');

        QueryInsertBar.ParamByName('PRDC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        QueryInsertBar.ParamByName('PRDC_PRODUTO').AsInteger := vCodProd;
        QueryInsertBar.ParamByName('PRDC_COD_BARRAS').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_COD_BARRAS.AsString;
        QueryInsertBar.ParamByName('PRDC_SEQUENCIA').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_SEQUENCIA.AsInteger;
        QueryInsertBar.ParamByName('PRDC_PRINCIPAL').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_PRINCIPAL.AsString;
        QueryInsertBar.ParamByName('PRDC_CONVERSAO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDC_CONVERSAO.AsString;

        QueryInsertBar.ExecSQL;
        QueryInsertBar.Close;
      finally
        FreeAndNil(QueryInsert);
      end;

      try
        QueryInsertTrib := TFDQuery.Create(nil);
        QueryInsertTrib.Connection := DMBase.fdconBase;
        QueryInsertTrib.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
        QueryInsertTrib.Close;
        QueryInsertTrib.SQL.Clear;
        QueryInsertTrib.SQL.Add(' insert into TB_PRODUTO_TRIBUTO(PRDT_EMPRESA,                    ');
        QueryInsertTrib.SQL.Add('                                PRDT_PRODUTO,                    ');
        QueryInsertTrib.SQL.Add('                                PRDT_TIPO_PRODUTO,               ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_CST,                   ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ALIQ,                  ');
        QueryInsertTrib.SQL.Add('                                PRDT_IPI_CST,                    ');
        QueryInsertTrib.SQL.Add('                                PRDT_IPI_ALIQ,                   ');
        QueryInsertTrib.SQL.Add('                                PRDT_PIS_CST_SAI,                ');
        QueryInsertTrib.SQL.Add('                                PRDT_PIS_NAT,                    ');
        QueryInsertTrib.SQL.Add('                                PRDT_PIS_ALIQ_SAI,               ');
        QueryInsertTrib.SQL.Add('                                PRDT_PIS_CST_ENT,                ');
        QueryInsertTrib.SQL.Add('                                PRDT_PIS_ALIQ_ENT,               ');
        QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_CST_SAI,            ');
        QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_NAT,                ');
        QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_ALIQ_SAI,           ');
        QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_CST_ENT,            ');
        QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_ALIQ_ENT,           ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ORIGEM,                ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_CSOSN,                 ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ALIQ_CRED,             ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_MVA,                   ');
        QueryInsertTrib.SQL.Add('                                PRDT_TRIBUTACAO_ECF,             ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_MOD_BC,                ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_MOD_BC,             ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_ALIQ,               ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_RED_BC,             ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_RED_BC,                ');
        QueryInsertTrib.SQL.Add('                                PRDT_CEST,                       ');
        QueryInsertTrib.SQL.Add('                                PRDT_CEST_NCM,                   ');
        QueryInsertTrib.SQL.Add('                                PRDT_CALCULA_FCI,                ');
        QueryInsertTrib.SQL.Add('                                PRDT_CODIGO_FCI,                 ');
        QueryInsertTrib.SQL.Add('                                PRDT_CONTEUDO_IMPORTACAO,        ');
        QueryInsertTrib.SQL.Add('                                PRDT_FCP_ALIQ,                   ');
        QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_ALIQ,                ');
        QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_BC_RET,              ');
        QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_VALOR_RET,           ');
        QueryInsertTrib.SQL.Add('                                PRDT_ST_BC_RET,                  ');
        QueryInsertTrib.SQL.Add('                                PRDT_ST_VALOR_RET,               ');
        QueryInsertTrib.SQL.Add('                                PRDT_ICMS_VALOR_RET,             ');
        QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_ALIQ_RET,            ');
        QueryInsertTrib.SQL.Add('                                PRDT_MOT_DESON,                  ');
        QueryInsertTrib.SQL.Add('                                PRDT_COD_BENEF,                  ');
        QueryInsertTrib.SQL.Add('                                PRDT_DIF_ALIQ)                   ');
        QueryInsertTrib.SQL.Add('                       values (:PRDT_EMPRESA,                    ');
        QueryInsertTrib.SQL.Add('                               :PRDT_PRODUTO,                    ');
        QueryInsertTrib.SQL.Add('                               :PRDT_TIPO_PRODUTO,               ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_CST,                   ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ALIQ,                  ');
        QueryInsertTrib.SQL.Add('                               :PRDT_IPI_CST,                    ');
        QueryInsertTrib.SQL.Add('                               :PRDT_IPI_ALIQ,                   ');
        QueryInsertTrib.SQL.Add('                               :PRDT_PIS_CST_SAI,                ');
        QueryInsertTrib.SQL.Add('                               :PRDT_PIS_NAT,                    ');
        QueryInsertTrib.SQL.Add('                               :PRDT_PIS_ALIQ_SAI,               ');
        QueryInsertTrib.SQL.Add('                               :PRDT_PIS_CST_ENT,                ');
        QueryInsertTrib.SQL.Add('                               :PRDT_PIS_ALIQ_ENT,               ');
        QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_CST_SAI,            ');
        QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_NAT,                ');
        QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_ALIQ_SAI,           ');
        QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_CST_ENT,            ');
        QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_ALIQ_ENT,           ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ORIGEM,                ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_CSOSN,                 ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ALIQ_CRED,             ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_MVA,                   ');
        QueryInsertTrib.SQL.Add('                               :PRDT_TRIBUTACAO_ECF,             ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_MOD_BC,                ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_MOD_BC,             ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_ALIQ,               ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_RED_BC,             ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_RED_BC,                ');
        QueryInsertTrib.SQL.Add('                               :PRDT_CEST,                       ');
        QueryInsertTrib.SQL.Add('                               :PRDT_CEST_NCM,                   ');
        QueryInsertTrib.SQL.Add('                               :PRDT_CALCULA_FCI,                ');
        QueryInsertTrib.SQL.Add('                               :PRDT_CODIGO_FCI,                 ');
        QueryInsertTrib.SQL.Add('                               :PRDT_CONTEUDO_IMPORTACAO,        ');
        QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ALIQ,                   ');
        QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_ALIQ,                ');
        QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_BC_RET,              ');
        QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_VALOR_RET,           ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ST_BC_RET,                  ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ST_VALOR_RET,               ');
        QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_VALOR_RET,             ');
        QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_ALIQ_RET,            ');
        QueryInsertTrib.SQL.Add('                               :PRDT_MOT_DESON,                  ');
        QueryInsertTrib.SQL.Add('                               :PRDT_COD_BENEF,                  ');
        QueryInsertTrib.SQL.Add('                               :PRDT_DIF_ALIQ)                   ');
        QueryInsertTrib.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        QueryInsertTrib.ParamByName('PRDT_PRODUTO').AsInteger := vCodProd;
        QueryInsertTrib.ParamByName('PRDT_TIPO_PRODUTO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_TIPO_PRODUTO.AsString;
        QueryInsertTrib.ParamByName('PRDT_ICMS_CST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_CST.AsString;
        QueryInsertTrib.ParamByName('PRDT_ICMS_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ALIQ.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_IPI_CST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_CST.AsString;
        QueryInsertTrib.ParamByName('PRDT_IPI_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_ALIQ.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_PIS_CST_SAI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_CST_SAI.AsString;
        QueryInsertTrib.ParamByName('PRDT_PIS_NAT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_NAT.AsString;
        QueryInsertTrib.ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_ALIQ_SAI.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_PIS_CST_ENT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_CST_ENT.AsString;
        QueryInsertTrib.ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_ALIQ_ENT.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_CONFINS_CST_SAI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_CST_SAI.AsString;
        QueryInsertTrib.ParamByName('PRDT_CONFINS_NAT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_NAT.AsString;
        QueryInsertTrib.ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_ALIQ_SAI.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_CONFINS_CST_ENT').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_CST_ENT.AsString;
        QueryInsertTrib.ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_ALIQ_ENT.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_ICMS_ORIGEM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ORIGEM.AsString;
        QueryInsertTrib.ParamByName('PRDT_ICMS_CSOSN').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_CSOSN.AsString;
        QueryInsertTrib.ParamByName('PRDT_ICMS_ALIQ_CRED').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ALIQ_CRED.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_ICMS_MVA').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_MVA.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_TRIBUTACAO_ECF').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_TRIBUTACAO_ECF.AsString;
        QueryInsertTrib.ParamByName('PRDT_ICMS_MOD_BC').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_MOD_BC.AsString;
        QueryInsertTrib.ParamByName('PRDT_ICMS_ST_MOD_BC').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_MOD_BC.AsInteger;
        QueryInsertTrib.ParamByName('PRDT_ICMS_ST_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_ALIQ.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_ICMS_ST_RED_BC').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_RED_BC.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_ICMS_RED_BC').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_RED_BC.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_CEST').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CEST.AsString;
        QueryInsertTrib.ParamByName('PRDT_CEST_NCM').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CEST_NCM.AsString;
        QueryInsertTrib.ParamByName('PRDT_CALCULA_FCI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CALCULA_FCI.AsString;
        QueryInsertTrib.ParamByName('PRDT_CODIGO_FCI').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CODIGO_FCI.AsString;
        QueryInsertTrib.ParamByName('PRDT_CONTEUDO_IMPORTACAO').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_CONTEUDO_IMPORTACAO.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_FCP_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ALIQ.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_FCP_ST_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_ALIQ.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_FCP_ST_BC_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_BC_RET.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_FCP_ST_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_VALOR_RET.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_ST_BC_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ST_BC_RET.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_ST_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ST_VALOR_RET.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_ICMS_VALOR_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_VALOR_RET.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_FCP_ST_ALIQ_RET').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_ALIQ_RET.AsCurrency;
        QueryInsertTrib.ParamByName('PRDT_MOT_DESON').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_MOT_DESON.AsInteger;
        QueryInsertTrib.ParamByName('PRDT_COD_BENEF').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_COD_BENEF.AsString;
        QueryInsertTrib.ParamByName('PRDT_DIF_ALIQ').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDT_DIF_ALIQ.AsCurrency;
        QueryInsertTrib.ExecSQL;
        QueryInsertTrib.Close;
      finally
        FreeAndNil(QueryInsertTrib);
      end;

      if (DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRD_TIPO_PRODUTO.AsString = 'B') then
      begin
        try
          QueryInsertNutri := TFDQuery.Create(nil);
          QueryInsertNutri.Connection := DMBase.fdconBase;
          QueryInsertNutri.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
          QueryInsertNutri.Close;
          QueryInsertNutri.SQL.Clear;
          QueryInsertNutri.SQL.Add(' insert into TB_PRODUTO_NUTRICIONAL (PRDN_EMPRESA,                  ');
          QueryInsertNutri.SQL.Add('                                    PRDN_PRODUTO,                   ');
          QueryInsertNutri.SQL.Add('                                    PRDN_PORCAO_QTDE,               ');
          QueryInsertNutri.SQL.Add('                                    PRDN_PORCAO_UN,                 ');
          QueryInsertNutri.SQL.Add('                                    PRDN_PART_INT,                  ');
          QueryInsertNutri.SQL.Add('                                    PRDN_PART_DECIMAL,              ');
          QueryInsertNutri.SQL.Add('                                    PRDN_MED_CASERIA,               ');
          QueryInsertNutri.SQL.Add('                                    PRDN_VALOR_ENERGETICO,          ');
          QueryInsertNutri.SQL.Add('                                    PRDN_CARBOIDRATO,               ');
          QueryInsertNutri.SQL.Add('                                    PRDN_PROTEINA,                  ');
          QueryInsertNutri.SQL.Add('                                    PRDN_GORDURA_TOTAL,             ');
          QueryInsertNutri.SQL.Add('                                    PRDN_GORDURA_SATURADA,          ');
          QueryInsertNutri.SQL.Add('                                    PRDN_GORDURA_TRANS,             ');
          QueryInsertNutri.SQL.Add('                                    PRDN_FIBRA,                     ');
          QueryInsertNutri.SQL.Add('                                    PRDN_SODIO,                     ');
          QueryInsertNutri.SQL.Add('                                    PRDN_DESCRICAO,                 ');
          QueryInsertNutri.SQL.Add('                                    PRDN_INFORMACAO_EXTRA)          ');
          QueryInsertNutri.SQL.Add(' values (:PRDN_EMPRESA,                                             ');
          QueryInsertNutri.SQL.Add('        :PRDN_PRODUTO,                                              ');
          QueryInsertNutri.SQL.Add('        :PRDN_PORCAO_QTDE,                                          ');
          QueryInsertNutri.SQL.Add('        :PRDN_PORCAO_UN,                                            ');
          QueryInsertNutri.SQL.Add('        :PRDN_PART_INT,                                             ');
          QueryInsertNutri.SQL.Add('        :PRDN_PART_DECIMAL,                                         ');
          QueryInsertNutri.SQL.Add('        :PRDN_MED_CASERIA,                                          ');
          QueryInsertNutri.SQL.Add('        :PRDN_VALOR_ENERGETICO,                                     ');
          QueryInsertNutri.SQL.Add('        :PRDN_CARBOIDRATO,                                          ');
          QueryInsertNutri.SQL.Add('        :PRDN_PROTEINA,                                             ');
          QueryInsertNutri.SQL.Add('        :PRDN_GORDURA_TOTAL,                                        ');
          QueryInsertNutri.SQL.Add('        :PRDN_GORDURA_SATURADA,                                     ');
          QueryInsertNutri.SQL.Add('        :PRDN_GORDURA_TRANS,                                        ');
          QueryInsertNutri.SQL.Add('        :PRDN_FIBRA,                                                ');
          QueryInsertNutri.SQL.Add('        :PRDN_SODIO,                                                ');
          QueryInsertNutri.SQL.Add('        :PRDN_DESCRICAO,                                            ');
          QueryInsertNutri.SQL.Add('        :PRDN_INFORMACAO_EXTRA)                                     ');

          QueryInsertNutri.ParamByName('PRDN_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          QueryInsertNutri.ParamByName('PRDN_PRODUTO').AsInteger := TGlobal.GetInstance.EmpId;
          QueryInsertNutri.ParamByName('PRDN_PORCAO_QTDE').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_PORCAO_QTDE.AsInteger;
          QueryInsertNutri.ParamByName('PRDN_PORCAO_UN').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_PORCAO_UN.AsInteger;
          QueryInsertNutri.ParamByName('PRDN_PART_INT').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_PART_INT.AsInteger;
          QueryInsertNutri.ParamByName('PRDN_PART_DECIMAL').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_PART_DECIMAL.AsInteger;
          QueryInsertNutri.ParamByName('PRDN_MED_CASERIA').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_MED_CASERIA.AsInteger;
          QueryInsertNutri.ParamByName('PRDN_VALOR_ENERGETICO').AsInteger := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_VALOR_ENERGETICO.AsInteger;
          QueryInsertNutri.ParamByName('PRDN_CARBOIDRATO').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_CARBOIDRATO.AsCurrency;
          QueryInsertNutri.ParamByName('PRDN_PROTEINA').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_PROTEINA.AsCurrency;
          QueryInsertNutri.ParamByName('PRDN_GORDURA_TOTAL').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_GORDURA_TOTAL.AsCurrency;
          QueryInsertNutri.ParamByName('PRDN_GORDURA_SATURADA').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_GORDURA_SATURADA.AsCurrency;
          QueryInsertNutri.ParamByName('PRDN_GORDURA_TRANS').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_GORDURA_TRANS.AsCurrency;
          QueryInsertNutri.ParamByName('PRDN_FIBRA').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_FIBRA.AsCurrency;
          QueryInsertNutri.ParamByName('PRDN_SODIO').AsCurrency := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_SODIO.AsCurrency;
          QueryInsertNutri.ParamByName('PRDN_DESCRICAO').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_DESCRICAO.AsString;
          QueryInsertNutri.ParamByName('PRDN_INFORMACAO_EXTRA').AsString := DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIRPRDN_INFORMACAO_EXTRA.AsString;


          QueryInsertNutri.ExecSQL;
          QueryInsertNutri.Close;
        finally
          FreeAndNil(QueryInsert);
        end;
      end;

    end;
  finally
    DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Close;
  end;
end;

procedure TfrmManAtualizarDadosProduto.IncluirItemDestino;
var
  i: Integer;
begin
  try
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Close;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.ParamByName('prdc_empresa').AsInteger := 1;
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Open();

    i := 0;

    if (DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.RecordCount > 0) then
    begin
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Last;
      DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.First;
      while not(DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Eof) do
      begin
        i := i + 1;

        lblStatus.Caption := 'Atualizando ' +
                             FormatFloat('########0', i) +
                             ' de ' +
                             FormatFloat('########0', DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.RecordCount);
        lblStatus.Refresh;

        IncluirDadosDestino(i);

        DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Next
      end;
    end;
  finally
    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_INCLUIR.Close;
    btnCancelar.Enabled := True;
  end;
end;

procedure TfrmManAtualizarDadosProduto.AtualizarDadosFiscaisProdutosRR(objProduto: TProduto; objProdutoTributo: TProdutoTributo);
var
  Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  try
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update TB_PRODUTO                        ');
    Query.SQL.Add('set PRD_NCM = :PRD_NCM                   ');
    Query.SQL.Add('where (PRD_EMPRESA = :PRD_EMPRESA) and   ');
    Query.SQL.Add('      (PRD_ID = :PRD_ID)                 ');
    Query.ParamByName('PRD_EMPRESA').AsInteger := UClassGlobal.TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRD_ID').AsInteger      := objProduto.PrdID;
    Query.ParamByName('PRD_NCM').AsString      := UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(objProduto.PrdNCM, False));

    Query.ExecSQL;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update TB_PRODUTO_TRIBUTO                ');
    Query.SQL.Add('set PRDT_ICMS_CST = :PRDT_ICMS_CST,      ');
    Query.SQL.Add('    PRDT_ICMS_ALIQ = :PRDT_ICMS_ALIQ,    ');
    Query.SQL.Add('    PRDT_ICMS_CSOSN = :PRDT_ICMS_CSOSN,  ');
    Query.SQL.Add('    PRDT_CEST = :PRDT_CEST               ');
    Query.SQL.Add('where (PRDT_EMPRESA = :PRDT_EMPRESA) and ');
    Query.SQL.Add('      (PRDT_PRODUTO = :PRDT_PRODUTO)     ');
    Query.ParamByName('PRDT_EMPRESA').AsInteger  := UClassGlobal.TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDT_PRODUTO').AsInteger  := objProduto.PrdID;
    Query.ParamByName('PRDT_ICMS_CST').AsString  := objProdutoTributo.PrdtIcmsCst;
    Query.ParamByName('PRDT_ICMS_ALIQ').AsCurrency := objProdutoTributo.PrdtIcmsAliq;
    Query.ParamByName('PRDT_CEST').AsString := objProdutoTributo.PrdtCest;
    Query.ParamByName('PRDT_ICMS_CSOSN').AsString := objProdutoTributo.PrdtIcmsCsosn;

    Query.ExecSQL;

    if DMBase.fdtrnsBase.Active then
      dmbase.fdtrnsBase.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TfrmManAtualizarDadosProduto.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    btnConfirmar.Enabled := DMAtualizarDadosProdutos.conOrigem.Connected;
  end;

  if (pgcManutencao.ActivePage = tsAtualizaCST) then
  begin
    btnConfirmar.Enabled := True;
    edtDataInicial.SetFocus;
  end;
end;

function TfrmManAtualizarDadosProduto.SequencialCodigoBarras(pProduto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select coalesce(max(tb_prod_codigo_barras.prdc_sequencia), 0) + 1 sequencial  ');
    Query.SQL.Add(' from tb_prod_codigo_barras                                                    ');
    Query.SQL.Add(' where                                                                         ');
    Query.SQL.Add('   (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa) and                    ');
    Query.SQL.Add('   (tb_prod_codigo_barras.prdc_produto = :prdc_produto)                        ');

    Query.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure TfrmManAtualizarDadosProduto.spbParmasoftClick(Sender: TObject);
begin
  inherited;
  if dlgOpen2.execute then
  begin
    edtCaminho.Text := dlgOpen2.FileName;
    AbrirConexaoOrigem(edtCaminho.Text);
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados FDB válido!');
end;

procedure TfrmManAtualizarDadosProduto.UnificarBancosDados;
var
  i: Integer;
  Query: TFDQuery;
  QueryTrib, QueryProd, QueryInsert, QueryInsertBar, QueryInsertTrib, QueryInsertNutri: TFDQuery;
  QueryCli: TFDQuery;
  vCodProd: Integer;
  vProdGrupo: TProdGrupo;
  vProdSubGrupo: TProdSubGrupo;
  vProdMarca: TProdMarca;
  vProdLigacao: TProdLigacao;
  vAbertura: TParametro;
  vCliente: TCliente;
begin
  if (chkProdutoImportar.Checked = True) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMAtualizarDadosProdutos.conOrigem;
      Query.Transaction := DMAtualizarDadosProdutos.fdtrnsImportacao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                                                                                                                         ');
      Query.SQL.Add('    tb_produto.*,                                                                                                              ');
      Query.SQL.Add('    tb_prod_codigo_barras.*,                                                                                                   ');
      Query.SQL.Add('    replace(replace(replace(tb_prod_codigo_barras.prdc_cod_barras,''-'',''''),''.'',''''),'','','''') as prdc_cod_barras,      ');
      Query.SQL.Add('    tb_produto_tributo.*,                                                                                                      ');
      Query.SQL.Add('    tb_prod_grupo.*,                                                                                                           ');
      Query.SQL.Add('    tb_prod_sub_grupo.*,                                                                                                       ');
      Query.SQL.Add('    tb_prod_marca.*,                                                                                                           ');
      Query.SQL.Add('    tb_prod_ligacao.*,                                                                                                         ');
      Query.SQL.Add('    tb_produto_nutricional.*                                                                                                   ');
      Query.SQL.Add('from tb_prod_codigo_barras                                                                                                     ');
      Query.SQL.Add('   left outer join tb_produto on (tb_prod_codigo_barras.prdc_empresa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                 ');
      Query.SQL.Add('   left outer join tb_produto_tributo on (tb_prod_codigo_barras.prdc_empresa = tb_produto_tributo.prdt_empresa) and (tb_prod_codigo_barras.prdc_produto = tb_produto_tributo.prdt_produto)  ');
      Query.SQL.Add('   left outer join tb_produto_nutricional on (tb_produto.prd_empresa = tb_produto_nutricional.prdn_empresa) and (tb_produto.prd_id = tb_produto_nutricional.prdn_produto)                   ');
      Query.SQL.Add('   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_grupo.pgru_id)                                                ');
      Query.SQL.Add('   left outer join tb_prod_sub_grupo on (tb_produto.prd_empresa = tb_prod_sub_grupo.psgr_empresa) and (tb_produto.prd_subgrupo = tb_prod_sub_grupo.psgr_id)                                 ');
      Query.SQL.Add('   left outer join tb_prod_ligacao on (tb_produto.prd_empresa = tb_prod_ligacao.plig_empresa) and (tb_produto.prd_ligacao = tb_prod_ligacao.plig_id)                                        ');
      Query.SQL.Add('   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_marca.pmar_id)                                                ');
      Query.SQL.Add('where                                                                                                                          ');
      Query.SQL.Add('   (                                                                                                                           ');
      Query.SQL.Add('      (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)                                                                     ');
      Query.SQL.Add('    and                                                                                                                        ');
      Query.SQL.Add('      (tb_prod_codigo_barras.prdc_principal = ''S'')                                                                           ');
      Query.SQL.Add('   )                                                                                                                           ');
      Query.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.Open();
      i := 0;

      if (Query.RecordCount > 0) then
      begin
        Query.Last;
        Query.First;
        while not(Query.Eof) do
        begin
          i := i + 1;

          lblStatus.Caption := 'Atualizando ' +
                               FormatFloat('########0', i) +
                               ' de ' +
                               FormatFloat('########0', Query.RecordCount);
          lblStatus.Refresh;

          try
            DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Close;
            DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.ParamByName('prdc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
            DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.ParamByName('prdc_cod_barras').AsString := Trim(Query.FieldByName('PRDC_COD_BARRAS').AsString);
            DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Open();

            if not(DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.RecordCount > 0) then
            begin
              vCodProd := 0;

              try
                QueryInsert := TFDQuery.Create(nil);
                QueryInsert.Connection := DMBase.fdconBase;
                QueryInsert.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
                QueryInsert.Close;
                QueryInsert.SQL.Clear;
                QueryInsert.SQL.Add(' insert into TB_PRODUTO (PRD_EMPRESA,                      ');
                QueryInsert.SQL.Add('                         PRD_ID,                           ');
                QueryInsert.SQL.Add('                         PRD_STATUS,                       ');
                QueryInsert.SQL.Add('                         PRD_DESCRICAO,                    ');
                QueryInsert.SQL.Add('                         PRD_GRUPO,                        ');
                QueryInsert.SQL.Add('                         PRD_SUBGRUPO,                     ');
                QueryInsert.SQL.Add('                         PRD_MARCA,                        ');
                QueryInsert.SQL.Add('                         PRD_LIGACAO,                      ');
                QueryInsert.SQL.Add('                         PRD_UN_COMPRA,                    ');
                QueryInsert.SQL.Add('                         PRD_UN_VENDA,                     ');
                QueryInsert.SQL.Add('                         PRD_NCM,                          ');
                QueryInsert.SQL.Add('                         PRD_TIPO_PRODUTO,                 ');
                QueryInsert.SQL.Add('                         PRD_PRECO_CUSTO,                  ');
                QueryInsert.SQL.Add('                         PRD_PRECO_VENDA,                  ');
                QueryInsert.SQL.Add('                         PRD_ESTOQUE,                      ');
                QueryInsert.SQL.Add('                         PRD_ESTOQUE_NF,                   ');
                QueryInsert.SQL.Add('                         PRD_REFERENCIA,                   ');
                QueryInsert.SQL.Add('                         PRD_CAIXA_MASTER,                 ');
                QueryInsert.SQL.Add('                         PRD_PRECO_CUSTO_LIQ,              ');
                QueryInsert.SQL.Add('                         PRD_LUCRO,                        ');
                QueryInsert.SQL.Add('                         PRD_FATOR_VOLUME,                 ');
                QueryInsert.SQL.Add('                         PRD_VOLUME,                       ');
                QueryInsert.SQL.Add('                         PRD_BALANCA_CODIGO,               ');
                QueryInsert.SQL.Add('                         PRD_DT_CADASTRO)                  ');
                QueryInsert.SQL.Add(' values (:PRD_EMPRESA,                                     ');
                QueryInsert.SQL.Add('         :PRD_ID,                                          ');
                QueryInsert.SQL.Add('         :PRD_STATUS,                                      ');
                QueryInsert.SQL.Add('         :PRD_DESCRICAO,                                   ');
                QueryInsert.SQL.Add('         :PRD_GRUPO,                                       ');
                QueryInsert.SQL.Add('         :PRD_SUBGRUPO,                                    ');
                QueryInsert.SQL.Add('         :PRD_MARCA,                                       ');
                QueryInsert.SQL.Add('         :PRD_LIGACAO,                                     ');
                QueryInsert.SQL.Add('         :PRD_UN_COMPRA,                                   ');
                QueryInsert.SQL.Add('         :PRD_UN_VENDA,                                    ');
                QueryInsert.SQL.Add('         :PRD_NCM,                                         ');
                QueryInsert.SQL.Add('         :PRD_TIPO_PRODUTO,                                ');
                QueryInsert.SQL.Add('         :PRD_PRECO_CUSTO,                                 ');
                QueryInsert.SQL.Add('         :PRD_PRECO_VENDA,                                 ');
                QueryInsert.SQL.Add('         :PRD_ESTOQUE,                                     ');
                QueryInsert.SQL.Add('         :PRD_ESTOQUE_NF,                                  ');
                QueryInsert.SQL.Add('         :PRD_REFERENCIA,                                  ');
                QueryInsert.SQL.Add('         :PRD_CAIXA_MASTER,                                ');
                QueryInsert.SQL.Add('         :PRD_PRECO_CUSTO_LIQ,                             ');
                QueryInsert.SQL.Add('         :PRD_LUCRO,                                       ');
                QueryInsert.SQL.Add('         :PRD_FATOR_VOLUME,                                ');
                QueryInsert.SQL.Add('         :PRD_VOLUME,                                      ');
                QueryInsert.SQL.Add('         :PRD_BALANCA_CODIGO,                              ');
                QueryInsert.SQL.Add('         :PRD_DT_CADASTRO)                                 ');

                vCodProd := TGlobal.GetInstance.proximoID('TB_PRODUTO');

                QueryInsert.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
                QueryInsert.ParamByName('PRD_ID').AsInteger := vCodProd;
                QueryInsert.ParamByName('PRD_STATUS').AsString := Query.FieldByName('PRD_STATUS').AsString;
                QueryInsert.ParamByName('PRD_DESCRICAO').AsString := Query.FieldByName('PRD_DESCRICAO').AsString;

                vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(0, Query.FieldByName('PGRU_DESCRICAO').AsString);
                try
                  if not(vProdGrupo.PGruId > 0) and not(Query.FieldByName('PGRU_DESCRICAO').AsString = EmptyStr) then
                  begin
                    UClassProdGrupo.IniciarCadastro('I', vAbertura);
                      DMProdGrupo.fdqryTB_GRUPOPGRU_DESCRICAO.AsString := Query.FieldByName('PGRU_DESCRICAO').AsString;
                      vAbertura.pInteger01 := DMProdGrupo.fdqryTB_GRUPOPGRU_ID.AsInteger;
                    UClassProdGrupo.FinalizarCadastro('CON', 'I');
                  end
                  else
                   vAbertura.pInteger01 := vProdGrupo.PGruId;

                  if (vAbertura.pInteger01 > 0) then
                    QueryInsert.ParamByName('PRD_GRUPO').AsInteger := vAbertura.pInteger01;
                finally
                  FreeAndNil(vProdGrupo);
                end;

                vProdSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(0, Query.FieldByName('PSGR_DESCRICAO').AsString);
                try
                  if not(vProdSubGrupo.PSubGrupId > 0) and not(Query.FieldByName('PSGR_DESCRICAO').AsString = EmptyStr) then
                  begin
                    UClassProdSubGrupo.IniciarCadastro('I', vAbertura);
                      DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_DESCRICAO.AsString := Query.FieldByName('PSGR_DESCRICAO').AsString;
                      vAbertura.pInteger01 := DMProdSubGrupo.fdqryTB_SUB_GRUPOPSGR_ID.AsInteger;
                    UClassProdSubGrupo.FinalizarCadastro('CON', 'I');
                  end
                  else
                   vAbertura.pInteger01 := vProdSubGrupo.PSubGrupId;

                  if (vAbertura.pInteger01 > 0) then
                    QueryInsert.ParamByName('PRD_SUBGRUPO').AsInteger := vAbertura.pInteger01;
                finally
                  FreeAndNil(vProdSubGrupo);
                end;

                vProdMarca := UClassProdMarca.RetornaDadosMarca(0, Query.FieldByName('PMAR_DESCRICAO').AsString);
                try
                  if not(vProdMarca.PMarId > 0) and not(Query.FieldByName('PMAR_DESCRICAO').AsString = EmptyStr) then
                  begin
                    UClassProdMarca.IniciarCadastro('I', vAbertura);
                      DMProdMarca.fdqryTB_MARCAPMAR_DESCRICAO.AsString := Query.FieldByName('PMAR_DESCRICAO').AsString;
                      vAbertura.pInteger01 := DMProdMarca.fdqryTB_MARCAPMAR_ID.AsInteger;
                    UClassProdMarca.FinalizarCadastro('CON', 'I');
                  end
                  else
                   vAbertura.pInteger01 := vProdMarca.PMarId;

                   if (vAbertura.pInteger01 > 0) then
                     QueryInsert.ParamByName('PRD_MARCA').AsInteger := vAbertura.pInteger01;
                finally
                  FreeAndNil(vProdMarca);
                end;

                vProdLigacao := UClassProdLigacao.RetornarDadosLigacao(0, Query.FieldByName('PLIG_DESCRICAO').AsString);
                try
                  if not(vProdLigacao.PLigId > 0) and not(Query.FieldByName('PLIG_DESCRICAO').AsString = EmptyStr) then
                  begin
                    UClassProdLigacao.IniciarCadastro('I', vAbertura);
                      DMProdLigacao.fdqryTB_LIGACAOPLIG_DESCRICAO.AsString := Query.FieldByName('PLIG_DESCRICAO').AsString;
                      vAbertura.pInteger01 := DMProdLigacao.fdqryTB_LIGACAOPLIG_ID.AsInteger;
                    UClassProdLigacao.FinalizarCadastro('CON', 'I');
                  end
                  else
                   vAbertura.pInteger01 := vProdLigacao.PLigId;

                   if (vAbertura.pInteger01 > 0) then
                     QueryInsert.ParamByName('PRD_LIGACAO').AsInteger := vAbertura.pInteger01;
                finally
                  FreeAndNil(vProdLigacao);
                end;

                QueryInsert.ParamByName('PRD_UN_COMPRA').AsString := Query.FieldByName('PRD_UN_COMPRA').AsString;
                QueryInsert.ParamByName('PRD_UN_VENDA').AsString := Query.FieldByName('PRD_UN_VENDA').AsString;
                QueryInsert.ParamByName('PRD_NCM').AsString := Query.FieldByName('PRD_NCM').AsString;
                QueryInsert.ParamByName('PRD_TIPO_PRODUTO').AsString := Query.FieldByName('PRD_TIPO_PRODUTO').AsString;
                QueryInsert.ParamByName('PRD_PRECO_CUSTO').AsCurrency := Query.FieldByName('PRD_PRECO_CUSTO').AsCurrency;
                QueryInsert.ParamByName('PRD_PRECO_VENDA').AsCurrency := Query.FieldByName('PRD_PRECO_VENDA').AsCurrency;
                QueryInsert.ParamByName('PRD_ESTOQUE').AsCurrency := 0;
                QueryInsert.ParamByName('PRD_ESTOQUE_NF').AsCurrency := 0;
                QueryInsert.ParamByName('PRD_REFERENCIA').AsString := Query.FieldByName('PRD_REFERENCIA').AsString;
                QueryInsert.ParamByName('PRD_CAIXA_MASTER').AsCurrency := Query.FieldByName('PRD_CAIXA_MASTER').AsCurrency;
                QueryInsert.ParamByName('PRD_PRECO_CUSTO_LIQ').AsCurrency := Query.FieldByName('PRD_PRECO_CUSTO_LIQ').AsCurrency;
                QueryInsert.ParamByName('PRD_LUCRO').AsCurrency := Query.FieldByName('PRD_LUCRO').AsCurrency;
                QueryInsert.ParamByName('PRD_FATOR_VOLUME').AsString := Query.FieldByName('PRD_FATOR_VOLUME').AsString;
                QueryInsert.ParamByName('PRD_VOLUME').AsInteger := Query.FieldByName('PRD_VOLUME').AsInteger;
                QueryInsert.ParamByName('PRD_DT_CADASTRO').AsDate := getNow;

                if (Query.FieldByName('PRD_TIPO_PRODUTO').AsString = 'B') then
                  QueryInsert.ParamByName('PRD_BALANCA_CODIGO').AsInteger := TGlobal.GetInstance.proximoID('TB_PRODUTO_BALANCA');

                QueryInsert.ExecSQL;
                QueryInsert.Close;
              finally
                FreeAndNil(QueryInsert);
              end;

              try
                QueryInsertBar := TFDQuery.Create(nil);
                QueryInsertBar.Connection := DMBase.fdconBase;
                QueryInsertBar.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
                QueryInsertBar.Close;
                QueryInsertBar.SQL.Clear;
                QueryInsertBar.SQL.Add(' insert into TB_PROD_CODIGO_BARRAS (PRDC_EMPRESA,          ');
                QueryInsertBar.SQL.Add('                                    PRDC_PRODUTO,          ');
                QueryInsertBar.SQL.Add('                                    PRDC_COD_BARRAS,       ');
                QueryInsertBar.SQL.Add('                                    PRDC_SEQUENCIA,        ');
                QueryInsertBar.SQL.Add('                                    PRDC_PRINCIPAL,        ');
                QueryInsertBar.SQL.Add('                                    PRDC_CONVERSAO)        ');
                QueryInsertBar.SQL.Add(' values (:PRDC_EMPRESA,                                    ');
                QueryInsertBar.SQL.Add('         :PRDC_PRODUTO,                                    ');
                QueryInsertBar.SQL.Add('         :PRDC_COD_BARRAS,                                 ');
                QueryInsertBar.SQL.Add('         :PRDC_SEQUENCIA,                                  ');
                QueryInsertBar.SQL.Add('         :PRDC_PRINCIPAL,                                  ');
                QueryInsertBar.SQL.Add('         :PRDC_CONVERSAO)                                  ');

                QueryInsertBar.ParamByName('PRDC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
                QueryInsertBar.ParamByName('PRDC_PRODUTO').AsInteger := vCodProd;
                QueryInsertBar.ParamByName('PRDC_COD_BARRAS').AsString := Query.FieldByName('PRDC_COD_BARRAS').AsString;
                QueryInsertBar.ParamByName('PRDC_SEQUENCIA').AsInteger := Query.FieldByName('PRDC_SEQUENCIA').AsInteger;
                QueryInsertBar.ParamByName('PRDC_PRINCIPAL').AsString := Query.FieldByName('PRDC_PRINCIPAL').AsString;
                QueryInsertBar.ParamByName('PRDC_CONVERSAO').AsString := Query.FieldByName('PRDC_CONVERSAO').AsString;

                QueryInsertBar.ExecSQL;
                QueryInsertBar.Close;
              finally
                FreeAndNil(QueryInsert);
              end;

              try
                QueryInsertTrib := TFDQuery.Create(nil);
                QueryInsertTrib.Connection := DMBase.fdconBase;
                QueryInsertTrib.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
                QueryInsertTrib.Close;
                QueryInsertTrib.SQL.Clear;
                QueryInsertTrib.SQL.Add(' insert into TB_PRODUTO_TRIBUTO(PRDT_EMPRESA,                    ');
                QueryInsertTrib.SQL.Add('                                PRDT_PRODUTO,                    ');
                QueryInsertTrib.SQL.Add('                                PRDT_TIPO_PRODUTO,               ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_CST,                   ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ALIQ,                  ');
                QueryInsertTrib.SQL.Add('                                PRDT_IPI_CST,                    ');
                QueryInsertTrib.SQL.Add('                                PRDT_IPI_ALIQ,                   ');
                QueryInsertTrib.SQL.Add('                                PRDT_PIS_CST_SAI,                ');
                QueryInsertTrib.SQL.Add('                                PRDT_PIS_NAT,                    ');
                QueryInsertTrib.SQL.Add('                                PRDT_PIS_ALIQ_SAI,               ');
                QueryInsertTrib.SQL.Add('                                PRDT_PIS_CST_ENT,                ');
                QueryInsertTrib.SQL.Add('                                PRDT_PIS_ALIQ_ENT,               ');
                QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_CST_SAI,            ');
                QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_NAT,                ');
                QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_ALIQ_SAI,           ');
                QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_CST_ENT,            ');
                QueryInsertTrib.SQL.Add('                                PRDT_CONFINS_ALIQ_ENT,           ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ORIGEM,                ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_CSOSN,                 ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ALIQ_CRED,             ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_MVA,                   ');
                QueryInsertTrib.SQL.Add('                                PRDT_TRIBUTACAO_ECF,             ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_MOD_BC,                ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_MOD_BC,             ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_ALIQ,               ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_ST_RED_BC,             ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_RED_BC,                ');
                QueryInsertTrib.SQL.Add('                                PRDT_CEST,                       ');
                QueryInsertTrib.SQL.Add('                                PRDT_CEST_NCM,                   ');
                QueryInsertTrib.SQL.Add('                                PRDT_CALCULA_FCI,                ');
                QueryInsertTrib.SQL.Add('                                PRDT_CODIGO_FCI,                 ');
                QueryInsertTrib.SQL.Add('                                PRDT_CONTEUDO_IMPORTACAO,        ');
                QueryInsertTrib.SQL.Add('                                PRDT_FCP_ALIQ,                   ');
                QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_ALIQ,                ');
                QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_BC_RET,              ');
                QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_VALOR_RET,           ');
                QueryInsertTrib.SQL.Add('                                PRDT_ST_BC_RET,                  ');
                QueryInsertTrib.SQL.Add('                                PRDT_ST_VALOR_RET,               ');
                QueryInsertTrib.SQL.Add('                                PRDT_ICMS_VALOR_RET,             ');
                QueryInsertTrib.SQL.Add('                                PRDT_FCP_ST_ALIQ_RET,            ');
                QueryInsertTrib.SQL.Add('                                PRDT_MOT_DESON,                  ');
                QueryInsertTrib.SQL.Add('                                PRDT_COD_BENEF,                  ');
                QueryInsertTrib.SQL.Add('                                PRDT_DIF_ALIQ)                   ');
                QueryInsertTrib.SQL.Add('                       values (:PRDT_EMPRESA,                    ');
                QueryInsertTrib.SQL.Add('                               :PRDT_PRODUTO,                    ');
                QueryInsertTrib.SQL.Add('                               :PRDT_TIPO_PRODUTO,               ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_CST,                   ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ALIQ,                  ');
                QueryInsertTrib.SQL.Add('                               :PRDT_IPI_CST,                    ');
                QueryInsertTrib.SQL.Add('                               :PRDT_IPI_ALIQ,                   ');
                QueryInsertTrib.SQL.Add('                               :PRDT_PIS_CST_SAI,                ');
                QueryInsertTrib.SQL.Add('                               :PRDT_PIS_NAT,                    ');
                QueryInsertTrib.SQL.Add('                               :PRDT_PIS_ALIQ_SAI,               ');
                QueryInsertTrib.SQL.Add('                               :PRDT_PIS_CST_ENT,                ');
                QueryInsertTrib.SQL.Add('                               :PRDT_PIS_ALIQ_ENT,               ');
                QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_CST_SAI,            ');
                QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_NAT,                ');
                QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_ALIQ_SAI,           ');
                QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_CST_ENT,            ');
                QueryInsertTrib.SQL.Add('                               :PRDT_CONFINS_ALIQ_ENT,           ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ORIGEM,                ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_CSOSN,                 ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ALIQ_CRED,             ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_MVA,                   ');
                QueryInsertTrib.SQL.Add('                               :PRDT_TRIBUTACAO_ECF,             ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_MOD_BC,                ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_MOD_BC,             ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_ALIQ,               ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_ST_RED_BC,             ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_RED_BC,                ');
                QueryInsertTrib.SQL.Add('                               :PRDT_CEST,                       ');
                QueryInsertTrib.SQL.Add('                               :PRDT_CEST_NCM,                   ');
                QueryInsertTrib.SQL.Add('                               :PRDT_CALCULA_FCI,                ');
                QueryInsertTrib.SQL.Add('                               :PRDT_CODIGO_FCI,                 ');
                QueryInsertTrib.SQL.Add('                               :PRDT_CONTEUDO_IMPORTACAO,        ');
                QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ALIQ,                   ');
                QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_ALIQ,                ');
                QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_BC_RET,              ');
                QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_VALOR_RET,           ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ST_BC_RET,                  ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ST_VALOR_RET,               ');
                QueryInsertTrib.SQL.Add('                               :PRDT_ICMS_VALOR_RET,             ');
                QueryInsertTrib.SQL.Add('                               :PRDT_FCP_ST_ALIQ_RET,            ');
                QueryInsertTrib.SQL.Add('                               :PRDT_MOT_DESON,                  ');
                QueryInsertTrib.SQL.Add('                               :PRDT_COD_BENEF,                  ');
                QueryInsertTrib.SQL.Add('                               :PRDT_DIF_ALIQ)                   ');
                QueryInsertTrib.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
                QueryInsertTrib.ParamByName('PRDT_PRODUTO').AsInteger := vCodProd;
                QueryInsertTrib.ParamByName('PRDT_TIPO_PRODUTO').AsString := Query.FieldByName('PRDT_TIPO_PRODUTO').AsString;
                QueryInsertTrib.ParamByName('PRDT_ICMS_CST').AsString := Query.FieldByName('PRDT_ICMS_CST').AsString;
                QueryInsertTrib.ParamByName('PRDT_ICMS_ALIQ').AsCurrency := Query.FieldByName('PRDT_ICMS_ALIQ').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_IPI_CST').AsString := Query.FieldByName('PRDT_IPI_CST').AsString;
                QueryInsertTrib.ParamByName('PRDT_IPI_ALIQ').AsCurrency := Query.FieldByName('PRDT_IPI_ALIQ').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_PIS_CST_SAI').AsString := Query.FieldByName('PRDT_PIS_CST_SAI').AsString;
                QueryInsertTrib.ParamByName('PRDT_PIS_NAT').AsString := Query.FieldByName('PRDT_PIS_NAT').AsString;
                QueryInsertTrib.ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency := Query.FieldByName('PRDT_PIS_ALIQ_SAI').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_PIS_CST_ENT').AsString := Query.FieldByName('PRDT_PIS_CST_ENT').AsString;
                QueryInsertTrib.ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency := Query.FieldByName('PRDT_PIS_ALIQ_ENT').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_CONFINS_CST_SAI').AsString := Query.FieldByName('PRDT_CONFINS_CST_SAI').AsString;
                QueryInsertTrib.ParamByName('PRDT_CONFINS_NAT').AsString := Query.FieldByName('PRDT_CONFINS_NAT').AsString;
                QueryInsertTrib.ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := Query.FieldByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_CONFINS_CST_ENT').AsString := Query.FieldByName('PRDT_CONFINS_CST_ENT').AsString;
                QueryInsertTrib.ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := Query.FieldByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_ICMS_ORIGEM').AsString := Query.FieldByName('PRDT_ICMS_ORIGEM').AsString;
                QueryInsertTrib.ParamByName('PRDT_ICMS_CSOSN').AsString := Query.FieldByName('PRDT_ICMS_CSOSN').AsString;
                QueryInsertTrib.ParamByName('PRDT_ICMS_ALIQ_CRED').AsCurrency := Query.FieldByName('PRDT_ICMS_ALIQ_CRED').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_ICMS_MVA').AsCurrency := Query.FieldByName('PRDT_ICMS_MVA').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_TRIBUTACAO_ECF').AsString := Query.FieldByName('PRDT_TRIBUTACAO_ECF').AsString;
                QueryInsertTrib.ParamByName('PRDT_ICMS_MOD_BC').AsString := Query.FieldByName('PRDT_ICMS_MOD_BC').AsString;
                QueryInsertTrib.ParamByName('PRDT_ICMS_ST_MOD_BC').AsInteger := Query.FieldByName('PRDT_ICMS_ST_MOD_BC').AsInteger;
                QueryInsertTrib.ParamByName('PRDT_ICMS_ST_ALIQ').AsCurrency := Query.FieldByName('PRDT_ICMS_ST_ALIQ').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_ICMS_ST_RED_BC').AsCurrency := Query.FieldByName('PRDT_ICMS_ST_RED_BC').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_ICMS_RED_BC').AsCurrency := Query.FieldByName('PRDT_ICMS_RED_BC').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_CEST').AsString := Query.FieldByName('PRDT_CEST').AsString;
                QueryInsertTrib.ParamByName('PRDT_CEST_NCM').AsString := Query.FieldByName('PRDT_CEST_NCM').AsString;
                QueryInsertTrib.ParamByName('PRDT_CALCULA_FCI').AsString := Query.FieldByName('PRDT_CALCULA_FCI').AsString;
                QueryInsertTrib.ParamByName('PRDT_CODIGO_FCI').AsString := Query.FieldByName('PRDT_CODIGO_FCI').AsString;
                QueryInsertTrib.ParamByName('PRDT_CONTEUDO_IMPORTACAO').AsCurrency := Query.FieldByName('PRDT_CONTEUDO_IMPORTACAO').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_FCP_ALIQ').AsCurrency := Query.FieldByName('PRDT_FCP_ALIQ').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_FCP_ST_ALIQ').AsCurrency := Query.FieldByName('PRDT_FCP_ST_ALIQ').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_FCP_ST_BC_RET').AsCurrency := Query.FieldByName('PRDT_FCP_ST_BC_RET').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_FCP_ST_VALOR_RET').AsCurrency := Query.FieldByName('PRDT_FCP_ST_VALOR_RET').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_ST_BC_RET').AsCurrency := Query.FieldByName('PRDT_ST_BC_RET').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_ST_VALOR_RET').AsCurrency := Query.FieldByName('PRDT_ST_VALOR_RET').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_ICMS_VALOR_RET').AsCurrency := Query.FieldByName('PRDT_ICMS_VALOR_RET').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_FCP_ST_ALIQ_RET').AsCurrency := Query.FieldByName('PRDT_FCP_ST_ALIQ_RET').AsCurrency;
                QueryInsertTrib.ParamByName('PRDT_MOT_DESON').AsInteger := Query.FieldByName('PRDT_MOT_DESON').AsInteger;
                QueryInsertTrib.ParamByName('PRDT_COD_BENEF').AsString := Query.FieldByName('PRDT_COD_BENEF').AsString;
                QueryInsertTrib.ParamByName('PRDT_DIF_ALIQ').AsCurrency := Query.FieldByName('PRDT_DIF_ALIQ').AsCurrency;
                QueryInsertTrib.ExecSQL;
                QueryInsertTrib.Close;
              finally
                FreeAndNil(QueryInsertTrib);
              end;

              if (Query.FieldByName('PRD_TIPO_PRODUTO').AsString = 'B') then
              begin
                try
                  QueryInsertNutri := TFDQuery.Create(nil);
                  QueryInsertNutri.Connection := DMBase.fdconBase;
                  QueryInsertNutri.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
                  QueryInsertNutri.Close;
                  QueryInsertNutri.SQL.Clear;
                  QueryInsertNutri.SQL.Add(' insert into TB_PRODUTO_NUTRICIONAL (PRDN_EMPRESA,                  ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_PRODUTO,                   ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_PORCAO_QTDE,               ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_PORCAO_UN,                 ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_PART_INT,                  ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_PART_DECIMAL,              ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_MED_CASERIA,               ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_VALOR_ENERGETICO,          ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_CARBOIDRATO,               ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_PROTEINA,                  ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_GORDURA_TOTAL,             ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_GORDURA_SATURADA,          ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_GORDURA_TRANS,             ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_FIBRA,                     ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_SODIO,                     ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_DESCRICAO,                 ');
                  QueryInsertNutri.SQL.Add('                                    PRDN_INFORMACAO_EXTRA)          ');
                  QueryInsertNutri.SQL.Add(' values (:PRDN_EMPRESA,                                             ');
                  QueryInsertNutri.SQL.Add('        :PRDN_PRODUTO,                                              ');
                  QueryInsertNutri.SQL.Add('        :PRDN_PORCAO_QTDE,                                          ');
                  QueryInsertNutri.SQL.Add('        :PRDN_PORCAO_UN,                                            ');
                  QueryInsertNutri.SQL.Add('        :PRDN_PART_INT,                                             ');
                  QueryInsertNutri.SQL.Add('        :PRDN_PART_DECIMAL,                                         ');
                  QueryInsertNutri.SQL.Add('        :PRDN_MED_CASERIA,                                          ');
                  QueryInsertNutri.SQL.Add('        :PRDN_VALOR_ENERGETICO,                                     ');
                  QueryInsertNutri.SQL.Add('        :PRDN_CARBOIDRATO,                                          ');
                  QueryInsertNutri.SQL.Add('        :PRDN_PROTEINA,                                             ');
                  QueryInsertNutri.SQL.Add('        :PRDN_GORDURA_TOTAL,                                        ');
                  QueryInsertNutri.SQL.Add('        :PRDN_GORDURA_SATURADA,                                     ');
                  QueryInsertNutri.SQL.Add('        :PRDN_GORDURA_TRANS,                                        ');
                  QueryInsertNutri.SQL.Add('        :PRDN_FIBRA,                                                ');
                  QueryInsertNutri.SQL.Add('        :PRDN_SODIO,                                                ');
                  QueryInsertNutri.SQL.Add('        :PRDN_DESCRICAO,                                            ');
                  QueryInsertNutri.SQL.Add('        :PRDN_INFORMACAO_EXTRA)                                     ');

                  QueryInsertNutri.ParamByName('PRDN_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
                  QueryInsertNutri.ParamByName('PRDN_PRODUTO').AsInteger := vCodProd;
                  QueryInsertNutri.ParamByName('PRDN_PORCAO_QTDE').AsInteger := Query.FieldByName('PRDN_PORCAO_QTDE').AsInteger;
                  QueryInsertNutri.ParamByName('PRDN_PORCAO_UN').AsInteger := Query.FieldByName('PRDN_PORCAO_UN').AsInteger;
                  QueryInsertNutri.ParamByName('PRDN_PART_INT').AsInteger := Query.FieldByName('PRDN_PART_INT').AsInteger;
                  QueryInsertNutri.ParamByName('PRDN_PART_DECIMAL').AsInteger := Query.FieldByName('PRDN_PART_DECIMAL').AsInteger;
                  QueryInsertNutri.ParamByName('PRDN_MED_CASERIA').AsInteger := Query.FieldByName('PRDN_MED_CASERIA').AsInteger;
                  QueryInsertNutri.ParamByName('PRDN_VALOR_ENERGETICO').AsInteger := Query.FieldByName('PRDN_VALOR_ENERGETICO').AsInteger;
                  QueryInsertNutri.ParamByName('PRDN_CARBOIDRATO').AsCurrency := Query.FieldByName('PRDN_CARBOIDRATO').AsCurrency;
                  QueryInsertNutri.ParamByName('PRDN_PROTEINA').AsCurrency := Query.FieldByName('PRDN_PROTEINA').AsCurrency;
                  QueryInsertNutri.ParamByName('PRDN_GORDURA_TOTAL').AsCurrency := Query.FieldByName('PRDN_GORDURA_TOTAL').AsCurrency;
                  QueryInsertNutri.ParamByName('PRDN_GORDURA_SATURADA').AsCurrency := Query.FieldByName('PRDN_GORDURA_SATURADA').AsCurrency;
                  QueryInsertNutri.ParamByName('PRDN_GORDURA_TRANS').AsCurrency := Query.FieldByName('PRDN_GORDURA_TRANS').AsCurrency;
                  QueryInsertNutri.ParamByName('PRDN_FIBRA').AsCurrency := Query.FieldByName('PRDN_FIBRA').AsCurrency;
                  QueryInsertNutri.ParamByName('PRDN_SODIO').AsCurrency := Query.FieldByName('PRDN_SODIO').AsCurrency;
                  QueryInsertNutri.ParamByName('PRDN_DESCRICAO').AsString := Query.FieldByName('PRDN_DESCRICAO').AsString;
                  QueryInsertNutri.ParamByName('PRDN_INFORMACAO_EXTRA').AsString := Query.FieldByName('PRDN_INFORMACAO_EXTRA').AsString;


                  QueryInsertNutri.ExecSQL;
                  QueryInsertNutri.Close;
                finally
                  FreeAndNil(QueryInsert);
                end;
              end;

            end;
          finally
            DMAtualizarDadosProdutos.fdqryLISTA_DESTINO_INCLUIR.Close;
          end;

          Query.Next
        end;
      end;
    finally
      Query.Close;
    end;
  end;

  if (chkClienteImportar.Checked = True) then
  begin
    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMAtualizarDadosProdutos.conOrigem;
      Query.Transaction := DMAtualizarDadosProdutos.fdtrnsImportacao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                                                                                                                        ');
      Query.SQL.Add('    tb_cliente.*                                                                                                              ');
      Query.SQL.Add('from tb_cliente                                                                                                               ');
      Query.SQL.Add('where                                                                                                                         ');
      Query.SQL.Add('   (                                                                                                                          ');
      Query.SQL.Add('      (tb_cliente.cli_empresa = :cli_empresa)                                                                                 ');
      Query.SQL.Add('    and                                                                                                                       ');
      Query.SQL.Add('      (tb_cliente.cli_status <> ''N'')                                                                                         ');
      Query.SQL.Add('    and                                                                                                                       ');
      Query.SQL.Add('      (tb_cliente.cli_cnpj_cpf <> '''')                                                                                       ');
      Query.SQL.Add('   )                                                                                                                          ');
      Query.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.Open();
      i := 0;

      if (Query.RecordCount > 0) then
      begin
        Query.Last;
        Query.First;

        QueryCli := TFDQuery.Create(nil);
        QueryCli.Connection := DMBase.fdconBase;
        QueryCli.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;

        while not(Query.Eof) do
        begin
          i := i + 1;

          lblStatus.Caption := 'Atualizando ' +
                               FormatFloat('########0', i) +
                               ' de ' +
                               FormatFloat('########0', Query.RecordCount);
          lblStatus.Refresh;

          vCliente := UClassCliente.RetornarDadosCliente(0, Query.FieldByName('cli_cnpj_cpf').AsString);

          try
            if not(vCliente.CliId > 0) then
            begin
              QueryCli.Close;
              QueryCli.SQL.Clear;
              QueryCli.SQL.Add(' update or insert into TB_CLIENTE (CLI_EMPRESA, CLI_ID, CLI_TIPO_PESSOA, CLI_RSOCIAL_NOME, CLI_FANTASIA_APELIDO,              ');
              QueryCli.SQL.Add('                                   CLI_CNPJ_CPF, CLI_IE_RG, CLI_ENDERECO, CLI_COMPLEMENTO, CLI_NUMERO, CLI_BAIRRO,            ');
              QueryCli.SQL.Add('                                   CLI_CIDADE, CLI_CEP, CLI_TELEFONE, CLI_FAX, CLI_CELULAR, CLI_EMAIL, CLI_CONTATO,           ');
              QueryCli.SQL.Add('                                   CLI_OBSERVACAO, CLI_DT_CADASTRO, CLI_DT_NASCIMENTO, CLI_STATUS, CLI_LIMITE_CREDITO,        ');
              QueryCli.SQL.Add('                                   CLI_NACIONALIDADE, CLI_ESTADO_CIVIL, CLI_PROFISSAO, CLI_EDITADO, CLI_PRAZO, CLI_SALDO,     ');
              QueryCli.SQL.Add('                                   CLI_COMPRADOR_AUTORIZADO_1, CLI_COMPRADOR_AUTORIZADO_2, CLI_TEL_COMP_AUTORIZADO_1,         ');
              QueryCli.SQL.Add('                                   CLI_TEL_COMP_AUTORIZADO_2, CLI_ESP_PERCENTUAL_DESCONTO, CLI_ESPECIAL, CLI_FORMA_PGTO,      ');
              QueryCli.SQL.Add('                                   CLI_AJUSTE, CLI_VENDEDOR, CLI_BLOQUEADO, CLI_AJUSTAR, CLI_REGIME,                          ');
              QueryCli.SQL.Add('                                   CLI_FORMA_PAGTO_TABLET, CLI_ALTERAR_FORMA_PAGTO, CLI_TABELA_PRECO, CLI_GRUPO,              ');
              QueryCli.SQL.Add('                                   CLI_NR_PARCELAS, CLI_INTERVALO, CLI_REGIAO, CLI_TIPO_TRIBUTACAO, CLI_GERAR_BOLETOS,        ');
              QueryCli.SQL.Add('                                   CLI_VCTO_BOLETO, CLI_PORCENTAGEM_MENSALIDADE, CLI_VALOR_MENSALIDADE, CLI_DT_INICIO,        ');
              QueryCli.SQL.Add('                                   CLI_PERMITE_DESCONTO, CLI_COMISSAO_PREPOSTO, CLI_SELECIONADO, CLI_PLANO_CONTAS,            ');
              QueryCli.SQL.Add('                                   CLI_PRECO_VENDA_CUSTO, CLI_MENSAGEM_ALERTA, CLI_NOME_MAE, CLI_GERAR_13,                    ');
              QueryCli.SQL.Add('                                   CLI_ENDERECO_ENTREGA, CLI_ENDERECO_COBRANCA, CLI_DIAS_CARENCIA, CLI_SUPERVISOR,            ');
              QueryCli.SQL.Add('                                   CLI_REDESPACHO, CLI_TIPO_FRETE_RED, CLI_CONTRATO_RESPONSAVEL, CLI_CONTRATO_CPF,            ');
              QueryCli.SQL.Add('                                   CLI_CONTRATO_CI, CLI_CONTRATO, CLI_DT_CONTRATO, CLI_CONVENIO, CLI_REDE,                    ');
              QueryCli.SQL.Add('                                   CLI_TRABALHO_ENDERECO, CLI_TRABALHO_NUMERO, CLI_TRABALHO_COMPLEMENTO,                      ');
              QueryCli.SQL.Add('                                   CLI_TRABALHO_BAIRRO, CLI_TRABALHO_CEP, CLI_TRABALHO_RAZAO, CLI_TRABALHO_TELEFONE,          ');
              QueryCli.SQL.Add('                                   CLI_TRABALHO_CIDADE, CLI_TRABALHO_UF)                                                      ');
              QueryCli.SQL.Add(' values (:CLI_EMPRESA, :CLI_ID, :CLI_TIPO_PESSOA, :CLI_RSOCIAL_NOME, :CLI_FANTASIA_APELIDO, :CLI_CNPJ_CPF, :CLI_IE_RG,        ');
              QueryCli.SQL.Add('         :CLI_ENDERECO, :CLI_COMPLEMENTO, :CLI_NUMERO, :CLI_BAIRRO, :CLI_CIDADE, :CLI_CEP, :CLI_TELEFONE, :CLI_FAX,           ');
              QueryCli.SQL.Add('         :CLI_CELULAR, :CLI_EMAIL, :CLI_CONTATO, :CLI_OBSERVACAO, :CLI_DT_CADASTRO, :CLI_DT_NASCIMENTO, :CLI_STATUS,          ');
              QueryCli.SQL.Add('         :CLI_LIMITE_CREDITO, :CLI_NACIONALIDADE, :CLI_ESTADO_CIVIL, :CLI_PROFISSAO, :CLI_EDITADO, :CLI_PRAZO,                ');
              QueryCli.SQL.Add('         :CLI_SALDO, :CLI_COMPRADOR_AUTORIZADO_1, :CLI_COMPRADOR_AUTORIZADO_2, :CLI_TEL_COMP_AUTORIZADO_1,                    ');
              QueryCli.SQL.Add('         :CLI_TEL_COMP_AUTORIZADO_2, :CLI_ESP_PERCENTUAL_DESCONTO, :CLI_ESPECIAL, :CLI_FORMA_PGTO, :CLI_AJUSTE,               ');
              QueryCli.SQL.Add('         :CLI_VENDEDOR, :CLI_BLOQUEADO, :CLI_AJUSTAR, :CLI_REGIME, :CLI_FORMA_PAGTO_TABLET, :CLI_ALTERAR_FORMA_PAGTO,         ');
              QueryCli.SQL.Add('         :CLI_TABELA_PRECO, :CLI_GRUPO, :CLI_NR_PARCELAS, :CLI_INTERVALO, :CLI_REGIAO, :CLI_TIPO_TRIBUTACAO,                  ');
              QueryCli.SQL.Add('         :CLI_GERAR_BOLETOS, :CLI_VCTO_BOLETO, :CLI_PORCENTAGEM_MENSALIDADE, :CLI_VALOR_MENSALIDADE, :CLI_DT_INICIO,          ');
              QueryCli.SQL.Add('         :CLI_PERMITE_DESCONTO, :CLI_COMISSAO_PREPOSTO, :CLI_SELECIONADO, :CLI_PLANO_CONTAS, :CLI_PRECO_VENDA_CUSTO,          ');
              QueryCli.SQL.Add('         :CLI_MENSAGEM_ALERTA, :CLI_NOME_MAE, :CLI_GERAR_13, :CLI_ENDERECO_ENTREGA, :CLI_ENDERECO_COBRANCA,                   ');
              QueryCli.SQL.Add('         :CLI_DIAS_CARENCIA, :CLI_SUPERVISOR, :CLI_REDESPACHO, :CLI_TIPO_FRETE_RED, :CLI_CONTRATO_RESPONSAVEL,                ');
              QueryCli.SQL.Add('         :CLI_CONTRATO_CPF, :CLI_CONTRATO_CI, :CLI_CONTRATO, :CLI_DT_CONTRATO, :CLI_CONVENIO, :CLI_REDE,                      ');
              QueryCli.SQL.Add('         :CLI_TRABALHO_ENDERECO, :CLI_TRABALHO_NUMERO, :CLI_TRABALHO_COMPLEMENTO, :CLI_TRABALHO_BAIRRO,                       ');
              QueryCli.SQL.Add('         :CLI_TRABALHO_CEP, :CLI_TRABALHO_RAZAO, :CLI_TRABALHO_TELEFONE, :CLI_TRABALHO_CIDADE, :CLI_TRABALHO_UF)              ');
              QueryCli.SQL.Add(' matching (CLI_EMPRESA, CLI_ID)                                                                                               ');

              QueryCli.ParamByName('cli_empresa').AsInteger               := TGlobal.GetInstance.EmpId;
              QueryCli.ParamByName('cli_id').AsInteger                    := TGlobal.GetInstance.proximoID('TB_CLIENTE');
              QueryCli.ParamByName('cli_tipo_pessoa').AsString            := Query.FieldByName('cli_tipo_pessoa').AsString;
              QueryCli.ParamByName('cli_cnpj_cpf').AsString               := Query.FieldByName('cli_cnpj_cpf').AsString;
              QueryCli.ParamByName('cli_ie_rg').AsString                  := Query.FieldByName('cli_ie_rg').AsString;
              QueryCli.ParamByName('cli_rsocial_nome').AsString           := Query.FieldByName('cli_rsocial_nome').AsString;
              QueryCli.ParamByName('cli_fantasia_apelido').AsString       := Query.FieldByName('cli_fantasia_apelido').AsString;
              QueryCli.ParamByName('cli_endereco').AsString               := Query.FieldByName('cli_endereco').AsString;
              QueryCli.ParamByName('cli_numero').AsString                 := Query.FieldByName('cli_numero').AsString;
              QueryCli.ParamByName('cli_complemento').AsString            := Query.FieldByName('cli_complemento').AsString;
              QueryCli.ParamByName('cli_cep').AsString                    := Query.FieldByName('cli_cep').AsString;
              QueryCli.ParamByName('cli_bairro').AsString                 := Query.FieldByName('cli_bairro').AsString;
              QueryCli.ParamByName('cli_observacao').AsString             := Query.FieldByName('cli_observacao').AsString;

              if (Query.FieldByName('cli_cidade').AsInteger > 0) then
                QueryCli.ParamByName('cli_cidade').AsInteger              := Query.FieldByName('cli_cidade').AsInteger
              else
                QueryCli.ParamByName('cli_cidade').IsNull;

              QueryCli.ParamByName('cli_telefone').AsString               := Query.FieldByName('cli_telefone').AsString;
              QueryCli.ParamByName('cli_fax').AsString                    := Query.FieldByName('cli_fax').AsString;
              QueryCli.ParamByName('cli_celular').AsString                := Query.FieldByName('cli_celular').AsString;
              QueryCli.ParamByName('cli_email').AsString                  := Query.FieldByName('cli_email').AsString;
              QueryCli.ParamByName('cli_contato').AsString                := Query.FieldByName('cli_contato').AsString;
              QueryCli.ParamByName('cli_dt_cadastro').AsDate              := Query.FieldByName('cli_dt_cadastro').AsDateTime;
              QueryCli.ParamByName('cli_dt_nascimento').AsDate            := Query.FieldByName('cli_dt_nascimento').AsDateTime;
              QueryCli.ParamByName('cli_status').AsString                 := 'A';
              QueryCli.ParamByName('cli_limite_credito').AsCurrency       := Query.FieldByName('cli_limite_credito').AsCurrency;
              QueryCli.ParamByName('cli_nacionalidade').AsString          := Query.FieldByName('cli_nacionalidade').AsString;
              QueryCli.ParamByName('cli_estado_civil').AsString           := Query.FieldByName('cli_estado_civil').AsString;
              QueryCli.ParamByName('cli_profissao').AsString              := Query.FieldByName('cli_profissao').AsString;
              QueryCli.ParamByName('cli_editado').AsString                := Query.FieldByName('cli_editado').AsString;
              QueryCli.ParamByName('cli_prazo').AsInteger                 := Query.FieldByName('cli_prazo').AsInteger;
              QueryCli.ParamByName('cli_comprador_autorizado_1').AsString := Query.FieldByName('cli_comprador_autorizado_1').AsString;
              QueryCli.ParamByName('cli_comprador_autorizado_2').AsString := Query.FieldByName('cli_comprador_autorizado_2').AsString;

              if (Query.FieldByName('cli_grupo').AsInteger > 0) then
                QueryCli.ParamByName('cli_grupo').AsInteger    := Query.FieldByName('cli_grupo').AsInteger;

              QueryCli.ParamByName('cli_ajustar').AsString     := Query.FieldByName('cli_ajustar').AsString;

              if (Query.FieldByName('cli_ajuste').AsCurrency > 0) then
                QueryCli.ParamByName('cli_ajuste').AsCurrency  := Query.FieldByName('cli_ajuste').AsCurrency;

              if (Query.FieldByName('cli_vendedor').AsInteger > 0) then
                QueryCli.ParamByName('cli_vendedor').AsInteger := Query.FieldByName('cli_vendedor').AsInteger;

              QueryCli.ParamByName('cli_regime').AsString      := Query.FieldByName('cli_regime').AsString;

              QueryCli.ExecSQL;
            end;
          finally
            FreeAndNil(vCliente);
          end;

          Query.Next
        end;
      end;
    finally

    end;

  end;


  btnCancelar.Enabled := True;
end;

end.
