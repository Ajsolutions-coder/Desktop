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
  FireDAC.DApt.Intf, ACBrCTe, ACBrDFe, ACBrNFe, Data.DB, FireDAC.Comp.DataSet, pcteConversaoCTe, ACBrUtil, cxLabel,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons,
  dxSkinWXI, dxUIAClasses, dxBarBuiltInMenu, cxPC;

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
    tsExcel: TTabSheet;
    Panel5: TPanel;
    GroupBox2: TGroupBox;
    btnArquivoExcel: TSpeedButton;
    edtCaminhoExcel: TEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    GroupBox3: TGroupBox;
    edtGrupoExcel: TJvComboEdit;
    edtNomeGrupoExcel: TcxTextEdit;
    GroupBox4: TGroupBox;
    edtSubGrupoExcel: TJvComboEdit;
    edtNomeSubGrupoExcel: TcxTextEdit;
    cxLabel9: TcxLabel;
    tsMigração: TTabSheet;
    btn2: TcxButton;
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
    procedure btnArquivoExcelClick(Sender: TObject);
    procedure edtGrupoExcelButtonClick(Sender: TObject);
    procedure edtSubGrupoExcelButtonClick(Sender: TObject);
    procedure btn2Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirConexaoOrigem(pCaminho : string);
    procedure FiltarDadosDestino();
    procedure AtualizarDadosDestino(pContador: Integer);
    procedure CarregarDadosSubGrupo;
    procedure CarregarDadosSubGrupoAtualizar;
    procedure IncluirItemDestino();
    procedure IncluirDadosDestino(pContador: Integer);
    procedure AtualizarDadosFiscais();
    procedure AtualizarProdutosRR();
    procedure AtualizarPeloBuscaPreco();

    procedure AtualizarDadosFiscaisProdutosRR(objProduto : TProduto; objProdutoTributo : TProdutoTributo);
    procedure AtualizarDadosBuscaPreco(objProduto: TProduto);
    procedure IncluirDadosBuscaPreco(objProduto: TProduto; pNovoCodigo: Boolean = False);
    function SequencialCodigoBarras(pProduto: Integer): Integer;

    procedure AtualizarExcel();
    function VerificarExistenciaIDProduto(pId: Integer): Boolean;
    procedure CorrigirDescricaoProduto;
    function GerarBarras(pId: integer): string;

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
  UDMBase, UDmAtualizarDadosProdutos, UClassGlobal, UClassProdSubGrupo, UDMProdSubGrupo, UntPesquisar, UClassSequencia, UDMProdGrupo, UClassProdGrupo, U_MigracaoPessoa;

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

procedure TfrmManAtualizarDadosProduto.AbrirConexaoOrigem(pCaminho: string);
begin
  try
    DMAtualizarDadosProdutos.conOrigem.Params.Values['Database'] := trim(pCaminho);
    DMAtualizarDadosProdutos.conOrigem.Params.Values['Server'] := DMBase.fdconBase.Params.Values['Server'];
    DMAtualizarDadosProdutos.FDPhysFBDriverLink1.VendorLib := dmbase.fdlnkBase.VendorLib;
    DMAtualizarDadosProdutos.conOrigem.Connected := True;
    btnConfirmar.Enabled := True;
    btnCancelar.Enabled := False;
  except
    ShowMessage('Falha ao concectao ao banco de dados de ORIGEM.');
  end;
  if (DMAtualizarDadosProdutos.conOrigem.Connected = true) then
  begin
    //ShowMessage('Base de ORIGEM conectada com sucesso! - Pronto para iniciar atualização.');
    lblStatus.Caption := 'Base de ORIGEM conectada com sucesso!' +
                         sLineBreak +
                         'Pronto para iniciar atualização.';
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
//            QueryTrib.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');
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
          QueryProd.SQL.Add('     tb_produto.prd_subgrupo = 2                         ');
          QueryProd.SQL.Add(' where (tb_produto.prd_empresa = :prd_empresa) and       ');
          QueryProd.SQL.Add('       (tb_produto.prd_id = :prd_id)                     ');
          QueryProd.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
          QueryProd.ParamByName('prd_id').AsInteger := QueryNotaItem.FieldByName('nfi_produto').AsInteger;
          QueryProd.ExecSQL;
          QueryProd.Close;
        finally
          FreeAndNil(QueryProd);
        end;

        QueryNotaItem.Next
      end;
    end;
    QueryNotaItem.Close;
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
  Tamanho, i, j, vTamCodigo:Integer;
  objProduto : TProduto;
  objBarras: TProdutoCodBarras;
  Query : TFDQuery;
