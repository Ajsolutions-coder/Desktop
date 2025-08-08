unit UManCascalhoMovimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxTextEdit, cxDBEdit, JvExMask, JvToolEdit, JvDBControls, cxMemo, Data.DB,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxSpinEdit, cxTimeEdit, JvDBLookup, JvDBLookupComboEdit, JvExStdCtrls,
  JvCombobox, JvDBCombobox, JvBaseEdits;

type
  TFrmManCascalhoMovimento = class(TFrmManPadrao)
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBMemo1: TcxDBMemo;
    Label1: TLabel;
    Label2: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label16: TLabel;
    Label15: TLabel;
    Label3: TLabel;
    Panel1: TPanel;
    Label4: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    Label17: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    Label18: TLabel;
    cxDBTextEdit11: TcxDBTextEdit;
    Label19: TLabel;
    cxDBTextEdit12: TcxDBTextEdit;
    lbl17: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    lbl1: TLabel;
    dbedtPEV_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    Label13: TLabel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Label14: TLabel;
    dbedtPEV_OBRA: TJvDBComboEdit;
    edtObra: TcxTextEdit;
    Label20: TLabel;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    Label21: TLabel;
    dbedtPEV_VEICULO: TJvDBComboEdit;
    edtVeiculo: TcxTextEdit;
    JvDBDateEdit1: TJvDBDateEdit;
    lkDestino: TcxDBLookupComboBox;
    cxDBTimeEdit1: TcxDBTimeEdit;
    lkOrigem: TcxDBLookupComboBox;
    dbcbbCLI_STATUS: TJvDBComboBox;
    lkTransportador: TcxDBLookupComboBox;
    edtQtde: TJvDBCalcEdit;
    edtM3: TJvDBCalcEdit;
    pnl1: TPanel;
    edtTotalM3: TJvDBCalcEdit;
    lbl2: TLabel;

    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPEV_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtPEV_CLIENTEExit(Sender: TObject);
    procedure dbedtPEV_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure dbedtPEV_VEICULOButtonClick(Sender: TObject);
    procedure dbedtPEV_VEICULOExit(Sender: TObject);
    procedure dbedtPEV_VEICULOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure dbedtPEV_OBRAButtonClick(Sender: TObject);
    procedure dbedtPEV_OBRAExit(Sender: TObject);
    procedure dbedtPEV_OBRAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtM3Exit(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCliente();
    procedure CarregarDadosVeiculo();
    procedure CarregarDadosObra();
    function ValidarCampos(var mensagem: string): Boolean;

  public
    { Public declarations }
  end;

var
  FrmManCascalhoMovimento: TFrmManCascalhoMovimento;

implementation

{$R *.dfm}

uses UDMCascalhoMovimento, UClassGlobal, UClassCascalhoMovimento,
  UMovCascalhoMovimento, UClassCascalho, UDMCascalho, UDMTransportador,
  UntPesquisar, UClassCliente, UDMCliente, UManCliente, UClassVeiculo,
  UDMVeiculo, UManVeiculo, UClassObras, UDMObras, UManObras;

{ TFrmManCascalhoMovimento }

procedure TFrmManCascalhoMovimento.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  CarregarDadosCliente;
end;

procedure TFrmManCascalhoMovimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Movimentação de Cascalho?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassCascalhoMovimento.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCascalhoMovimento.fdqryTB_CascalhoMovimento), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCascalhoMovimento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda Movimento de Cascalho de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir esta Obra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCascalhoMovimento.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCascalhoMovimento.fdqryTB_CascalhoMovimento), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCascalhoMovimento.btnIncluirClienteClick(Sender: TObject);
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
  end;
end;

procedure TFrmManCascalhoMovimento.CarregarDadosCliente;
Var
  objCliente : TCliente;
begin
  edtRazaoSocial.Clear;

  objCliente := TCliente.Create;
  try
    if (not (DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_CLIENTE.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_CLIENTE.AsInteger);
    {Caso não encontrar CLIENTE para o ID informado}
    if (objCliente.CliId = 0) then
    begin

      MessageDlg('Não existe Cliente cadastrado para o ID informado', mtWarning, [mbOK], 0);
      dbedtPEV_CLIENTE.Clear;
      dbedtPEV_CLIENTE.SetFocus;
      Exit;
    end;

    //Carregando os campos
    edtRazaoSocial.Text    := objCliente.CliRSocialNome;

  finally
    objCliente.Free;
  end;
end;

procedure TFrmManCascalhoMovimento.CarregarDadosObra;
Var
  objObra : TObras;
begin
  edtObra.Clear;

  objObra := TObras.Create;
  try
    if (not (DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_OBRA.AsInteger > 0)) then
      exit;
    //Carregando o objeto veiculo;
    objObra := UClassOBRAs.RetornarDadosOBRA(DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_OBRA.AsInteger);
    {Caso não encontrar VEICULO para o ID informado}
    if (objObra.obr_id = 0) then
    begin

      MessageDlg('Não existe Obra cadastrada para o ID informado', mtWarning, [mbOK], 0);
      dbedtPEV_OBRA.Clear;
      dbedtPEV_OBRA.SetFocus;
      Exit;
    end;

    //Carregando os campos
    edtObra.Text    := ObjObra.Obr_endereco;

  finally
    objObra.Free;
  end;
end;

procedure TFrmManCascalhoMovimento.CarregarDadosVeiculo;
Var
  objVeiculo : TVeiculo;
begin
  edtVeiculo.Clear;

  objVeiculo := TVeiculo.Create;
  try
    if (not (DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_VEICULO.AsInteger > 0)) then
      exit;
    //Carregando o objeto veiculo;
    objVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_VEICULO.AsInteger);
    {Caso não encontrar VEICULO para o ID informado}
    if (objVeiculo.VeiId = 0) then
    begin

      MessageDlg('Não existe Veículo cadastrado para o ID informado', mtWarning, [mbOK], 0);
      dbedtPEV_VEICULO.Clear;
      dbedtPEV_VEICULO.SetFocus;
      Exit;
    end;

    //Carregando os campos
    edtVeiculo.Text    := objVeiculo.VeiDescricao;

  finally
    objVeiculo.Free;
  end;
