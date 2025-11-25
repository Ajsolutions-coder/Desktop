unit URelClienteEndereco;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Mask, JvExMask, JvToolEdit,
  Vcl.StdCtrls, JvExStdCtrls, JvCombobox, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelClienteEndereco = class(TFrmRelPadrao)
    pnlBottom: TPanel;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    pnlTopo: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpVendedor: TGroupBox;
    edtNomeVendedor: TEdit;
    edtCodigoVendedor: TJvComboEdit;
    grpOrdem: TGroupBox;
    cbbOrdem: TJvComboBox;
    pnlCentro: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    pnlGrupoCliente: TPanel;
    grpGrupoCliente: TGroupBox;
    edtCodigoGrupoCliente: TJvComboEdit;
    edtGrupoCliente: TcxTextEdit;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpEstado: TGroupBox;
    cbbEstado: TJvComboBox;
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure cbbCidadeExit(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoGrupoClienteExit(Sender: TObject);
    procedure edtCodigoGrupoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure GerarRelatorio();
    procedure CarregarDadosVendedor;
    procedure CarregarDadosCidade;
    procedure CarregarDadosCliente();
    procedure CarregarDadosGrupoCliente();
    procedure CarregarDadosEstado;
  public
    { Public declarations }
  end;

var
  frmRelClienteEndereco: TfrmRelClienteEndereco;
  vLinha: Integer;
  vStatus, vCliente, vGrupo, vOrdem, vDescFiltro, vVendedor, vCidade, vTitulo, vQuebraCidade, vEstado: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UntPesquisar, UDMVendedor, UClassVendedor, UClassGlobal, UClassCliente,
  UDMCidade, UClassCidade, UDMCliente, UDMClienteGrupo, UClassClienteGrupo;

procedure TfrmRelClienteEndereco.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  // Preencher filtros
  PreencherFiltros;
  UClassCliente.FiltrarQueryRelatorioClientePorCidade(vStatus, vCliente, vGrupo, vVendedor, vCidade, vOrdem, vEstado, vDataInicial, vDataFinal);
  try
    // Abrir Relatorio
    if (DMCliente.fdqryRel_Cliente_Endereco.RecordCount > 0) then
      GerarRelatorio
    else
      MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
  finally
    UClassCliente.FecharQueryRelatorioClientePorCidade;
  end;
end;

procedure TfrmRelClienteEndereco.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  vCidade := TCidade.Create;
  try
    if (cbbCidade.Text = EmptyStr) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger, EmptyStr);
  finally
    vCidade.Free;
  end;
end;

procedure TfrmRelClienteEndereco.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (edtCodigoCliente.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmRelClienteEndereco.CarregarDadosEstado;
Var
  vDadosEstado: TEstado;
begin
  vDadosEstado := TEstado.Create;
  try
    if (cbbEstado.Text = EmptyStr) then
      exit;
    vDadosEstado := UClassCidade.RetornaDadosEstado(0, cbbEstado.Text);
    vEstado := IntToStr(vDadosEstado.EstId);
  finally
    vDadosEstado.Free;
  end;
end;

procedure TfrmRelClienteEndereco.CarregarDadosGrupoCliente;
var
  vClienteGrupo: TClienteGrupo;
begin
  edtGrupoCliente.Clear;
  if (edtCodigoGrupoCliente.Text = EmptyStr) then
    Exit;
  vClienteGrupo := UClassClienteGrupo.RetornaDadosGrupoCliente(StrToInt(edtCodigoGrupoCliente.Text));
  try
    if (vClienteGrupo.CGruId = 0) then
    begin
      edtGrupoCliente.Clear;
      edtCodigoGrupoCliente.Clear;
      edtCodigoGrupoCliente.SetFocus;
      raise Exception.Create('Grupo do Cliente informado não existe.');
    end;
    edtGrupoCliente.Text := vClienteGrupo.CGruDescricao;
  finally
    FreeAndNil(vClienteGrupo);
  end;
end;

procedure TfrmRelClienteEndereco.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtCodigoVendedor.Text = EmptyStr) then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmRelClienteEndereco.cbbCidadeExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClienteEndereco.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClienteEndereco.edtCodigoClienteExit(Sender: TObject);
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

procedure TfrmRelClienteEndereco.edtCodigoGrupoClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClienteGrupo.RetornaQueryPesquisa, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoGrupoCliente.Text := DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTECLIG_ID.AsString;
        CarregarDadosGrupoCliente;
        edtCodigoGrupoCliente.SetFocus;
      end;
    finally
      UClassClienteGrupo.FecharQueryPesquisa;
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClienteEndereco.edtCodigoGrupoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupoCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClienteEndereco.edtCodigoVendedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClienteEndereco.edtCodigoVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelClienteEndereco.FormShow(Sender: TObject);
begin
  inherited;
  UClassCidade.AbrirQueryLista;
end;

procedure TfrmRelClienteEndereco.GerarRelatorio;
var
  vTotalItem: Integer;
  procedure IncrementaLinha();
  begin
    if (vLinha = 65) then
      //RDprint.Novapagina
    else
      vLinha := vLinha + 1;
  end;
