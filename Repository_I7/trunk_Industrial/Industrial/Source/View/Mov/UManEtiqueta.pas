unit UManEtiqueta;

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
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.DBCtrls, JvBaseEdits, cxCalendar;

type
  TFrmManEtiqueta = class(TFrmManPadrao)
    pnl1: TPanel;
    pnl3: TPanel;
    pnl4: TPanel;
    Label2: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label4: TLabel;
    Label5: TLabel;
    Llbl2: TLabel;
    Llbl3: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    DbedtPEVI_PRODUTO1: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    btnAlterarCostureiro: TSpeedButton;
    btnIncluirCostureiro: TSpeedButton;
    DbedtCOSTUREIRO: TJvDBComboEdit;
    edtCostureiro: TcxTextEdit;
    Label1: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    dbedtPontos: TJvDBCalcEdit;
    pnl2: TPanel;
    Label8: TLabel;
    cxEmissao: TcxDBDateEdit;

    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);

    procedure btnIncluirClienteClick(Sender: TObject);  // na realidade Incluir Produto
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure DbedtPEVI_PRODUTO1ButtonClick(Sender: TObject);
    procedure DbedtPEVI_PRODUTO1Exit(Sender: TObject);
    procedure DbedtPEVI_PRODUTO1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtDescricaoProdutoExit(Sender: TObject);
    procedure DbedtCOSTUREIROButtonClick(Sender: TObject);
    procedure DbedtCOSTUREIROExit(Sender: TObject);
    procedure DbedtCOSTUREIROKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirCostureiroClick(Sender: TObject);
    procedure btnAlterarCostureiroClick(Sender: TObject);  // na realidade Alterar Produto

  private
    { Private declarations }
    procedure CarregarDadosProduto();
    procedure CarregarDadosCostureiro();
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManEtiqueta: TFrmManEtiqueta;

implementation

{$R *.dfm}

uses UClassProduto, UManProduto, UntPesquisar, UDMProduto,
  UClassGlobal, UClassEtiqueta, UFrmPesquisarProduto, UDMCostureiro,
  UDMEtiqueta, UManCostureiro, UClassCostureiro;

procedure TFrmManEtiqueta.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMEtiqueta.fdqryTB_ETIQUETAETIQ_PRODUTO.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMEtiqueta.fdqryTB_ETIQUETAETIQ_PRODUTO.AsInteger;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaCliente);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
  CarregarDadosProduto;
end;

procedure TFrmManEtiqueta.btnAlterarCostureiroClick(Sender: TObject);
var
  vAberturaveiculo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMEtiqueta.fdqryTB_ETIQUETAETIQ_COSTUREIRO.AsInteger > 0))then
    Exit;
  vAberturaveiculo.pInteger01 := DMEtiqueta.fdqryTB_ETIQUETAETIQ_COSTUREIRO.AsInteger;
  try
    FrmManCostureiro := TFrmManCostureiro.Create(Self, 'A', vAberturaveiculo);
    FrmManCostureiro.ShowModal;
  finally
    FrmManCostureiro.Release;
  end;
  CarregarDadosCostureiro;
end;

procedure TFrmManEtiqueta.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Emissão de Etiquetas?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassEtiqueta.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEtiqueta.fdqryTB_ETIQUETA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEtiqueta.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda Movimento de Cascalho de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir esta Etiqueta?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassEtiqueta.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEtiqueta.fdqryTB_ETIQUETA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEtiqueta.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaCliente);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TFrmManEtiqueta.btnIncluirCostureiroClick(Sender: TObject);
var
  vAberturaVeiculo: TParametro;
begin
  inherited;
  vAberturaVeiculo.pInteger01 := 0;
  try
    FrmManCostureiro := TFrmManCostureiro.Create(Self, 'I', vAberturaVeiculo);
    FrmManCostureiro.ShowModal;
  finally
    FrmManCostureiro.Release;
  end;
end;

