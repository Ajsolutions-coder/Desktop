unit UManCotacao;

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
  cxTextEdit, JvDBControls, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox,
  Vcl.Mask, JvExMask, JvToolEdit, JvSpin, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxImageComboBox, cxGridLevel, cxGridBandedTableView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxMaskEdit,
  cxSpinEdit, cxTimeEdit, System.ImageList, Vcl.ImgList;

type
  TFrmManCotacao = class(TFrmManPadrao)
    grpItens: TGroupBox;
    pnlItens: TPanel;
    pnlTituloItens: TPanel;
    lbl57: TLabel;
    lbl60: TLabel;
    dbedtNFI_PRODUTO: TcxDBTextEdit;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    cxgrdItensPedido: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbndtblvwItensPedidoBandedTableView1: TcxGridBandedTableView;
    cxgrdbtblvwItensEntrega: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw1ItensPedidoDBTableView1PEVE_DATA_ENTREGA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ItensPedidoDBTableView1PEVE_QUANTIDADE: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnVisualizarItem: TBitBtn;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    cxgrdbtblvwItensCOTI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_UNIDADE_COMPRA: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_DESCRICAO: TcxGridDBColumn;
    ilCotacaoItem: TImageList;
    pnl1: TPanel;
    grpCabecalho: TGroupBox;
    lbl12: TLabel;
    lbl20: TLabel;
    dbcbbCOT_STATUS: TJvDBComboBox;
    dbedtCOT_ID: TcxDBTextEdit;
    grpAbertura: TGroupBox;
    dbedtCOT_HORA_ABERTURA: TcxDBTimeEdit;
    grpEncerramento: TGroupBox;
    dbedtCOT_HORA_ENCERRAMENTO: TcxDBTimeEdit;
    grpFechamento: TGroupBox;
    dbedtCOT_HORA_FECHAMENTO: TcxDBTimeEdit;
    dbedtCOT_DT_FECHAMENTO: TJvDBDateEdit;
    dbedtCOT_DT_ENCERRAMENTO: TJvDBDateEdit;
    dbedtCOT_DT_ABERTURA: TJvDBDateEdit;
    lbl5: TLabel;
    dbedtCOT_ID1: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnItensClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencaoItem;
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
  public
    { Public declarations }
  end;

var
  FrmManCotacao: TFrmManCotacao;
  vAcaoItem: string;

implementation

uses
  UClassGlobal, UDMCotacao, UManCotacaoItem, UClassCotacao;

{$R *.dfm}

procedure TFrmManCotacao.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMCotacao.fdqryLISTA_COTACAO_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
    vAberturaItem.pInteger02 := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_SEQUENCIA.AsInteger;
    FrmManCotacaoItem := TFrmManCotacaoItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManCotacaoItem.ShowModal;
  finally
    FrmManCotacaoItem.Release;
  end;

  //Atualizar itens do pedido
  UClassCotacao.AtualizarQueryListaItens(ParametroAbertura);

  AjustarControlesTela('SHOW');
  cxgrdItensPedido.SetFocus;
end;

procedure TFrmManCotacao.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString <> 'F');

  if ((Acao = 'I') or (Acao = 'A')) then
    dbedtCOT_DT_ENCERRAMENTO.SetFocus;

  if (pSituacao = 'SHOW') then
  begin
    // Itens
    btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString <> 'F');
    btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString <> 'F');
  end;
end;

procedure TFrmManCotacao.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManCotacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Cotação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassCotacao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR'))) then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Cotação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Cotação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCotacao.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManCotacao.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManCotacao.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManCotacao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) and (btnIncluirItem.Enabled) and (btnIncluirItem.Visible) then
    btnIncluirItem.Click
  else
  if (Key = VK_F3) and (btnAlterarItem.Enabled) and (btnAlterarItem.Visible) then
    btnAlterarItem.Click
  else
  if (Key = VK_F4) and (btnVisualizarItem.Enabled) and (btnVisualizarItem.Visible) then
    btnVisualizarItem.Click
  else
  if (Key = VK_F10) and (btnExcluirItem.Enabled) and (btnExcluirItem.Visible) then
    btnExcluirItem.Click;
end;

procedure TFrmManCotacao.FormShow(Sender: TObject);
begin
  inherited;
  try
    // Abrir layout Grade Salva
    if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
      cxgrdbtblvwItens.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
    //    .......................................................................................................................
    UClassCotacao.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManCotacao.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
begin
  if (DMCotacao.fdqryTB_COTACAOCOT_DT_ABERTURA.AsDateTime = 0) then
  begin
    mensagem := ' O campo obrigatório DATA ABERTURA está em branco! - VERIFIQUE';
    dbedtCOT_DT_ABERTURA.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMCotacao.fdqryTB_COTACAOCOT_HORA_ABERTURA.AsDateTime = 0) then
  begin
    mensagem := ' O campo obrigatório HORA ABERTURA está em branco! - VERIFIQUE';
    dbedtCOT_HORA_ABERTURA.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMCotacao.fdqryTB_COTACAOCOT_DT_ENCERRAMENTO.AsDateTime = 0) then
  begin
    mensagem := ' O campo obrigatório DATA ENCERRAMENTO está em branco! - VERIFIQUE';
    dbedtCOT_DT_ENCERRAMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMCotacao.fdqryTB_COTACAOCOT_HORA_ENCERRAMENTO.AsDateTime = 0) then
  begin
    mensagem := ' O campo obrigatório HORA ENCERRAMENTO está em branco! - VERIFIQUE';
    dbedtCOT_HORA_ENCERRAMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  if (pSituacao = 'GRAVAR') then
  begin
    if not(DMCotacao.fdqryLISTA_COTACAO_ITEM.RecordCount > 0) then
    begin
      mensagem := 'Cotação deve possuir itens - VERIFIQUE';
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

procedure TFrmManCotacao.btnItensClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'ITENS')))   then
      raise Exception.Create(mensagem);
    //Abro a tela de lancamento de itens
    AjustarControlesTela('ITENS');
    // Para Garantir gravação dos dados da capa da Nota fiscal
    if (DMCotacao.fdqryTB_COTACAO.State in [dsEdit, dsInsert]) then
      DMCotacao.fdqryTB_COTACAO.Post;
    if (DMCotacao.fdtrnsCotacao.Active) then
      DMCotacao.fdtrnsCotacao.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMCotacao.fdqryTB_COTACAO.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