begin
//  vTotalItem := 0;
//  RDprint.Abrir;
//  DMCliente.fdqryRel_Cliente_Endereco.First;
//  while not(DMCliente.fdqryRel_Cliente_Endereco.Eof) do
//  begin
//    if (vQuebraCidade <> DMCliente.fdqryRel_Cliente_EnderecoCID_NOME.AsString) then
//    begin
//      //CIDADE: XXX - MG
//      //------------------------------------------------------------------------------------------------
//      RDprint.ImpF(vLinha, 01, 'CIDADE:', [comp20,negrito]);
//      RDprint.ImpF(vLinha, 09, (DMCliente.fdqryRel_Cliente_EnderecoCID_NOME.AsString + ' - ' + DMCliente.fdqryRel_Cliente_EnderecoEST_SIGLA.AsString), [comp20,negrito]);
//      IncrementaLinha;
//      //Linha para separar os registros
//      RDprint.LinhaH(vLinha, 01, 160, 0, false);
//      IncrementaLinha;
//      //Atualizo a cidade para o próxima quebra
//      vQuebraCidade := DMCliente.fdqryRel_Cliente_EnderecoCID_NOME.AsString;
//    end;
//
//    //CLIENTE.: XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  DT. CADASTRO: DD/MM/YYYY
//    RDprint.ImpF(vLinha, 01, 'CLIENTE.:', [comp20]);
//    RDprint.ImpVal(vLinha, 11, '0000000', DMCliente.fdqryRel_Cliente_EnderecoCLI_ID.AsInteger, [comp20]);
//    RDprint.ImpF(vLinha, 19, DMCliente.fdqryRel_Cliente_EnderecoCLI_RSOCIAL_NOME.AsString, [comp20]);
//    RDprint.ImpF(vLinha, 73, 'DT. CADASTRO:', [comp20]);
//    RDprint.ImpF(vLinha, 87, FormatDateTime('dd/mm/yyyy', DMCliente.fdqryRel_Cliente_EnderecoCLI_DT_CADASTRO.AsDateTime), [comp20]);
//
//    IncrementaLinha;
//
//    //FANTASIA: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX CNPJ/CPF: XXXXXXXXXXXXXXXXX  I.E./C.I: XXXXXXXXXXXX
//    RDprint.ImpF(vLinha, 01, 'FANTASIA:', [comp20]);
//    RDprint.ImpF(vLinha, 11, Copy(DMCliente.fdqryRel_Cliente_EnderecoCLI_FANTASIA_APELIDO.AsString, 1, 88), [comp20]);
//    RDprint.ImpF(vLinha, 100, 'CNPJ/CPF:', [comp20]);
//    RDprint.ImpF(vLinha, 111, DMCliente.fdqryRel_Cliente_EnderecoCLI_CNPJ_CPF.AsString, [comp20]);
//    RDprint.ImpF(vLinha, 130, 'I.E./C.I.:', [comp20]);
//    RDprint.ImpF(vLinha, 141, Copy(DMCliente.fdqryRel_Cliente_EnderecoCLI_IE_RG.AsString, 1, 18), [comp20]);
//
//    IncrementaLinha;
//
//    //ENDERECO: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//    RDprint.ImpF(vLinha, 01, 'ENDERECO:', [comp20]);
//    RDprint.ImpF(vLinha, 11, (DMCliente.fdqryRel_Cliente_EnderecoCLI_ENDERECO.AsString + ', ' + DMCliente.fdqryRel_Cliente_EnderecoCLI_NUMERO.AsString), [comp20]);
//    IncrementaLinha;
//
//    //BAIRRO..: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  CEP: XXXXXXXXX  TEL: XXXXXXXXXXXXX  CEL: XXXXXXXXXXX
//    RDprint.ImpF(vLinha, 01, 'BAIRRO..:', [comp20]);
//    RDprint.ImpF(vLinha, 11, Copy(DMCliente.fdqryRel_Cliente_EnderecoCLI_BAIRRO.AsString, 1, 66), [comp20]);
//    RDprint.ImpF(vLinha, 77, 'CEP:', [comp20]);
//    RDprint.ImpF(vLinha, 82, Copy(DMCliente.fdqryRel_Cliente_EnderecoCLI_CEP.AsString, 1, 18), [comp20]);
//    RDprint.ImpF(vLinha, 100, 'TEL:', [comp20]);
//    RDprint.ImpF(vLinha, 105, Copy(DMCliente.fdqryRel_Cliente_EnderecoCLI_TELEFONE.AsString, 1, 18), [comp20]);
//    RDprint.ImpF(vLinha, 130, 'CEL:', [comp20]);
//    RDprint.ImpF(vLinha, 135, Copy(DMCliente.fdqryRel_Cliente_EnderecoCLI_CELULAR.AsString, 1, 18), [comp20]);
//    IncrementaLinha;
//
//    //E-MAIL..: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   VENDEDOR: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//    RDprint.ImpF(vLinha, 01, 'E-MAIL..:', [comp20]);
//    RDprint.ImpF(vLinha, 11, (DMCliente.fdqryRel_Cliente_EnderecoCLI_EMAIL.AsString), [comp20]);
//    RDprint.ImpF(vLinha, 130, 'VENDEDOR:', [comp20]);
//    RDprint.ImpF(vLinha, 140, (DMCliente.fdqryRel_Cliente_EnderecoVDR_FANTASIA_APELIDO.AsString), [comp20]);
//    IncrementaLinha;
//
//    //OBS.....: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//    RDprint.ImpF(vLinha, 01, 'OBS.....:', [comp20]);
//    RDprint.ImpF(vLinha, 11, Copy(DMCliente.fdqryRel_Cliente_EnderecoCLI_OBSERVACAO.AsString, 1, 169), [comp20]);
//    IncrementaLinha;
//
//    //Linha para separar os registros
//    RDprint.LinhaH(vLinha, 01, 160, 0, false);
//    IncrementaLinha;
//    vTotalItem := vTotalItem + 1;
//    DMCliente.fdqryRel_Cliente_Endereco.Next;
//  end;
//
//  //RDprint.LinhaH(vLinha, 01, 160, 0, false);
//  //IncrementaLinha;
//  RDprint.ImpF(vLinha, 01, 'Total Registro(s) -> ', [comp20]);
//  RDprint.ImpF(vLinha, 22, IntToStr(vTotalItem), [comp20]);
//  IncrementaLinha;
//  RDprint.Fechar;
end;

