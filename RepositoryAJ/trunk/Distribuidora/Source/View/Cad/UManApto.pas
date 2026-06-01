unit UManApto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxTextEdit, cxDBEdit, Vcl.StdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxMemo, JvBaseEdits,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxCheckBox, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmManApto = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtAP_DESCRICAO: TcxDBTextEdit;
    lbl4: TLabel;
    dbedtAP_TIPO_AP: TJvDBComboEdit;
    btnIncluirTipo: TSpeedButton;
    btnExcluirTipo: TSpeedButton;
    edtDescricaoTipo: TcxTextEdit;
    lbl5: TLabel;
    edtAbreviaturaTipo: TcxTextEdit;
    lbl3: TLabel;
    dbedtAP_VALOR_DIARIA: TJvDBCalcEdit;
    lbl6: TLabel;
    dbedtAP_RAMAL: TJvDBCalcEdit;
    lbl7: TLabel;
    dbedtAP_DETALHES: TcxDBMemo;
    lbl8: TLabel;
    dbedtAP_ID: TcxDBTextEdit;
    dbcbbAP_STATUS: TJvDBComboBox;
    lbl12: TLabel;
    chkManutencao: TcxCheckBox;
    dbedtAP_OCUPACAO: TJvDBCalcEdit;
    Label1: TLabel;
    Label2: TLabel;
    dbcbbAP_BLOCO: TcxDBLookupComboBox;
    btnIncluirGrupo: TSpeedButton;
    btnAlterarGrupo: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtAP_TIPO_APButtonClick(Sender: TObject);
    procedure dbedtAP_TIPO_APExit(Sender: TObject);
    procedure btnIncluirTipoClick(Sender: TObject);
    procedure btnExcluirTipoClick(Sender: TObject);
    procedure dbedtAP_TIPO_APKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure chkOpcaoPropertiesChange(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnIncluirGrupoClick(Sender: TObject);
    procedure btnAlterarGrupoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarTabelaTipoApto();

    procedure AbrirFormularioManutencaoTabela();

    var
      vAttStatus: Boolean; // Controlar alteração do status pelo Checkbox de Ativo/Inativo
  public
    { Public declarations }
  end;

var
  frmManApto: TfrmManApto;
  vAcaoTabela: string;

implementation

uses
  UDMApto, UClassGlobal, UClassApto, UntPesquisar, UDMTipoApto, UClassTipoApto, UManTipoApto, UManTabelaPrecoApto, UDMBlocoApto, UManBlocoApto;

{$R *.dfm}

{ TfrmManApto }

procedure TfrmManApto.AbrirFormularioManutencaoTabela;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  try
    vAberturaItem.pInteger01 := DMApto.fdqryTB_APTOAP_ID.AsInteger;
    vAberturaItem.pInteger02 := DMApto.fdqryLISTA_TABELA_APTOTPA_SEQUENCIAL.AsInteger;
    frmManTabelaPrecoApto := TfrmManTabelaPrecoApto.Create(Self, vAcaoTabela, vAberturaItem);
    frmManTabelaPrecoApto.ShowModal;
  finally
    frmManTabelaPrecoApto.Release;
  end;
  DMApto.fdqryLISTA_TABELA_APTO.Refresh();

  if (vAcaoTabela = 'I') then
    DMApto.fdqryLISTA_TABELA_APTO.Last;
end;

procedure TfrmManApto.AjustarControlesTela;
begin
  vAttStatus := False; // Inicia como falso para não mudar status ou indicar como checkbox deve esta ao abrir tela
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');

  CarregarTabelaTipoApto;

  if ((Acao = 'I') or (Acao = 'A')) then
      dbedtAP_ID.SetFocus;

  if (DMApto.fdqryTB_APTOAP_STATUS.AsString = 'O') then
  begin
    chkManutencao.Enabled := False;
    chkManutencao.Checked := False;
  end
  else
  if (DMApto.fdqryTB_APTOAP_STATUS.AsString = 'L') then
  begin
    chkManutencao.Enabled := True;
    chkManutencao.Checked := False;
  end
  else
  if (DMApto.fdqryTB_APTOAP_STATUS.AsString = 'M') then
  begin
    chkManutencao.Enabled := True;
    chkManutencao.Checked := True;
  end;

  vAttStatus := True; // Depois que já alterou o Checkbox de acordo com status muda a variavel para True, apartir de agora atualiza status conforme alteração do checkbox
end;

procedure TfrmManApto.btnAlterarGrupoClick(Sender: TObject);
var
  vAberturaBloco: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMApto.fdqryTB_APTOAP_BLOCO.AsInteger > 0))then
      Exit;
    vAberturaBloco.pInteger01 := DMApto.fdqryTB_APTOAP_BLOCO.AsInteger;
    try
      frmManBlocoApto := TfrmManBlocoApto.Create(Self, 'A', vAberturaBloco);
      frmManBlocoApto.ShowModal;
    finally
      frmManBlocoApto.Release;
      DMBlocoApto.fdqryLISTA_BLOCO_APTO.Refresh;
    end;
  finally
    dbcbbAP_BLOCO.SetFocus;
  end;
end;

