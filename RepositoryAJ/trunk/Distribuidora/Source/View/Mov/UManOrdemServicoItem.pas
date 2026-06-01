unit UManOrdemServicoItem;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer, cxEdit,
  Vcl.StdCtrls,
  JvDBCombobox, cxDBEdit, JvDBControls,
  cxTextEdit, Vcl.Mask, Vcl.Buttons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxMemo, JvExStdCtrls, JvCombobox, cxCurrencyEdit,
  JvBaseEdits, JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons, cxPC, dxBarBuiltInMenu;

type
  TFrmManOrdemServicoItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label19: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label12: TLabel;
    Label23: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtOSI_SEQUENCIA: TcxDBTextEdit;
    dbedtOSI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtOSI_QUANTIDADE: TJvDBCalcEdit;
    dbedtOSI_UNIDADE: TcxDBTextEdit;
    dbedtOSI_VALOR_UNITARIO: TJvDBCalcEdit;
    dbedtOSI_DESCRICAO: TcxDBTextEdit;
    dbcbbOSI_TIPO_PRODUTO: TJvDBComboBox;
    Label9: TLabel;
    dbedtOSI_COMISSAO_PERC: TJvDBCalcEdit;
    btnAlterarTecnico: TSpeedButton;
    btnIncluirTecnico: TSpeedButton;
    lbl10: TLabel;
    lbl11: TLabel;
    dbedtOSI_TECNICO: TJvDBComboEdit;
    grpObservacao: TGroupBox;
    dbmmoOSI_OBSERVACAO: TcxDBMemo;
    edtNomeTecnico: TcxTextEdit;
    Label6: TLabel;
    Label7: TLabel;
    btnAlterarTipoServ: TSpeedButton;
    btnIncluirtipoServ: TSpeedButton;
    dbedtOSI_TIPO_SERVICO: TJvDBComboEdit;
    edtDescricaoTipoServico: TcxTextEdit;
    Label8: TLabel;
    Label10: TLabel;
    btnAlterarPeca: TSpeedButton;
    btnIncluirPeca: TSpeedButton;
    dbedtOSI_PECA_CLIENTE: TJvDBComboEdit;
    edtDescricaoPeca: TcxTextEdit;
    grpTotais: TGroupBox;
    lbl13: TLabel;
    lbl8: TLabel;
    lbl12: TLabel;
    lbl16: TLabel;
    lbl20: TLabel;
    dbedtOSI_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtOSI_VALOR_SUB_TOTAL: TcxDBCurrencyEdit;
    dbedtOSI_COMISSAO_VALOR: TcxDBCurrencyEdit;
    dbedtOSI_VALOR_ACRESCIMO: TJvDBCalcEdit;
    dbedtOSI_VALOR_DESCONTO: TJvDBCalcEdit;
    lbl22: TLabel;
    dbedtOSI_COMISSAO_VEND: TJvDBCalcEdit;
    cxdbcrncydtOSI_COMISSAO_VALOR_VEND: TcxDBCurrencyEdit;
    lbl1: TLabel;
    Label11: TLabel;
    dbcbbOSI_SETOR_MOV: TcxDBLookupComboBox;
    btnIncluirSetor: TSpeedButton;
    btnEditarSetor: TSpeedButton;
    Label13: TLabel;
    dbedtOSI_MEDIDAS_SETOR: TcxDBTextEdit;
    btnEditarMedidas: TSpeedButton;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedtOSI_PRODUTOExit(Sender: TObject);
    procedure dbedtOSI_PRODUTOButtonClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure dbedtOSI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtOSI_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtOSI_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtOSI_VALOR_ACRESCIMOExit(Sender: TObject);
    procedure dbedtOSI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbmmoOSI_OBSERVACAOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtOSI_PECA_CLIENTEExit(Sender: TObject);
    procedure dbedtOSI_TIPO_SERVICOExit(Sender: TObject);
    procedure dbedtOSI_TECNICOExit(Sender: TObject);
    procedure dbedtOSI_PECA_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtOSI_PECA_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtOSI_TIPO_SERVICOButtonClick(Sender: TObject);
    procedure dbedtOSI_TIPO_SERVICOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtOSI_TECNICOButtonClick(Sender: TObject);
    procedure dbedtOSI_TECNICOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirTecnicoClick(Sender: TObject);
    procedure btnAlterarTecnicoClick(Sender: TObject);
    procedure btnAlterarTipoServClick(Sender: TObject);
    procedure btnIncluirPecaClick(Sender: TObject);
    procedure btnAlterarPecaClick(Sender: TObject);
    procedure btnIncluirtipoServClick(Sender: TObject);
    procedure btnIncluirVendedorClick(Sender: TObject);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure dbedtOSI_COMISSAO_PERCExit(Sender: TObject);
    procedure dbedtOSI_COMISSAO_VENDExit(Sender: TObject);
    procedure btnIncluirSetorClick(Sender: TObject);
    procedure btnEditarSetorClick(Sender: TObject);
    procedure btnEditarMedidasClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto();
    procedure CarregarDadosPeca();
    procedure CarregarDadosTipoServico();
    procedure CarregarDadosTecnico();
    procedure AjustarcontrolesTela(pSituacao: string);
    var
      vTipoProduto: string;
      vValorUnitario: Currency;
  public
    { Public declarations }
  end;

