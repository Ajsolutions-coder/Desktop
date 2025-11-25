unit UManParteDiaria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.DateUtils, System.Variants, System.Classes, Vcl.Graphics,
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
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxMaskEdit, cxSpinEdit, cxTimeEdit,
  cxDBEdit, JvToolEdit, JvDBControls, cxTextEdit, Vcl.Mask, JvExMask, cxMemo,
  cxGroupBox, cxRadioGroup, cxCalc, JvBaseEdits;

type
  TFrmManParteDiaria = class(TFrmManPadrao)
    Label5: TLabel;
    Label7: TLabel;
    Label12: TLabel;
    Label2: TLabel;
    Label15: TLabel;
    lbl17: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    lbl1: TLabel;
    Label13: TLabel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Label14: TLabel;
    Label20: TLabel;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    Label21: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBMemo1: TcxDBMemo;
    cxDBTextEdit1: TcxDBTextEdit;
    Panel1: TPanel;
    Label4: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    cxDBTextEdit11: TcxDBTextEdit;
    cxDBTextEdit12: TcxDBTextEdit;
    dbedtPEV_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    dbedtPEV_OBRA: TJvDBComboEdit;
    edtObra: TcxTextEdit;
    dbedtPEV_VEICULO: TJvDBComboEdit;
    edtVeiculo: TcxTextEdit;
    JvDBDateEdit1: TJvDBDateEdit;
    lkTransportador: TcxDBLookupComboBox;
    gbM3: TGroupBox;
    gbDiaria: TGroupBox;
    Label3: TLabel;
    Label8: TLabel;
    Label16: TLabel;
    Label27: TLabel;
    gbFrete: TGroupBox;
    Label30: TLabel;
    Label31: TLabel;
    Label33: TLabel;
    gbHoraKm: TGroupBox;
    rgServicos: TcxDBRadioGroup;
    Label9: TLabel;
    Label6: TLabel;
    Label10: TLabel;
    grpDadosCompra: TGroupBox;
    lbl31: TLabel;
    lbl21: TLabel;
    edtHora_Manha_Ini: TcxDBTimeEdit;
    edtHora_Manha_Fim: TcxDBTimeEdit;
    GroupBox2: TGroupBox;
    Label24: TLabel;
    Label25: TLabel;
    edtHora_Tarde_Ini: TcxDBTimeEdit;
    edtHora_Tarde_Fim: TcxDBTimeEdit;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    edtDiaria_Qtde: TcxDBCalcEdit;
    edtDiaria_Km_Ini: TcxDBCalcEdit;
    edtDiaria_Km_Fim: TcxDBCalcEdit;
    edtDiaria_Valor: TcxDBCalcEdit;
    pnl1: TPanel;
    lbl2: TLabel;
    edtDiaria_Km_Dif: TcxDBCalcEdit;
    pnl2: TPanel;
    lbl10: TLabel;
    edtDiara_Total: TcxDBCalcEdit;
    pnl3: TPanel;
    pnl4: TPanel;
    pnl5: TPanel;
    pnl6: TPanel;
    lbl5: TLabel;
    lbl8: TLabel;
    edtFrete_Km_Dif: TcxDBCalcEdit;
    edtFrete_Total: TcxDBCalcEdit;
    edtFrete_Valor: TcxDBCalcEdit;
    edtM3_Qtde: TcxDBCalcEdit;
    edtM3_Qtde_M3: TcxDBCalcEdit;
    edtM3_Valor: TcxDBCalcEdit;
    pnl7: TPanel;
    lbl9: TLabel;
    edtM3_Total_M3: TcxDBCalcEdit;
    lbl11: TLabel;
    edtM3_Valor_Total: TcxDBCalcEdit;
    edtFrete_Km_Ini: TcxDBCalcEdit;
    edtFrete_Km_Fim: TcxDBCalcEdit;
    pnl8: TPanel;
    edtHora_Hodo_Ini: TcxDBCalcEdit;
    edtHora_Hodo_Fim: TcxDBCalcEdit;
    edtHora_Valor: TcxDBCalcEdit;
    pnl9: TPanel;
    lbl6: TLabel;
    edtHora_Qtde: TcxDBCalcEdit;
    lbl7: TLabel;
    edtHora_Hodo_Dif: TcxDBCalcEdit;
    lbl12: TLabel;
    edtHora_Total: TcxDBCalcEdit;
    procedure rgServicosPropertiesChange(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure dbedtPEV_CLIENTEExit(Sender: TObject);
    procedure dbedtPEV_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPEV_OBRAButtonClick(Sender: TObject);
    procedure dbedtPEV_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtPEV_OBRAExit(Sender: TObject);
    procedure dbedtPEV_OBRAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPEV_VEICULOButtonClick(Sender: TObject);
    procedure dbedtPEV_VEICULOExit(Sender: TObject);
    procedure dbedtPEV_VEICULOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edtDiaria_Km_FimExit(Sender: TObject);
    procedure edtDiaria_ValorExit(Sender: TObject);
    procedure edtFrete_ValorExit(Sender: TObject);
    procedure edtM3_Qtde_M3Exit(Sender: TObject);
    procedure edtM3_ValorExit(Sender: TObject);
    procedure edtHora_Hodo_FimExit(Sender: TObject);
    procedure edtHora_ValorExit(Sender: TObject);
    procedure edtHora_Tarde_FimExit(Sender: TObject);
    procedure edtFrete_Km_FimExit(Sender: TObject);
    procedure cxDBMemo1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure CarregarDadosCliente();
    procedure CarregarDadosVeiculo();
    procedure CarregarDadosObra();
    procedure ControleDePanel();
    procedure LimparCamposPanel();
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManParteDiaria: TFrmManParteDiaria;

implementation

{$R *.dfm}

uses UDMParteDiaria, UManCliente, UClassGlobal, UClassParteDiaria,
     UClassCliente, UClassObras, UClassVeiculo, UntPesquisar, UDMObras, UDMVeiculo,
     UManVeiculo, UDMCliente;

procedure TFrmManParteDiaria.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  //tsDadosComerciais.TabVisible := False;
  if ((Acao = 'I') or (Acao = 'A')) then
    begin
      dbedtPEV_CLIENTE.SetFocus;
    end;

    if (Acao = 'V') then
    begin
      btnCancelar.Visible := True;
      btnCancelar.Enabled := True;
    end;

  CarregarDadosCliente;
  CarregarDadosVeiculo;
  CarregarDadosObra;

 ///// // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
 ///// tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
 ///
end;

procedure TFrmManParteDiaria.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMParteDiaria.fdqryTB_ParteDiariaPTD_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMParteDiaria.fdqryTB_ParteDiariaPTD_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  CarregarDadosCliente;
end;

procedure TFrmManParteDiaria.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Movimentação de Parte Diária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassParteDiaria.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMParteDiaria.fdqryTB_ParteDiaria), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManParteDiaria.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda Movimento de Parte Diária de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir esta Parte Diária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassParteDiaria.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMParteDiaria.fdqryTB_ParteDiaria), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManParteDiaria.btnIncluirClienteClick(Sender: TObject);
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