procedure TfrmManApto.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoTabela := 'A';
  AbrirFormularioManutencaoTabela;
end;

procedure TfrmManApto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Apartamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;


    UClassApto.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMApto.fdqryTB_APTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManApto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Apartamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassApto.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMApto.fdqryTB_APTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManApto.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoTabela := 'E';
  AbrirFormularioManutencaoTabela;
end;

procedure TfrmManApto.btnExcluirTipoClick(Sender: TObject);
var
  vAberturaTipo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMApto.fdqryTB_APTOAP_TIPO_AP.AsInteger > 0))then
      Exit;
    vAberturaTipo.pInteger01 := DMApto.fdqryTB_APTOAP_TIPO_AP.AsInteger;
    try
      frmManTipoApto := TfrmManTipoApto.Create(Self, 'A', vAberturaTipo);
      frmManTipoApto.ShowModal;
    finally
      frmManTipoApto.Release;
    end;
  finally
    dbedtAP_TIPO_AP.SetFocus;
  end;
end;

procedure TfrmManApto.btnIncluirGrupoClick(Sender: TObject);
var
  vAberturaBloco: TParametro;
begin
  inherited;
  vAberturaBloco.pInteger01 := 0;
  try
    frmManBlocoApto := TfrmManBlocoApto.Create(Self, 'I', vAberturaBloco);
    frmManBlocoApto.ShowModal;
  finally
    frmManBlocoApto.Release;
    DMBlocoApto.fdqryLISTA_BLOCO_APTO.Refresh
  end;
end;

procedure TfrmManApto.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoTabela := 'I';
  AbrirFormularioManutencaoTabela;
end;

procedure TfrmManApto.btnIncluirTipoClick(Sender: TObject);
var
  vAberturaTipo: TParametro;
begin
  inherited;
  vAberturaTipo.pInteger01 := 0;
  try
    frmManTipoApto := TfrmManTipoApto.Create(Self, 'I', vAberturaTipo);
    frmManTipoApto.ShowModal;
  finally
    frmManTipoApto.Release;
  end;
end;

procedure TfrmManApto.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoTabela := 'V';
  AbrirFormularioManutencaoTabela;
end;

procedure TfrmManApto.CarregarTabelaTipoApto;
var
  vTipoApto: TTipoApto;
begin
  edtDescricaoTipo.Clear;
  edtAbreviaturaTipo.Clear;
  if (dbedtAP_TIPO_AP.Text = EmptyStr) then
    Exit;
  vTipoApto := UClassTipoApto.RetornaDadosTipoApto(DMApto.fdqryTB_APTOAP_TIPO_AP.AsInteger);
  if (vTipoApto.PTipoId <> 0)then
  begin
    edtDescricaoTipo.Text := vTipoApto.PTipoDesc;
    edtAbreviaturaTipo.Text := vTipoApto.PTipoAbrev;
  end;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTipoApto.PTipoId = 0) then
    begin
      DMApto.fdqryTB_APTOAP_TIPO_AP.Clear;
      dbedtAP_TIPO_AP.SetFocus;
      raise Exception.Create('Tipo Apartamento informado não existe.');
    end;
  end;
end;

procedure TfrmManApto.chkOpcaoPropertiesChange(Sender: TObject);
begin
  inherited;
  if not(vAttStatus) then
    exit;
  if (DMApto.fdqryTB_APTOAP_STATUS.AsString = 'O') then
  begin
    MessageDlg('Apartamento ocupado. Impossível colocar em Manutenção.', mtWarning, [mbOK], 0);
    Exit;
  end
  else
  if (DMApto.fdqryTB_APTOAP_STATUS.AsString = 'L') then
  begin
    chkManutencao.Checked := True;
    DMApto.fdqryTB_APTOAP_STATUS.AsString := 'M';
    Exit;
  end
  else
  if (DMApto.fdqryTB_APTOAP_STATUS.AsString = 'M') then
  begin
    chkManutencao.Checked := False;
    DMApto.fdqryTB_APTOAP_STATUS.AsString := 'L';
    Exit;
  end;
end;

procedure TfrmManApto.dbedtAP_TIPO_APButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTipoApto.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tipo Apartamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMApto.fdqryTB_APTOAP_TIPO_AP.AsInteger := DMTipoApto.fdqryPESQUISA_TIPO_APTOTAP_ID.AsInteger;
        CarregarTabelaTipoApto;
        dbedtAP_TIPO_AP.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassTipoApto.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManApto.dbedtAP_TIPO_APExit(Sender: TObject);
begin
  inherited;
  try
    CarregarTabelaTipoApto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManApto.dbedtAP_TIPO_APKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtAP_TIPO_AP.text = EmptyStr) then
    dbedtAP_TIPO_APButtonClick(self);
end;

procedure TfrmManApto.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Apto';
  inherited;
  try
    UClassApto.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMApto.fdqryTB_APTO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManApto.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'Nº APTO', dbedtAP_ID.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtAP_ID.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtAP_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtAP_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO APTO', dbedtAP_TIPO_AP.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtAP_TIPO_AP.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'LOTAÇÃO', dbedtAP_OCUPACAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtAP_OCUPACAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