begin
  inherited;

  if FileExists((ExtractFilePath(Application.ExeName) + '\ErroImportacao.txt')) then
    DeleteFile((ExtractFilePath(Application.ExeName) + '\ErroImportacao.txt'));

  vNomeArqErro := (ExtractFilePath(Application.ExeName) + '\ErroImportacao.txt');      //Coloque o endereço a ser salvo
  AssignFile(vArqErro, vNomeArqErro);

  Rewrite(vArqErro);

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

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
  End;
  CloseFile(TXT);
  Closefile(vArqErro); //fecha o handle de arquivo

  lblStatus.Caption := 'Pronto. Atualização realizada.';
  lblStatus.Refresh;

  btnCancelar.Enabled := True;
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

procedure TfrmManAtualizarDadosProduto.btn2Click(Sender: TObject);
var
  Log: TStringList;
begin
  Log := TStringList.Create;
  try
    TMigracaoPessoa.RunAll(DMBase.fdconBase, DMBase.fdtrnsBase, 500, Log);

    // opcional: salvar o log
    Log.SaveToFile('migracao_pessoa.log');
  finally
    Log.Free;
  end;
end;

procedure TfrmManAtualizarDadosProduto.btnArquivoExcelClick(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsBuscaPreco') then
  begin
    dlgOpen2.DefaultExt := '*.xlsx';
    dlgOpen2.Filter := 'Planilhas Excel (*.xlsx;*.xls)|*.xlsx;*.xls|Excel 2007+ (*.xlsx)|*.xlsx|Excel Antigo (*.xls)|*.xls|Todas|*.*';
    dlgOpen2.FilterIndex := 1;  // Inicia com Excel
  end;

  if dlgOpen2.execute then
  begin
    if (pgcManutencao.ActivePage.Name = 'tsBuscaPreco') then
      edtCaminhoExcel.Text := dlgOpen2.FileName
    else
      edtCaminhoExcel.Text := dlgOpen2.FileName;

    btnConfirmar.Enabled := True;
  end
  else
    ShowMessage('Favor selecionar um arquivo válido!');
end;

procedure TfrmManAtualizarDadosProduto.btnArquivoRRClick(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsBuscaPreco') then
  begin
    dlgOpen2.DefaultExt := '*.txt';
    dlgOpen2.Filter := 'Arquivos (*.txt)|*.txt|';
  end;

  if dlgOpen2.execute then
  begin
    if (pgcManutencao.ActivePage.Name = 'tsBuscaPreco') then
      edtCaminhoArquivoBuscaPreco.Text := dlgOpen2.FileName
    else
      edtCaminhoArquivoRR.Text := dlgOpen2.FileName;

    btnConfirmar.Enabled := True;
//    btnCancelar.Enabled := False;
  end
  else
    ShowMessage('Favor selecionar um arquivo válido!');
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
  if (pgcManutencao.ActivePage.Name = 'tsAtualizaCST') then
  begin
    try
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

      pgcManutencao.ActivePageIndex := tsAtualizaCST.PageIndex;

      AtualizarDadosFiscais;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsRR') then
    AtualizarProdutosRR
  else
  if (pgcManutencao.ActivePage.Name = 'tsBuscaPreco') then
    AtualizarPeloBuscaPreco
  else
  if (pgcManutencao.ActivePage.Name = 'tsExcel') then
    AtualizarExcel;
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

procedure TfrmManAtualizarDadosProduto.chkIncluirClick(Sender: TObject);
begin
  inherited;
  if (chkIncluir.Checked = True) then
    edtSubGrupoAtualizar.Enabled := False
  else
    edtSubGrupoAtualizar.Enabled := True;
end;

procedure TfrmManAtualizarDadosProduto.CorrigirDescricaoProduto;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_produto SET                        ');
    Query.SQL.Add('     prd_descricao = UPPER(prd_descricao)     ');
    Query.SQL.Add(' WHERE                                        ');
    Query.SQL.Add('   (prd_empresa = :prd_empresa)               ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;  // Executa UPDATE
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TfrmManAtualizarDadosProduto.edtGrupoExcelButtonClick(
  Sender: TObject);
begin
  inherited;
 try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtGrupoExcel.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      edtNomeGrupoExcel.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_DESCRICAO.AsString;

      edtGrupoExcel.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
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

procedure TfrmManAtualizarDadosProduto.edtSubGrupoExcelButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub-Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtSubGrupoExcel.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      edtNomeSubGrupoExcel.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPGRU_DESCRICAO.AsString;

      edtSubGrupoExcel.SetFocus;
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

//    DMAtualizarDadosProdutos.fdqryLISTA_PRODUTO_DESTINO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlatualizaaliquota.txt');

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
  UClassProdGrupo.AbrirQueryLista;
end;

function TfrmManAtualizarDadosProduto.GerarBarras(pId: integer): string;
var
  i, fak, sum : Integer;
  vCodigo: string;
Begin
  inherited;
  sum := 0;
  vCodigo := IntToStr(pId);
  fak := Length(vCodigo);
  Result := EmptyStr;

  for i := 1 to Length(vCodigo) do
  begin
    if (fak mod 2) = 0 then
      sum := sum + (StrToInt(vCodigo[i])*1)
    else
      sum := sum + (StrToInt(vCodigo[i])*3);
    dec(fak);
  end;

  if (sum mod 10) = 0 then
    Result := vCodigo + '0'
  else
    Result := vCodigo + IntToStr(10-(sum mod 10));
end;

procedure TfrmManAtualizarDadosProduto.IncluirDadosBuscaPreco(objProduto: TProduto; pNovoCodigo: Boolean);
var
  QueryTrib, QueryProd, QueryInsert, QueryInsertBar, QueryInsertTrib: TFDQuery;
  vCodProd, vSeq: Integer;
begin
  if pNovoCodigo then
    vCodProd := objProduto.PrdID
  else
  begin
    vCodProd := TGlobal.GetInstance.ProximoID('TB_PRODUTO', False);

    while VerificarExistenciaIDProduto(vCodProd) do
    begin
      vCodProd := UClassSequencia.RetornarID('TB_PRODUTO', 0) + 1;
      TGlobal.GetInstance.AtualizarSequencia('TB_PRODUTO', vCodProd, false);
    end;
  end;

  try
    QueryInsert := TFDQuery.Create(nil);
    QueryInsert.Connection := DMBase.fdconBase;
    QueryInsert.Transaction := DMBase.fdtrnsBase;
    QueryInsert.Close;
    QueryInsert.SQL.Clear;
    QueryInsert.SQL.Add(' insert into TB_PRODUTO (PRD_EMPRESA,                      ');
    QueryInsert.SQL.Add('                         PRD_ID,                           ');
    QueryInsert.SQL.Add('                         PRD_STATUS,                       ');
    QueryInsert.SQL.Add('                         PRD_DESCRICAO,                    ');
    QueryInsert.SQL.Add('                         PRD_GRUPO,                        ');
    QueryInsert.SQL.Add('                         PRD_SUBGRUPO,                     ');
    QueryInsert.SQL.Add('                         PRD_MARCA,                        ');
    QueryInsert.SQL.Add('                         PRD_REFERENCIA,                   ');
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
    QueryInsert.SQL.Add('         :PRD_REFERENCIA,                                  ');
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
    QueryInsert.ParamByName('PRD_ID').AsInteger := vCodProd;
    QueryInsert.ParamByName('PRD_STATUS').AsString := 'A';
    QueryInsert.ParamByName('PRD_DESCRICAO').AsString := objProduto.PrdDescricao;
    QueryInsert.ParamByName('PRD_GRUPO').AsInteger := objProduto.PrdGrupo;
    QueryInsert.ParamByName('PRD_SUBGRUPO').AsInteger := objProduto.PrdSubGrupo;
    QueryInsert.ParamByName('PRD_REFERENCIA').AsString := objProduto.PrdReferencia;
    QueryInsert.ParamByName('PRD_UN_COMPRA').AsString := 'UN';
    QueryInsert.ParamByName('PRD_UN_VENDA').AsString := 'UN';
    QueryInsert.ParamByName('PRD_NCM').AsString := '';
    QueryInsert.ParamByName('PRD_TIPO_PRODUTO').AsString := 'N';
    QueryInsert.ParamByName('PRD_PRECO_CUSTO').AsCurrency := objProduto.PrdPrecoCusto;
    QueryInsert.ParamByName('PRD_PRECO_VENDA').AsCurrency := objProduto.PrdPrecoVenda;
    QueryInsert.ParamByName('PRD_ESTOQUE').AsCurrency := objProduto.PrdEstoque;
    QueryInsert.ParamByName('PRD_ESTOQUE_NF').AsCurrency := 0;
    QueryInsert.ParamByName('PRD_DT_CADASTRO').AsDate := getNow;

    QueryInsert.ExecSQL;
    QueryInsert.Close;
  finally
    FreeAndNil(QueryInsert);
  end;

  if not(objProduto.PrdCodBarras = EmptyStr) or (objProduto.PrdCodBarras = 'INCLUIR') then
  begin
    If (objProduto.PrdCodBarras = 'INCLUIR') then
      objProduto.PrdCodBarras := GerarBarras(vCodProd);

    try
      QueryInsertBar := TFDQuery.Create(nil);
      QueryInsertBar.Connection := DMBase.fdconBase;
      QueryInsertBar.Transaction := DMBase.fdtrnsBase;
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
      QueryInsertBar.ParamByName('PRDC_PRODUTO').AsInteger := vCodProd;
      QueryInsertBar.ParamByName('PRDC_COD_BARRAS').AsString := objProduto.PrdCodBarras;

      vSeq := SequencialCodigoBarras(vCodProd);

      QueryInsertBar.ParamByName('PRDC_SEQUENCIA').AsInteger := vSeq;

      if (vSeq > 1) then
        QueryInsertBar.ParamByName('PRDC_PRINCIPAL').AsString := 'N'
      else
        QueryInsertBar.ParamByName('PRDC_PRINCIPAL').AsString := 'S';

      QueryInsertBar.ParamByName('PRDC_CONVERSAO').AsString := EmptyStr;

      QueryInsertBar.ExecSQL;
      QueryInsertBar.Close;
    finally
      FreeAndNil(QueryInsert);
    end;
  end;

  try
    QueryInsertTrib := TFDQuery.Create(nil);
    QueryInsertTrib.Connection := DMBase.fdconBase;
    QueryInsertTrib.Transaction := DMBase.fdtrnsBase;
    QueryInsertTrib.Close;
    QueryInsertTrib.SQL.Clear;
    QueryInsertTrib.SQL.Add(' insert into TB_PRODUTO_TRIBUTO(PRDT_EMPRESA,                    ');
    QueryInsertTrib.SQL.Add('                                PRDT_PRODUTO)                    ');
    QueryInsertTrib.SQL.Add('                       values (:PRDT_EMPRESA,                    ');
    QueryInsertTrib.SQL.Add('                               :PRDT_PRODUTO)                    ');
    QueryInsertTrib.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryInsertTrib.ParamByName('PRDT_PRODUTO').AsInteger := vCodProd;
    QueryInsertTrib.ExecSQL;
    QueryInsertTrib.Close;
  finally
    FreeAndNil(QueryInsertTrib);
  end;

   if DMBase.fdtrnsBase.Active then
      dmbase.fdtrnsBase.CommitRetaining;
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

procedure TfrmManAtualizarDadosProduto.AtualizarExcel;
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
  vCod, vDescricao, vReferencia, vUnidade, vCusto, vVenda, vEstoque: string;
  vBarras: string;
begin
  inherited;

  if (Trim(edtGrupoExcel.Text) = EmptyStr) Then
  begin
    edtGrupoExcel.SetFocus;
    raise Exception.Create('Grupo não pode ser vazio.');
  end;

  if (Trim(edtSubGrupoExcel.Text) = EmptyStr) Then
  begin
    edtSubGrupoExcel.SetFocus;
    raise Exception.Create('Sub-Grupo não pode ser vazio.');
  end;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objProduto := TProduto.Create;
  objProdutoTributo := TProdutoTributo.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoExcel.Text;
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
    vContador := 1;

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
            1 : vCod        := VarToStr(RangeMatrix[K, r]);
            2 : vDescricao  := VarToStr(RangeMatrix[K, r]);
            3 : vReferencia := VarToStr(RangeMatrix[K, r]);
            4 : vUnidade    := VarToStr(RangeMatrix[K, r]);
            5 : vCusto      := VarToStr(RangeMatrix[K, r]);
            6 : vVenda      := VarToStr(RangeMatrix[K, r]);
            7 : vEstoque    := VarToStr(RangeMatrix[K, r]);
            8 : vBarras     := VarToStr(RangeMatrix[K, r]);
          end;
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;


      //Carregar o objeto
      if k >= 2 then
      begin

        vContador := vContador + 1;

        lblStatus.Caption := Format('Processando %d de %d linhas...', [vContador, NrLinhas]);
        lblStatus.Refresh;

        try
          with objProduto do
          begin
            PrdID := StrToInt(vCod);
            PrdDescricao := vDescricao;
            PrdReferencia := vReferencia;
            PrdUNVenda := vUnidade;
            PrdPrecoCusto := StrToFloatDef(vCusto,0);
            PrdPrecoVenda := StrToFloatDef(vVenda,0);
            PrdEstoque := StrToFloatDef(vEstoque,0);

            PrdGrupo := StrToInt(edtGrupoExcel.Text);
            PrdSubGrupo := StrToInt(edtSubGrupoExcel.Text);

            if (TGlobal.GetInstance.SubstituirCaracterEspecial(vBarras, False) = EmptyStr) then
              PrdCodBarras := 'INCLUIR'
            else
              PrdCodBarras := vBarras;

            IncluirDadosBuscaPreco(objProduto);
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
    CorrigirDescricaoProduto;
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

procedure TfrmManAtualizarDadosProduto.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    btnConfirmar.Enabled := DMAtualizarDadosProdutos.conOrigem.Connected;
  end;

  if (pgcManutencao.ActivePage.Name = 'tsAtualizaCST') then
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


function TfrmManAtualizarDadosProduto.VerificarExistenciaIDProduto(
  pId: Integer): Boolean;
var
  Query: TFDQuery;
  existe: Boolean;
begin
  Query := TFDQuery.Create(nil);
  existe := False;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAtualizarDadosProdutos.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                        ');
    Query.SQL.Add('     tb_produto.prd_id                         ');
    Query.SQL.Add(' from tb_produto                               ');
    Query.SQL.Add(' where                                         ');
    Query.SQL.Add('  (tb_produto.prd_empresa = :prd_empresa)  and ');
    Query.SQL.Add('  (tb_produto.prd_id = :prd_id)                ');
    Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prd_id').AsInteger := pId;
    Query.Open;
    Result := (Query.RecordCount > 0);
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
