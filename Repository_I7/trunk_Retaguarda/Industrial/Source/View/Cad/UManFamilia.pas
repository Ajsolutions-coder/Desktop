unit UManFamilia;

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
  cxTextEdit, cxDBEdit, UDMFamilia, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, UClassFamilia, UClassGlobal, UManFamiliaItem;

type
  TFrmManFamilia = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtFAM_ID: TcxDBTextEdit;
    dbedtFAM_DESCRICAO: TcxDBTextEdit;
    grpProdutos: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnVisualizarItem: TBitBtn;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    cxgrdCadastroDBTableView1FAMI_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FAMI_AJUSTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AbrirManutencao(pAcao: string);
  public
    { Public declarations }
  end;

var
  FrmManFamilia: TFrmManFamilia;

implementation

{$R *.dfm}

procedure TFrmManFamilia.AbrirManutencao(pAcao: string);
var
  vAberturaItem: TParametro;
begin
  if (DMFamilia.fdqryLISTA_FAMILIA_ITEM.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMFamilia.fdqryTB_FAMILIAFAM_ID.AsInteger;
    vAberturaItem.pInteger02 := DMFamilia.fdqryLISTA_FAMILIA_ITEMFAMI_SEQUENCIA.AsInteger;
    FrmManFamiliaItem := TFrmManFamiliaItem.Create(Self, pAcao, vAberturaItem);
    FrmManFamiliaItem.ShowModal;
  finally
    FrmManFamiliaItem.Release;
  end;
  DMFamilia.fdqryLISTA_FAMILIA_ITEM.Refresh;
end;

procedure TFrmManFamilia.AjustarControleTela;
begin
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := True;
  pnlCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');
  btnIncluirItem.Visible := (Acao = 'I') or (Acao = 'A');
  btnAlterarItem.Visible := (Acao = 'I') or (Acao = 'A');
  btnExcluirItem.Visible := (Acao = 'I') or (Acao = 'A');

  if ((Acao = 'I') or (Acao = 'A')) then
    dbedtFAM_DESCRICAO.SetFocus;
end;

procedure TFrmManFamilia.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao('A');
end;

procedure TFrmManFamilia.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Família?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassFamilia.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFamilia.fdqryTB_FAMILIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFamilia.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Família?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFamilia.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFamilia.fdqryTB_FAMILIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFamilia.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao('E');
end;

procedure TFrmManFamilia.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao('I');
end;

procedure TFrmManFamilia.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao('V');
end;

procedure TFrmManFamilia.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Enabled) and (btnIncluirItem.Visible)  then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled) and (btnAlterarItem.Visible) then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) and (btnVisualizarItem.Visible) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) and (btnExcluirItem.Visible)  then
      btnExcluirItem.Click
  end;
end;

procedure TFrmManFamilia.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Familia';
  inherited;
  try
    UClassFamilia.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFamilia.fdqryTB_FAMILIA), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TFrmManFamilia.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtFAM_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFAM_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
