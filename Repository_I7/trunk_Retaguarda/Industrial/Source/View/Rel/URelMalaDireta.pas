unit URelMalaDireta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask,
  JvToolEdit, JvBaseEdits, cxGraphics, cxControls, cxLookAndFeels,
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
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, MaskUtils, FireDAC.Stan.Async,
  FireDAC.DApt, frxClass, frxDBSet, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmRelMalaDireta = class(TFrmRelPadrao)
    pnlOpcoes: TPanel;
    pnl2: TPanel;
    rgOpcoes: TRadioGroup;
    pnlManual: TPanel;
    Label3: TLabel;
    edtDestinatario: TEdit;
    Label4: TLabel;
    edtEndereco: TEdit;
    Label5: TLabel;
    edtBairro: TEdit;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtCEP: TcxMaskEdit;
    cbbCidade: TcxLookupComboBox;
    edtUF: TEdit;
    pnlOutros: TPanel;
    pnlSelecao: TPanel;
    rgSelecao: TRadioGroup;
    rgEndereco: TRadioGroup;
    dsSelecao: TDataSource;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    pnlSeleciona: TPanel;
    grpSelecao: TGroupBox;
    lbl4: TLabel;
    Label9: TLabel;
    edtCodigoEscolha: TJvComboEdit;
    edtNomeEscolha: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    grpCodigoIntervalo: TGroupBox;
    lbl3: TLabel;
    lbl5: TLabel;
    edtCodigoInicial: TJvCalcEdit;
    edtCodigoFinal: TJvCalcEdit;
    rgOrdem: TRadioGroup;
    fdqrySelecaoSEL_CONTATO: TStringField;
    grpDiversos: TGroupBox;
    edtCopias: TJvCalcEdit;
    lbl1: TLabel;
    cbbContato: TJvComboBox;
    lbl2: TLabel;
    Label1: TLabel;
    edtContatoManual: TEdit;
    grpMesReferente: TGroupBox;
    Label2: TLabel;
    Label10: TLabel;
    edtAno: TJvCalcEdit;
    cbbMes: TJvComboBox;
    fdqryLISTA_DADOS: TFDQuery;
    dsLISTA_DADOS: TDataSource;
    fdqryLISTA_DADOSNOME: TStringField;
    fdqryLISTA_DADOSENDERECO: TStringField;
    fdqryLISTA_DADOSCOMPLEMENTO: TStringField;
    fdqryLISTA_DADOSNUMERO: TStringField;
    fdqryLISTA_DADOSBAIRRO: TStringField;
    fdqryLISTA_DADOSCEP: TStringField;
    fdqryLISTA_DADOSCIDADE: TStringField;
    fdqryLISTA_DADOSESTADO: TStringField;
    fdqryLISTA_DADOSCARTEIRA: TStringField;
    fdqryLISTA_DADOSSERIE: TStringField;
    fdqryLISTA_DADOSPROFISSAO: TStringField;
    fdqryLISTA_DADOSDOMINGO: TStringField;
    fdqryLISTA_DADOSSEGUNDA: TStringField;
    fdqryLISTA_DADOSTERCA: TStringField;
    fdqryLISTA_DADOSQUARTA: TStringField;
    fdqryLISTA_DADOSQUINTA: TStringField;
    fdqryLISTA_DADOSSEXTA: TStringField;
    fdqryLISTA_DADOSSABADO: TStringField;
    frxdbREL_ETIQUETA: TfrxDBDataset;
    frxREL_ETIQUETA: TfrxReport;
    fdqryLISTA_DADOSEMPRESA: TStringField;
    fdqryLISTA_DADOSCODIGO: TStringField;
    fdqryLISTA_DADOSHORA_ENTRADA: TTimeField;
    fdqryLISTA_DADOSINTERVALO_INICIAL: TTimeField;
    fdqryLISTA_DADOSINTERVALO_FINAL: TTimeField;
    fdqryLISTA_DADOSHORA_SAIDA: TTimeField;
    fdqryLISTA_DADOSCONTATO: TStringField;
    frxREL_ETIQ_FUNCI: TfrxReport;
    frxREL_ETIQUETA_MANUAL: TfrxReport;
    procedure rgOpcoesClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbbCidadePropertiesChange(Sender: TObject);
    procedure rgSelecaoClick(Sender: TObject);
    procedure edtCodigoEscolhaButtonClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure edtCodigoEscolhaExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreparaPainel();

    procedure HabilitarCampos(pTipo: string);
    procedure HabilitarCamposSelecao(pTipo: string);
    procedure PesquisarCliente();
    procedure PesquisarFornecedor();
    procedure PesquisarVendedor();
    procedure PesquisarTransportador();
    procedure PesquisarFuncionario();

    procedure CarregarDadosCliente();
    procedure CarregarDadosFornecedor();
    procedure CarregarDadosVendedor();
    procedure CarregarDadosTransportador();
    procedure CarregarDadosFuncionario();

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo: Integer; pDescricao: string);
    procedure FecharTabelaSelecao();

    function MontaSqlSelecao(pCampo: string): string;

    procedure PreparaEtiquetaEmpresa;
    procedure PreparaEtiquetaCliente;
    procedure PreparaEtiquetaFornecedor;
    procedure PreparaEtiquetaVendedor;
    procedure PreparaEtiquetaTransportador;
    procedure PreparaEtiquetaFuncionario;
    procedure PreparaEtiquetaFuncionarioReport;
    procedure PreparaEtiquetaManual;
    procedure PreparaEtiquetaManualReport;

    procedure ImprimirEtiqueta;
    procedure ImprimirEtiquetaFuncionario;

  public
    { Public declarations }
  end;

var
  frmRelMalaDireta: TfrmRelMalaDireta;
  Query: TFDQuery;
  vLinha: Integer;

implementation

uses
  UClassCidade, UDMCidade, UntPesquisar, UDMCliente, UClassCliente, UClassGlobal, UDMFornecedor, UClassFornecedor, UDMVendedor, UClassVendedor, UDMBase, UClassTransportador, UDMTransportador, UDMColaborador, UClassColaborador;

{$R *.dfm}

procedure TfrmRelMalaDireta.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    case rgOpcoes.ItemIndex of
      0: PreparaEtiquetaEmpresa;
      1: PreparaEtiquetaCliente;
      2: PreparaEtiquetaFornecedor;
      3: PreparaEtiquetaVendedor;
      4: PreparaEtiquetaTransportador;
      5: PreparaEtiquetaFuncionario;
      6: PreparaEtiquetaManual;
    end;

    //Se deu tudo certo imprime a etiqueta
    if (fdqryLISTA_DADOS.RecordCount > 0) then
    begin

      if (rgOpcoes.ItemIndex = 5) then
      begin
        //ImprimirEtiquetaFuncionario
        PreparaEtiquetaFuncionarioReport;
        frxREL_ETIQ_FUNCI.PrepareReport();
        frxREL_ETIQ_FUNCI.ShowReport();
      end;
      if (rgOpcoes.ItemIndex < 5) then
      begin
        frxREL_ETIQUETA.PrepareReport();
        frxREL_ETIQUETA.ShowReport();
        //ImprimirEtiqueta;     // Aqui chama o RdPrint.
      end;

    end;
  finally
    fdqryLISTA_DADOS.Close;
  end;
