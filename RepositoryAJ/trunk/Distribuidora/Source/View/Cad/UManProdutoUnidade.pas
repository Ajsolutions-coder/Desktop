unit UManProdutoUnidade;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.ExtCtrls,
  cxContainer,
  JvDBControls, JvDBCombobox, cxTextEdit, cxDBEdit,
  cxDBLookupComboBox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvExStdCtrls,
  JvCombobox, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.Buttons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxButtons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmManProdutoUnidade = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPRDU_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpUnidade: TGroupBox;
    lbl3: TLabel;
    dbedtPRDU_SEQUENCIA: TcxDBTextEdit;
    lbl4: TLabel;
    lbl5: TLabel;
    dbcbbPRDU_FATOR_CONVERSAO: TJvDBComboBox;
    lbl6: TLabel;
    dbedtPRDU_PRECO_VENDA: TJvDBCalcEdit;
    lbl7: TLabel;
    dbedtPRDU_QUANTIDADE: TJvDBCalcEdit;
    grpUnidadePadrao: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    dbedtPRD_PRECO_VENDA: TJvDBCalcEdit;
    edtDescricaoConversao: TcxTextEdit;
    lbl8: TLabel;
    dbcbbPRD_UN_VENDA: TcxDBLookupComboBox;
    dbcbbPRDU_UNIDADE: TcxDBLookupComboBox;
    lbl34: TLabel;
    dbedtPRDU_COD_BARRAS: TJvDBComboEdit;
    btnIncluirCodBarras: TSpeedButton;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbcbbPRDU_UNIDADEExit(Sender: TObject);
    procedure dbedtPRDU_PRECO_VENDAExit(Sender: TObject);
    procedure dbcbbPRDU_FATOR_CONVERSAOExit(Sender: TObject);
    procedure dbedtPRDU_QUANTIDADEExit(Sender: TObject);
    procedure btnIncluirCodBarrasClick(Sender: TObject);
    procedure dbedtPRDU_COD_BARRASButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: string);
  end;

var
  FrmManProdutoUnidade: TFrmManProdutoUnidade;

implementation

{$R *.dfm}

uses UDMProduto, UClassGlobal, UClassProduto, UntPesquisar;

{ TFrmManProdutoUnidade }

procedure TFrmManProdutoUnidade.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
    if (Acao = 'I') or (Acao = 'A') then
      dbcbbPRDU_UNIDADE.SetFocus;
    if (Acao = 'I') then
      edtDescricaoConversao.Text :=  EmptyStr
    else
      AjustarControleTela('DESC');
  end
  else
  if (pSituacao = 'DESC') then
  begin
    if (DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_FATOR_CONVERSAO.AsString = 'M') then
      edtDescricaoConversao.Text := '1 ' + dbcbbPRDU_UNIDADE.Text + ' possui ' + DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_QUANTIDADE.AsString + ' ' + dbcbbPRD_UN_VENDA.Text
    else
    if (DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_FATOR_CONVERSAO.AsString = 'D') then
      edtDescricaoConversao.Text := '1 ' + dbcbbPRD_UN_VENDA.Text + ' possui ' + DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_QUANTIDADE.AsString + ' ' + dbcbbPRDU_UNIDADE.Text
  end;
end;

