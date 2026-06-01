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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons, dxSkinWXI, dxUIAClasses;

type
  TFrmManBorderoRecSelecionarRec = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    pnlRodape: TPanel;
    grpSelecionados: TGroupBox;
    Label9: TLabel;
    lblQtCred_Selecionado: TLabel;
    Label11: TLabel;
    lblTotalCred_Selecionado: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    lblQtRecebimento_Selecionado: TLabel;
    lblTotalRecebimento_Selecionado: TLabel;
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
    cxstylCor4: TcxStyle;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdRecebimentosDBTableView1REC_SELECIONADO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1FC_DIAS_ATRASO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_JUROS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_VALOR_MULTA: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1JUROS_ABERTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1FC_VALOR_RECEBER: TcxGridDBColumn;
    cxgrdRecebimentosLevel1: TcxGridLevel;
    cxgrdbclmnREC_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_VENDEDOR: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1REC_SELECIONADOPropertiesChange(
      Sender: TObject);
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
    procedure cxgrdbclmnREC_VALOR_ACRESCIMOPropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
    procedure TotalizarSelecao();
    procedure CarregarDadosCliente();
    procedure DesmarcarCobrarJuros();
  public
    { Public declarations }
  end;

var
  FrmManBorderoRecSelecionarRec: TFrmManBorderoRecSelecionarRec;
  vSqlPadrao: string;

implementation

{$R *.dfm}

uses UDMBorderoRecebimento, UClassBorderoRecebimento, UClassGlobal, UClassCliente, UntPesquisar, UDMCliente, UManRecebimento, UManCliente;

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
      UClassBorderoRecebimento.IncluirBorderoRecebimentoItem();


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
    UClassBorderoRecebimento.MarcarRecebimentos('N');
    UClassBorderoRecebimento.FiltrarQuerySelecionarRecebimentos(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger,
                                                                StrToIntDef(edtCodCliente.Text, 0),
                                                                edtVenctoInicial.Date,
                                                                edtVenctoFinal.Date);
    //Vejo sobre a carencia do cliente
    Self.DesmarcarCobrarJuros;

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

procedure TFrmManBorderoRecSelecionarRec.cxgrdbclmnRecebimentosDBTableView1REC_VALOR_DESCONTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Refresh;
  TotalizarSelecao;
end;

procedure TFrmManBorderoRecSelecionarRec.cxgrdbclmnREC_VALOR_ACRESCIMOPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Refresh;
  TotalizarSelecao;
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
  TotalizarSelecao;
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
  TotalizarSelecao;
end;

procedure TFrmManBorderoRecSelecionarRec.DesmarcarCobrarJuros;
var
  qtSel: Integer;
  reg: TBookmark;
begin
  if not(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Active) then
    Exit;
  // Atualizar dados rodapé
  qtSel := 0;
  reg := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.GetBookmark;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.DisableControls;
  try
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.First;
    while (not (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Eof)) do
    begin
      if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSCLI_DIAS_CARENCIA.AsInteger > 0) then
      begin
        if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSCLI_DIAS_CARENCIA.AsInteger) then
          UClassBorderoRecebimento.AtualizarCobrarJurosCliente(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_ID.AsInteger, 'S')
        else
          UClassBorderoRecebimento.AtualizarCobrarJurosCliente(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_ID.AsInteger, 'N');
      end;
      DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Next;
    end;
    if (DMBorderoRecebimento.fdtrnsBorderoRecebimento.Active) then
      DMBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining;
  finally
    if (reg <> nil) and (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.RecordCount > 0) then
    begin
       DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.GotoBookmark(reg);
       DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.FreeBookmark(reg);
    end;
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.EnableControls;
  end;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Refresh;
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
        edtCodCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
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
    if (StrToIntDef(edtCodCliente.Text, 0) <> DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CLIENTE.AsInteger) then
    begin
      UClassBorderoRecebimento.MarcarRecebimentos('N');
      UClassBorderoRecebimento.FecharQuerySelecionarRecebimentos;
      CarregarDadosCliente;
    end;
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
  // Limpar Seleção dos documentos
  UClassBorderoRecebimento.MarcarRecebimentos('N');
  // Fechar Query Selecionar Recebimentos
  UClassBorderoRecebimento.FecharQuerySelecionarRecebimentos();
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Text := vSqlPadrao;
  cxgrdRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := False;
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
  //UClassBorderoRecebimento.AbrirQuerySelecionarRecebimentos(ParametroAbertura);
  UClassBorderoRecebimento.FiltrarQuerySelecionarRecebimentos(DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_ID.AsInteger,
                                                              ParametroAbertura.pInteger02,
                                                              edtVenctoInicial.Date,
                                                              edtVenctoFinal.Date);
  UClassBorderoRecebimento.MarcarRecebimentos('N');
  edtCodCliente.Text := IntToStr(ParametroAbertura.pInteger02);
  CarregarDadosCliente;

  //Vejo sobre a carencia do cliente
  Self.DesmarcarCobrarJuros;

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
  reg := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.GetBookmark;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.DisableControls;
  try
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
            //if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') then
            //  vlRecSelecionado := vlRecSelecionado + DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat - DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat - TGlobal.GetInstance.iif(DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0)
            //else
            //  vlRecSelecionado := vlRecSelecionado + DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
              vlRecSelecionado := vlRecSelecionado + DMBorderoRecebimento.fdqrySEL_RECEBIMENTOSVALOR_DOC_TOTAL.AsFloat;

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
  finally
    if (reg <> nil) and (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.RecordCount > 0) then
    begin
       DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.GotoBookmark(reg);
       DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.FreeBookmark(reg);
    end;
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.EnableControls;
  end;

  // Atualizar Labels
//  grpSelecionados.Caption := 'TOTAL SELECIONADOS - QUANTIDADE:  ' +
//                             IntToStr(qtSel) +
//                             '     -     VALOR:   ' +
//                             FormatFloat('#,###,##0.00', vlRecSelecionado + vlJurosSelecionado - vlCredSelecionado);

  grpSelecionados.Caption := '| Total selecionado |';

  lblQtCred_Selecionado.Caption := IntToStr(qtCredSelecionado);
  lblQtdeJuros_Selecionado.Caption := IntToStr(qtJurosSelecionado);
  lblQtRecebimento_Selecionado.Caption := IntToStr(qtRecSelecionado);
  lblTotalCred_Selecionado.Caption := FormatFloat('#,###,##0.00', vlCredSelecionado);
  lblTotalJuros_Selecionado.Caption := FormatFloat('#,###,##0.00', vlJurosSelecionado);
  lblTotalRecebimento_Selecionado.Caption := FormatFloat('#,###,##0.00', vlRecSelecionado);

end;

end.
