unit UFrmManOrdemProducaoEnvasamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Mask,
  Vcl.DBCtrls, cxDBEdit, cxTextEdit, JvExMask, JvToolEdit, JvBaseEdits,
  JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid;

type
  TFrmManOrdemProducaoEnvasamento = class(TFrmManPadrao)
    lbl4: TLabel;
    lbl5: TLabel;
    grpItem: TGroupBox;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl6: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    lbl7: TLabel;
    edtOP_PRODUTO: TJvDBComboEdit;
    edtPRDE_QUANTIDADE: TJvDBCalcEdit;
    dbedtOP_UNIDADE: TcxDBTextEdit;
    edtDescricaoProduto: TcxTextEdit;
    pnl1: TPanel;
    lbl8: TLabel;
    lbl9: TLabel;
    edtOPE_QUANTIDADE: TJvDBCalcEdit;
    edtOPE_LOTE: TJvDBCalcEdit;
    pnlTituloItens: TPanel;
    cxDBTextEdit1: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    pnl2: TPanel;
    pgc1: TPageControl;
    tsComposicao: TTabSheet;
    cxGridEnvasaDBTableView1: TcxGridDBTableView;
    cxGridEnvasaLevel1: TcxGridLevel;
    cxGridEnvasa: TcxGrid;
    pnlControlesItens: TPanel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    cxgrdbclmnGridEnvasaDBTableView1OPEI_ORDEM_PRODUCAO: TcxGridDBColumn;
    cxgrdbclmnGridEnvasaDBTableView1OPEI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnGridEnvasaDBTableView1OPEI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnGridEnvasaDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnGridEnvasaDBTableView1OPEI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnGridEnvasaDBTableView1OPEI_PRODUTO_ENVASA: TcxGridDBColumn;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtOP_PRODUTOButtonClick(Sender: TObject);
    procedure edtOP_PRODUTOExit(Sender: TObject);
    procedure edtOP_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtPRDE_QUANTIDADEExit(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosEnvasamento();
    procedure CarregarProdutosComposicao();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AbrirFormularioItem();

  public
    { Public declarations }
  end;

var
  FrmManOrdemProducaoEnvasamento : TFrmManOrdemProducaoEnvasamento;
  vAcaoItem                      : string;

implementation

{$R *.dfm}

uses UDMOrdemProducao, UClassOrdemProducao, UClassProduto, UClassGlobal,
  UDMProduto, UFrmPesquisaEnvasamento, UFrmPesquisarProduto, UntPesquisar,
  UManOPEnvasaItem;

procedure TFrmManOrdemProducaoEnvasamento.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioItem;
end;

procedure TFrmManOrdemProducaoEnvasamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Envasamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassOrdemProducao.FinalizarCadastroEnvasamentoOP('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ENVASAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoEnvasamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
  if (validarcampos(mensagem)) then
  begin
    UClassOrdemProducao.FinalizarCadastroEnvasamentoOP('CON', Acao);
    Self.Close;
  end
  else
    raise Exception.Create(mensagem);

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ENVASAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoEnvasamento.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioItem;
  //AjustarControleTela('');
end;

procedure TFrmManOrdemProducaoEnvasamento.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioItem;
end;

procedure TFrmManOrdemProducaoEnvasamento.btnVisualizarItemClick(
  Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioItem;
end;

procedure TFrmManOrdemProducaoEnvasamento.AbrirFormularioItem;
var
  vAberturaOP: TParametro;
  registro: TBookmark;
begin
  if (DMOrdemProducao.fdqryLISTA_ORDEM_PROD_ENVASA_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaOP.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
    vAberturaOP.pInteger02 := DMOrdemProducao.fdqryLISTA_ORDEM_PROD_ENVASA_ITEMOPEI_SEQUENCIA.AsInteger;
    FrmManOPEnvasaItem := TFrmManOPEnvasaItem.Create(Self, vAcaoItem, vAberturaOP);
    FrmManOPEnvasaItem.ShowModal;
  finally
    FrmManOPEnvasaItem.Release;
  end;
  //Atualizar itens do pedido
  DMOrdemProducao.fdqryLISTA_ORDEM_PROD_ENVASA_ITEM.Refresh;
  //UClassOrdemProducao.CalcularValorOrdemProducao(Acao);
  cxGridEnvasa.SetFocus;
end;

procedure TFrmManOrdemProducaoEnvasamento.CarregarDadosEnvasamento;
var
  vProdutoEnv: TEnvasamento;
begin
  edtDescricaoProduto.Clear;
  if (edtOP_PRODUTO.Text = EmptyStr) then
    Exit;

  vProdutoEnv := UClassProduto.RetornarDadosEnvasamento(DMOrdemProducao.fdqryLISTA_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO.AsInteger);

  try
    edtDescricaoProduto.Text := vProdutoEnv.EnvEvasamentoDescricao;
    dbedtOP_UNIDADE.Text     := vProdutoEnv.EnvUnidade;
    if (Acao = 'I') then
    begin
      edtOP_PRODUTO.Enabled := False;
    end;
  finally
    FreeAndNil(vProdutoEnv);
  end;
  edtPRDE_QUANTIDADE.SetFocus;
end;

procedure TFrmManOrdemProducaoEnvasamento.CarregarProdutosComposicao;
begin
  if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger > 0) and (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency > 0) then
  begin
    UClassOrdemProducao.IncluirProdutosComposicao;

    // Atualizar Itens
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Refresh;
    //UClassOrdemProducao.CalcularValorOrdemProducao(Acao);
    //AjustarControleTela('');
  end;
end;

procedure TFrmManOrdemProducaoEnvasamento.edtOP_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaEnvasamento(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger);
    Application.CreateForm(TFrmPesquisarEnvasamento, FrmPesquisarEnvasamento);

      FrmPesquisar := TFrmPesquisar.Create(Self,  UClassProduto.RetornaQueryPesquisaEnvasamento, 800, 600);

      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Envasamento';
      try
        if (FrmPesquisar.ShowModal = mrOk) then
        begin
          //DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO.AsInteger;
          DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO.AsInteger := UClassProduto.RetornaQueryPesquisaEnvasamento.FieldByName('PRDE_PRODUTO_ENVASAMENTO').AsInteger;
          CarregarDadosEnvasamento();
          edtPRDE_QUANTIDADE.SetFocus;
        end;
      finally
        FrmPesquisar.Release;
        //UClassProduto.FecharQueryPesquisa;
      end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManOrdemProducaoEnvasamento.edtOP_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEnvasamento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducaoEnvasamento.edtOP_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtOP_PRODUTO.Text = EmptyStr) then
    edtOP_PRODUTOButtonClick(Self);
end;

procedure TFrmManOrdemProducaoEnvasamento.edtPRDE_QUANTIDADEExit(
  Sender: TObject);
begin
  inherited;
  if not(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Active) then
    Exit;

    ParametroAbertura.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_PRODUTO_ENVASAMENTO.AsInteger;
    UClassOrdemProducao.AbrirQueryListaEnvasaItem(ParametroAbertura);

    IncluirProdutosComposicaoEnvasamento;

end;

procedure TFrmManOrdemProducaoEnvasamento.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemProducao.IniciarCadastroEnvasamentoOP(Acao, ParametroAbertura);
    //AjustarControlesTela();

    if ((Acao = 'A') or (Acao = 'V')) then
      CarregarDadosEnvasamento();

    if ((Acao = 'I') ) then
      //edtOP_PRODUTO.SetFocus;
      edtOP_PRODUTOButtonClick(Sender);    // Vamos chamar o ON EXIT automaticamente para abrir já a pesquisa sem precisar dar um ENTER.
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ENVASAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManOrdemProducaoEnvasamento.ValidarCampos(var mensagem: string): Boolean;
begin

 if (DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_QUANTIDADE.AsInteger < 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor que zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtPRDE_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;

end;

//function TFrmManOrdemProducaoEnvasamento.ValidarQuantidades(var mensagem: string): Boolean;
//begin
// if (DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_QUANTIDADE.AsInteger > DMOrdemProducao.fdqryTB_ENVASAMENTOOPE_QUANTIDADE.AsInteger) then
//  begin
//    mensagem := 'Quantidade deste item não pode ser maior que a Produção - Verifique!';
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    edtPRDE_QUANTIDADE.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  Result := True;
//end;

end.
