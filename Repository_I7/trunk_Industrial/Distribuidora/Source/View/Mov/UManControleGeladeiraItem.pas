unit UManControleGeladeiraItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, JvBaseEdits, JvDBControls, Vcl.StdCtrls, Vcl.Buttons,
  cxDBEdit, Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls;

type
  TfrmManControleGeladeiraItem = class(TFrmManPadrao)
    edtDescricaoProduto: TcxTextEdit;
    dbedtVITI_PRODUTO: TJvDBComboEdit;
    dbedtVITI_SEQUENCIAL: TcxDBTextEdit;
    btnIncluirProduto: TSpeedButton;
    btnAlterarProduto: TSpeedButton;
    lbl3: TLabel;
    lbl2: TLabel;
    lbl1: TLabel;
    dbedtVITI_ORIGEM: TcxDBTextEdit;
    lbl4: TLabel;
    dbedtVITI_ID_ORIGEM: TcxDBTextEdit;
    lblCodigoOrigem: TLabel;
    dbedtVITI_QTDE: TJvDBCalcEdit;
    lbl5: TLabel;
    procedure dbedtVITI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtVITI_PRODUTOExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedtVITI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosProduto;
    function ValidarCampos(var mensagem: string): Boolean;

  public
    { Public declarations }
  end;

var
  frmManControleGeladeiraItem: TfrmManControleGeladeiraItem;

implementation

uses
  UDMControleGeladeira, UClassControleGeladeira, UDMProduto, UClassProduto, UFrmPesquisarProduto, UClassGlobal;

{$R *.dfm}

procedure TfrmManControleGeladeiraItem.AjustarcontrolesTela(pSituacao: string);
begin
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'A') or (Acao = 'I');
  CarregarDadosProduto;

  if (Acao = 'I') then
    dbedtVITI_PRODUTO.SetFocus;

  if (Acao = 'A') then
    dbedtVITI_QTDE.SetFocus;
end;

procedure TfrmManControleGeladeiraItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Produto no Controle?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassControleGeladeira.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManControleGeladeiraItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item no Controle?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassControleGeladeira.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManControleGeladeiraItem.CarregarDadosProduto;
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin
  if (dbedtVITI_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_PRODUTO.Clear;
        dbedtVITI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtVITI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmManControleGeladeiraItem.dbedtVITI_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbedtVITI_QTDE.SetFocus;
      end
      else
        dbedtVITI_PRODUTO.SetFocus;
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

procedure TfrmManControleGeladeiraItem.dbedtVITI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManControleGeladeiraItem.dbedtVITI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtVITI_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtVITI_PRODUTOButtonClick(Sender);
end;

procedure TfrmManControleGeladeiraItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassControleGeladeira.IniciarCadastroItem(Acao, ParametroAbertura);
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManControleGeladeiraItem.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVITI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;

  if (DMControleGeladeira.fdqryTB_CONT_GELADEIRA_ITEMVITI_QTDE.AsCurrency <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero. VERIFIQUE!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVITI_QTDE.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
