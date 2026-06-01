unit UManCotacaoItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinsDefaultPainters,
  Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxGridLevel, dxLayoutContainer, cxGridViewLayoutContainer, cxGridLayoutView,
  cxGridDBLayoutView, cxGridCustomLayoutView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit,
  Vcl.StdCtrls, cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls,
  JvBaseEdits, JvDBControls, cxMemo, cxDBEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Mask, JvExMask,
  JvToolEdit, Vcl.Buttons, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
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
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxScrollbarAnnotations, dxSkinWXI, dxUIAClasses,
  dxBarBuiltInMenu, cxPC;

type
  TFrmManCotacaoItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    btnIncluirProduto: TSpeedButton;
    btnAlterarProduto: TSpeedButton;
    lbl3: TLabel;
    lbl11: TLabel;
    lbl8: TLabel;
    lbl2: TLabel;
    Label10: TLabel;
    Label4: TLabel;
    edtDescricaoProduto: TcxTextEdit;
    dbedtCOTI_ID: TcxDBTextEdit;
    edtCodProduto: TJvComboEdit;
    dbedtCOTI_VALOR_UNITARIO_ATUAL: TcxDBTextEdit;
    dbedtCOTI_ESTOQUE: TcxDBTextEdit;
    grpObservacao: TGroupBox;
    dbmmoCOTI_OBSERVACAO: TcxDBMemo;
    lbl9: TLabel;
    dbedtCOTI_QUANTIDADE: TJvDBCalcEdit;
    Label1: TLabel;
    dbedtCOTI_VALOR_TOTAL_ATUAL: TcxDBTextEdit;
    lbl6: TLabel;
    dbedtCOTI_DT_LIMITE: TJvDBDateEdit;
    Label2: TLabel;
    dbedtCOTI_UNITARIO_MAX: TJvDBCalcEdit;
    dbedtNFI_UNIDADE: TJvDBComboEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodProdutoExit(Sender: TObject);
    procedure edtCodProdutoButtonClick(Sender: TObject);
    procedure dbcbbCOTI_UNExit(Sender: TObject);
    procedure btnPesqUNClick(Sender: TObject);
    procedure dbedtCOTI_QUANTIDADEExit(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure edtCodProdutoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto(pCampo: String = 'ID');
    procedure CarregarDadosConvUN();
    procedure AjustarcontrolesTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManCotacaoItem: TFrmManCotacaoItem;

implementation

{$R *.dfm}

uses UDMCotacao, UClassCotacaoItem, UClassGlobal, UClassProduto, UDMProduto, UClassUnidadeMedida,
  UFrmPesquisarProduto;

procedure TFrmManCotacaoItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosProduto();
    if (Acao = 'I') then
    begin
      edtCodProduto.SetFocus;
    end
    else
    if (Acao = 'A') then
    begin
      dbedtCOTI_QUANTIDADE.SetFocus;
    end;
  end
end;

procedure TFrmManCotacaoItem.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  try
    //InitParametro(vAberturaProduto);
    vAberturaProduto.pInteger01 := DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger;
    vAberturaProduto.pInteger01 := UClassProduto.AbrirManutencaoProduto(Self, 'A', vAberturaProduto);
    if (vAberturaProduto.pInteger01 > 0) then
    begin
      CarregarDadosProduto('ID');
      if (edtCodProduto.Enabled) then
        edtCodProduto.SetFocus
      else
        dbedtCOTI_QUANTIDADE.SetFocus;

      UClassUnidadeMedida.AbrirQueryPesquisa;
      end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item da Cotação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    TCotacaoItem.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item da Cotação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    TCotacaoItem.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoItem.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  try
   //InitParametro(vAberturaProduto);
    vAberturaProduto.pInteger01 := 0;
    vAberturaProduto.pInteger01 := UClassProduto.AbrirManutencaoProduto(Self, 'I', vAberturaProduto);
    if (vAberturaProduto.pInteger01 > 0) then
    begin
      DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger := vAberturaProduto.pInteger01;
      UClassUnidadeMedida.AbrirQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoItem.btnPesqUNClick(Sender: TObject);
begin
  inherited;
//  try
//    Application.CreateForm(TFrmPesquisarConvUnidade, FrmPesquisarConvUnidade);
//    try
//      if (FrmPesquisarConvUnidade.ShowModal = mrOk) then
//      begin
//        CarregarDadosConvUN;
//        dbedtCOTI_QUANTIDADE.SetFocus;
//      end;
//    finally
//      FreeAndNil(FrmPesquisarConvUnidade);
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_ITEM), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManCotacaoItem.CarregarDadosConvUN;
begin
  DMCotacao.fdqryTB_COTACAO_ITEMCOTI_UN.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_UNIDADE.AsString;
  DMCotacao.fdqryTB_COTACAO_ITEMCOTI_VALOR_UNITARIO_ATUAL.AsCurrency := DMProduto.fdqryPESQUISA_UNIDADEPRDU_PRECO_VENDA.AsCurrency;

  if (DMCotacao.fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE.AsString <> EmptyStr)  then
    TCotacaoItem.CalcularValor(Acao);

  AjustarcontrolesTela('UN');