end;

procedure TfrmRelMalaDireta.PreparaEtiquetaFuncionarioReport;
//begin
  //frxREL_ETIQ_FUNCI.variables['vMes']     := QuotedStr(cbbMes.Text + '/' + edtAno.Text);
var
  vTmEtq, vQtdeCopias, i: Integer;
  vCodigo, vCnpj, vMesRef, vEmpresa, vNome, vCarteira, vFuncao, vHrIni, vHrSai, vDescanso: string;
begin
  //Pode começar a imprimir
  //RDprint.Abrir;
  try
    fdqryLISTA_DADOS.First;
    while not(fdqryLISTA_DADOS.Eof) do
    begin
      vCodigo   := EmptyStr;
      vCnpj     := EmptyStr;
      vMesRef   := EmptyStr;
      vEmpresa  := EmptyStr;
      vNome     := EmptyStr;
      vCarteira := EmptyStr;
      vFuncao   := EmptyStr;
      vHrIni    := EmptyStr;
      vHrSai    := EmptyStr;
      vDescanso := EmptyStr;

      //Monto Código
      if (Trim(fdqryLISTA_DADOSCODIGO.AsString) <> EmptyStr) then
        vCodigo := FormatFloat('000', fdqryLISTA_DADOSCODIGO.AsInteger);

      //Monto CNPJ Empresa
      vCnpj := Copy(TGlobal.GetInstance.EmpCnpj, 1, 2) + '.' +
               Copy(TGlobal.GetInstance.EmpCnpj, 3, 3) + '.' +
               Copy(TGlobal.GetInstance.EmpCnpj, 6, 3) + '/' +
               Copy(TGlobal.GetInstance.EmpCnpj, 9, 4) + '-' +
               Copy(TGlobal.GetInstance.EmpCnpj, 13, 2);
      frxREL_ETIQ_FUNCI.variables['vCnpj'] := QuotedStr(vCnpj);

      //Monto mês referente
      vMesRef := cbbMes.Text + '/' + FormatFloat('0000', edtAno.Value);
      frxREL_ETIQ_FUNCI.variables['vMes'] := QuotedStr(vMesRef);

      //Monto Empresa
      vEmpresa := fdqryLISTA_DADOSEMPRESA.AsString;

      //Monto Nome
      if (Trim(fdqryLISTA_DADOSNOME.AsString) <> EmptyStr) then
        vNome := fdqryLISTA_DADOSNOME.AsString;

      //Monto Carteira Trabalho
      if (Trim(fdqryLISTA_DADOSCARTEIRA.AsString) <> EmptyStr) then
        vCarteira := fdqryLISTA_DADOSCARTEIRA.AsString;

      if (Trim(fdqryLISTA_DADOSSERIE.AsString) <> EmptyStr) then
        vCarteira := vCarteira + ' ' + fdqryLISTA_DADOSSERIE.AsString;

      //Monto Função
      if (Trim(fdqryLISTA_DADOSPROFISSAO.AsString) <> EmptyStr) then
        vFuncao := fdqryLISTA_DADOSPROFISSAO.AsString;

      //Monto horário
      frxREL_ETIQ_FUNCI.variables['vHrIni'] := QuotedStr(FormatDateTime('HH:MM', fdqryLISTA_DADOSHORA_ENTRADA.AsDateTime) + ' as ' +
                 FormatDateTime('HH:MM', fdqryLISTA_DADOSINTERVALO_INICIAL.AsDateTime));

      frxREL_ETIQ_FUNCI.variables['vHrSai'] := QuotedStr(FormatDateTime('HH:MM', fdqryLISTA_DADOSINTERVALO_FINAL.AsDateTime) + ' as ' +
                 FormatDateTime('HH:MM', fdqryLISTA_DADOSHORA_SAIDA.AsDateTime));

      //Monto Descanso semanal
      if (Trim(fdqryLISTA_DADOSSEGUNDA.AsString) = 'S') then
        vDescanso := 'SEG';

      if (Trim(fdqryLISTA_DADOSTERCA.AsString) = 'S') then
      begin
        if (Trim(fdqryLISTA_DADOSSEGUNDA.AsString) = 'S') then
          vDescanso := vDescanso + '/';
        vDescanso := vDescanso + 'TER';
      end;

      if (Trim(fdqryLISTA_DADOSQUARTA.AsString) = 'S') then
      begin
        if (Trim(fdqryLISTA_DADOSTERCA.AsString) = 'S') then
          vDescanso := vDescanso + '/';
        vDescanso := vDescanso + 'QUA';
      end;

      if (Trim(fdqryLISTA_DADOSQUINTA.AsString) = 'S') then
      begin
        if (Trim(fdqryLISTA_DADOSQUARTA.AsString) = 'S') then
          vDescanso := vDescanso + '/';
        vDescanso := vDescanso + 'QUI';
      end;

      if (Trim(fdqryLISTA_DADOSSEXTA.AsString) = 'S') then
      begin
        if (Trim(fdqryLISTA_DADOSQUINTA.AsString) = 'S') then
          vDescanso := vDescanso + '/';
        vDescanso := vDescanso + 'QUI';
      end;

      if (Trim(fdqryLISTA_DADOSSABADO.AsString) <= 'S') then
      begin
        if (Trim(fdqryLISTA_DADOSSEXTA.AsString) = 'S') then
          vDescanso := vDescanso + '/';
        vDescanso := vDescanso + 'SAB';
      end;

      if (Trim(fdqryLISTA_DADOSDOMINGO.AsString) = 'S') then
      begin
        if (Trim(fdqryLISTA_DADOSSABADO.AsString) = 'S') then
          vDescanso := vDescanso + '/';
        vDescanso := vDescanso + 'DOM';
      end;

      frxREL_ETIQ_FUNCI.variables['vDescanso'] := QuotedStr(vDescanso);

      //Pego quantidade de copias
      vQtdeCopias := StrToIntDef(edtCopias.Text, 0);

      //Entro no loop
      for i := 1 to vQtdeCopias do
      begin
//
//        RDprint.ImpF(vLinha, 01, vCodigo, [expandido]+[negrito]);
//        RDprint.ImpF(vLinha, 10, vCnpj, [comp20]);
//        RDprint.ImpF(vLinha, 23, vMesRef, []);
//        RDprint.ImpF(vLinha, 01, vEmpresa, []);
//        RDprint.ImpF(vLinha, 01, vNome, []);
//        RDprint.ImpF(vLinha, 01, vCarteira, []);
//        RDprint.ImpF(vLinha, 01, vFuncao, []);
//        RDprint.ImpF(vLinha, 01, vHrIni, [comp20]);
//        RDprint.ImpF(vLinha, 11, vHrSai, [comp20]);
//        RDprint.ImpF(vLinha, 20, vDescanso, [comp20]);

      end;

      fdqryLISTA_DADOS.Next;
    end;
  finally

  end;

end;

procedure TfrmRelMalaDireta.btnExcluirRegistroClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Deseja excluir o registro selecionado?', mtConfirmation, mbYesNo, 0) = mrYes) then
  begin
    fdmSelecao.Delete;
    fdmSelecao.Refresh;
  end;
end;

