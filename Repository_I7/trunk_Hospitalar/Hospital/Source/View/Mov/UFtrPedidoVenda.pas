unit UFtrPedidoVenda;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.ExtCtrls,  cxContainer, cxEdit, cxTextEdit, JvCombobox, Vcl.Mask,
  JvToolEdit, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  JvExMask, JvExStdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxButtons;

type
  TFrmFtrPedidoVenda = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnl2: TPanel;
    grpCodigoPedido: TGroupBox;
    edtCodigoPedido: TcxTextEdit;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    cbbData: TJvComboBox;
    lbl3: TLabel;
    pnl4: TPanel;
    grpFormaPgto: TGroupBox;
    edtCodigoFormaPgto: TJvComboEdit;
    edtDescricaoFormaPgto: TcxTextEdit;
    pnlPaciente: TPanel;
    grpPaciente: TGroupBox;
    edtNomePaciente: TJvComboEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoFormaPgtoButtonClick(Sender: TObject);
    procedure edtCodigoFormaPgtoExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtNomePacienteButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosCliente;
    procedure CarregarDadosFormaPgto;

  public
    { Public declarations }
  end;

var
  FrmFtrPedidoVenda: TFrmFtrPedidoVenda;
  vStatus, vTipoData, vPedidoCliente, vPedidoVendedor, vCodigoPedido, vCliente, vVendedor, vFormaPagto, vTipoFrete, vTransportador, vProduto, vNatOp: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassPedidoVenda, UClassGlobal, UntPesquisar, UClassCliente, UDMCliente,
  UClassFormaPagto, UDMPedidoVenda;

{ TFrmFtrPedidoVenda }

procedure TFrmFtrPedidoVenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrPedidoVenda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassPedidoVenda.FiltrarQueryPedidoVenda(vStatus,
                                              vTipoData,
                                              vPedidoCliente,
                                              vPedidoVendedor,
                                              vCodigoPedido,
                                              vCliente,
                                              vVendedor,
                                              vNatOp,
                                              vFormaPagto,
                                              vTipoFrete,
                                              vTransportador,
                                              vProduto,
                                              edtNomePaciente.Text,
                                              vDataInicial,
                                              vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodigoCliente.Clear;
      edtNomeCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFtrPedidoVenda.CarregarDadosFormaPgto;
var
  vFormaPgto: TFormaPagto;
begin
  if (edtCodigoFormaPgto.Text = EmptyStr) then
  begin
    edtDescricaoFormaPgto.Clear;
    Exit;
  end;
  vFormaPgto := UClassFormaPagto.RetornarDadosFormaPagto(StrToInt(edtCodigoFormaPgto.Text));
  try
    edtCodigoFormaPgto.Text := IntToStr(vFormaPgto.FpgId);
    edtDescricaoFormaPgto.Text := vFormaPgto.FpgDescricao;
  finally
    FreeAndNil(vFormaPgto);
  end;
end;

procedure TFrmFtrPedidoVenda.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa('C'), 900, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        edtCodigoCliente.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.edtCodigoFormaPgtoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma de Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFormaPgto.Text := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsString;
        CarregarDadosFormaPgto;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoFormaPgto.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmFtrPedidoVenda.edtCodigoFormaPgtoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPgto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TFrmFtrPedidoVenda.edtNomePacienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassPedidoVenda.RetornaQueryPedidoVendaPaciente, 600, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Pacientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNomePaciente.Text := DMPedidoVenda.fdqryPESQUISA_PV_NOMEPEV_PACIENTE.AsString;
        edtNomePaciente.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      DMPedidoVenda.fdqryPESQUISA_PV_NOME.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrPedidoVenda.FormShow(Sender: TObject);
begin
  inherited;
  edtCodigoPedido.SetFocus;
end;

procedure TFrmFtrPedidoVenda.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vTipoData        := EmptyStr;
  vPedidoCliente   := EmptyStr;
  vPedidoVendedor  := EmptyStr;
  vCodigoPedido    := EmptyStr;
  vCliente         := EmptyStr;
  vVendedor        := EmptyStr;
  vFormaPagto      := EmptyStr;
  vTipoFrete       := EmptyStr;
  vTransportador   := EmptyStr;
  vProduto         := EmptyStr;
  vNatOp           := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'G';
    3 : vStatus := 'F';
    4 : vStatus := 'C';
  end;

  if (edtCodigoPedido.Text <> EmptyStr) then
    vCodigoPedido := edtCodigoPedido.Text;

  case cbbData.ItemIndex of
    0 : vTipoData := 'EMISSAO';
    1 : vTipoData := 'ENTREGA';
    2 : vTipoData := 'FATURAMENTO';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente := edtCodigoCliente.Text;


  if (edtCodigoFormaPgto.Text <> EmptyStr) then
    vFormaPagto := edtCodigoFormaPgto.Text;
end;

end.
