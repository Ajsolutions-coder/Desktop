unit UManCupomFiscal;

interface

uses
  System.Classes, Vcl.Dialogs, System.SysUtils, System.Variants,
  Vcl.Controls, Vcl.Forms, UManPadrao, Winapi.Windows,
  Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  JvDBControls, cxDBEdit,
  JvDBCombobox,
  Data.DB,
  cxGridLevel,
  cxGridDBTableView, cxGrid,
  cxDBLookupComboBox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, cxDBData, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxCurrencyEdit, JvBaseEdits,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxMaskEdit, cxSpinEdit,
  cxTimeEdit, cxTextEdit, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask,
  JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxImageComboBox, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray;

type
  TFrmManCupomFiscal = class(TFrmManPadrao)
    pnlDadosCupom: TPanel;
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl7: TLabel;
    lbl3: TLabel;
    lbl6: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    dbcbbCFI_SITUACAO: TJvDBComboBox;
    dbedtCFI_ID: TcxDBTextEdit;
    dbedtCFI_CLIENTE: TcxDBTextEdit;
    dbedtCFI_COO: TcxDBTextEdit;
    dbedtCFI_VENDEDOR: TcxDBTextEdit;
    dbedtCFI_DESCONTO_TOTAL: TJvDBCalcEdit;
    dbedtCFI_ACRESCIMO_TOTAL: TJvDBCalcEdit;
    dbedtCFI_VALOR_TOTAL: TJvDBCalcEdit;
    edtNomeVendedor: TcxTextEdit;
    edtNomeCliente: TcxTextEdit;
    dbedtCFI_SUB_TOTAL: TJvDBCalcEdit;
    edtNumeroSerie: TcxTextEdit;
    dbedtCFI_DT_LANCAMENTO: TcxDBTextEdit;
    grp1: TGroupBox;
    pnlCupomItens: TPanel;
    grp2: TGroupBox;
    pnlControlesItens: TPanel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    cxGrid1: TcxGrid;
    cxgrdFormaPgto: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxgrdFormaPgtoECFF_DESCRICAO: TcxGridDBColumn;
    cxgrdFormaPgtoCFIP_VALOR: TcxGridDBColumn;
    cxgrdItensCupom: TcxGrid;
    cxgrd1: TcxGridDBTableView;
    cxgrdGridDBTableView1CFII_SITUACAO: TcxGridDBColumn;
    cxgrdGridDBTableView1CFII_PRODUTO_DIGITADO: TcxGridDBColumn;
    cxgrdGridDBTableView1CFII_SEQUENCIAL: TcxGridDBColumn;
    cxgrdGridDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdGridDBTableView1CFII_UNIDADE: TcxGridDBColumn;
    cxgrdGridDBTableView1CFII_QUANTIDADE: TcxGridDBColumn;
    cxgrdGridDBTableView1CFII_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdGridDBTableView1CFII_DESCONTO_ITEM: TcxGridDBColumn;
    cxgrdGridDBTableView1CFII_ACRESCIMO_ITEM: TcxGridDBColumn;
    cxgrdGridDBTableView1CFII_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdGridDBTableView1CFII_TRIBUTACAO: TcxGridDBColumn;
    cxgrd2: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencaoItem();
    procedure AjustarControlesTela(situacao : string);
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure CarregarDadosVendedor();
    procedure CarregarDadosCliente();
    procedure CarregarDadosECF();

  public
    { Public declarations }
  end;

var
  FrmManCupomFiscal: TFrmManCupomFiscal;
  vAcaoItem : string;

implementation

{$R *.dfm}

uses UClassGlobal, UDMCupomFiscal, UManCupomFiscalItem, UClassCupomFiscal,
  UDMBase, UClassCliente, UClassVendedor, UClassECF;



procedure TFrmManCupomFiscal.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
    vAberturaItem.pInteger02 := DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEMCFII_SEQUENCIAL.AsInteger;
    frmManCupomFiscalItem := TfrmManCupomFiscalItem.Create(Self, vAcaoItem, vAberturaItem);
    frmManCupomFiscalItem.ShowModal;
  finally
    frmManCupomFiscalItem.Release;
  end;
  UClassCupomFiscal.AtualizarQueryListaItens(ParametroAbertura);

  if (vAcaoItem = 'I') then
    DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.Last;

  cxgrdItensCupom.SetFocus;
end;

procedure TFrmManCupomFiscal.AjustarControlesTela(situacao: string);
begin
  // Itens
  pnlDados.Enabled := True;
  //btnVisualizarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  CarregarDadosCliente;
  CarregarDadosVendedor;
  CarregarDadosECF;
end;

procedure TFrmManCupomFiscal.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
//  AbrirFormularioManutencaoItem;
end;

procedure TFrmManCupomFiscal.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Cupom Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassCupomFiscal.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCupomFiscal.fdqryTB_CUPOM_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCupomFiscal.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR'))) then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCupomFiscal.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCupomFiscal.fdqryTB_CUPOM_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCupomFiscal.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManCupomFiscal.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManCupomFiscal.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManCupomFiscal.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (DMCupomFiscal.fdqryLISTA_CUPOM_FISCALCFI_CLIENTE.AsString = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(DMCupomFiscal.fdqryLISTA_CUPOM_FISCALCFI_CLIENTE.AsInteger);
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManCupomFiscal.CarregarDadosECF;
var
  vECF: TECF;
begin
  if (DMCupomFiscal.fdqryLISTA_CUPOM_FISCALCFI_ECF.AsString = EmptyStr) then
  begin
    edtNumeroSerie.Clear;
    Exit;
  end;
  vECF := UClassECF.RetornarDadosECF(DMCupomFiscal.fdqryLISTA_CUPOM_FISCALCFI_ECF.AsInteger);
  try
    edtNumeroSerie.Text  := vECF.ECFNumeroSerie;
  finally
    FreeAndNil(vECF);
  end;
end;

procedure TFrmManCupomFiscal.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (DMCupomFiscal.fdqryLISTA_CUPOM_FISCALCFI_VENDEDOR.AsString = EmptyStr) then
  begin
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(DMCupomFiscal.fdqryLISTA_CUPOM_FISCALCFI_VENDEDOR.AsInteger);
  try
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmManCupomFiscal.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
//  FreeAndNil(vNaturezaOperacao);
//  FreeAndNil(vFormaPagto);
//  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
//    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManCupomFiscal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) and (btnIncluirItem.Enabled) then
    btnIncluirItem.Click
  else
  if (Key = VK_F3) and (btnAlterarItem.Enabled)then
    btnAlterarItem.Click
  else
  if (Key = VK_F4) and (btnVisualizarItem.Enabled) then
    btnVisualizarItem.Click
  else
  if (Key = VK_F10) and (btnExcluirItem.Enabled) then
    btnExcluirItem.Click
end;

procedure TFrmManCupomFiscal.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCupomFiscal.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCupomFiscal.fdqryTB_CUPOM_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManCupomFiscal.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if (pSituacao = 'GRAVAR') or (pSituacao = 'FINANCEIRO') then
  begin
    if (DMCupomFiscal.fdqryLISTA_CUPOM_FISCAL_ITEM.RecordCount = 0) then
    begin
      mensagem := 'Não há itens lançados no Cupom Fiscal - VERIFIQUE';
      AjustarControlesTela('ITENS');
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;
end.