end;

procedure TFrmManCascalhoMovimento.dbedtPEV_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManCascalhoMovimento.dbedtPEV_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    //DMCascalhoMovimento.fdqryTB_CASCALHOMovimento  .Clear;
    //DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL.Clear;

    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCascalhoMovimento.dbedtPEV_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_CLIENTE.text = EmptyStr) then
    dbedtPEV_CLIENTEButtonClick(self);
end;

procedure TFrmManCascalhoMovimento.dbedtPEV_OBRAButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassObras.RetornarQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Obras';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_OBRA.AsInteger := DMOBRAS.fdqryPESQUISA_OBRAOBR_ID.AsInteger;
      CarregarDadosObra;
    end;
  finally
    FrmPesquisar.Release;
    UClassObras.FecharQueryPesquisa;
  end;
end;

procedure TFrmManCascalhoMovimento.dbedtPEV_OBRAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosObra;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCascalhoMovimento.dbedtPEV_OBRAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_OBRA.text = EmptyStr) then
    dbedtPEV_OBRAButtonClick(self);
end;

procedure TFrmManCascalhoMovimento.dbedtPEV_VEICULOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Veiculo';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_VEICULO.AsInteger := DMVeiculo.fdqryPESQUISA_VEICULOVEI_ID.AsInteger;
      CarregarDadosVeiculo;
    end;
  finally
    FrmPesquisar.Release;
    UClassVeiculo.FecharQueryPesquisa;
  end;
end;

procedure TFrmManCascalhoMovimento.dbedtPEV_VEICULOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVeiculo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCascalhoMovimento.dbedtPEV_VEICULOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_VEICULO.text = EmptyStr) then
    dbedtPEV_VEICULOButtonClick(self);
end;

procedure TFrmManCascalhoMovimento.edtM3Exit(Sender: TObject);
var
vQtde, vViagem, vTotal : Currency;
begin
  inherited;
  vViagem := DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_QTDE_VIAGEM.AsInteger;
  vQtde   := DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_QTDE_M3.AsCurrency;
  vTotal  := (vViagem * vQtde);
  edtTotalM3.Value := vTotal;
end;

procedure TFrmManCascalhoMovimento.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Cascalho_Movimento';
  inherited;

  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_CASCALHO_MOVIMENTO', 'casmov_empresa');

    UClassCascalhoMovimento.IniciarCadastro(Acao, ParametroAbertura);

    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      lkOrigem.SetFocus;
    end;

    if (Acao = 'V') then
    begin
      btnCancelar.Visible := True;
      btnCancelar.Enabled := True;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCascalhoMovimento.fdqryTB_CASCALHOMovimento), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;




end;

procedure TFrmManCascalhoMovimento.SpeedButton2Click(Sender: TObject);
var
  vAberturaObra: TParametro;
begin
  inherited;
  vAberturaObra.pInteger01 := 0;
  try
    frmManObras := TfrmManObras.Create(Self, 'I', vAberturaObra);
    frmManObras.ShowModal;
  finally
    frmManObras.Release;
  end;
end;

procedure TFrmManCascalhoMovimento.SpeedButton3Click(Sender: TObject);
var
  vAberturaveiculo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_VEICULO.AsInteger > 0))then
    Exit;
  vAberturaveiculo.pInteger01 := DMCascalhoMovimento.fdqryTB_CASCALHOMovimentoCASMOV_VEICULO.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaveiculo);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  CarregarDadosCliente;
end;

procedure TFrmManCascalhoMovimento.SpeedButton4Click(Sender: TObject);
var
  vAberturaVeiculo: TParametro;
begin
  inherited;
  vAberturaVeiculo.pInteger01 := 0;
  try
    frmManVeiculo := TfrmManVeiculo.Create(Self, 'I', vAberturaVeiculo);
    frmManVeiculo.ShowModal;
  finally
    frmManVeiculo.Release;
  end;
end;

function TFrmManCascalhoMovimento.ValidarCampos(var mensagem: string): Boolean;
begin

end;

end.