procedure TFrmManEtiqueta.CarregarDadosCostureiro;
Var
  objCostureiro : TCostureiro;
begin
  edtCostureiro.Clear;

  objCostureiro := TCostureiro.Create;
  try
    if (not (DMEtiqueta.fdqryLISTA_ETIQUETAETIQ_COSTUREIRO.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCostureiro := UClassCostureiro.RetornaDadosMarca(DMEtiqueta.fdqryTB_ETIQUETAETIQ_COSTUREIRO.AsInteger);
    {Caso não encontrar CLIENTE para o ID informado}
    if (objCostureiro.PCost_Id = 0) then
    begin

      MessageDlg('Não existe Costureiro cadastrado para o ID informado', mtWarning, [mbOK], 0);
      DbedtCOSTUREIRO.Clear;
      DbedtCOSTUREIRO.SetFocus;
      Exit;
    end;

    //Carregando os campos
    edtCostureiro.Text    := objCostureiro.PCost_Nome;

  finally
    objCostureiro.Free;
  end;
end;

procedure TFrmManEtiqueta.CarregarDadosProduto;
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin
  if (DbedtPEVI_PRODUTO1.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMEtiqueta.fdqryTB_ETIQUETAETIQ_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMEtiqueta.fdqryTB_ETIQUETAETIQ_PRODUTO.Clear;
        dbedtPEVI_PRODUTO1.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMEtiqueta.fdqryTB_ETIQUETAETIQ_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtPEVI_PRODUTO1.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;

      edtDescricaoProduto.Text := vProduto.PrdDescricao;

      dbedtPEVI_PRODUTO1.Enabled := False;
    end;

  finally
    FreeAndNil(vProduto);
  end;
end;


procedure TFrmManEtiqueta.DbedtCOSTUREIROButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCostureiro.RetornarQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Veiculo';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMEtiqueta.fdqryTB_ETIQUETAETIQ_COSTUREIRO.AsInteger := DMCostureiro.fdqryPESQUISA_COSTUREIROCOST_ID.AsInteger;
      CarregarDadosCostureiro;
    end;
  finally
    FrmPesquisar.Release;
    UClassCostureiro.FecharQueryPesquisa;
  end;
end;

procedure TFrmManEtiqueta.DbedtCOSTUREIROExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCostureiro;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEtiqueta.DbedtCOSTUREIROKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (DbedtCOSTUREIRO.text = EmptyStr) then
    DbedtCOSTUREIROButtonClick(self);
end;

procedure TFrmManEtiqueta.DbedtPEVI_PRODUTO1ButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, True);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMEtiqueta.fdqryTB_ETIQUETAETIQ_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbedtPontos.SetFocus;
      end
      else
        DbedtPEVI_PRODUTO1.SetFocus;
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

procedure TFrmManEtiqueta.DbedtPEVI_PRODUTO1Exit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEtiqueta.fdtrnsEtiqueta), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEtiqueta.DbedtPEVI_PRODUTO1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (DbedtPEVI_PRODUTO1.text = EmptyStr) then
    DbedtPEVI_PRODUTO1ButtonClick(self);
end;

procedure TFrmManEtiqueta.edtDescricaoProdutoExit(Sender: TObject);
begin
  inherited;
  DMEtiqueta.fdqryLISTA_ETIQUETAPRD_DESCRICAO.AsString := Copy(edtDescricaoProduto.Text, 1, 100);
end;

procedure TFrmManEtiqueta.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Etiqueta';
  inherited;

  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_ETIQUETAS', 'etiq_empresa');

    UClassEtiqueta.IniciarCadastro(Acao, ParametroAbertura);

    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      DbedtPEVI_PRODUTO1.SetFocus;
    end;

    if (Acao = 'V') then
    begin
      btnCancelar.Visible := True;
      btnCancelar.Enabled := True;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEtiqueta.fdqryTB_ETIQUETA), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;

end;

function TFrmManEtiqueta.ValidarCampos(var mensagem: string): Boolean;
begin

end;

end.
