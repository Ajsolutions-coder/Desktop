unit UManAcertoEstoque;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons,

  cxEdit,
  cxDBLookupComboBox, cxTextEdit, JvDBControls,
  JvDBCombobox, Vcl.Mask, cxDBEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, JvBaseEdits, JvExStdCtrls, JvCombobox, JvToolEdit, JvExMask,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmManAcertoEstoque = class(TFrmManPadrao)
    lblCodigo: TLabel;
    lbl1: TLabel;
    btnIncluirProduto: TSpeedButton;
    btnAlterarProduto: TSpeedButton;
    lbl2: TLabel;
    lbl30: TLabel;
    lbl3: TLabel;
    lbl23: TLabel;
    dbedtACE_ID: TcxDBTextEdit;
    dbedtACE_PRODUTO: TJvDBComboEdit;
    dbedtACE_DT_EMISSAO: TJvDBDateEdit;
    dbcbbACE_STATUS: TJvDBComboBox;
    dbedtACE_ESTOQUE_ANTIGO: TJvDBCalcEdit;
    edtDescricaoProduto: TcxTextEdit;
    lbl4: TLabel;
    lbl5: TLabel;
    dbedtACE_ESTOQUE_NOVO: TJvDBCalcEdit;
    edtHISTORICO: TcxDBTextEdit;
    lblhistorico: TLabel;
    dbcbbACE_TIPO_ESTOQUE: TJvDBComboBox;
    Label1: TLabel;
    dbedtACE_GRADE: TJvDBComboEdit;
    edtDescricaoGrade: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtACE_PRODUTOExit(Sender: TObject);
    procedure dbedtACE_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtACE_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbACE_TIPO_ESTOQUEChange(Sender: TObject);
    procedure btnPesquisarGradeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtACE_GRADEButtonClick(Sender: TObject);
    procedure dbedtACE_GRADEExit(Sender: TObject);
    procedure dbedtACE_GRADEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto();
    procedure CarregarDadosGrade;

  public
    { Public declarations }
  end;

var
  FrmManAcertoEstoque: TFrmManAcertoEstoque;

implementation

{$R *.dfm}

uses UDMAcertoEstoque, UClassAcertoEstoque, UClassGlobal, UClassProduto,
  UntPesquisar, UDMProduto, UDMGrade, UClassGrade;

procedure TFrmManAcertoEstoque.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar Inclusão de Acerto de Estoque?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassAcertoEstoque.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and (MessageDlg('Deseja cancelar Acerto de Estoque?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassAcertoEstoque.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.btnPesquisarGradeClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMGrade.fdqryLISTA_GRADE, 600, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grade de Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_GRADE.AsInteger := DMGrade.fdqryLISTA_GRADEGRA_ID.AsInteger
      else
        dbedtACE_GRADE.SetFocus;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.CarregarDadosGrade;
var
  vGrade: TGrade;
begin
  edtDescricaoGrade.Clear;

  if (dbedtACE_GRADE.Text = EmptyStr) then
    Exit;

  vGrade := UClassGrade.RetornarDadosGradeProduto(StrToIntDef(Trim(dbedtACE_PRODUTO.Text), 0),
                                                  StrToIntDef(Trim(dbedtACE_GRADE.Text), 0));

  try
    if (vGrade.GraID = 0) then
    begin
      edtDescricaoGrade.Clear;
      DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_GRADE.Clear;
      dbedtACE_GRADE.SetFocus;
      raise Exception.Create('Grade informada não cadastrada.');
    end;

    edtDescricaoGrade.Text := vGrade.GraDescricao;

    CarregarDadosProduto;
  finally
    FreeAndNil(vGrade);
  end;
end;

procedure TFrmManAcertoEstoque.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  if (dbedtACE_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger);

  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        edtDescricaoProduto.Clear;
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.Clear;
        dbedtACE_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não cadastrado');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtACE_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Ordem de Serviço.');
      end;
      edtDescricaoProduto.Text := vProduto.PrdDescricao;
      if (DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE.AsString = 'D') then
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO.AsCurrency := UClassProduto.RetornarEstoqueProduto(vProduto.PrdID,
                                                                                                                    nil,
                                                                                                                    DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_GRADE.AsInteger)
      else
      if (DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE.AsString = 'L') then
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO.AsCurrency := UClassProduto.RetornarEstoqueProdutoNF(vProduto.PrdID);
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManAcertoEstoque.dbcbbACE_TIPO_ESTOQUEChange(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.dbedtACE_GRADEButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassGrade.AbrirQueryPesquisaProdutoGrade(DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger), 600, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grade de Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_GRADE.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
        CarregarDadosGrade;
      end
      else
        dbedtACE_GRADE.SetFocus;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManAcertoEstoque.dbedtACE_GRADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.dbedtACE_GRADEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtACE_GRADE.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtACE_GRADEButtonClick(Sender);
end;

procedure TFrmManAcertoEstoque.dbedtACE_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, False, true), 850, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos / Serviços';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtACE_PRODUTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.dbedtACE_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;


  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.dbedtACE_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtACE_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtACE_PRODUTOButtonClick(Sender);
end;

procedure TFrmManAcertoEstoque.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Close;
end;

procedure TFrmManAcertoEstoque.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassAcertoEstoque.IniciarCadastro(Acao, ParametroAbertura);
    CarregarDadosProduto;
    if (Acao = 'I') then
      dbedtACE_PRODUTO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManAcertoEstoque.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