end;

procedure TFrmManCotacaoItem.CarregarDadosProduto(pCampo: String);
var
  vObjProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (pCampo = 'CODIGO') and (edtCodProduto.Text = EmptyStr) then
  begin
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.Clear;
    Exit;
  end
  else
  if (pCampo = 'ID') and not(DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger > 0) then
  begin
    Exit;
  end;

  if not(DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger > 0) then
    vObjProduto := UClassProduto.RetornarDadosProduto(StrToInt64Def(edtCodProduto.Text, 0))
  else
    vObjProduto := UClassProduto.RetornarDadosProduto(DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger);

  edtCodProduto.Text := IntToStr(vObjProduto.Prdid);
  edtDescricaoProduto.Text := vObjProduto.PrdDescricao;
  if (Acao = 'I') then
  begin
    if (vObjProduto.PrdID = 0) then
    begin
      DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.Clear;
      edtCodProduto.SetFocus;
      raise Exception.Create('Produto informado não cadastrado');
    end;
    if (vObjProduto.PrdStatus = 'I') then
    begin
      DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.Clear;
      edtDescricaoProduto.Clear;
      edtCodProduto.SetFocus;
      raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
    end;
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger          := vObjProduto.PrdID;
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_DESCRICAO.AsString         := vObjProduto.PrdDescricao;
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_UN.AsString           := vObjProduto.PrdUNVenda;
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_VALOR_UNITARIO_ATUAL.AsCurrency     := vObjProduto.PrdPrecoCusto;
    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_ESTOQUE.AsFloat            := vObjProduto.PrdEstoque;

  end;
  //UClassProduto.AbrirQueryPesquisaUnidade(DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger, 0, 'C', getDate);
end;

procedure TFrmManCotacaoItem.dbcbbCOTI_UNExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConvUN;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoItem.dbedtCOTI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  TCotacaoItem.CalcularValor(Acao);
end;

procedure TFrmManCotacaoItem.edtCodProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    try
      if uClassProduto.AbrirPesquisaProduto(EmptyStr, EmptyStr, 0) > 0  then
      begin
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger := FrmPesquisarProdutos.vIDProduto;
        CarregarDadosProduto;
       end
      else
        edtCodProduto.SetFocus;
    finally

    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoItem.edtCodProdutoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto('CODIGO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoItem.edtCodProdutoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodProduto.text = EmptyStr) then
    edtCodProdutoButtonClick(self);
end;

procedure TFrmManCotacaoItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    TCotacaoItem.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMCotacao.fdqryTB_COTACAO_ITEMCOTI_ID.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManCotacaoItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtCodProduto.SetFocus;
    Result := False;
    Exit;
  end;

  if ((Acao = 'I') or (Acao = 'A')) and (TCotacaoItem.VerificaExistenciaProduto(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger,
                                                                    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger,
                                                                    DMCotacao.fdqryTB_COTACAO_ITEMCOTI_ID.AsInteger) > 0)
  then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem :=  'Produto já existe nessa cotação..';
    Result := False;
    Exit;
  end;

  if (DMCotacao.fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOTI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
