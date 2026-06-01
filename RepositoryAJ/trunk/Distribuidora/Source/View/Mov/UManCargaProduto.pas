unit UManCargaProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvBaseEdits, JvDBControls, cxTextEdit, Vcl.Mask,
  JvExMask, JvToolEdit, cxDBEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmManCargaProduto = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl7: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtCARGP_SEQUENCIA: TcxDBTextEdit;
    dbedtCARGP_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtCARGP_QUANTIDADE: TJvDBCalcEdit;
    dbedtCARGP_UNIDADE: TJvDBComboEdit;
    Label1: TLabel;
    dbedtCARGP_VOLUMES: TJvDBCalcEdit;
    dbedtCARGP_METRAGEM: TJvDBCalcEdit;
    Label2: TLabel;
    dbedtCARGP_PESO_BRUTO: TJvDBCalcEdit;
    Label3: TLabel;
    dbedtCARGP_PESO_LIQUIDO: TJvDBCalcEdit;
    Label4: TLabel;
    Label5: TLabel;
    dbedtCARGP_VALOR_UNITARIO: TJvDBCalcEdit;
    Label6: TLabel;
    dbedtCARGP_VALOR_TOTAL: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtCARGP_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtCARGP_PRODUTOExit(Sender: TObject);
    procedure dbedtCARGP_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtCARGP_QUANTIDADEExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string);
    procedure CarregarDadosProduto();
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManCargaProduto: TFrmManCargaProduto;

implementation

{$R *.dfm}

uses UDMCarga, UClassCarga, UClassGlobal, UClassProduto, UFrmPesquisarProduto,
  UDMProduto;

procedure TFrmManCargaProduto.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := True;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (Acao = 'I') then
      dbedtCARGP_PRODUTO.SetFocus;
//    CarregarDadosProduto;
  end
end;

procedure TFrmManCargaProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Pedido na Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCarga.FinalizarCadastroProduto('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Pedido da Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCarga.FinalizarCadastroProduto('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaProduto.CarregarDadosProduto;
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin
  if (dbedtCARGP_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMCarga.fdqryTB_CARGA_PRODUTOCARGP_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMCarga.fdqryTB_CARGA_PRODUTOCARGP_PRODUTO.Clear;
        dbedtCARGP_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMCarga.fdqryTB_CARGA_PRODUTOCARGP_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtCARGP_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;
      DMCarga.fdqryTB_CARGA_PRODUTOCARGP_UNIDADE.AsString          := vproduto.PrdUNVenda;
      DMCarga.fdqryTB_CARGA_PRODUTOCARGP_VALOR_UNITARIO.AsCurrency := vproduto.PrdPrecoVenda;
      DMCarga.fdqryTB_CARGA_PRODUTOCARGP_METRAGEM.AsCurrency       := vproduto.PrdMetragemCubica;
      DMCarga.fdqryTB_CARGA_PRODUTOCARGP_PESO_BRUTO.AsCurrency     := vproduto.PrdPesoBruto;
      DMCarga.fdqryTB_CARGA_PRODUTOCARGP_PESO_LIQUIDO.AsCurrency   := vproduto.PrdPesoLiquido;
      UClassCarga.CalcularValorProduto;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManCargaProduto.dbedtCARGP_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMCarga.fdqryTB_CARGA_PRODUTOCARGP_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbedtCARGP_QUANTIDADE.SetFocus;
      end
      else
        dbedtCARGP_PRODUTO.SetFocus;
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

procedure TFrmManCargaProduto.dbedtCARGP_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaProduto.dbedtCARGP_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  UClassCarga.CalcularValorProduto;
end;

procedure TFrmManCargaProduto.dbedtCARGP_VALOR_UNITARIOExit(Sender: TObject);
begin
  inherited;
  UClassCarga.CalcularValorProduto;
end;

procedure TFrmManCargaProduto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.IniciarCadastroProduto(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_SEQUENCIA.AsInteger;
    AjustarcontroleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManCargaProduto.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMCarga.fdqryTB_CARGA_PRODUTOCARGP_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCARGP_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if ((Acao = 'I')  and (UClassCarga.VerificaExistenciaProdutoCarga(DMCarga.fdqryTB_CARGA_PRODUTOCARGP_CARGA.AsInteger,
                         DMCarga.fdqryTB_CARGA_PRODUTOCARGP_PRODUTO.AsInteger)))
  then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCARGP_PRODUTO.SetFocus;
    mensagem :=  'Pedido já existe nessa Carga.';
    Result := False;
    Exit;
  end;
  if (DMCarga.fdqryTB_CARGA_PRODUTOCARGP_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCARGP_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