procedure TFrmManProdutoUnidade.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Unidade de Medida?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroProdUnidade('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_UNIDADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoUnidade.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Unidade de Medida do produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroProdUnidade('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_UNIDADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoUnidade.btnIncluirCodBarrasClick(Sender: TObject);
var
  vProdCodBarras: TProdutoCodBarras;
begin
  inherited;
  if (dbedtPRDU_COD_BARRAS.Text = EmptyStr) then
    Exit;
  try
    try
      vProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Trim(dbedtPRDU_COD_BARRAS.Text));
      try
        if (vProdCodBarras.PrdcProduto > 0) then
          raise Exception.Create('Código de Barras já pertence ao Produto de Código: ' + IntToStr(vProdCodBarras.PrdcProduto) + ' - VERIFIQUE');
      finally
        FreeAndNil(vProdCodBarras);
      end;

      UClassProduto.IncluirCodigoBarras(Trim(dbedtPRDU_COD_BARRAS.Text));
      UClassProduto.AbrirQueryCodBarras(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      MessageDlg('Código Barras incluído com Sucesso!', mtInformation, [mbOk], 0);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
      end;
    end;
  finally
    dbedtPRDU_COD_BARRAS.SetFocus;
  end;
end;

procedure TFrmManProdutoUnidade.dbcbbPRDU_FATOR_CONVERSAOExit(Sender: TObject);
begin
  inherited;
  AjustarControleTela('DESC');
end;

procedure TFrmManProdutoUnidade.dbcbbPRDU_UNIDADEExit(Sender: TObject);
begin
  inherited;
  AjustarControleTela('DESC');
end;

procedure TFrmManProdutoUnidade.dbedtPRDU_COD_BARRASButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProduto.fdqryLISTA_CODIGO_BARRAS, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_COD_BARRAS.AsString := DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_COD_BARRAS.AsString;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoUnidade.dbedtPRDU_PRECO_VENDAExit(Sender: TObject);
begin
  inherited;
  AjustarControleTela('DESC');
end;

procedure TFrmManProdutoUnidade.dbedtPRDU_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  AjustarControleTela('DESC');
end;

procedure TFrmManProdutoUnidade.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.IniciarCadastroProdUnidade(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_PRODUTO.AsInteger;
    ParametroAbertura.pInteger02 := DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_SEQUENCIA.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_UNIDADE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManProdutoUnidade.ValidarCampos(var mensagem: string): Boolean;
var
  vSequencia: Integer;
  vProdutoCodBarras: TProdutoCodBarras;
begin
  if (DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_UNIDADE.AsString = DMProduto.fdqryTB_PRODUTOPRD_UN_VENDA.AsString) then
  begin
    mensagem := 'UNIDADE DE CONVERSÃO não pode ser igual à UNIDADE DE ESTOQUE - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPRDU_UNIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'UNIDADE DE CONVERSÃO', DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_UNIDADE.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPRDU_UNIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_PRECO_VENDA.AsCurrency > 0) then
  begin
    mensagem := ' O campo obrigatório PREÇO DE VENDA deve ser maior que zero! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRDU_PRECO_VENDA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FATOR DE CONVERSÃO', DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_FATOR_CONVERSAO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPRDU_FATOR_CONVERSAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_QUANTIDADE.AsCurrency > 0) then
  begin
    mensagem := ' O campo obrigatório QUANTIDADE deve ser maior que zero! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRDU_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_COD_BARRAS.AsString <> EmptyStr) then
  begin
    if not(DMProduto.fdqryLISTA_CODIGO_BARRAS.Locate('prdc_cod_barras', DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_COD_BARRAS.AsString, [])) then
    begin
      mensagem := 'Código de Barras não pertence ao Produto, use botão INCLUIR CÓD. BARRAS';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPRDU_COD_BARRAS.SetFocus;
      Result := False;
      Exit;
    end;

    vSequencia := UClassProduto.VerificarCodBarrasDisponivel(DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_PRODUTO.AsInteger,
                                                             DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_SEQUENCIA.AsInteger,
                                                             DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_COD_BARRAS.AsString);
    if (vSequencia > 0) then
    begin
      mensagem := 'Código de Barras já informado na Conversão: ' + IntToStr(vSequencia) + ' desse Produto - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPRDU_COD_BARRAS.SetFocus;
      Result := False;
      Exit;
    end;
//    vProdutoCodBarras := UClassProduto.RetonarProdutoCodBarras(DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_COD_BARRAS.AsString);
//    try
//      if (vProdutoCodBarras.PrdcPrincipal = 'S') then
//      begin
//        mensagem := 'Código de Barras principal não pode ser informado na Conversão de Unidades - VERIFIQUE';
//        pgcManutencao.ActivePage := tsDadosPrincipais;
//        dbedtPRDU_COD_BARRAS.SetFocus;
//        Result := False;
//        Exit;
//      end;
//    finally
//      FreeAndNil(vProdutoCodBarras);
//    end;
  end;
  Result := True;
end;

end.
