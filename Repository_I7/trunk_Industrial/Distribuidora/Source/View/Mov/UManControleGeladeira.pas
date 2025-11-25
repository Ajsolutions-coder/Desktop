unit UManControleGeladeira;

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
  JvBaseEdits, JvDBControls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls,
  JvCombobox, JvDBCombobox, cxTextEdit, cxDBEdit, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  Vcl.Menus, cxButtons, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, UDMBase, UClassGlobal;

type
  TfrmManControleGeladeira = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl48: TLabel;
    edtdbVIT_DT_EMISSAO: TJvDBDateEdit;
    dbcbbVIT_STATUS: TJvDBComboBox;
    dbedtVIT_ID: TcxDBTextEdit;
    edtdbPDC_DT_ENVIO: TJvDBDateEdit;
    edtdbPDC_DT_RECEBIMENTO: TJvDBDateEdit;
    edtNomeUsuario: TcxTextEdit;
    pgcItens: TPageControl;
    tsItens: TTabSheet;
    pnlItens: TPanel;
    cxgrdItenscControle: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbclmnItensVITI_SEQUENCIAL: TcxGridDBColumn;
    cxgrdbclmnItensVITI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensVITI_QTDE: TcxGridDBColumn;
    cxgrdbclmnItensPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensVITI_ID_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnItensVITI_ORIGEM: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    pnlTituloItens: TPanel;
    dbedtNFI_PRODUTO: TcxDBTextEdit;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    tsMovimentacao: TTabSheet;
    cxstylVendida: TcxStyle;
    cxstylRestante: TcxStyle;
    cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView;
    cxgrdlvlGrid1Level1: TcxGridLevel;
    cxgrd: TcxGrid;
    cxgrdbclmnGrid1DBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1VITI_QTDE: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1QUANTIDADE_VENDIDA: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1QUANTIDADE_DISPONIVEL: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure pgcItensChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AbrirFormularioManutencao();
    procedure AjustarControleTela(pSituacao: string);
    procedure CarregarDadosUsuario;
  public
    { Public declarations }
  end;

var
  frmManControleGeladeira: TfrmManControleGeladeira;
  ParametroAberturaItem: Tparametro;

implementation

uses
  UDMControleGeladeira, UClassControleGeladeira, UClassUsuario, UDMUsuario, UManControleGeladeiraItem;

{$R *.dfm}

procedure TfrmManControleGeladeira.AbrirFormularioManutencao;
begin
  if (DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA_ITEM.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAberturaItem.pInteger01 := DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_ID.AsInteger;
    ParametroAberturaItem.pInteger02 := DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA_ITEMVITI_SEQUENCIAL.AsInteger;
    frmManControleGeladeiraItem := TfrmManControleGeladeiraItem.Create(Self, vAcaoManutencao, ParametroAberturaItem);
    frmManControleGeladeiraItem.ShowModal;
  finally
    frmManControleGeladeiraItem.Release;
  end;
  UClassControleGeladeira.AbrirQueryListaItens(ParametroAberturaItem);
  cxgrdItenscControle.SetFocus;
end;

procedure TfrmManControleGeladeira.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    grpCabecalho.Enabled   := (Acao = 'I') or (Acao = 'A');
    btnIncluirItem.Enabled := (Acao = 'I') or (Acao = 'A');
    btnAlterarItem.Enabled := (Acao = 'I') or (Acao = 'A');
    btnExcluirItem.Enabled := (Acao = 'I') or (Acao = 'A');
  end;
  CarregarDadosUsuario;
end;

procedure TfrmManControleGeladeira.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'A';
  AbrirFormularioManutencao;

end;

procedure TfrmManControleGeladeira.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Controle?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassControleGeladeira.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMControleGeladeira.fdqryTB_CONT_GELADEIRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManControleGeladeira.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Controle?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Controle?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassControleGeladeira.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMControleGeladeira.fdqryTB_CONT_GELADEIRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManControleGeladeira.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'E';
  AbrirFormularioManutencao;
end;

procedure TfrmManControleGeladeira.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'I';
  AbrirFormularioManutencao;
end;

procedure TfrmManControleGeladeira.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'V';
  AbrirFormularioManutencao;
end;

procedure TfrmManControleGeladeira.CarregarDadosUsuario;
Var
  vUsuario: TUsuario;
begin
  edtNomeUsuario.Clear;
  vUsuario := TUsuario.Create;
  try
    if (not (DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_USUARIO.AsInteger > 0)) then
      exit;
    vUsuario := UClassUsuario.RetornarDadosUsuario(DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_USUARIO.AsInteger);
    edtNomeUsuario.Text := vUsuario.UsuNome;
  finally
    vUsuario.Free;
  end;
end;

procedure TfrmManControleGeladeira.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMControleGeladeira.fdqryLISTA_MOV_GELADEIRA.Close;
  DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA_ITEM.Close;
end;

procedure TfrmManControleGeladeira.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Enabled)then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled) then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) then
      btnExcluirItem.Click;
  end;

end;

procedure TfrmManControleGeladeira.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassControleGeladeira.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMControleGeladeira.fdqryTB_CONT_GELADEIRAVIT_ID.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMControleGeladeira.fdqryTB_CONT_GELADEIRA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;

end;

procedure TfrmManControleGeladeira.pgcItensChange(Sender: TObject);
begin
  inherited;
  if (pgcItens.ActivePage = tsMovimentacao) then
    UClassControleGeladeira.AbrirQueryListaMovimentacao(DMControleGeladeira.fdqryLISTA_CONT_GELADEIRAVIT_DT_EMISSAO.AsDateTime);
end;

function TfrmManControleGeladeira.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