procedure TfrmRelMalaDireta.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  InserirTabelaSelecao(StrToIntDef(edtCodigoEscolha.Text, 0), Trim(edtNomeEscolha.Text));
  edtCodigoEscolha.SetFocus;
end;

procedure TfrmRelMalaDireta.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeEscolha.Clear;
  if (edtCodigoEscolha.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoEscolha.Text));
  try
    edtNomeEscolha.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodigoEscolha.Clear;
      edtNomeEscolha.Clear;
      edtCodigoEscolha.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmRelMalaDireta.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  edtNomeEscolha.Clear;
  if (edtCodigoEscolha.Text = EmptyStr) then
    Exit;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtCodigoEscolha.Text));
  try
    edtNomeEscolha.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtCodigoEscolha.Clear;
      edtNomeEscolha.Clear;
      edtCodigoEscolha.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TfrmRelMalaDireta.CarregarDadosFuncionario;
var
  vColaborador: TColaborador;
begin
  edtNomeEscolha.Clear;
  if (edtCodigoEscolha.Text = EmptyStr) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(StrToInt(edtCodigoEscolha.Text));
  try
    edtNomeEscolha.Text := vColaborador.ColNome;
    if (vColaborador.ColId = 0) then
    begin
      edtCodigoEscolha.Clear;
      edtNomeEscolha.Clear;
      edtCodigoEscolha.SetFocus;
      raise Exception.Create('Colaborador informado não existe.');
    end;
  finally
    FreeAndNil(vColaborador);
  end;
end;

procedure TfrmRelMalaDireta.CarregarDadosTransportador;
var
  vTransportador: TTransportador;
begin
  edtNomeEscolha.Clear;
  if (edtCodigoEscolha.Text = EmptyStr) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(StrToInt(edtCodigoEscolha.Text));
  try
    edtNomeEscolha.Text := vTransportador.TranspRSocialNome;
    if (vTransportador.TranspId = 0) then
    begin
      edtCodigoEscolha.Clear;
      edtNomeEscolha.Clear;
      edtCodigoEscolha.SetFocus;
      raise Exception.Create('Transportador informado não existe.');
    end;
  finally
    FreeAndNil(vTransportador);
  end;
end;

procedure TfrmRelMalaDireta.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  edtNomeEscolha.Clear;
  if (edtCodigoEscolha.Text = EmptyStr) then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoEscolha.Text));
  try
    edtNomeEscolha.Text := vVendedor.VdrApelido;
    if (vVendedor.VdrId = 0) then
    begin
      edtCodigoEscolha.Clear;
      edtNomeEscolha.Clear;
      edtCodigoEscolha.SetFocus;
      raise Exception.Create('Representante informado não existe.');
    end;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmRelMalaDireta.cbbCidadePropertiesChange(Sender: TObject);
begin
  inherited;
  if cbbCidade.Text <> EmptyStr then
  begin
    edtCEP.Text := DMCidade.fdqryLISTA_CIDADECID_CEP.AsString;
    edtUF.Text  := DMCidade.fdqryLISTA_CIDADEEST_SIGLA.AsString;
  end;
end;

procedure TfrmRelMalaDireta.edtCodigoEscolhaButtonClick(Sender: TObject);
begin
  inherited;
  case rgOpcoes.ItemIndex of
    1: PesquisarCliente;
    2: PesquisarFornecedor;
    3: PesquisarVendedor;
    4: PesquisarTransportador;
    5: PesquisarFuncionario;
  end;
end;

procedure TfrmRelMalaDireta.edtCodigoEscolhaExit(Sender: TObject);
begin
  inherited;
  try
    case rgOpcoes.ItemIndex of
      1: CarregarDadosCliente;
      2: CarregarDadosFornecedor;
      3: CarregarDadosVendedor;
      4: CarregarDadosTransportador;
      5: CarregarDadosFuncionario;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMalaDireta.FecharTabelaSelecao;
begin
  fdmSelecao.Close;
end;

procedure TfrmRelMalaDireta.FormShow(Sender: TObject);
begin
  inherited;
  UClassCidade.AbrirQueryLista;
  edtCopias.SetFocus;
  HabilitarCampos('EMPRESA');
end;

procedure TfrmRelMalaDireta.HabilitarCampos(pTipo: string);
begin
  if (pTipo = 'MANUAL') then
  begin
    pnlManual.Align := alClient;
    pnlManual.Visible := True;
    pnlOutros.Visible := False;
    rgselecao.ItemIndex := 0;
    edtDestinatario.SetFocus;
  end
  else
  if (pTipo = 'EMPRESA') then
  begin
    pnlManual.Visible := False;
    pnlOutros.Visible := False;
    FecharTabelaSelecao;
    PreparaTabelaSelecao;
  end
  else
  if (pTipo = 'CLIENTES') then
    PreparaPainel
  else
  if (pTipo = 'FORNECEDORES') then
    PreparaPainel
  else
  if (pTipo = 'REPRESENTANTES') then
    PreparaPainel
  else
  if (pTipo = 'TRANSPORTADORES') then
    PreparaPainel
  else
  if (pTipo = 'FUNCIONARIOS') then
    PreparaPainel;
end;

procedure TfrmRelMalaDireta.HabilitarCamposSelecao(pTipo: string);
begin
  if (pTipo = 'INTERVALO') then
  begin
    grpSelecao.Visible := False;
    grpCodigoIntervalo.Visible := True;
    edtCodigoInicial.SetFocus;
  end;
  if (pTipo = 'SELECAO') then
  begin
    grpSelecao.Visible := True;
    grpCodigoIntervalo.Visible := False;
    if (rgOpcoes.ItemIndex = 5) then
      cbbMes.SetFocus
    else
      edtCodigoEscolha.SetFocus;
  end;
end;

procedure TfrmRelMalaDireta.ImprimirEtiqueta;
var
  vTmEtq, vQtdeCopias, i: Integer;
  vNome, vContato, vEndereco, vBairro, vCidade: string;
  procedure IncrementaLinha();
  begin
    if (vLinha = 9) then
    begin
      //RDprint.Novapagina;
    end
    else
      vLinha := vLinha + 1;
  end;
