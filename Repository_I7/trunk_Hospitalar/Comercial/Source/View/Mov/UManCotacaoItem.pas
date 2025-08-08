unit UManCotacaoItem;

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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  JvBaseEdits, JvDBControls, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit,
  cxDBEdit;

type
  TFrmManCotacaoItem = class(TFrmManPadrao)
    lbl1: TLabel;
    dbedtCOTI_SEQUENCIA: TcxDBTextEdit;
    lbl2: TLabel;
    dbedtCOTI_PRODUTO: TJvDBComboEdit;
    btnIncluirProduto: TSpeedButton;
    btnAlterarProduto: TSpeedButton;
    lbl3: TLabel;
    lbl5: TLabel;
    dbedtCOTI_QUANTIDADE: TJvDBCalcEdit;
    dbedtCOTI_UNIDADE_COMPRA: TcxDBTextEdit;
    lbl4: TLabel;
    dbedtCOTI_PRODUTO_DESCRICAO: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtCOTI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtCOTI_PRODUTOExit(Sender: TObject);
    procedure dbedtCOTI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosProduto;
  public
    { Public declarations }
  end;

var
  FrmManCotacaoItem: TFrmManCotacaoItem;

implementation

uses
  UClassCotacao, UClassGlobal, UDMCotacao, UClassProduto, UManProduto, UFrmPesquisarProduto, UDMProduto;

{$R *.dfm}

procedure TFrmManCotacaoItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');

    if (Acao = 'I') and (DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString <> 'F') then
      dbedtCOTI_PRODUTO.SetFocus;

    dbedtCOTI_PRODUTO.Enabled := (Acao <> 'A');

    if (Acao = 'A') and (DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString <> 'F') then
      dbedtCOTI_QUANTIDADE.SetFocus;

    CarregarDadosProduto;
  end;
end;

procedure TFrmManCotacaoItem.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    dbedtCOTI_QUANTIDADE.SetFocus;
  end;
end;

procedure TFrmManCotacaoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Cotação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCotacao.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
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
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCotacao.FinalizarCadastroItem('CON', Acao);
    Self.Close;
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
    vAberturaProduto.pInteger01 := 0;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    dbedtCOTI_PRODUTO.SetFocus
  end;
end;

procedure TFrmManCotacaoItem.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  if (dbedtCOTI_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger);
  try
    if (DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO_DESCRICAO.AsString = EmptyStr) then
      DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO_DESCRICAO.AsString := vProduto.PrdDescricao;

    if (DMCotacao.fdqryTB_COTACAO_ITEMCOTI_UNIDADE_COMPRA.AsString = EmptyStr) then
      DMCotacao.fdqryTB_COTACAO_ITEMCOTI_UNIDADE_COMPRA.AsString := vProduto.PrdUNCompra;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.Clear;
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_UNIDADE_COMPRA.Clear;
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO_DESCRICAO.Clear;
        dbedtCOTI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.Clear;
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_UNIDADE_COMPRA.Clear;
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO_DESCRICAO.Clear;
        dbedtCOTI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser incluído na Cotação.');
      end;
      dbedtCOTI_PRODUTO.Enabled := False;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManCotacaoItem.dbedtCOTI_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, True);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
        //DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO_DESCRICAO.AsString := edtDescricaoProduto.Text;
        dbedtCOTI_QUANTIDADE.SetFocus;
      end
      else
        dbedtCOTI_PRODUTO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoItem.dbedtCOTI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoItem.dbedtCOTI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCOTI_PRODUTO.text = EmptyStr) then
    dbedtCOTI_PRODUTOButtonClick(self);
end;

procedure TFrmManCotacaoItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCotacao.IniciarCadastroItem(Acao, ParametroAbertura);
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
    dbedtCOTI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO DOPRODUTO', DMCotacao.fdqryTB_COTACAO_ITEMCOTI_PRODUTO_DESCRICAO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOTI_PRODUTO_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'UNID. COMPRA', DMCotacao.fdqryTB_COTACAO_ITEMCOTI_UNIDADE_COMPRA.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOTI_UNIDADE_COMPRA.SetFocus;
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