procedure TfrmRelClienteEndereco.PreencherFiltros;
begin
  vCidade     := EmptyStr;
  vCliente    := EmptyStr;
  vGrupo      := EmptyStr;
  vVendedor   := EmptyStr;
  vStatus     := EmptyStr;
  vOrdem      := EmptyStr;
  vEstado     := EmptyStr;
  vDescFiltro := EmptyStr;
  vDataInicial := 0;
  vDataFinal := 0;

  case cbbStatus.ItemIndex of
    0 : begin vStatus := EmptyStr; end;
    1 : begin vStatus := 'A'; end;
    2 : begin vStatus := 'I'; end;
  end;

  case cbbOrdem.ItemIndex of
    0 : begin vOrdem := 'A'; end;
    1 : begin vOrdem := 'B'; end;
  end;

  //Pego o código do estado
  CarregarDadosEstado;

  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente := edtCodigoCliente.Text;

  if (edtCodigoGrupoCliente.Text <> EmptyStr) then
    vGrupo := edtCodigoGrupoCliente.Text;

  if (edtCodigoVendedor.Text <> EmptyStr) then
    vVendedor := edtCodigoVendedor.Text;

  if (cbbCidade.Text <> EmptyStr) then
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsString;

  vDescFiltro := 'Status: ' + cbbStatus.Text;

  if (cbbCidade.Text <> EmptyStr) then
    vDescFiltro := vDescFiltro + ' \ Cidade: ' + cbbCidade.Text;

  if (cbbEstado.Text <> EmptyStr) then
    vDescFiltro := vDescFiltro + ' \ UF: ' + cbbEstado.Text;

  if (edtNomeVendedor.Text <> EmptyStr) then
    vDescFiltro := vDescFiltro + ' \ Vendedor: ' + edtCodigoVendedor.Text + ' - ' + edtNomeVendedor.Text;

  if (edtCodigoGrupoCliente.Text <> EmptyStr) then
    vDescFiltro := vDescFiltro + ' \ Grupo: ' + edtCodigoGrupoCliente.Text + ' - ' + edtGrupoCliente.Text;

  if (edtDataFinal.Date > 0) then
  begin
    vDataInicial := edtDataInicial.Date;
    vDataFinal   := edtDataFinal.Date;
    vDescFiltro := vDescFiltro + ' - Data Cadastro de ' + edtDataInicial.Text + ' à ' + edtDataFinal.Text;
  end;
end;

procedure TfrmRelClienteEndereco.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
{
1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 LISTAGEM DE CLIENTES COM ENDERECO                          EMISSAO: 01/01/9999         PAG: 999
------------------------------------------------------------------------------------------------
CIDADE: XXX - MG
------------------------------------------------------------------------------------------------
CLIENTE.: XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  DT. CADASTRO: DD/MM/YYYY
FANTASIA: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX CNPJ/CPF: XXXXXXXXXXX  I.E./C.I: XXXXXXXXXXXX
ENDERECO: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
BAIRRO..: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  CEP: XXXXXXXXX  TEL: XXXXXXXXXXXXX  CEL: XXXXXXXXXXX
E-MAIL..: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   VENDEDOR: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
OBS.....: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
------------------------------------------------------------------------------------------------
Total Registro(s) -> XXXXXX
}

//  vTitulo := vDescFiltro;
//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp20,expandido,negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [negrito]);
//  RDprint.ImpF(04, 02, Copy('LISTAGEM DE CLIENTES COM ENDERECO', 1, 58), [negrito]);
//  RDprint.ImpF(04, 110, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 150, 'PAG: ' + IntToStr(Pagina), []);
//  RDprint.LinhaH(05, 01, 160, 0, false);
  vLinha := 6;
end;

end.
