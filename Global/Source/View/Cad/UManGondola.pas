unit UManGondola;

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
  dxSkinWhiteprint, dxSkinXmas2008Blue, JvBaseEdits, JvDBControls, cxTextEdit,
  Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox, cxDBEdit, ACBrUtil, ACBrValidador,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons, dxSkinWXI, dxUIAClasses,
  dxBarBuiltInMenu, cxPC;

type
  TFrmManGondola = class(TFrmManPadrao)
    lblCodigo: TLabel;
    lbl1: TLabel;
    edtDescricaoProduto: TcxTextEdit;
    dbedtGDL_QUANTIDADE: TJvDBCalcEdit;
    edtUsuario: TcxTextEdit;
    lblQuantidade: TLabel;
    lblUsuario: TLabel;
    btnAlterarProduto: TSpeedButton;
    dbedtGDL_PRODUTO: TJvDBComboEdit;
    Label1: TLabel;
    dbedtGDL_USUARIO: TcxDBTextEdit;
    Label2: TLabel;
    dbedtGDL_DESCRICAO: TcxDBTextEdit;
    Label3: TLabel;
    dbedtGDL_VALOR: TJvDBCalcEdit;
    Label4: TLabel;
    dbedtGDL_UN: TcxDBTextEdit;
    Label5: TLabel;
    dbedtGDL_CODIGO_BARRAS: TJvDBComboEdit;
    dbedtGDL_DT_VALIDADE: TJvDBDateEdit;
    lbl2: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure dbedtGDL_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtGDL_PRODUTOExit(Sender: TObject);
    procedure dbedtGDL_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtGDL_CODIGO_BARRASButtonClick(Sender: TObject);
    procedure dbedtGDL_CODIGO_BARRASExit(Sender: TObject);
    procedure dbedtGDL_CODIGO_BARRASKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure CarregarDadosProduto();
    procedure CarregarDadosProdutoBarras();
    procedure CarregarDadosUsuario();
    procedure AjustarControlesTela();
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManGondola: TFrmManGondola;

implementation

{$R *.dfm}

uses UDMGondola, UntPesquisar, UClassGondola, UDMProduto, UClassProduto,
  UClassGlobal, UClassUsuario, UManProduto;

procedure TFrmManGondola.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  dbedtGDL_CODIGO_BARRAS.Enabled := (Acao = 'I');
  dbedtGDL_PRODUTO.Enabled := (Acao = 'I');
  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (dbedtGDL_CODIGO_BARRAS.Enabled) then
      dbedtGDL_CODIGO_BARRAS.SetFocus
    else
    if (dbedtGDL_DESCRICAO.Enabled) then
      dbedtGDL_DESCRICAO.SetFocus;
  end;
  CarregarDadosProduto();
  CarregarDadosUsuario();
end;

procedure TFrmManGondola.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  InitParametro(vAberturaProduto);
  try
    if (dbedtGDL_PRODUTO.Text = '')then
      Exit;
    vAberturaProduto.pInteger01 := DMGondola.fdqryTB_GONDOLAGDL_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtGDL_PRODUTO.Enabled) then
      dbedtGDL_PRODUTO.SetFocus
    else
      dbedtGDL_QUANTIDADE.SetFocus;
  end;
end;

procedure TFrmManGondola.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Vendeu Ganhou do Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassGondola.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGondola.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassGondola.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMGondola.fdqryLISTA_GONDOLA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGondola.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  InitParametro(vAberturaProduto);
  vAberturaProduto.pInteger01 := 0;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TFrmManGondola.CarregarDadosProduto;
var
  vProduto: TProduto;
  vCodigoEAN: String;
