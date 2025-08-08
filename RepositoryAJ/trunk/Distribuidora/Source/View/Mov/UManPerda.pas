unit UManPerda;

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
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxDBEdit, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox,
  JvBaseEdits, cxMemo, cxCurrencyEdit;

type
  TFrmManPerda = class(TFrmManPadrao)
    dbedtPRD_ID: TcxDBTextEdit;
    lblCodigo: TLabel;
    dbedtPRD_PRODUTO: TJvDBComboEdit;
    Label1: TLabel;
    Label2: TLabel;
    dbedtPRD_DT_EMISSAO: TJvDBDateEdit;
    lbl30: TLabel;
    dbcbbPRD_TIPO: TJvDBComboBox;
    lbl42: TLabel;
    Label3: TLabel;
    dbcbbPRD_STATUS: TJvDBComboBox;
    dbedtPRD_QUANTIDADE: TJvDBCalcEdit;
    lbl23: TLabel;
    edtDescricaoProduto: TcxTextEdit;
    pnlInferior: TPanel;
    grpObservacao: TGroupBox;
    dbmmoPRD_OBSERVACAO: TcxDBMemo;
    grpTotais: TGroupBox;
    lbl8: TLabel;
    dbedtPRD_VALOR_TOTAL: TcxDBCurrencyEdit;
    lbl1: TLabel;
    dbedtPRD_VALOR_UNITARIO: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure dbedtPRD_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtPRD_PRODUTOExit(Sender: TObject);
    procedure dbedtPRD_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtPRD_QUANTIDADEExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosProduto();
    procedure AjustarControlesTela();
    function ValidarCampos(var mensagem: string): Boolean;

  public
    { Public declarations }
  end;

var
  FrmManPerda: TFrmManPerda;

implementation

{$R *.dfm}

uses UClassPerda, UDMPerda, UDMProduto, UClassProduto, UntPesquisar,
  UClassGlobal;

procedure TFrmManPerda.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  CarregarDadosProduto();
  if ((Acao = 'I') or (Acao = 'A')) then
    dbcbbPRD_TIPO.SetFocus;
end;

procedure TFrmManPerda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Vendeu Ganhou do Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassPerda.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPerda.fdqryTB_PERDA), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManPerda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and (MessageDlg('Deseja CANCELAR a movimentação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPerda.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPerda.fdqryLISTA_PERDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPerda.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  if (dbedtPRD_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMPerda.fdqryTB_PERDAPRD_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMPerda.fdqryTB_PERDAPRD_PRODUTO.Clear;
        DMPerda.fdqryTB_PERDAPRD_VALOR_UNITARIO.Clear;
        dbedtPRD_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não cadastrado');
      end;
      DMPerda.fdqryTB_PERDAPRD_VALOR_UNITARIO.AsCurrency := vProduto.PrdPrecoCusto;
      UClassPerda.CalcularPerda;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPerda.dbedtPRD_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPerda.fdqryTB_PERDAPRD_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtPRD_PRODUTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPerda.fdqryTB_PERDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPerda.dbedtPRD_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPerda.fdqryTB_PERDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPerda.dbedtPRD_PRODUTOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((dbedtPRD_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtPRD_PRODUTOButtonClick(Sender);
end;

procedure TFrmManPerda.dbedtPRD_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  UClassPerda.CalcularPerda;
end;

procedure TFrmManPerda.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPerda.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPerda.fdqryTB_PERDA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManPerda.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO PERDA', dbcbbPRD_TIPO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPRD_TIPO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA EMISSÃO', dbedtPRD_DT_EMISSAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRD_DT_EMISSAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', dbedtPRD_PRODUTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRD_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'QUANTIDADE', dbedtPRD_QUANTIDADE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRD_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
