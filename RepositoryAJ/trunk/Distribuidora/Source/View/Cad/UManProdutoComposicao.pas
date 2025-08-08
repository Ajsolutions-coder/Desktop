unit UManProdutoComposicao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, JvBaseEdits, JvDBControls, cxTextEdit, Vcl.Mask, JvExMask,
  JvToolEdit, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, dxSkinsCore,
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
  dxSkinXmas2008Blue, Vcl.Menus, cxButtons;

type
  TFrmManProdutoComposicao = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPRDC_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpUnidade: TGroupBox;
    lbl40: TLabel;
    dbedtPRDC_MATERIA_PRIMA: TJvDBComboEdit;
    edtDescricaoMatPrima: TcxTextEdit;
    lbl3: TLabel;
    lbl7: TLabel;
    dbedtPRDC_QUANTIDADE: TJvDBCalcEdit;
    lbl5: TLabel;
    edtValorTotal: TJvCalcEdit;
    lbl6: TLabel;
    lbl8: TLabel;
    edtPrecoMatPrima: TJvCalcEdit;
    lbl4: TLabel;
    dbedtPRDC_DT_INICIO: TJvDBDateEdit;
    dbedtPRD_UN_VENDA: TcxDBTextEdit;
    lbl10: TLabel;
    dbcbbPRDC_TIPO_PRODUTO: TJvDBComboBox;
    dbedtPRDC_ORDEM: TJvDBCalcEdit;
    Label1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPRDC_MATERIA_PRIMAExit(Sender: TObject);
    procedure dbedtPRDC_QUANTIDADEExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtPRDC_MATERIA_PRIMAButtonClick(Sender: TObject);
    procedure dbedtPRDC_MATERIA_PRIMAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosMatPrima;
    procedure AjustarcontrolesTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManProdutoComposicao: TFrmManProdutoComposicao;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UClassGlobal, UntPesquisar, UDMUnidadeMedida,
  UManProduto;

procedure TFrmManProdutoComposicao.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') and ((Acao = 'I') or (Acao = 'A')) then
    dbedtPRDC_MATERIA_PRIMA.SetFocus;
  CarregarDadosMatPrima;
end;

procedure TFrmManProdutoComposicao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Composição?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroComposicao('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoComposicao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Composição do produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroComposicao('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoComposicao.CarregarDadosMatPrima;
var
  vProduto: TProduto;
begin
  edtDescricaoMatPrima.Clear;
  edtPrecoMatPrima.Clear;
  edtValorTotal.Clear;

  if (dbedtPRDC_MATERIA_PRIMA.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsInteger);
  try
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.Clear;
        edtDescricaoMatPrima.Clear;
        dbedtPRDC_MATERIA_PRIMA.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.Clear;
        edtDescricaoMatPrima.Clear;
        dbedtPRDC_MATERIA_PRIMA.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;
       DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_TIPO_PRODUTO.AsString := vProduto.PrdTipoProduto;
       DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_UNIDADE.AsString      := vProduto.PrdUNVenda;
    end;
    edtDescricaoMatPrima.Text := vProduto.PrdDescricao;
    edtPrecoMatPrima.Value    := vProduto.PrdPrecoCusto;
    edtValorTotal.Value       := vProduto.PrdPrecoCusto * DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_QUANTIDADE.AsCurrency;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManProdutoComposicao.dbedtPRDC_MATERIA_PRIMAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosMatPrima;
      end;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoComposicao.dbedtPRDC_MATERIA_PRIMAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMatPrima;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_COMPOSICAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoComposicao.dbedtPRDC_MATERIA_PRIMAKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPRDC_MATERIA_PRIMA.text = EmptyStr) then
    dbedtPRDC_MATERIA_PRIMAButtonClick(self);
end;

procedure TFrmManProdutoComposicao.dbedtPRDC_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMatPrima;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_COMPOSICAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoComposicao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.IniciarCadastroComposicao(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_PRODUTO.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManProdutoComposicao.ValidarCampos(var mensagem: string): Boolean;
begin

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MAT. PRIMA', DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRDC_MATERIA_PRIMA.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;

  if (DMProduto.fdqryTB_PRODUTO_COMPOSICAOPRDC_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRDC_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;

end;

end.