begin
//  //Pode começar a imprimir
//  RDprint.Abrir;
//  try
//    fdqryLISTA_DADOS.First;
//    while not(fdqryLISTA_DADOS.Eof) do
//    begin
//      vNome     := EmptyStr;
//      vContato  := EmptyStr;
//      vEndereco := EmptyStr;
//      vBairro   := EmptyStr;
//      vCidade   := EmptyStr;
//
//      //Monto nome
//      if (Trim(fdqryLISTA_DADOSNOME.AsString) <> EmptyStr) then
//        vNome := fdqryLISTA_DADOSNOME.AsString;
//
//      //Monto o contato
//      if (cbbContato.ItemIndex = 1) then
//      begin
//        if (Trim(fdqryLISTA_DADOSCONTATO.AsString) <> EmptyStr) then
//          vContato := 'A/C.: ' + fdqryLISTA_DADOSCONTATO.AsString;
//      end;
//
//      //Monto o endereço
//      if (Trim(fdqryLISTA_DADOSENDERECO.AsString) <> EmptyStr) then
//        vEndereco := fdqryLISTA_DADOSENDERECO.AsString;
//      if (Trim(fdqryLISTA_DADOSNUMERO.AsString) <> EmptyStr) then
//        vEndereco := vEndereco + ', ' + fdqryLISTA_DADOSNUMERO.AsString;
//      if (Trim(fdqryLISTA_DADOSCOMPLEMENTO.AsString) <> EmptyStr) then
//        vEndereco := vEndereco + ' - ' + fdqryLISTA_DADOSCOMPLEMENTO.AsString;
//
//      //Monto bairro
//      if (Trim(fdqryLISTA_DADOSBAIRRO.AsString) <> EmptyStr) then
//        vBairro := fdqryLISTA_DADOSBAIRRO.AsString;
//
//      //Monto cidade
//      vCidade := (fdqryLISTA_DADOSCEP.AsString +
//                  ' - ' +
//                  fdqryLISTA_DADOSCIDADE.AsString +
//                  ' - ' +
//                  fdqryLISTA_DADOSESTADO.AsString);
//
//      //Pego quantidade de copias
//      vQtdeCopias := StrToIntDef(edtCopias.Text, 0);
//
//      //Entro no loop
//      for i := 1 to vQtdeCopias do
//      begin
//        vLinha  := 1;
//
//        RDprint.ImpF(vLinha, 01, '     ', []);
//        IncrementaLinha();
//
//        RDprint.ImpF(vLinha, 01, vNome, []);
//        IncrementaLinha();
//
//        RDprint.ImpF(vLinha, 01, vContato, []);
//        IncrementaLinha();
//
//        RDprint.ImpF(vLinha, 01, vEndereco, []);
//        IncrementaLinha();
//
//        RDprint.ImpF(vLinha, 01, vBairro, []);
//        IncrementaLinha();
//
//        RDprint.ImpF(vLinha, 01, vCidade, []);
//        IncrementaLinha();
//
//        RDprint.Imp(vLinha, 01, '     ');
//        IncrementaLinha();
//
//        RDprint.Imp(vLinha, 01, '     ');
//        IncrementaLinha();
//
//        RDprint.Imp(vLinha, 01, '     ');
//        IncrementaLinha();
//      end;
//
//      fdqryLISTA_DADOS.Next;
//    end;
//  finally
//    RDprint.Fechar;
//  end;
end;

procedure TfrmRelMalaDireta.ImprimirEtiquetaFuncionario;
var
  vTmEtq, vQtdeCopias, i: Integer;
  vCodigo, vCnpj, vMesRef, vEmpresa, vNome, vCarteira, vFuncao, vHrIni, vHrSai, vDescanso: string;
  procedure IncrementaLinha();
  begin
    if (vLinha = 9) then
    begin
      //RDprint.Novapagina;
    end
    else
      vLinha := vLinha + 1;
  end;
begin
//  //Pode começar a imprimir
//  RDprint.Abrir;
//  try
//    fdqryLISTA_DADOS.First;
//    while not(fdqryLISTA_DADOS.Eof) do
//    begin
//      vCodigo   := EmptyStr;
//      vCnpj     := EmptyStr;
//      vMesRef   := EmptyStr;
//      vEmpresa  := EmptyStr;
//      vNome     := EmptyStr;
//      vCarteira := EmptyStr;
//      vFuncao   := EmptyStr;
//      vHrIni    := EmptyStr;
//      vHrSai    := EmptyStr;
//      vDescanso := EmptyStr;
//
//      //Monto Código
//      if (Trim(fdqryLISTA_DADOSCODIGO.AsString) <> EmptyStr) then
//        vCodigo := FormatFloat('000', fdqryLISTA_DADOSCODIGO.AsInteger);
//
//      //Monto CNPJ Empresa
//      vCnpj := Copy(TGlobal.GetInstance.EmpCnpj, 1, 2) + '.' +
//               Copy(TGlobal.GetInstance.EmpCnpj, 3, 3) + '.' +
//               Copy(TGlobal.GetInstance.EmpCnpj, 6, 3) + '/' +
//               Copy(TGlobal.GetInstance.EmpCnpj, 9, 4) + '-' +
//               Copy(TGlobal.GetInstance.EmpCnpj, 13, 2);
//
//      //Monto mês referente
//      vMesRef := cbbMes.Text + '/' + FormatFloat('0000', edtAno.Value);
//
//      //Monto Empresa
//      vEmpresa := fdqryLISTA_DADOSEMPRESA.AsString;
//
//      //Monto Nome
//      if (Trim(fdqryLISTA_DADOSNOME.AsString) <> EmptyStr) then
//        vNome := fdqryLISTA_DADOSNOME.AsString;
//
//      //Monto Carteira Trabalho
//      if (Trim(fdqryLISTA_DADOSCARTEIRA.AsString) <> EmptyStr) then
//        vCarteira := fdqryLISTA_DADOSCARTEIRA.AsString;
//
//      if (Trim(fdqryLISTA_DADOSSERIE.AsString) <> EmptyStr) then
//        vCarteira := vCarteira + ' ' + fdqryLISTA_DADOSSERIE.AsString;
//
//      //Monto Função
//      if (Trim(fdqryLISTA_DADOSPROFISSAO.AsString) <> EmptyStr) then
//        vFuncao := fdqryLISTA_DADOSPROFISSAO.AsString;
//
//      //Monto horário
//      vHrIni  := FormatDateTime('HH:MM', fdqryLISTA_DADOSHORA_ENTRADA.AsDateTime) + ' as ' +
//                 FormatDateTime('HH:MM', fdqryLISTA_DADOSINTERVALO_INICIAL.AsDateTime);
//      vHrSai  := FormatDateTime('HH:MM', fdqryLISTA_DADOSINTERVALO_FINAL.AsDateTime) + ' as ' +
//                 FormatDateTime('HH:MM', fdqryLISTA_DADOSHORA_SAIDA.AsDateTime);
//
//      //Monto Descanso semanal
//      if (Trim(fdqryLISTA_DADOSSEGUNDA.AsString) = 'S') then
//        vDescanso := 'SEG';
//
//      if (Trim(fdqryLISTA_DADOSTERCA.AsString) = 'S') then
//      begin
//        if (Trim(fdqryLISTA_DADOSSEGUNDA.AsString) = 'S') then
//          vDescanso := vDescanso + '/';
//        vDescanso := vDescanso + 'TER';
//      end;
//
//      if (Trim(fdqryLISTA_DADOSQUARTA.AsString) = 'S') then
//      begin
//        if (Trim(fdqryLISTA_DADOSTERCA.AsString) = 'S') then
//          vDescanso := vDescanso + '/';
//        vDescanso := vDescanso + 'QUA';
//      end;
//
//      if (Trim(fdqryLISTA_DADOSQUINTA.AsString) = 'S') then
//      begin
//        if (Trim(fdqryLISTA_DADOSQUARTA.AsString) = 'S') then
//          vDescanso := vDescanso + '/';
//        vDescanso := vDescanso + 'QUI';
//      end;
//
//      if (Trim(fdqryLISTA_DADOSSEXTA.AsString) = 'S') then
//      begin
//        if (Trim(fdqryLISTA_DADOSQUINTA.AsString) = 'S') then
//          vDescanso := vDescanso + '/';
//        vDescanso := vDescanso + 'QUI';
//      end;
//
//      if (Trim(fdqryLISTA_DADOSSABADO.AsString) <= 'S') then
//      begin
//        if (Trim(fdqryLISTA_DADOSSEXTA.AsString) = 'S') then
//          vDescanso := vDescanso + '/';
//        vDescanso := vDescanso + 'SAB';
//      end;
//
//      if (Trim(fdqryLISTA_DADOSDOMINGO.AsString) = 'S') then
//      begin
//        if (Trim(fdqryLISTA_DADOSSABADO.AsString) = 'S') then
//          vDescanso := vDescanso + '/';
//        vDescanso := vDescanso + 'DOM';
//      end;
//
//      //Pego quantidade de copias
//      vQtdeCopias := StrToIntDef(edtCopias.Text, 0);
//
//      //Entro no loop
//      for i := 1 to vQtdeCopias do
//      begin
//        vLinha  := 1;
//
//        RDprint.ImpF(vLinha, 01, '     ', []);
//        IncrementaLinha();
//
//        RDprint.ImpF(vLinha, 01, vCodigo, [expandido]+[negrito]);
//        RDprint.ImpF(vLinha, 10, vCnpj, [comp20]);
//        RDprint.ImpF(vLinha, 23, vMesRef, []);
//        IncrementaLinha();
//
//        RDprint.ImpF(vLinha, 01, vEmpresa, []);
//        IncrementaLinha();
//
//        RDprint.ImpF(vLinha, 01, vNome, []);
//        IncrementaLinha();
//
//        RDprint.ImpF(vLinha, 01, vCarteira, []);
//        IncrementaLinha();
//
//        RDprint.ImpF(vLinha, 01, vFuncao, []);
//        IncrementaLinha();
//
//        RDprint.ImpF(vLinha, 01, vHrIni, [comp20]);
//        RDprint.ImpF(vLinha, 11, vHrSai, [comp20]);
//        RDprint.ImpF(vLinha, 20, vDescanso, [comp20]);
//        IncrementaLinha();
//
//        RDprint.Imp(vLinha, 01, '     ');
//        IncrementaLinha();
//
//        RDprint.Imp(vLinha, 01, '     ');
//        IncrementaLinha();
//      end;
//
//      fdqryLISTA_DADOS.Next;
//    end;
//  finally
//    RDprint.Fechar;
//  end;
end;