var
  FrmManOrdemServicoItem: TFrmManOrdemServicoItem;

implementation

{$R *.dfm}

uses UDMOrdemServico, UClassOrdemServico, UClassGlobal, UClassProduto,
  UntPesquisar, UManProduto, UClassTecnico, UDMProduto, UFrmPesquisarProduto,
  UClassPecaCliente, UClassTipoServico, UDMPecaCliente, UDMTipoServico,
  UDMTecnico, UManTecnico, UManTipoServico, UManPecaCliente, UClassVendedor,
  UDMVendedor, UManVendedor, UDMSetorMov, UManSetorMov;

{ TFrmManOrdemServicoItem }

procedure TFrmManOrdemServicoItem.AjustarcontrolesTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  //lblLimpa.Visible := ((Acao = 'I') and (DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR.AsString = 'S'));

  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;

    if (Acao = 'I') then
      dbedtOSI_PRODUTO.SetFocus;

    dbedtOSI_PRODUTO.Enabled := (Acao <> 'A');

    if (Acao = 'A') then
      dbedtOSI_DESCRICAO.SetFocus;

    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TECNICO.AsString = EmptyStr) then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TECNICO.AsString := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TECNICO.AsString;
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_PERC.AsCurrency := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_COMISSAO_TECNICO.AsCurrency;
    end;

    if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_CALCULA_COMISSAO.AsString <> 'N') and not(DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_VEND.AsCurrency > 0) then
    begin
      if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VENDEDOR.AsString = EmptyStr) then
         DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_VEND.AsCurrency := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_COMISSAO_VENDEDOR.AsCurrency;
    end;

    CarregarDadosProduto;
    CarregarDadosTipoServico;
    CarregarDadosPeca;
    CarregarDadosTecnico;
    AjustarcontrolesTela('ALTERACAO');

  end
  else
  if (pSituacao = 'ALTERACAO') then
  begin
//    dbedtOSI_PRODUTO.Enabled       := not(DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE.AsInteger > 0);
    dbedtOSI_COMISSAO_PERC.Enabled := (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_CALCULA_COMISSAO.AsString <> 'N');
    dbedtOSI_COMISSAO_VEND.Enabled := (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_CALCULA_COMISSAO.AsString <> 'N');

    if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_STATUS.AsString = 'F') then
    begin
      dbedtOSI_PRODUTO.Enabled := False;
      dbedtOSI_TIPO_SERVICO.Enabled := False;
      dbedtOSI_QUANTIDADE.Enabled := False;
      dbedtOSI_VALOR_UNITARIO.Enabled := False;
    end;
  end;
end;

