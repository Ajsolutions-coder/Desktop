unit UFrmManBorderoRecSelecionarPrevisao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxCheckBox, cxImageComboBox, cxCalc,
  cxContainer, JvToolEdit, cxTextEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.ImageList, Vcl.ImgList,
  UClassRecebimento;

type
  TfrmManBorderoRecSelecionarPrevisao = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    btnFiltrar: TBitBtn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1FC_DIAS_ATRASO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_VALOR_MULTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1JUROS_ABERTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1FC_VALOR_RECEBER: TcxGridDBColumn;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    grpCliente: TGroupBox;
    edtCodCliente: TJvComboEdit;
    edtRazaoSocial: TcxTextEdit;
    grpGrupo: TGroupBox;
    edtCodGrupoCliente: TJvComboEdit;
    edtNomeGrupocliente: TcxTextEdit;
    grpVctoInicial: TGroupBox;
    edtVenctoInicial: TJvDateEdit;
    grpVctoFinal: TGroupBox;
    edtVenctoFinal: TJvDateEdit;
    ilRecebimento: TImageList;
    cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_SISTEMA: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure edtVenctoInicialExit(Sender: TObject);
    procedure edtCodClienteButtonClick(Sender: TObject);
    procedure edtCodClienteExit(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_COBRAR_JUROSPropertiesChange(
      Sender: TObject);
    procedure cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_JUROSPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_VALOR_DESCONTOPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCodGrupoClienteButtonClick(Sender: TObject);
    procedure edtCodGrupoClienteExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure TotalizarSelecao();
    procedure CarregarDadosCliente();
    procedure CarregarClienteGrupo;
  public
    { Public declarations }
    var
      vTipoBordero: string;
  end;

var
  frmManBorderoRecSelecionarPrevisao: TfrmManBorderoRecSelecionarPrevisao;
  vSqlPadrao: string;

implementation

uses
  UDMBorderoRecebimento, UClassBorderoRecebimento, UClassCliente, UClassGlobal, UDMBase, UntPesquisar, UDMCliente, UDMClienteGrupo, UClassClienteGrupo;

{$R *.dfm}

procedure TfrmManBorderoRecSelecionarPrevisao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    if (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Active) then
      UClassBorderoRecebimento.IncluirBorderoRecebimentoItemPrevisao();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.btnDesmarcarClick(
  Sender: TObject);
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

procedure TfrmManBorderoRecSelecionarPrevisao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtVenctoFinal.Date < edtVenctoInicial.Date) then
    begin
      raise Exception.Create('A Data de Vencimento Inicial não pode ser maior que a Data de Vencimento Final');
      edtVenctoInicial.SetFocus;
    end;

    if ((edtCodCliente.Text = EmptyStr) and (edtCodGrupoCliente.Text = EmptyStr)) then
    begin
      if (edtCodCliente.Text = EmptyStr) then
      begin
        raise Exception.Create('Cliente não pode ser vazio.');
        edtCodCliente.SetFocus;
      end;
      if (edtCodGrupoCliente.Text = EmptyStr) then
      begin
        raise Exception.Create('Grupo Cliente não pode ser vazio.');
        edtCodGrupoCliente.SetFocus;
      end;
    end;

    UClassBorderoRecebimento.MarcarRecebimentos('N');
    UClassBorderoRecebimento.FiltrarQuerySelecionarRecebimentosPrevisao(StrToIntDef(edtCodCliente.Text, 0),
                                                                        StrToIntDef(edtCodGrupoCliente.Text, 0),
                                                                        edtVenctoInicial.Date,
                                                                        edtVenctoFinal.Date,
                                                                        vTipoBordero);
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.btnMarcarClick(Sender: TObject);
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

procedure TfrmManBorderoRecSelecionarPrevisao.CarregarClienteGrupo;
var
  vClienteGrupo: TClienteGrupo;