begin
  edtDescricaoProduto.Clear;
  if (dbedtGDL_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMGondola.fdqryTB_GONDOLAGDL_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProduto.Clear;
      DMGondola.fdqryTB_GONDOLAGDL_PRODUTO.Clear;
      dbedtGDL_PRODUTO.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
    if (Acao = 'I') then
    begin
      DMGondola.fdqryTB_GONDOLAGDL_DESCRICAO.AsString := vProduto.PrdDescricao;
      DMGondola.fdqryTB_GONDOLAGDL_VALOR.AsCurrency     := vProduto.PrdPrecoVenda;
      DMGondola.fdqryTB_GONDOLAGDL_UN.AsString        := vProduto.PrdUNVenda;
      if (vProduto.PrdCodBarras <> EmptyStr) then
      begin
        if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
          vCodigoEAN := TGlobal.GetInstance.PreencherEspacoEsquerda(vProduto.PrdCodBarras, '0', 13)
        else
          vCodigoEAN := vProduto.PrdCodBarras;

        DMGondola.fdqryTB_GONDOLAGDL_CODIGO_BARRAS.AsString := vCodigoEAN;
      end;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManGondola.CarregarDadosProdutoBarras;
var
  vProdutoBarras: TProdutoCodBarras;
  vProduto: TProduto;
  vCodigoEAN: String;
begin
  edtDescricaoProduto.Clear;
  if (dbedtGDL_CODIGO_BARRAS.Text = EmptyStr) then
    Exit;

  vProdutoBarras := UClassProduto.RetonarProdutoCodBarras(DMGondola.fdqryTB_GONDOLAGDL_CODIGO_BARRAS.AsString);

  if (vProdutoBarras.PrdcProduto = 0) then
    exit;

  vProduto := UClassProduto.RetornarDadosProduto(vProdutoBarras.PrdcProduto);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProduto.Clear;
      DMGondola.fdqryTB_GONDOLAGDL_PRODUTO.Clear;
      dbedtGDL_PRODUTO.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
    if (Acao = 'I') then
    begin
      DMGondola.fdqryTB_GONDOLAGDL_PRODUTO.AsInteger := vProduto.PrdID;
      DMGondola.fdqryTB_GONDOLAGDL_DESCRICAO.AsString := vProduto.PrdDescricao;
      DMGondola.fdqryTB_GONDOLAGDL_VALOR.AsCurrency     := vProduto.PrdPrecoVenda;
      DMGondola.fdqryTB_GONDOLAGDL_UN.AsString        := vProduto.PrdUNVenda;
      if (vProduto.PrdCodBarras <> EmptyStr) then
      begin
        if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
          vCodigoEAN := TGlobal.GetInstance.PreencherEspacoEsquerda(vProduto.PrdCodBarras, '0', 13)
        else
          vCodigoEAN := vProduto.PrdCodBarras;

        DMGondola.fdqryTB_GONDOLAGDL_CODIGO_BARRAS.AsString := vCodigoEAN;
      end;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManGondola.CarregarDadosUsuario;
begin
  edtUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMGondola.fdqryTB_GONDOLAGDL_USUARIO.AsInteger).UsuNome;
end;

procedure TFrmManGondola.dbedtGDL_CODIGO_BARRASButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 1000, 620);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMGondola.fdqryTB_GONDOLAGDL_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        DMGondola.fdqryTB_GONDOLAGDL_CODIGO_BARRAS.AsString := DMProduto.fdqryPESQUISA_PRODUTOPRD_COD_BARRAS.AsString;
        CarregarDadosProdutoBarras;
      end;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMGondola.fdqryTB_GONDOLA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGondola.dbedtGDL_CODIGO_BARRASExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProdutoBarras;
    dbedtGDL_QUANTIDADE.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMGondola.fdqryTB_GONDOLA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGondola.dbedtGDL_CODIGO_BARRASKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtGDL_CODIGO_BARRAS.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtGDL_CODIGO_BARRASButtonClick(Sender);
end;

procedure TFrmManGondola.dbedtGDL_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 1000, 620);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMGondola.fdqryTB_GONDOLAGDL_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMGondola.fdqryTB_GONDOLA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGondola.dbedtGDL_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
    dbedtGDL_QUANTIDADE.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMGondola.fdqryTB_GONDOLA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManGondola.dbedtGDL_PRODUTOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((dbedtGDL_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtGDL_PRODUTOButtonClick(Sender);
end;

procedure TFrmManGondola.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) then
    dbedtGDL_PRODUTO.SetFocus
  else
  if (Key = VK_F3) then
    dbedtGDL_CODIGO_BARRAS.SetFocus;
end;

procedure TFrmManGondola.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Gondola';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_GONDOLA', 'gdl_empresa');

    UClassGondola.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMGondola.fdqryTB_GONDOLA), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TFrmManGondola.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'QUANTIDADE', dbedtGDL_QUANTIDADE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtGDL_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtGDL_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtGDL_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