procedure TFrmManOrdemServicoItem.btnAlterarPecaClick(Sender: TObject);
var
  vAberturaPeca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE.AsInteger > 0))then
      Exit;
    vAberturaPeca.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE.AsInteger;
    try
      FrmManPecaCliente := TFrmManPecaCliente.Create(Self, 'A', vAberturaPeca);
      FrmManPecaCliente.ShowModal;
    finally
      FrmManPecaCliente.Release;
    end;
  finally
    if (dbedtOSI_PECA_CLIENTE.Enabled) then
      dbedtOSI_PECA_CLIENTE.SetFocus
    else
      dbedtOSI_DESCRICAO.SetFocus;
  end;

end;

procedure TFrmManOrdemServicoItem.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtOSI_PRODUTO.Enabled) then
      dbedtOSI_PRODUTO.SetFocus
    else
      dbedtOSI_DESCRICAO.SetFocus;
  end;
end;

procedure TFrmManOrdemServicoItem.btnAlterarTecnicoClick(Sender: TObject);
var
  vAberturaTecnico: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TECNICO.AsInteger > 0))then
      Exit;
    vAberturaTecnico.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TECNICO.AsInteger;
    try
      FrmManTecnico := TFrmManTecnico.Create(Self, 'A', vAberturaTecnico);
      FrmManTecnico.ShowModal;
    finally
      FrmManTecnico.Release;
    end;
  finally
    if (dbedtOSI_TECNICO.Enabled) then
      dbedtOSI_TECNICO.SetFocus;
  end;
end;

procedure TFrmManOrdemServicoItem.btnAlterarTipoServClick(Sender: TObject);
var
  vAberturaTipoServ: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO.AsInteger > 0))then
      Exit;
    vAberturaTipoServ.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO.AsInteger;
    try
      FrmManTipoServico := TFrmManTipoServico.Create(Self, 'A', vAberturaTipoServ);
      FrmManTipoServico.ShowModal;
    finally
      FrmManTipoServico.Release;
    end;
  finally
    if (dbedtOSI_TIPO_SERVICO.Enabled) then
      dbedtOSI_TIPO_SERVICO.SetFocus;
  end;
end;

procedure TFrmManOrdemServicoItem.btnAlterarVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VENDEDOR.AsInteger > 0))then
      Exit;
    vAberturaVendedor.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VENDEDOR.AsInteger;
    try
      FrmManVendedor := TFrmManVendedor.Create(Self, 'A', vAberturaVendedor);
      FrmManVendedor.ShowModal;
    finally
      FrmManVendedor.Release;
    end;
  finally
  end;
end;

procedure TFrmManOrdemServicoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item Ordem de Serviço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassOrdemServico.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Item da Ordem de Serviço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassOrdemServico.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoItem.btnEditarMedidasClick(Sender: TObject);
begin
  inherited;
  UClassOrdemServico.AlterarMedidasSetor(DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_SETOR_MOV.AsInteger,
                                         Trim(dbedtOSI_MEDIDAS_SETOR.Text));
  MessageDlg('Medidas alteradas com sucesso.', mtInformation, [mbOK], 0);
end;

procedure TFrmManOrdemServicoItem.btnEditarSetorClick(Sender: TObject);
var
  vAberturaSetor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_SETOR_MOV.AsInteger > 0))then
      Exit;
    vAberturaSetor.pInteger01 := DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_SETOR_MOV.AsInteger;
    try
      frmManSetorMov := TfrmManSetorMov.Create(Self, 'A', vAberturaSetor);
      frmManSetorMov.ShowModal;
    finally
      frmManSetorMov.Release;
      DMSetorMov.fdqryLISTA_SETOR_MOV.Refresh;
    end;
  finally
    if (dbcbbOSI_SETOR_MOV.Enabled) then
      dbcbbOSI_SETOR_MOV.SetFocus;
  end;
end;

procedure TFrmManOrdemServicoItem.btnIncluirPecaClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := 0;
  vAberturaProduto.pInteger02 := DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger;
  vAberturaProduto.pInteger03 := DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger;
  try
    FrmManPecaCliente := TFrmManPecaCliente.Create(Self, 'I', vAberturaProduto);
    FrmManPecaCliente.ShowModal;
  finally
    FrmManPecaCliente.Release;
  end;
end;

procedure TFrmManOrdemServicoItem.btnIncluirProdutoClick(Sender: TObject);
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

