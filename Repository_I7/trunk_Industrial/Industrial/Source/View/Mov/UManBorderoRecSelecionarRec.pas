unit UManBorderoRecSelecionarRec;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxEdit, Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid, Vcl.Mask, JvToolEdit, cxTextEdit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxCheckBox,
  cxImageComboBox, Vcl.ImgList, cxGridCustomTableView, cxGridTableView,
  cxGridCustomView, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, cxCalc, System.ImageList, System.StrUtils, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, UClassClienteGrupo, UDMClienteGrupo,
  UClassRecebimento;

type
  TFrmManBorderoRecSelecionarRec = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    pnlRodape: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdRecebimentosLevel1: TcxGridLevel;
    grpSelecionados: TGroupBox;
    Label9: TLabel;
    lblQtCred_Selecionado: TLabel;
    Label11: TLabel;
    lblTotalCred_Selecionado: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    lblQtRecebimento_Selecionado: TLabel;
    lblTotalRecebimento_Selecionado: TLabel;
    cxgrdRecebimentosDBTableView1REC_SELECIONADO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    Label6: TLabel;
    Label4: TLabel;
    edtVenctoInicial: TJvDateEdit;
    edtVenctoFinal: TJvDateEdit;
    ilRecebimento: TImageList;
    Label1: TLabel;
    Label2: TLabel;
    lblQtdeJuros_Selecionado: TLabel;
    lblTotalJuros_Selecionado: TLabel;
    btnFiltrar: TBitBtn;
    lbl1: TLabel;
    lbl2: TLabel;
    edtRazaoSocial: TcxTextEdit;
    edtCodCliente: TJvComboEdit;
    cxgrdRecebimentosDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_JUROS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1FC_DIAS_ATRASO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1FC_VALOR_RECEBER: TcxGridDBColumn;
    cxstylCor4: TcxStyle;
    cxgrdRecebimentosDBTableView1JUROS_ABERTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_VALOR_MULTA: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxstylCorFocus: TcxStyle;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_SISTEMA: TcxGridDBColumn;
    Label3: TLabel;
    Label5: TLabel;
    edtDescricaoGrupo: TcxTextEdit;
    edtGrupoCliente: TJvComboEdit;
    cxgrdRecebimentosDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1CLI_GRUPO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1CLIG_DESCRICAO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    GroupBox1: TGroupBox;
    btnDesmarcarJuros: TBitBtn;
    btnMarcarJuros: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure edtVenctoInicialExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCodClienteExit(Sender: TObject);
    procedure edtCodClienteButtonClick(Sender: TObject);
    procedure edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdRecebimentosDBTableView1REC_COBRAR_JUROSPropertiesChange(
      Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1REC_JUROSPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTOPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1DataControllerFilterChanged(
      Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure edtGrupoClienteExit(Sender: TObject);
    procedure edtGrupoClienteButtonClick(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1REC_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure btnMarcarJurosClick(Sender: TObject);
    procedure btnDesmarcarJurosClick(Sender: TObject);
  private
    { Private declarations }
    procedure TotalizarSelecao();
    procedure CarregarDadosCliente();
    procedure CarregarDadosGrupoCliente();
  public
    { Public declarations }
  end;

var
  FrmManBorderoRecSelecionarRec: TFrmManBorderoRecSelecionarRec;
  vSqlPadrao: string;

implementation

{$R *.dfm}

uses UDMBorderoRecebimento, UClassBorderoRecebimento, UClassGlobal, UClassCliente, UntPesquisar, UDMCliente;

procedure TFrmManBorderoRecSelecionarRec.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBorderoRecSelecionarRec.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Active) then
      UClassBorderoRecebimento.IncluirBorderoRecebimentoSelecionados();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoRecSelecionarRec.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoRecebimento.MarcarRecebimentos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoRecSelecionarRec.btnDesmarcarJurosClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassBorderoRecebimento.MarcarJurosSelecionados('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoRecSelecionarRec.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtVenctoFinal.Date < edtVenctoInicial.Date) then
    begin
      raise Exception.Create('A Data de Vencimento Inicial não pode ser maior que a Data de Vencimento Final');
      edtVenctoInicial.SetFocus;
    end;
    UClassRecebimento.DesmarcarTodosRecebimentosSelecionados(DMBorderoRecebimento.fdtrnsBorderoRecebimento);
    UClassBorderoRecebimento.FiltrarQuerySelecionarRecebimentos(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger, StrToIntDef(edtCodCliente.Text, 0), StrToIntDef(edtGrupoCliente.Text, 0), edtVenctoInicial.Date, edtVenctoFinal.Date);
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoRecSelecionarRec.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoRecebimento.MarcarRecebimentos('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoRecSelecionarRec.btnMarcarJurosClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoRecebimento.MarcarJurosSelecionados('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoRecSelecionarRec.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodCliente.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodCliente.Text));
  try
    edtRazaoSocial.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        edtCodCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodCliente.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        edtCodCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodCliente.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManBorderoRecSelecionarRec.CarregarDadosGrupoCliente;
var
  vGrupo: TClienteGrupo;
begin
  if (edtGrupoCliente.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vGrupo := UClassClienteGrupo.RetornaDadosGrupoCliente(StrToInt(edtGrupoCliente.Text));
  try
    edtDescricaoGrupo.Text := vGrupo.CGruDescricao;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vGrupo.CGruId = 0) then
      begin
        edtGrupoCliente.Clear;
        edtDescricaoGrupo.Clear;
        raise Exception.Create('Grupo de Cliente informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vGrupo);
  end;
end;

procedure TFrmManBorderoRecSelecionarRec.cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Refresh;
end;

procedure TFrmManBorderoRecSelecionarRec.cxgrdRecebimentosDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdRecebimentosDBTableView1FC_DIAS_ATRASO.Index] > 0)then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmManBorderoRecSelecionarRec.cxgrdRecebimentosDBTableView1DataControllerFilterChanged(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManBorderoRecSelecionarRec.cxgrdRecebimentosDBTableView1REC_COBRAR_JUROSPropertiesChange(
  Sender: TObject);
begin
  inherited;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Refresh;
end;

procedure TFrmManBorderoRecSelecionarRec.cxgrdRecebimentosDBTableView1REC_JUROSPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Refresh;
end;

procedure TFrmManBorderoRecSelecionarRec.cxgrdRecebimentosDBTableView1REC_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if not(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Active) then
    Exit;

  TotalizarSelecao;
end;

procedure TFrmManBorderoRecSelecionarRec.edtCodClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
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

procedure TFrmManBorderoRecSelecionarRec.edtCodClienteExit(Sender: TObject);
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

procedure TFrmManBorderoRecSelecionarRec.edtCodClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodCliente.text = EmptyStr) then
    edtCodClienteButtonClick(self);
end;

procedure TFrmManBorderoRecSelecionarRec.edtGrupoClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassClienteGrupo.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupos de Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtGrupoCliente.Text := DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTECLIG_ID.AsString;
        CarregarDadosGrupoCliente;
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

procedure TFrmManBorderoRecSelecionarRec.edtGrupoClienteExit(Sender: TObject);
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

procedure TFrmManBorderoRecSelecionarRec.edtVenctoInicialExit(Sender: TObject);
begin
  inherited;
  if (edtVenctoInicial.Date > edtVenctoFinal.Date) then
     edtVenctoFinal.Date  := edtVenctoInicial.Date;
end;

procedure TFrmManBorderoRecSelecionarRec.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Fechar Query Selecionar Recebimentos
  UClassBorderoRecebimento.FecharQuerySelecionarRecebimentos();
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Text := vSqlPadrao;
  cxgrdRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  // Limpar Seleção dos documentos
  UClassRecebimento.DesmarcarTodosRecebimentosSelecionados(DMBorderoRecebimento.fdtrnsBorderoRecebimento);
  if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
    DmBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;
end;

procedure TFrmManBorderoRecSelecionarRec.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnFiltrar.Click;
end;

procedure TFrmManBorderoRecSelecionarRec.FormShow(Sender: TObject);
begin
  inherited;
  // Abrir Query Selecionar Recebimentos
  cxgrdRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  vSqlPadrao := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Text;
  // Se tem Fornecedor
  if (ParametroAbertura.pInteger02 > 0) then
  begin
    UClassBorderoRecebimento.AbrirQuerySelecionarRecebimentos(ParametroAbertura);
    UClassRecebimento.DesmarcarTodosRecebimentosSelecionados(DMBorderoRecebimento.fdtrnsBorderoRecebimento);
    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DmBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;
    if (ParametroAbertura.pInteger02 > 0) then
      edtCodCliente.Text := IntToStr(ParametroAbertura.pInteger02);
    CarregarDadosCliente;
  end
  else
  begin
    edtVenctoInicial.Date := getDate;
    edtVenctoFinal.Date   := getDate;
    btnFiltrar.Click;
  end;

  CarregarDadosCliente;
  TotalizarSelecao;
  cxgrdRecebimentos.SetFocus;
end;

procedure TFrmManBorderoRecSelecionarRec.TotalizarSelecao;
var
  qtCredSelecionado, qtRecSelecionado, qtJurosSelecionado, qtSel: Integer;
  vlCredSelecionado, vlRecSelecionado, vlJurosSelecionado: Real;
  reg: TBookmark;
begin
  if not(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Active) then
    Exit;
  // Atualizar dados rodapé
  qtCredSelecionado := 0;
  qtRecSelecionado := 0;
  qtJurosSelecionado := 0;
  qtSel := 0;
  vlCredSelecionado := 0;
  vlRecSelecionado := 0;
  vlJurosSelecionado := 0;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.DisableControls;
  try
    reg := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.GetBookmark;
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.First;
    while (not (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString = 'S') then
      begin
        if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_TIPO.AsString = 'CR') then
        begin
          inc(qtCredSelecionado);
          vlCredSelecionado := vlCredSelecionado + DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
        end
        else
        if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_TIPO.AsString = 'DP') then
        begin
          if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat > (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat + TGlobal.GetInstance.iif(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0))) then
          begin
            inc(qtRecSelecionado);
            if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') then
              vlRecSelecionado := vlRecSelecionado + DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat - DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat - TGlobal.GetInstance.iif(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0)
            else
              vlRecSelecionado := vlRecSelecionado + DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;

            if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') and (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat +  TGlobal.GetInstance.iif(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0) > 0) then
            begin
              inc(qtJurosSelecionado);
              vlJurosSelecionado := vlJurosSelecionado + DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat + TGlobal.GetInstance.iif(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0);
            end
          end
          else
          begin
            inc(qtJurosSelecionado);
            vlJurosSelecionado := vlJurosSelecionado + DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
          end;
        end
        else
        if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_TIPO.AsString = 'JR') then
        begin
          inc(qtJurosSelecionado);
          vlJurosSelecionado := vlJurosSelecionado + DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
        end;
        inc(qtSel);
      end;

      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Next;
    end;
    if (reg <> nil) and (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.RecordCount > 0) then
    begin
       DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.GotoBookmark(reg);
       DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.FreeBookmark(reg);
    end;
  finally
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.EnableControls;
  end;

  // Atualizar Labels
  grpSelecionados.Caption := 'TOTAL SELECIONADOS - QUANTIDADE:  ' + IntToStr(qtSel) + '     -     VALOR:   ' + FormatFloat('#,###,##0.00', vlRecSelecionado + vlJurosSelecionado - vlCredSelecionado);
  lblQtCred_Selecionado.Caption := IntToStr(qtCredSelecionado);
  lblQtdeJuros_Selecionado.Caption := IntToStr(qtJurosSelecionado);
  lblQtRecebimento_Selecionado.Caption := IntToStr(qtRecSelecionado);
  lblTotalCred_Selecionado.Caption := FormatFloat('#,###,##0.00', vlCredSelecionado);
  lblTotalJuros_Selecionado.Caption := FormatFloat('#,###,##0.00', vlJurosSelecionado);
  lblTotalRecebimento_Selecionado.Caption := FormatFloat('#,###,##0.00', vlRecSelecionado);

end;

end.