procedure TfrmRelMalaDireta.PreparaEtiquetaCliente;
begin
  fdqryLISTA_DADOS.Close;
  fdqryLISTA_DADOS.SQL.Clear;
  fdqryLISTA_DADOS.SQL.Add(' select                                                                           ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_cliente.cli_rsocial_nome) as NOME,                                        ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_cliente.cli_contato) as CONTATO,                                          ');
  fdqryLISTA_DADOS.SQL.Add('   case :pEndereco when ''NORMAL'' then tb_cliente.cli_endereco                  ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''ENTREGA'' then tb_cliente.cli_endereco_entrega         ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''COBRANCA'' then tb_cliente.cli_endereco_cobranca       ');
  fdqryLISTA_DADOS.SQL.Add('   end as ENDERECO,                                                              ');
  fdqryLISTA_DADOS.SQL.Add('   case :pEndereco when ''NORMAL'' then tb_cliente.cli_numero                    ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''ENTREGA'' then tb_cliente_end_ent.endt_numero          ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''COBRANCA'' then tb_cliente_end_cob.endc_numero         ');
  fdqryLISTA_DADOS.SQL.Add('   end as NUMERO,                                                                ');
  fdqryLISTA_DADOS.SQL.Add('   case :pEndereco when ''NORMAL'' then tb_cliente.cli_complemento               ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''ENTREGA'' then tb_cliente_end_ent.endt_complemento     ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''COBRANCA'' then tb_cliente_end_cob.endc_complemento    ');
  fdqryLISTA_DADOS.SQL.Add('   end as COMPLEMENTO,                                                           ');
  fdqryLISTA_DADOS.SQL.Add('   case :pEndereco when ''NORMAL'' then tb_cliente.cli_bairro                    ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''ENTREGA'' then tb_cliente_end_ent.endt_bairro          ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''COBRANCA'' then tb_cliente_end_cob.endc_bairro         ');
  fdqryLISTA_DADOS.SQL.Add('   end as BAIRRO,                                                                ');
  fdqryLISTA_DADOS.SQL.Add('   case :pEndereco when ''NORMAL'' then tb_cliente.cli_cep                       ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''ENTREGA'' then tb_cliente_end_ent.endt_cep             ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''COBRANCA'' then tb_cliente_end_cob.endc_cep            ');
  fdqryLISTA_DADOS.SQL.Add('   end as CEP,                                                                   ');
  fdqryLISTA_DADOS.SQL.Add('   case :pEndereco when ''NORMAL'' then tb_cidade.cid_nome                       ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''ENTREGA'' then tb_cidade_entrega.cid_nome              ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''COBRANCA'' then tb_cidade_cobranca.cid_nome            ');
  fdqryLISTA_DADOS.SQL.Add('   end as CIDADE,                                                                ');
  fdqryLISTA_DADOS.SQL.Add('   case :pEndereco when ''NORMAL'' then tb_estado.est_sigla                      ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''ENTREGA'' then tb_estado_entrega.est_sigla             ');
  fdqryLISTA_DADOS.SQL.Add('                   when ''COBRANCA'' then tb_estado_cobranca.est_sigla           ');
  fdqryLISTA_DADOS.SQL.Add('   end as ESTADO,                                                                ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CODIGO,                             ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as EMPRESA,                            ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CARTEIRA,                           ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as SERIE,                              ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as PROFISSAO,                          ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as HORA_ENTRADA,               ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as INTERVALO_INICIAL,          ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as INTERVALO_FINAL,            ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as HORA_SAIDA,                 ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as DOMINGO,                           ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SEGUNDA,                           ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as TERCA,                             ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as QUARTA,                            ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as QUINTA,                            ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SEXTA,                             ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SABADO                             ');
  fdqryLISTA_DADOS.SQL.Add(' from tb_cliente                                                                  ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cidade.cid_id)        ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)         ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_cliente_end_ent on (tb_cliente.cli_id = tb_cliente_end_ent.endt_cliente)                          ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_cidade tb_cidade_entrega on (tb_cliente_end_ent.endt_cidade = tb_cidade_entrega.cid_id)           ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_estado tb_estado_entrega on (tb_cidade_entrega.cid_estado = tb_estado_entrega.est_id)             ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_cliente_end_cob on (tb_cliente.cli_id = tb_cliente_end_cob.endc_cliente)                          ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_cidade tb_cidade_cobranca on (tb_cliente_end_cob.endc_cidade = tb_cidade_cobranca.cid_id)         ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_estado tb_estado_cobranca on (tb_cidade_cobranca.cid_estado = tb_estado_cobranca.est_id)          ');
  fdqryLISTA_DADOS.SQL.Add(' where                                                                            ');

  if rgSelecao.ItemIndex = 0 then
    fdqryLISTA_DADOS.SQL.Add('     (tb_cliente.cli_id between ' + FloatToStr(edtCodigoInicial.Value) + ' and ' + FloatToStr(edtCodigoFinal.Value) + ') ')
  else
    fdqryLISTA_DADOS.SQL.Add(MontaSqlSelecao('tb_cliente.cli_id'));

  if rgOrdem.ItemIndex = 0 then
    fdqryLISTA_DADOS.SQL.Add(' order by tb_cliente.cli_id ')
  else
  if rgOrdem.ItemIndex = 1 then
    fdqryLISTA_DADOS.SQL.Add(' order by NOME ')
  else
  if rgOrdem.ItemIndex = 2 then
    fdqryLISTA_DADOS.SQL.Add(' order by ENDERECO ');

  if rgEndereco.ItemIndex = 0 then
    fdqryLISTA_DADOS.ParamByName('pEndereco').AsString := 'NORMAL'
  else
  if rgEndereco.ItemIndex = 1 then
    fdqryLISTA_DADOS.ParamByName('pEndereco').AsString := 'ENTREGA'
  else
  if rgEndereco.ItemIndex = 2 then
    fdqryLISTA_DADOS.ParamByName('pEndereco').AsString := 'COBRANCA';

  fdqryLISTA_DADOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqllistadados.txt');

  fdqryLISTA_DADOS.Open;
