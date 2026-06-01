unit UManPecaCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit,
  JvDBControls, JvToolEdit, Vcl.Mask, JvExMask, JvBaseEdits, cxDBEdit,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxImageComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxGDIPlusClasses, cxMemo,
  dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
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
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus, dxBarBuiltInMenu, dxDateRanges,
  dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManPecaCliente = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    dbedtPCA_DESCRICAO: TcxDBTextEdit;
    Label7: TLabel;
    dbedtPCA_NUMERO_SERIE: TcxDBTextEdit;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dbedtPCA_QTE_OCORRENCIAS: TJvDBCalcEdit;
    dbedtPCA_NUMERO_MAX: TJvDBCalcEdit;
    dbedtPCA_DT_PRIMEIRA_OC: TJvDBDateEdit;
    dbedtPCA_DT_ULT_OC: TJvDBDateEdit;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtPCA_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    dbedtPCA_CLIENTE: TJvDBComboEdit;
    edtNomeCliente: TcxTextEdit;
    dbedtPCA_ID: TcxDBTextEdit;
    dbedtPCA_SEQUENCIA: TcxDBTextEdit;
    dbcbbPCA_STATUS: TJvDBComboBox;
    Label12: TLabel;
    Label13: TLabel;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl5: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    grpObservacao: TGroupBox;
    dbmmoPCA_OBSERVACAO: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtPCA_PRODUTOExit(Sender: TObject);
    procedure dbedtPCA_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtPCA_CLIENTEExit(Sender: TObject);
    procedure dbedtPCA_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtPCA_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPCA_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtPCA_CLIENTEEnter(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela;
    procedure CarregarDadosProduto();
    procedure CarregarDadosCliente();
    var
      vCliente: Integer;
      vSerieRef, vSerieCliente, vSeriePeca: string;
  public
    { Public declarations }
  end;

var
  FrmManPecaCliente: TFrmManPecaCliente;


implementation

{$R *.dfm}

uses UDMPecaCliente, UClassPecaCliente, UClassGlobal, UClassProduto,
  UntPesquisar, UDMProduto, UClassCliente, UDMCliente, UClassAuditoria,
  UManProduto,UManCliente;

procedure TFrmManPecaCliente.AjustarControleTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage  := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  CarregarDadosProduto;
  CarregarDadosCliente;
  dbedtPCA_CLIENTE.Enabled := not(DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_CLIENTE.AsInteger > 0);
  dbedtPCA_PRODUTO.Enabled := not(DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_PRODUTO.AsInteger > 0);

  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (dbedtPCA_PRODUTO.Enabled) then
      dbedtPCA_PRODUTO.SetFocus
    else
      dbedtPCA_DESCRICAO.SetFocus;
  end;
end;

procedure TFrmManPecaCliente.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    dbedtPCA_CLIENTE.SetFocus;
  end;
end;

procedure TFrmManPecaCliente.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtPCA_PRODUTO.Enabled) then
      dbedtPCA_PRODUTO.SetFocus
    else
      dbedtPCA_PRODUTO.SetFocus;
  end;
end;

procedure TFrmManPecaCliente.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Peça?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassPecaCliente.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPecaCliente.fdqryTB_PECA_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPecaCliente.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Peça?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPecaCliente.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPecaCliente.fdqryTB_PECA_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPecaCliente.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    dbedtPCA_CLIENTE.SetFocus;
  end;
end;

procedure TFrmManPecaCliente.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := 0;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TFrmManPecaCliente.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (dbedtPCA_CLIENTE.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_CLIENTE.AsInteger);
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_CLIENTE.Clear;
        dbedtPCA_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_CLIENTE.Clear;
        edtNomeCliente.Clear;
        raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
      end;
      if (Acao = 'I') or not(DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_SEQUENCIA.AsInteger > 0) then
      begin
        DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_SEQUENCIA.AsInteger := UClassPecaCliente.ProximaSequencia(DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_CLIENTE.AsInteger, DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_ID.AsInteger);
        vSerieCliente := IntToStr(vCliente.CliId);
        vSeriePeca := DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_SEQUENCIA.AsString;
        UClassPecaCliente.MontarNumeroSerie(vSerieRef, vSerieCliente, vSeriePeca);
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManPecaCliente.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (dbedtPCA_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_PRODUTO.AsInteger);
  try
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        edtDescricaoProduto.Clear;
        DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_PRODUTO.Clear;
        dbedtPCA_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não cadastrado');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtPCA_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Ordem de Serviço.');
      end;
      if (vProduto.PrdReferencia <> EmptyStr) then
        vSerieRef := vProduto.PrdReferencia
      else
        vSerieRef := IntToStr(vProduto.PrdID);
      UClassPecaCliente.MontarNumeroSerie(vSerieRef, vSerieCliente, vSeriePeca);
    end;
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManPecaCliente.dbedtPCA_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPecaCliente.fdqryTB_PECA_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPecaCliente.dbedtPCA_CLIENTEEnter(Sender: TObject);
begin
  inherited;
  vCliente := DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_CLIENTE.AsInteger;
end;

procedure TFrmManPecaCliente.dbedtPCA_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    if (DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_CLIENTE.AsInteger <> vCliente) then
      DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_SEQUENCIA.Clear;
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPecaCliente.dbedtPCA_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPCA_CLIENTE.text = EmptyStr) then
    dbedtPCA_CLIENTEButtonClick(self);
end;

procedure TFrmManPecaCliente.dbedtPCA_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, False, true), 850, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtPCA_PRODUTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPecaCliente.dbedtPCA_PRODUTOExit(Sender: TObject);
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

procedure TFrmManPecaCliente.dbedtPCA_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPCA_PRODUTO.text = EmptyStr) then
    dbedtPCA_PRODUTOButtonClick(self);
end;

procedure TFrmManPecaCliente.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Peca_Cliente';
  inherited;
  try
    UClassPecaCliente.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPecaCliente.fdqryTB_PECA_CLIENTE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPecaCliente.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PECA_CLIENTE', DMPecaCliente.fdqryTB_PECA_CLIENTEPCA_ID.AsString, DMPecaCliente.fdtrnsPecas);
  end;
end;

function TFrmManPecaCliente.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', dbedtPCA_PRODUTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPCA_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', dbedtPCA_CLIENTE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPCA_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtPCA_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPCA_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
