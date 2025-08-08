unit UManReducaoZ;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvDBControls, Vcl.Mask, JvExMask, JvToolEdit,
  cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, JvBaseEdits, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCurrencyEdit, cxImageComboBox, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter;

type
  TfrmManReducaoZ = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl2: TLabel;
    lbl10: TLabel;
    lbl6: TLabel;
    lbl3: TLabel;
    lbl17: TLabel;
    edtRDZ_ID: TcxDBTextEdit;
    edtRDZ_DATA_MOVIMENTO: TJvDBDateEdit;
    cbbRDZ_ECF: TJvDBComboEdit;
    edtDescricao_ECF: TcxTextEdit;
    Label1: TLabel;
    cbbStatus: TJvComboBox;
    Label2: TLabel;
    cbbModelo: TJvComboBox;
    lbl1: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    edtRDZ_GRANDE_TOTAL: TJvDBCalcEdit;
    lbl7: TLabel;
    lbl8: TLabel;
    edtRDZ_VENDA_BRUTA: TJvDBCalcEdit;
    lbl9: TLabel;
    edtRDZ_ICMS_CANCELAMENTO: TJvDBCalcEdit;
    grpAliquotas: TGroupBox;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    pnlTotais: TPanel;
    lbl15: TLabel;
    cxdbcrncydtFC_VALOR_VENDA: TcxDBCurrencyEdit;
    cxgrdbclmnItensRDZI_ALIQUOTA: TcxGridDBColumn;
    cxgrdbclmnItensRDZI_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensRDZI_TIPO: TcxGridDBColumn;
    btnVisualizarItem: TBitBtn;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    cxgrdbtblvwItensRDZI_ID: TcxGridDBColumn;
    edtNumeroSerie: TcxTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    edtRDZ_ICMS_DESCONTO: TJvDBCalcEdit;
    lbl11: TLabel;
    edtRDZ_VENDA_LIQUIDA: TJvDBCalcEdit;
    dbedtRDZ_COO: TJvDBCalcEdit;
    dbedtRDZ_CRZ: TJvDBCalcEdit;
    dbedtRDZ_COO_INICIAL: TcxDBTextEdit;
    dbedtRDZ_COO_FINAL: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure cbbRDZ_ECFButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cbbRDZ_ECFExit(Sender: TObject);
    procedure cbbRDZ_ECFKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtRDZ_COO_INICIALKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtRDZ_COO_FINALKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosECF;
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AbrirFormularioManutencaoItem();
  public
    { Public declarations }
  end;

var
  frmManReducaoZ: TfrmManReducaoZ;
  vAcaoItem: string;

implementation

{$R *.dfm}

uses UDMReducaoZ, UClassReducaoZ, UClassGlobal, UClassECF, UDMECF, UntPesquisar,
  UManReducaoZItem;

procedure TfrmManReducaoZ.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
begin
  if (DMReducaoZ.fdqryLISTA_REDUCAO_Z_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ID.AsInteger;
    vAberturaItem.pInteger02 := DMReducaoZ.fdqryLISTA_REDUCAO_Z_ITEMRDZI_ID.AsInteger;
    frmManReducaoZItem := TfrmManReducaoZItem.Create(Self, vAcaoItem, vAberturaItem);
    frmManReducaoZItem.ShowModal;
  finally
    frmManReducaoZItem.Release;
  end;
  UClassReducaoZ.AtualizarQueryListaItens(ParametroAbertura);
  if (vAcaoItem = 'I') then
    DMReducaoZ.fdqryLISTA_REDUCAO_Z_ITEM.Last;

  UClassReducaoZ.CalcularValorReducaoZ(Acao);
  cxgrdItens.SetFocus;
end;

procedure TfrmManReducaoZ.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    btnIncluirItem.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R');
    btnAlterarItem.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R');
    btnExcluirItem.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R');
    pgcManutencao.ActivePage := tsDadosPrincipais;

    if (Acao = 'I') then
      cbbRDZ_ECF.SetFocus
    else
    if (Acao = 'A') then
      cxgrdItens.SetFocus
  end
  else
  if (pSituacao = 'ITEM') then
  begin
    grpCabecalho.Enabled   := False;
    cxgrdItens.SetFocus
  end;
  CarregarDadosECF;
end;

procedure TfrmManReducaoZ.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem();
end;

procedure TfrmManReducaoZ.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Redução Z?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassReducaoZ.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMReducaoZ.fdqryTB_REDUCAO_Z), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManReducaoZ.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'R')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Tem certeza que deseja excluir a Redução Z?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Redução Z?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;
    UClassReducaoZ.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMReducaoZ.fdqryTB_REDUCAO_Z), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManReducaoZ.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem();
end;

procedure TfrmManReducaoZ.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem, 'ITEM')))   then
      raise Exception.Create(mensagem);
    vAcaoItem := 'I';
    AbrirFormularioManutencaoItem();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMReducaoZ.fdqryTB_REDUCAO_Z), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManReducaoZ.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem();
end;

procedure TfrmManReducaoZ.CarregarDadosECF;
var
  vECF: TECF;
begin
  if (cbbRDZ_ECF.Text = EmptyStr) then
  begin
    edtDescricao_ECF.Clear;
    Exit;
  end;
  vECF := UClassECF.RetornarDadosECF(DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ECF.AsInteger);
  try
    edtDescricao_ECF.Text := vECF.ECFDescricao;
    edtNumeroSerie.Text   := vECF.ECFNumeroSerie;
    cbbStatus.Text        := vECF.ECFStatus;
    cbbModelo.ItemIndex   := vECF.ECFModelo;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vECF.ECFId = 0) then
      begin
        DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ECF.Clear;
        cbbRDZ_ECF.SetFocus;
        raise Exception.Create('ECF informado não Existe.');
      end;
    end;
  finally
    FreeAndNil(vECF);
  end;
end;

procedure TfrmManReducaoZ.cbbRDZ_ECFButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassECF.RetornaQueryPesquisa, 810, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'ECF';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ECF.AsInteger := DMECF.fdqryPESQUISA_ECFECF_ID.AsInteger;
        CarregarDadosECF;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMReducaoZ.fdqryTB_REDUCAO_Z), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManReducaoZ.cbbRDZ_ECFExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosECF;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManReducaoZ.cbbRDZ_ECFKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (cbbRDZ_ECF.Text = EmptyStr)) then
    cbbRDZ_ECFButtonClick(self);
end;

procedure TfrmManReducaoZ.dbedtRDZ_COO_FINALKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if not (key in ['0'..'9', #8, #27, #32]) then
    key := #0;
end;

procedure TfrmManReducaoZ.dbedtRDZ_COO_INICIALKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if not (key in ['0'..'9', #8, #27, #32]) then
    key := #0;
end;

procedure TfrmManReducaoZ.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F4) and (btnVisualizarItem.Enabled) then
    btnVisualizarItem.Click
  else
  if (Key = VK_F2) and (btnIncluirItem.Enabled) then
    btnIncluirItem.Click
  else
  if (Key = VK_F3) and (btnAlterarItem.Enabled) then
    btnAlterarItem.Click
  else
  if (Key = VK_F10) and (btnExcluirItem.Enabled) then
    btnExcluirItem.Click;
end;

procedure TfrmManReducaoZ.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassReducaoZ.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMReducaoZ.fdqryTB_REDUCAO_ZRDZ_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMReducaoZ.fdqryTB_REDUCAO_Z), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManReducaoZ.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  Result := True;
end;

end.