end;

procedure TfrmRelMalaDireta.PreparaEtiquetaEmpresa;
begin
  fdqryLISTA_DADOS.Close;
  fdqryLISTA_DADOS.SQL.Clear;
  fdqryLISTA_DADOS.SQL.Add(' select                                          ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_empresa.emp_razao_social) as NOME,        ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CONTATO,                            ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_empresa.emp_endereco) as ENDERECO,        ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_empresa.emp_complemento) as COMPLEMENTO,  ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_empresa.emp_numero) as NUMERO,            ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_empresa.emp_bairro) as BAIRRO,            ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_empresa.emp_cep) as CEP,                  ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_cidade.cid_nome) as CIDADE,               ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_estado.est_sigla) as ESTADO,              ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CODIGO,                             ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as EMPRESA,                            ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CARTEIRA,                           ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as SERIE,                              ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as PROFISSAO,                          ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as HORA_ENTRADA,               ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as INTERVALO_INICIAL,          ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as INTERVALO_FINAL,            ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as HORA_SAIDA,                 ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as DOMINGO,                           ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SEGUNDA,                           ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as TERCA,                             ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as QUARTA,                            ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as QUINTA,                            ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SEXTA,                             ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SABADO                             ');
  fdqryLISTA_DADOS.SQL.Add(' from tb_empresa                                                           ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_cidade on (tb_empresa.emp_cidade = tb_cidade.cid_id) ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)  ');
  fdqryLISTA_DADOS.SQL.Add(' where                                                                     ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_empresa.emp_id = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')       ');

  fdqryLISTA_DADOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqllistadados.txt');

  fdqryLISTA_DADOS.Open;
  fdqryLISTA_DADOS.Refresh;
end;

procedure TfrmRelMalaDireta.PreparaEtiquetaFornecedor;
begin
  fdqryLISTA_DADOS.Close;
  fdqryLISTA_DADOS.SQL.Clear;
  fdqryLISTA_DADOS.SQL.Add(' select                                             ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_fornecedor.for_rsocial_nome) as NOME,        ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_fornecedor.for_contato) as CONTATO,          ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_fornecedor.for_endereco) as ENDERECO,        ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_fornecedor.for_numero) as NUMERO,            ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_fornecedor.for_complemento) as COMPLEMENTO,  ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_fornecedor.for_bairro) as BAIRRO,            ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_fornecedor.for_cep) as CEP,                  ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_cidade.cid_nome) as CIDADE,                  ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_estado.est_sigla) as ESTADO,                 ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CODIGO,                                ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as EMPRESA,                               ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CARTEIRA,                              ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as SERIE,                                 ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as PROFISSAO,                             ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as HORA_ENTRADA,                  ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as INTERVALO_INICIAL,             ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as INTERVALO_FINAL,               ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as HORA_SAIDA,                    ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as DOMINGO,                              ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SEGUNDA,                              ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as TERCA,                                ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as QUARTA,                               ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as QUINTA,                               ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SEXTA,                                ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SABADO                                ');
  fdqryLISTA_DADOS.SQL.Add(' from tb_fornecedor                                                               ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_cidade on (tb_fornecedor.for_cidade = tb_cidade.cid_id)        ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)         ');
  fdqryLISTA_DADOS.SQL.Add(' where                                                                            ');

  if rgSelecao.ItemIndex = 0 then
    fdqryLISTA_DADOS.SQL.Add('     (tb_fornecedor.for_id between ' + FloatToStr(edtCodigoInicial.Value) + ' and ' + FloatToStr(edtCodigoFinal.Value) + ') ')
  else
    fdqryLISTA_DADOS.SQL.Add(MontaSqlSelecao('tb_fornecedor.for_id'));

  if rgEndereco.ItemIndex = 0 then
    fdqryLISTA_DADOS.SQL.Add(' order by tb_fornecedor.for_id ')
  else
  if rgEndereco.ItemIndex = 1 then
    fdqryLISTA_DADOS.SQL.Add(' order by NOME ')
  else
  if rgEndereco.ItemIndex = 2 then
    fdqryLISTA_DADOS.SQL.Add(' order by ENDERECO ');

  fdqryLISTA_DADOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqllistadados.txt');

  fdqryLISTA_DADOS.Open;
  fdqryLISTA_DADOS.Refresh;
end;

procedure TfrmRelMalaDireta.PreparaEtiquetaFuncionario;
begin
  fdqryLISTA_DADOS.Close;
  fdqryLISTA_DADOS.SQL.Clear;
  fdqryLISTA_DADOS.SQL.Add(' select                                                         ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CONTATO,                                           ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as ENDERECO,                                          ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as NUMERO,                                            ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as COMPLEMENTO,                                       ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as BAIRRO,                                            ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CEP,                                               ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CIDADE,                                            ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as ESTADO,                                            ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_razao_social_registrada) as EMPRESA,     ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_cartao_ponto) as CODIGO,                 ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_nome) as NOME,                           ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_carteira_trabalho) as CARTEIRA,          ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_serie) as SERIE,                         ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_profissao) as PROFISSAO,                 ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_horario_entrada) as HORA_ENTRADA,        ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_intervalo_inciail) as INTERVALO_INICIAL, ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_intervalo_final) as INTERVALO_FINAL,     ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_horario_saida) as HORA_SAIDA,            ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_descanso_domingo) as DOMINGO,            ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_descanso_segunda) as SEGUNDA,            ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_descanso_terca) as TERCA,                ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_descanso_quarta) as QUARTA,              ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_descanso_quinta) as QUINTA,              ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_descanso_sexta) as SEXTA,                ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_colaborador.col_descanso_sabado) as SABADO               ');
  fdqryLISTA_DADOS.SQL.Add(' from tb_colaborador                                            ');
  fdqryLISTA_DADOS.SQL.Add(' where                                                          ');

  if rgSelecao.ItemIndex = 0 then
    fdqryLISTA_DADOS.SQL.Add('     (tb_colaborador.col_id between ' + FloatToStr(edtCodigoInicial.Value) + ' and ' + FloatToStr(edtCodigoFinal.Value) + ') ')
  else
    fdqryLISTA_DADOS.SQL.Add(MontaSqlSelecao('tb_colaborador.col_id'));

  if rgEndereco.ItemIndex = 0 then
    fdqryLISTA_DADOS.SQL.Add(' order by NOME ')
  else
  if rgEndereco.ItemIndex = 1 then
    fdqryLISTA_DADOS.SQL.Add(' order by NOME ');

  fdqryLISTA_DADOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqllistadados.txt');

  fdqryLISTA_DADOS.Open;
  fdqryLISTA_DADOS.Refresh;