procedure TFrmManParteDiaria.CarregarDadosCliente;
Var
  objCliente : TCliente;
begin
  edtRazaoSocial.Clear;

  objCliente := TCliente.Create;
  try
    if (not (DMParteDiaria.fdqryTB_ParteDiariaPTD_CLIENTE.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMParteDiaria.fdqryTB_ParteDiariaPTD_CLIENTE.AsInteger);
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

procedure TFrmManParteDiaria.CarregarDadosObra;
Var
  objObra : TObras;
begin
  edtObra.Clear;

  objObra := TObras.Create;
  try
    if (not (DMParteDiaria.fdqryTB_ParteDiariaPTD_OBRA.AsInteger > 0)) then
      exit;
    //Carregando o objeto veiculo;
    objObra := UClassOBRAs.RetornarDadosOBRA(DMParteDiaria.fdqryTB_ParteDiariaPTD_OBRA.AsInteger);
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

procedure TFrmManParteDiaria.CarregarDadosVeiculo;
Var
  objVeiculo : TVeiculo;
begin
  edtVeiculo.Clear;

  objVeiculo := TVeiculo.Create;
  try
    if (not (DMParteDiaria.fdqryTB_ParteDiariaPTD_VEICULO.AsInteger > 0)) then
      exit;
    //Carregando o objeto veiculo;
    objVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMParteDiaria.fdqryTB_ParteDiariaPTD_VEICULO.AsInteger);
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