procedure TFrmManOrdemServicoItem.btnIncluirSetorClick(Sender: TObject);
var
  vAberturaSetor: TParametro;
begin
  inherited;
  vAberturaSetor.pInteger01 := 0;
  try
    frmManSetorMov := TfrmManSetorMov.Create(Self, 'I', vAberturaSetor);
    frmManSetorMov.ShowModal;
  finally
    frmManSetorMov.Release;
    DMSetorMov.fdqryLISTA_SETOR_MOV.Refresh;
  end;
end;

procedure TFrmManOrdemServicoItem.btnIncluirTecnicoClick(Sender: TObject);
var
  vAberturaTecnico: TParametro;
begin
  inherited;
  vAberturaTecnico.pInteger01 := 0;
  try
    FrmManTecnico := TFrmManTecnico.Create(Self, 'I', vAberturaTecnico);
    FrmManTecnico.ShowModal;
  finally
    FrmManTecnico.Release;
  end;
end;

procedure TFrmManOrdemServicoItem.btnIncluirtipoServClick(Sender: TObject);
var
  vAberturaTipoServico: TParametro;
begin
  inherited;
  vAberturaTipoServico.pInteger01 := 0;
  try
    FrmManTipoServico := TFrmManTipoServico.Create(Self, 'I', vAberturaTipoServico);
    FrmManTipoServico.ShowModal;
  finally
    FrmManTipoServico.Release;
  end;
end;

procedure TFrmManOrdemServicoItem.btnIncluirVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  vAberturaVendedor.pInteger01 := 0;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'I', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
  end;
end;

procedure TFrmManOrdemServicoItem.CarregarDadosPeca;
var
  vPeca: TPecaCliente;
begin
  edtDescricaoPeca.Clear;
  if (dbedtOSI_PECA_CLIENTE.Text = EmptyStr) then
    Exit;
  vPeca := UClassPecaCliente.RetornarDadosPeca(DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE.AsInteger);
  try
    if ((Acao = 'I') or (Acao = 'A')) and (DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString <> 'F') then
    begin
      if (vPeca.PcaID = 0) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE.Clear;
        dbedtOSI_PECA_CLIENTE.SetFocus;
        raise Exception.Create('Peça informada não cadastrado');
      end;
      if not(vPeca.PcaCliente = DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE.Clear;
        dbedtOSI_PECA_CLIENTE.SetFocus;
        raise Exception.Create('Peça informada não pertence ao Cliente da O.S - VERIFIQUE');
      end;
      if not(vPeca.PcaProduto = DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE.Clear;
        dbedtOSI_PECA_CLIENTE.SetFocus;
        raise Exception.Create('Peça não confere com Produto informado - VERIFIQUE');
      end;
      if (vPeca.PcaStatus = 'I') then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE.Clear;
        edtDescricaoPeca.Clear;
        dbedtOSI_PECA_CLIENTE.SetFocus;
        raise Exception.Create('Peça INATIVA não pode ser informada na Ordem de Serviço.');
      end;
    end;
    edtDescricaoPeca.Text := vPeca.PcaDescricao;
  finally
    FreeAndNil(vPeca);
  end;
end;

procedure TFrmManOrdemServicoItem.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (dbedtOSI_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger);
  try
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.Clear;
        dbedtOSI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não cadastrado');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtOSI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Ordem de Serviço.');
      end;
      vTipoProduto := vProduto.PrdTipoProduto;
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_DESCRICAO.AsString := vProduto.PrdDescricao;
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_PRODUTO.AsString := vProduto.PrdTipoProduto;
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_UNIDADE.AsString   := vProduto.PrdUNVenda;
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_CALCULA_COMISSAO.AsString := vProduto.PrdCalculaComissao;
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_UNITARIO.AsCurrency := UClassProduto.RetornarValorUnitario(DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger,
                                                                                                                    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger,
                                                                                                                    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO.AsInteger,
                                                                                                                    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_EMISSAO.AsDateTime,
                                                                                                                    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_QUANTIDADE.AsCurrency);

      if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_CALCULA_COMISSAO.AsString <> 'N') then
      begin
        if (vProduto.PrdPercentualComissao > 0) then
          DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_PERC.AsCurrency := vProduto.PrdPercentualComissao
        else
        if (DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TECNICO.AsInteger > 0) then
          DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_PERC.AsCurrency := UClassTecnico.RetornarDadosTecnico(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_TECNICO.AsInteger).TecComissaoPerc
      end
      else
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_PERC.AsCurrency := 0;
      UClassOrdemServico.CalcularOrdemServicoItem(Acao);
    end;
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManOrdemServicoItem.CarregarDadosTecnico;
var
  vTecnico: TTecnico;