end;

procedure TfrmRelMalaDireta.PreparaEtiquetaManual;
var
  vTmEtq, vQtdeCopias, i: Integer;
  vNome, vContato, vEndereco, vBairro, vCidade: string;
//  procedure IncrementaLinha();
//  begin
//    if (vLinha = 9) then
//    begin
//      RDprint.Novapagina;
//    end
//    else
//      vLinha := vLinha + 1;
//  end;
begin
//  //Pode começar a imprimir
//  //RDprint.Abrir;
//  try
//    vNome     := EmptyStr;
//    vContato  := EmptyStr;
//    vEndereco := EmptyStr;
//    vBairro   := EmptyStr;
//    vCidade   := EmptyStr;
//
//    //Monto nome
//    if (Trim(edtDestinatario.Text) <> EmptyStr) then
//      vNome := edtDestinatario.Text;
//
//    //Monto o contato
//    if (cbbContato.ItemIndex = 1) then
//    begin
//      if (Trim(edtContatoManual.Text) <> EmptyStr) then
//        vContato := 'A/C.: ' + edtContatoManual.Text;
//    end;
//
//    //Monto o endereço
//    if (Trim(edtEndereco.Text) <> EmptyStr) then
//      vEndereco := edtEndereco.Text;
//
//    //Monto bairro
//    if (Trim(edtBairro.Text) <> EmptyStr) then
//      vBairro := edtBairro.Text;
//
//    //Monto cidade
//    vCidade := (edtCEP.Text +
//                ' - ' +
//                cbbCidade.Text +
//                ' - ' +
//                edtUF.Text);
//
//    //Pego quantidade de copias
//    vQtdeCopias := StrToIntDef(edtCopias.Text, 0);
//
//    //Entro no loop
//    for i := 1 to vQtdeCopias do
//    begin
//      vLinha  := 1;
//
////      RDprint.ImpF(vLinha, 01, '     ', []);
////      IncrementaLinha();
////
////      RDprint.ImpF(vLinha, 01, vNome, []);
////      IncrementaLinha();
////
////      RDprint.ImpF(vLinha, 01, vContato, []);
////      IncrementaLinha();
////
////      RDprint.ImpF(vLinha, 01, vEndereco, []);
////      IncrementaLinha();
////
////      RDprint.ImpF(vLinha, 01, vBairro, []);
////      IncrementaLinha();
////
////      RDprint.ImpF(vLinha, 01, vCidade, []);
////      IncrementaLinha();
////
////      RDprint.Imp(vLinha, 01, '     ');
////      IncrementaLinha();
////
////      RDprint.Imp(vLinha, 01, '     ');
////      IncrementaLinha();
////
////      RDprint.Imp(vLinha, 01, '     ');
////      IncrementaLinha();
//    end;
//  finally
////    RDprint.Fechar;
//  end;

    PreparaEtiquetaManualReport;
    frxREL_ETIQUETA_MANUAL.PrepareReport();
    frxREL_ETIQUETA_MANUAL.ShowReport();

end;

procedure TfrmRelMalaDireta.PreparaEtiquetaManualReport;
var
  vTmEtq, vQtdeCopias, i: Integer;
  vNome, vContato, vEndereco, vBairro, vCidade: string;

begin
  try
    vNome     := EmptyStr;
    vContato  := EmptyStr;
    vEndereco := EmptyStr;
    vBairro   := EmptyStr;
    vCidade   := EmptyStr;

    //Monto nome
    if (Trim(edtDestinatario.Text) <> EmptyStr) then
      vNome := edtDestinatario.Text;
      frxREL_ETIQUETA_MANUAL.variables['vNome'] := QuotedStr(vNome);

    //Monto o contato
    if (cbbContato.ItemIndex = 1) then
    begin
      if (Trim(edtContatoManual.Text) <> EmptyStr) then
        vContato := 'A/C.: ' + edtContatoManual.Text;
        frxREL_ETIQUETA_MANUAL.variables['vContato'] := QuotedStr(vContato);
    end;

    //Monto o endereço
    if (Trim(edtEndereco.Text) <> EmptyStr) then
      vEndereco := edtEndereco.Text;
      frxREL_ETIQUETA_MANUAL.variables['vEndereco'] := QuotedStr(vEndereco);

    //Monto bairro
    if (Trim(edtBairro.Text) <> EmptyStr) then
      vBairro := edtBairro.Text;
      frxREL_ETIQUETA_MANUAL.variables['vBairro'] := QuotedStr(vBairro);

    //Monto cidade
    vCidade := (edtCEP.Text +
                ' - ' +
                cbbCidade.Text +
                ' - ' +
                edtUF.Text);
    frxREL_ETIQUETA_MANUAL.variables['vCidade'] := QuotedStr(vCidade);

    //Pego quantidade de copias
    vQtdeCopias := StrToIntDef(edtCopias.Text, 0);

    //Entro no loop
    for i := 1 to vQtdeCopias do
    begin

    end;
  finally

  end;

end;

procedure TfrmRelMalaDireta.PreparaEtiquetaTransportador;
begin
  fdqryLISTA_DADOS.Close;
  fdqryLISTA_DADOS.SQL.Clear;
  fdqryLISTA_DADOS.SQL.Add(' select                                                  ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_transportador.transp_rsocial_nome) as NOME,       ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_transportador.transp_contato) as CONTATO,         ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_transportador.transp_endereco) as ENDERECO,       ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_transportador.transp_numero) as NUMERO,           ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_transportador.transp_complemento) as COMPLEMENTO, ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_transportador.transp_bairro) as BAIRRO,           ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_transportador.transp_cep) as CEP,                 ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_cidade.cid_nome) as CIDADE,                       ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_estado.est_sigla) as ESTADO,                      ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CODIGO,                                     ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as EMPRESA,                                    ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CARTEIRA,                                   ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as SERIE,                                      ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as PROFISSAO,                                  ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as HORA_ENTRADA,                       ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as INTERVALO_INICIAL,                  ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as INTERVALO_FINAL,                    ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as HORA_SAIDA,                         ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as DOMINGO,                                   ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SEGUNDA,                                   ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as TERCA,                                     ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as QUARTA,                                    ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as QUINTA,                                    ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SEXTA,                                     ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SABADO                                     ');
  fdqryLISTA_DADOS.SQL.Add(' from tb_transportador                                                            ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_cidade on (tb_transportador.transp_cidade = tb_cidade.cid_id)       ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)         ');
  fdqryLISTA_DADOS.SQL.Add(' where                                                                            ');

  if rgSelecao.ItemIndex = 0 then
    fdqryLISTA_DADOS.SQL.Add('     (tb_transportador.transp_id between ' + FloatToStr(edtCodigoInicial.Value) + ' and ' + FloatToStr(edtCodigoFinal.Value) + ') ')
  else
    fdqryLISTA_DADOS.SQL.Add(MontaSqlSelecao('tb_transportador.transp_id'));

  if rgEndereco.ItemIndex = 0 then
    fdqryLISTA_DADOS.SQL.Add(' order by tb_transportador.transp_id ')
  else
  if rgEndereco.ItemIndex = 1 then
    fdqryLISTA_DADOS.SQL.Add(' order by NOME ')
  else
  if rgEndereco.ItemIndex = 2 then
    fdqryLISTA_DADOS.SQL.Add(' order by ENDERECO ');

  fdqryLISTA_DADOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqllistadados.txt');

  fdqryLISTA_DADOS.Open;
  fdqryLISTA_DADOS.Refresh;