procedure TFrmManParteDiaria.ControleDePanel;
begin
   // vamos colocar em 2º plano e desabilitar.
   gbHoraKm.SendToBack; gbHoraKm.Enabled := False;
   gbDiaria.SendToBack; gbDiaria.Enabled := False;
   gbFrete.SendToBack; gbFrete.Enabled := False;
   gbM3.SendToBack; gbM3.Enabled := False;
end;

procedure TFrmManParteDiaria.cxDBMemo1KeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if Key = #13 then edtHora_Manha_Ini.SetFocus;
end;

procedure TFrmManParteDiaria.dbedtPEV_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMParteDiaria.fdqryTB_ParteDiariaPTD_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManParteDiaria.dbedtPEV_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    //DMParteDiaria.fdqryTB_ParteDiaria  .Clear;
    //DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL.Clear;

    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManParteDiaria.dbedtPEV_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_CLIENTE.text = EmptyStr) then
    dbedtPEV_CLIENTEButtonClick(self);
end;

procedure TFrmManParteDiaria.dbedtPEV_OBRAButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassObras.RetornarQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Obras';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMParteDiaria.fdqryTB_ParteDiariaPTD_OBRA.AsInteger := DMOBRAS.fdqryPESQUISA_OBRAOBR_ID.AsInteger;
      CarregarDadosObra;
    end;
  finally
    FrmPesquisar.Release;
    UClassObras.FecharQueryPesquisa;
  end;
end;

procedure TFrmManParteDiaria.dbedtPEV_OBRAExit(Sender: TObject);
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

procedure TFrmManParteDiaria.rgServicosPropertiesChange(Sender: TObject);
begin
  inherited;

  LimparCamposPanel;
  ControleDePanel;

  case rgServicos.ItemIndex of
     0: Begin
           gbHoraKm.BringToFront;
           gbHoraKm.Enabled := True;
        End;
     1: begin
           gbDiaria.BringToFront;
           gbDiaria.Enabled := True;
        end;
     2: begin
           gbFrete.BringToFront;
           gbFrete.Enabled := True;
        end;
     3: begin
           gbM3.BringToFront;
           gbM3.Enabled := True;
        end;
  end;

end;

function TFrmManParteDiaria.ValidarCampos(var mensagem: string): Boolean;
begin

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', dbedtPEV_CLIENTE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEV_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'EMISSÃO', JvDBDateEdit1.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    JvDBDateEdit1.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'Nº CONTROLE PARTE DIÁRIA', cxDBTextEdit3.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cxDBTextEdit3.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TRASNPORTADOR', lkTransportador.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    lkTransportador.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'OBRA', dbedtPEV_OBRA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEV_OBRA.SetFocus;
    Result := False;
    Exit;
  end;

    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TRASNPORTADOR', lkTransportador.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    lkTransportador.SetFocus;
    Result := False;
    Exit;
  end;

    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO SERVIÇOS', DMParteDiaria.fdqryTB_ParteDiariaPTD_TIPO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    rgServicos.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VEÍCULO', dbedtPEV_VEICULO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEV_VEICULO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VALOR HORA', edtHora_Valor.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtHora_Valor.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

procedure TFrmManParteDiaria.dbedtPEV_OBRAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_OBRA.text = EmptyStr) then
    dbedtPEV_OBRAButtonClick(self);
end;

procedure TFrmManParteDiaria.dbedtPEV_VEICULOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Veiculo';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMParteDiaria.fdqryTB_ParteDiariaPTD_VEICULO.AsInteger := DMVeiculo.fdqryPESQUISA_VEICULOVEI_ID.AsInteger;
      CarregarDadosVeiculo;
    end;
  finally
    FrmPesquisar.Release;
    UClassVeiculo.FecharQueryPesquisa;
  end;
end;

procedure TFrmManParteDiaria.dbedtPEV_VEICULOExit(Sender: TObject);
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

procedure TFrmManParteDiaria.dbedtPEV_VEICULOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_VEICULO.text = EmptyStr) then
    dbedtPEV_VEICULOButtonClick(self);
end;

procedure TFrmManParteDiaria.edtDiaria_Km_FimExit(Sender: TObject);
begin
  inherited;
  edtDiaria_Km_Dif.Value := edtDiaria_Km_Fim.Value - edtDiaria_Km_Ini.Value;
end;

procedure TFrmManParteDiaria.edtDiaria_ValorExit(Sender: TObject);
begin
  inherited;
  edtDiara_Total.Value := edtDiaria_Qtde.Value * edtDiaria_Valor.Value;
