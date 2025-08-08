unit UManTabelaPreco;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,

  cxContainer, cxTextEdit, cxDBEdit, JvCombobox,
  JvDBCombobox, JvBaseEdits, JvDBControls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, JvExStdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, UClassFormaPagto, UntPesquisar,
  UManFormaPagto, cxImageComboBox, dxGDIPlusClasses, UClassAuditoria,
  dxSkinscxPCPainter, Vcl.Menus, cxButtons, cxGroupBox, cxRadioGroup;

type
  TfrmManTabelaPreco = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl44: TLabel;
    Label1: TLabel;
    dbedtTBP_ID: TcxDBTextEdit;
    dbedtTBP_DESCRICAO: TcxDBTextEdit;
    dbedtTBP_DESCONTO_ACRESCIMO: TJvDBCalcEdit;
    dbcbbTBP_STATUS: TJvDBComboBox;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label2: TLabel;
    Label3: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxdbrdgrpTBP_TIPO: TcxDBRadioGroup;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela();
  public
    { Public declarations }
  end;

var
  frmManTabelaPreco: TfrmManTabelaPreco;

implementation

{$R *.dfm}

uses UDMTabelaPreco, UClassTabelaPreco, UClassGlobal;


procedure TfrmManTabelaPreco.AjustarControleTela;
begin
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := True;
  pnlCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');

  if ((Acao = 'I') or (Acao = 'A')) then
    dbedtTBP_DESCRICAO.SetFocus;
end;

procedure TfrmManTabelaPreco.btnAlterarFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_FORMA_PAGTO.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_FORMA_PAGTO.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
  end;
end;

procedure TfrmManTabelaPreco.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Tipo de Plano?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassTabelaPreco.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPreco.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaFormaPagto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os forma pagamento de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Tipo de Plano?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassTabelaPreco.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPreco.btnIncluirFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  vAberturaFormaPgto.pInteger01 := 0;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'I', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
  end;
end;

procedure TfrmManTabelaPreco.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure TfrmManTabelaPreco.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Tabela_Preco';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_TABELA_PRECO', 'tbp_empresa');

    UClassTabelaPreco.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TfrmManTabelaPreco.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_TABELA_PRECO', DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_ID.AsString, DMTabelaPreco.fdtrnsctnTABELA_PRECO);
end;

function TfrmManTabelaPreco.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtTBP_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTBP_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