end;

procedure TfrmRelMalaDireta.PreparaEtiquetaVendedor;
begin
  fdqryLISTA_DADOS.Close;
  fdqryLISTA_DADOS.SQL.Clear;
  fdqryLISTA_DADOS.SQL.Add(' select                                             ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_vendedor.vdr_rsocial_nome) as NOME,          ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_vendedor.vdr_contato) as CONTATO,            ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_vendedor.vdr_endereco) as ENDERECO,          ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_vendedor.vdr_numero) as NUMERO,              ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_vendedor.vdr_complemento) as COMPLEMENTO,    ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_vendedor.vdr_bairro) as BAIRRO,              ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_vendedor.vdr_cep) as CEP,                    ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_cidade.cid_nome) as CIDADE,                  ');
  fdqryLISTA_DADOS.SQL.Add('   (tb_estado.est_sigla) as ESTADO,                 ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CODIGO,                                ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as EMPRESA,                               ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as CARTEIRA,                              ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as SERIE,                                 ');
  fdqryLISTA_DADOS.SQL.Add('   ('''') as PROFISSAO,                             ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as HORA_ENTRADA,                  ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as INTERVALO_INICIAL,             ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as INTERVALO_FINAL,               ');
  fdqryLISTA_DADOS.SQL.Add('   (current_time) as HORA_SAIDA,                    ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as DOMINGO,                              ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SEGUNDA,                              ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as TERCA,                                ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as QUARTA,                               ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as QUINTA,                               ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SEXTA,                                ');
  fdqryLISTA_DADOS.SQL.Add('   (''N'') as SABADO                                ');
  fdqryLISTA_DADOS.SQL.Add(' from tb_vendedor                                                                 ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_cidade on (tb_vendedor.vdr_cidade = tb_cidade.cid_id)       ');
  fdqryLISTA_DADOS.SQL.Add('   left outer join tb_estado on (tb_cidade.cid_estado = tb_estado.est_id)         ');
  fdqryLISTA_DADOS.SQL.Add(' where                                                                            ');

  if rgSelecao.ItemIndex = 0 then
    fdqryLISTA_DADOS.SQL.Add('     (tb_vendedor.vdr_id between ' + FloatToStr(edtCodigoInicial.Value) + ' and ' + FloatToStr(edtCodigoFinal.Value) + ') ')
  else
    fdqryLISTA_DADOS.SQL.Add(MontaSqlSelecao('tb_vendedor.vdr_id'));

  if rgEndereco.ItemIndex = 0 then
    fdqryLISTA_DADOS.SQL.Add(' order by tb_vendedor.vdr_id ')
  else
  if rgEndereco.ItemIndex = 1 then
    fdqryLISTA_DADOS.SQL.Add(' order by NOME ')
  else
  if rgEndereco.ItemIndex = 2 then
    fdqryLISTA_DADOS.SQL.Add(' order by ENDERECO ');

  fdqryLISTA_DADOS.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqllistadados.txt');

  fdqryLISTA_DADOS.Open;
  fdqryLISTA_DADOS.Refresh;
end;

procedure TfrmRelMalaDireta.PreparaPainel;
begin
  pnlOutros.Align := alClient;
  pnlManual.Visible := False;
  pnlOutros.Visible := True;
  grpSelecao.Visible := False;
  grpCodigoIntervalo.Visible := True;
  rgselecao.ItemIndex := 0;
  FecharTabelaSelecao;
  PreparaTabelaSelecao;
  if (rgOpcoes.ItemIndex = 5) then
  begin
    grpMesReferente.Visible := True;
    grpSelecao.Height := 290;
    cxgrdCadastro.Height := 241;
    edtAno.Text := FormatDateTime('YYYY', getNow);
    cbbMes.SetFocus;
  end
  else
  begin
    grpMesReferente.Visible := False;
    grpSelecao.Height := 357;
    cxgrdCadastro.Height := 307;
    edtCodigoInicial.SetFocus;
  end;
  edtCodigoEscolha.Clear;
  edtNomeEscolha.Clear;
end;

procedure TfrmRelMalaDireta.InserirTabelaSelecao(pCodigo: Integer;
  pDescricao: string);
begin
  if (pCodigo > 0) then
  begin
    fdmSelecao.Insert;
      fdqrySelecaoSEL_CODIGO.AsInteger := pCodigo;
      fdqrySelecaoSEL_NOME.AsString  := pDescricao;
    fdmSelecao.Post;
    fdmSelecao.Refresh;
    fdmSelecao.Last;
  end;
  edtCodigoEscolha.Clear;
  edtNomeEscolha.Clear;
end;

function TfrmRelMalaDireta.MontaSqlSelecao(pCampo: string): string;
var
  vSql: string;
begin
  vSql := EmptyStr;
  if (fdmSelecao.RecordCount > 0) then
  begin
    fdmSelecao.First;
    vSql := '(';
    while not(fdmSelecao.Eof) do
    begin
      vSql := vSql + '(' + pCampo + ' = ' + fdqrySelecaoSEL_CODIGO.AsString + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TfrmRelMalaDireta.PesquisarCliente;
begin
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        edtCodigoEscolha.SetFocus;
      end
      else
        edtCodigoEscolha.SetFocus;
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

procedure TfrmRelMalaDireta.PesquisarFornecedor;
begin
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 840, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsString;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMalaDireta.PesquisarFuncionario;
begin
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaboradores';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosFuncionario;
        edtCodigoEscolha.SetFocus;
      end
      else
        edtCodigoEscolha.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMalaDireta.PesquisarTransportador;
begin
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsString;
        CarregarDadosTransportador;
        edtCodigoEscolha.SetFocus;
      end
      else
        edtCodigoEscolha.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassTransportador.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMalaDireta.PesquisarVendedor;
begin
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
        edtCodigoEscolha.SetFocus;
      end
      else
        edtCodigoEscolha.SetFocus;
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

procedure TfrmRelMalaDireta.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

procedure TfrmRelMalaDireta.rgSelecaoClick(Sender: TObject);
begin
  inherited;
  case rgSelecao.ItemIndex of
    0: HabilitarCamposSelecao('INTERVALO');
    1: HabilitarCamposSelecao('SELECAO');
  end;
end;

procedure TfrmRelMalaDireta.rgOpcoesClick(Sender: TObject);
begin
  inherited;
  case rgOpcoes.ItemIndex of
    0: HabilitarCampos('EMPRESA');
    1: HabilitarCampos('CLIENTES');
    2: HabilitarCampos('FORNECEDORES');
    3: HabilitarCampos('REPRESENTANTES');
    4: HabilitarCampos('TRANSPORTADORES');
    5: HabilitarCampos('FUNCIONARIOS');
    6: HabilitarCampos('MANUAL');
  end;
end;

end.