begin
  if (edtCodGrupoCliente.Text = EmptyStr) then
  begin
    edtNomeGrupocliente.Clear;
    Exit;
  end;
  vClienteGrupo := UClassClienteGrupo.RetornaDadosGrupoCliente(StrToIntDef(edtCodGrupoCliente.Text, 0));
  try
    if (vClienteGrupo.CGruId = 0) then
    begin
      edtCodGrupoCliente.Clear;
      edtNomeGrupocliente.Clear;
      edtCodGrupoCliente.SetFocus;
      raise Exception.Create('Grupo do Clilente informado não existe.');
    end;
    edtNomeGrupocliente.Text := vClienteGrupo.CGruDescricao;
  finally
    FreeAndNil(vClienteGrupo);
  end;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.CarregarDadosCliente;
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
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_COBRAR_JUROSPropertiesChange(
  Sender: TObject);
begin
  inherited;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Refresh;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_JUROSPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Refresh;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.cxgrdCadastroDBTableView1RecebimentosDBTableView1REC_VALOR_DESCONTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Refresh;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.cxgrdRecebimentosDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1RecebimentosDBTableView1FC_DIAS_ATRASO.Index] > 0)then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.edtCodClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 900, 600);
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

procedure TfrmManBorderoRecSelecionarPrevisao.edtCodClienteExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
    UClassBorderoRecebimento.FecharQuerySelecionarRecebimentos;
    if ((edtCodCliente.Text <> EmptyStr) or (edtCodGrupoCliente.Text <> EmptyStr)) then
    begin
      btnFiltrar.Enabled := True;
      btnFiltrarClick(Sender);
      UClassBorderoRecebimento.MarcarRecebimentos('N');
    end
    else
      btnFiltrar.Enabled := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.edtCodGrupoClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodGrupoCliente.Text := DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPOCLIG_ID.AsString;
        CarregarClienteGrupo;
        edtCodGrupoCliente.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.edtCodGrupoClienteExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarClienteGrupo;
    UClassBorderoRecebimento.FecharQuerySelecionarRecebimentos;
    if ((edtCodCliente.Text <> EmptyStr) or (edtCodGrupoCliente.Text <> EmptyStr)) then
    begin
      btnFiltrar.Enabled := True;
      btnFiltrarClick(Sender);
      UClassBorderoRecebimento.MarcarRecebimentos('N');
    end
    else
      btnFiltrar.Enabled := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.edtVenctoInicialExit(
  Sender: TObject);
begin
  inherited;
  if (edtVenctoInicial.Date > edtVenctoFinal.Date) then
     edtVenctoFinal.Date  := edtVenctoInicial.Date;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.FormClose(Sender: TObject;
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
    DMBorderoRecebimento.fdtrnsBorderoRecebimento.CommitRetaining
end;

procedure TfrmManBorderoRecSelecionarPrevisao.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
  begin
    btnFiltrarClick(Sender);
    Exit;
  end;
end;

procedure TfrmManBorderoRecSelecionarPrevisao.FormShow(Sender: TObject);
begin
  inherited;
  // Abrir Query Selecionar Recebimentos
  cxgrdRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  vSqlPadrao := DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.SQL.Text;
  DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.Close;
  UClassRecebimento.DesmarcarTodosRecebimentosSelecionados(DMBorderoRecebimento.fdtrnsBorderoRecebimento);
  TotalizarSelecao;
  edtCodCliente.SetFocus;
  btnFiltrar.Enabled := False;
  if (vTipoBordero = 'PRORROGACAO') then
    Self.Caption := 'Manutenção de Prorrogação de Títulos - Selecionar Recebimentos';
end;

procedure TfrmManBorderoRecSelecionarPrevisao.TotalizarSelecao;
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
  finally
    if (reg <> nil) and (DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.RecordCount > 0) then
    begin
       DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.GotoBookmark(reg);
       DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.FreeBookmark(reg);
    end;
    DMBorderoRecebimento.fdqrySEL_RECEBIMENTOS.EnableControls;
  end;
end;

end.