end;

procedure TFrmManParteDiaria.edtFrete_Km_FimExit(Sender: TObject);
begin
  inherited;
  edtFrete_Km_Dif.Value := edtFrete_Km_Fim.Value - edtFrete_Km_Ini.Value;
end;

procedure TFrmManParteDiaria.edtFrete_ValorExit(Sender: TObject);
begin
  inherited;
  edtFrete_Total.Value := edtFrete_Km_Dif.Value * edtFrete_Valor.Value;
end;

procedure TFrmManParteDiaria.edtHora_Hodo_FimExit(Sender: TObject);
begin
  inherited;
  edtHora_Hodo_Dif.Value := edtHora_Hodo_Fim.Value - edtHora_Hodo_Ini.Value;
end;

procedure TFrmManParteDiaria.edtHora_Tarde_FimExit(Sender: TObject);
var
Qtde_Manha, Qtde_Tade: TDateTime;
var hora:TTime; hh : real;
begin
  inherited;
  Qtde_Manha := StrToTime(edtHora_Manha_Fim.text) - StrToTime(edtHora_Manha_Ini.text) ;
  Qtde_Tade  := StrToTime(edtHora_Tarde_Fim.text) - StrToTime(edtHora_Tarde_Ini.text);

  edtHora_Qtde.text := TimeToStr(Qtde_Manha + Qtde_Tade);
    hora := ((strtotime(edtHora_Qtde.Text) * 1440) / 60);   // Aqui que transformo a Hora em um número inteiro.
    hh := hora;
  edtHora_Qtde.text := Format('%n', [hh]);
end;

procedure TFrmManParteDiaria.edtHora_ValorExit(Sender: TObject);
begin
  inherited;
  edtHora_Total.Value := edtHora_Qtde.Value * edtHora_Valor.Value;
end;

procedure TFrmManParteDiaria.edtM3_Qtde_M3Exit(Sender: TObject);
begin
  inherited;
  edtM3_Total_M3.Value :=  edtM3_Qtde.Value * edtM3_Qtde_M3.Value;
end;

procedure TFrmManParteDiaria.edtM3_ValorExit(Sender: TObject);
begin
  inherited;
  edtM3_Valor_Total.Value := edtM3_Valor.Value * edtM3_Total_M3.Value;
end;

procedure TFrmManParteDiaria.FormKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if key = #13 then begin
    Perform(WM_NEXTDLGCTL, 0, 0);
  end;
end;

procedure TFrmManParteDiaria.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Parte_Diaria';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_PARTE_DIARIA', 'PTD_empresa');

    UClassParteDiaria.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMParteDiaria.fdqryTB_ParteDiaria), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TFrmManParteDiaria.LimparCamposPanel;
begin

   edtHora_Manha_Ini.Clear; edtHora_Manha_Fim.Clear; edtHora_Tarde_Ini.Clear; edtHora_Tarde_Fim.Clear;
   edtHora_Hodo_Ini.Clear; edtHora_Hodo_Fim.Clear; edtHora_Hodo_Dif.Clear;
   edtHora_Qtde.Clear; edtHora_Valor.Clear; edtHora_Total .Clear;

   edtDiaria_Qtde.Clear; edtDiaria_Km_Ini.Clear; edtDiaria_Km_Fim.Clear; edtDiaria_Km_Dif.Clear; edtDiaria_Valor.Clear; edtDiara_Total.Clear;

   edtFrete_Km_Ini.Clear; edtFrete_Km_Fim.Clear; edtFrete_Km_Dif.Clear; edtFrete_Valor.Clear; edtFrete_Total.Clear;

   edtM3_Qtde.Clear; edtM3_Qtde_M3.Clear; edtM3_Total_M3.Clear; edtM3_Valor.Clear; edtM3_Valor_Total.Clear;

end;

procedure TFrmManParteDiaria.SpeedButton3Click(Sender: TObject);
var
  vAberturaveiculo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMParteDiaria.fdqryTB_ParteDiariaPTD_VEICULO.AsInteger > 0))then
    Exit;
  vAberturaveiculo.pInteger01 := DMParteDiaria.fdqryTB_ParteDiariaPTD_VEICULO.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaveiculo);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  CarregarDadosCliente;
end;

procedure TFrmManParteDiaria.SpeedButton4Click(Sender: TObject);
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

end.