begin
  edtNomeTecnico.Clear;
  if (dbedtOSI_TECNICO.Text = EmptyStr) then
    Exit;
  vTecnico := UClassTecnico.RetornarDadosTecnico(DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TECNICO.AsInteger);
  try
    if ((Acao = 'I') or (Acao = 'A')) and (DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString <> 'F') then
    begin
      if (vTecnico.TecId = 0) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TECNICO.Clear;
        dbedtOSI_TECNICO.SetFocus;
        raise Exception.Create('Técnico informado não cadastrado');
      end;
      if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_CALCULA_COMISSAO.AsString <> 'N') and not(DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_PERC.AsCurrency > 0) then
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_PERC.AsCurrency := vTecnico.TecComissaoPerc;
    end;
    edtNomeTecnico.Text := vTecnico.TeclNome;
    UClassOrdemServico.CalcularOrdemServicoItem(Acao);
  finally
    FreeAndNil(vTecnico);
  end;
end;

procedure TFrmManOrdemServicoItem.CarregarDadosTipoServico;
var
  vTipoServico: TTipoServico;
begin
  edtDescricaoTipoServico.Clear;
  if (dbedtOSI_TIPO_SERVICO.Text = EmptyStr) then
    Exit;
  vTipoServico := UClassTipoServico.RetornaDadosTipoServico(DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO.AsInteger);
  try
    if ((Acao = 'I') or (Acao = 'A')) and (DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString <> 'F') then
    begin
      if (vTipoServico.TpsID = 0) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO.Clear;
        dbedtOSI_TIPO_SERVICO.SetFocus;
        raise Exception.Create('Tipo Serviço informado não cadastrado');
      end;
      UClassOrdemServico.CalcularOrdemServicoItem(Acao);
      if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO.AsInteger > 0) then
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_PRODUTO.AsString := 'S'
      else
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_PRODUTO.AsString := vTipoProduto;
      AjustarcontrolesTela('ALTERACAO');
    end;
    edtDescricaoTipoServico.Text := vTipoServico.TpsDescricao;
  finally
    FreeAndNil(vTipoServico);
  end;
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_COMISSAO_PERCExit(Sender: TObject);
begin
  inherited;
  UClassOrdemServico.CalcularOrdemServicoItem(Acao);
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_COMISSAO_VENDExit(Sender: TObject);
begin
  inherited;
  UClassOrdemServico.CalcularOrdemServicoItem(Acao);
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_PECA_CLIENTEButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassPecaCliente.RetornarQueryPesquisa(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger, DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger), 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Peças dos Cliente';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE.AsInteger := DMPecaCliente.fdqryPESQUISAR_PECA_CLIENTEPCA_ID.AsInteger;
      CarregarDadosPeca;
    end;
  finally
    FrmPesquisar.Release;
    UClassPecaCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_PECA_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPeca;
    AjustarcontrolesTela('ALTERACAO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_PECA_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtOSI_PECA_CLIENTE.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtOSI_PECA_CLIENTEButtonClick(Sender);
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.Caption := FrmPesquisarProdutos.Caption + ' / Serviços';
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtOSI_PRODUTO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_PRODUTOExit(Sender: TObject);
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

procedure TFrmManOrdemServicoItem.dbedtOSI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtOSI_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtOSI_PRODUTOButtonClick(Sender);
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_QUANTIDADEExit(Sender: TObject);
var
  vNovoUnitario: Currency;
begin
  inherited;
  try
    if (Acao = 'I') then
      vNovoUnitario := 0;
      vNovoUnitario := UClassProduto.RetornarValorUnitario(DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger,
                                                                                                                    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger,
                                                                                                                    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO.AsInteger,
                                                                                                                    DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_EMISSAO.AsDateTime,
                                                                                                                    dbedtOSI_QUANTIDADE.Value);
    if (vNovoUnitario > 0) then
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_UNITARIO.AsCurrency := vNovoUnitario;

    UClassOrdemServico.CalcularOrdemServicoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_TECNICOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTecnico.RetornaQueryPesquisa(), 790, 600);
  FrmPesquisar.Caption := Self.Caption + 'Técnico';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TECNICO.AsInteger := DMTecnico.fdqryPESQUISA_TECNICOTEC_ID.AsInteger;
      CarregarDadosTecnico;
    end;
  finally
    FrmPesquisar.Release;
    UClassTecnico.FecharQueryPesquisa;
  end;
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_TECNICOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTecnico;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_TECNICOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtOSI_TECNICO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtOSI_TECNICOButtonClick(Sender);
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_TIPO_SERVICOButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTipoServico.RetornarQueryPesquisa(), 740, 600);
  FrmPesquisar.Caption := Self.Caption + 'Tipo Serviço';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO.AsInteger := DMTipoServico.fdqryPESQUISA_TIPO_SERVICOTPS_ID.AsInteger;
      CarregarDadosTipoServico;
      dbedtOSI_TIPO_SERVICOExit(Sender);
      dbedtOSI_PECA_CLIENTE.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassTipoServico.FecharQueryPesquisa;
  end;
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_TIPO_SERVICOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTipoServico;
    //Altero preço de venda do produto mediante tabela dos serviços
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_UNITARIO.AsCurrency := UClassProduto.RetornarValorUnitario(DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO.AsInteger,
                                                                                                                  DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_CLIENTE.AsInteger,
                                                                                                                  DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO.AsInteger,
                                                                                                                  DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_DT_EMISSAO.AsDateTime,
                                                                                                                  DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_QUANTIDADE.AsCurrency);

    //Altero valor comissão vendedor mediante tabela dos serviços
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_VEND.AsCurrency := UClassVendedor.RetornarValorComissaoVendedor(DMOrdemServico.fdqryTB_ORDEM_SERVICOOS_VENDEDOR.AsInteger,
                                                                                                                          DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO.AsInteger);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_TIPO_SERVICOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtOSI_TIPO_SERVICO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtOSI_TIPO_SERVICOButtonClick(Sender);
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_VALOR_ACRESCIMOExit(Sender: TObject);
begin
  inherited;
  UClassOrdemServico.CalcularOrdemServicoItem(Acao);
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_VALOR_DESCONTOExit(Sender: TObject);
begin
  inherited;
  UClassOrdemServico.CalcularOrdemServicoItem(Acao);
end;

procedure TFrmManOrdemServicoItem.dbedtOSI_VALOR_UNITARIOExit(Sender: TObject);
begin
  inherited;
  UClassOrdemServico.CalcularOrdemServicoItem(Acao);
end;

procedure TFrmManOrdemServicoItem.dbmmoOSI_OBSERVACAOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManOrdemServicoItem.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR.AsString = 'S') and (Acao = 'I')) then
  begin
    if (Key = VK_F9) then
    begin
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_SETOR_MOV.Clear;
      DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_MEDIDAS_SETOR.Clear;
    end;
  end;
end;

procedure TFrmManOrdemServicoItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemServico.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_SEQUENCIA.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManOrdemServicoItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', dbedtOSI_PRODUTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOSI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO DO ITEM', dbedtOSI_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOSI_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'UNIDADE DE MEDIDA', dbedtOSI_UNIDADE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOSI_UNIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOSI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_UNITARIO.AsFloat <= 0) then
  begin
    mensagem := 'VALOR UNITÁRIO não pode pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOSI_VALOR_UNITARIO.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMOrdemServico.fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_TOTAL.AsFloat <= 0) then
  begin
    mensagem := 'VALOR TOTAL não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
