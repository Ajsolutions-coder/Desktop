unit UManGerarIncursaoRadio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxSpinEdit, cxTimeEdit, JvSpin, JvDBSpinEdit,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxImageComboBox, cxCheckBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, JvExStdCtrls, JvCombobox, JvDBCombobox, JvBaseEdits,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, DateUtils, dxSkinWXI, dxUIAClasses,
  System.Generics.Collections, cxGroupBox, cxCheckGroup, dxBarBuiltInMenu, cxPC;

type
  TItemGrade = record
    DataExecucao: TDate;
    HoraExecucao: TTime;
  end;

  TListaGrade = TArray<TItemGrade>;

  TDiasSemanaPermitidos = record
    Domingo: Boolean;
    Segunda: Boolean;
    Terca: Boolean;
    Quarta: Boolean;
    Quinta: Boolean;
    Sexta: Boolean;
    Sabado: Boolean;
  end;

  TfrmManGerarIncursaoRadio = class(TFrmManPadrao)
    pnlCliente: TPanel;
    grpCliente: TGroupBox;
    edtNomeCliente: TcxTextEdit;
    grpJingle: TGroupBox;
    grpTipo: TGroupBox;
    grpInicio: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    cbbTipo: TJvComboBox;
    edtJingle: TJvCalcEdit;
    edtDataInicial: TJvDateEdit;
    fdmtbIncursao: TFDMemTable;
    dsIncursao: TDataSource;
    fdqryIncursaoHORA_BASE: TIntegerField;
    fdqryIncursaoH00_HORA: TTimeField;
    fdqryIncursaoH15_HORA: TTimeField;
    fdqryIncursaoH30_HORA: TTimeField;
    fdqryIncursaoH45_HORA: TTimeField;
    fdqryIncursaoH00_MARCADO: TBooleanField;
    fdqryIncursaoH15_MARCADO: TBooleanField;
    fdqryIncursaoH30_MARCADO: TBooleanField;
    fdqryIncursaoH45_MARCADO: TBooleanField;
    cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView;
    cxgrdlvlGrid1Level1: TcxGridLevel;
    cxgrd: TcxGrid;
    cxgrdbclmnGrid1DBTableView1HORA_BASE: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1H00_MARCADO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1H15_MARCADO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1H30_MARCADO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1H45_MARCADO: TcxGridDBColumn;
    tsGerados: TTabSheet;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    cxgrdbclmnItensGRM_TIPO: TcxGridDBColumn;
    cxgrdbclmnItensGRM_ID: TcxGridDBColumn;
    cxgrdbclmnItensGRM_INTERVALO: TcxGridDBColumn;
    cxgrdbclmnItensGRM_DIAS: TcxGridDBColumn;
    cxgrdbclmnItensGRM_DT_MONTAGEM: TcxGridDBColumn;
    cxgrdbclmnItensGRM_JINGLE: TcxGridDBColumn;
    cxgrdbclmnItensGRM_DATA_EXEC: TcxGridDBColumn;
    cxgrdbclmnItensGRM_HORA_EXEC: TcxGridDBColumn;
    btnGerarGrade: TcxButton;
    pnlControlesItens: TPanel;
    btnAlterarItem: TcxButton;
    btnExcluirItem: TcxButton;
    cxgrdbclmnItensGRM_DIA_SEMANA: TcxGridDBColumn;
    pnl1: TPanel;
    chk1: TcxCheckGroup;
    btnGerar: TcxButton;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    grpHorario: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtInicio: TcxTimeEdit;
    edtFim: TcxTimeEdit;
    grpDias: TGroupBox;
    edtDias: TJvSpinEdit;
    fdmtbIncursao1: TFDMemTable;
    IntegerField1: TIntegerField;
    TimeField1: TTimeField;
    TimeField2: TTimeField;
    TimeField3: TTimeField;
    TimeField4: TTimeField;
    BooleanField1: TBooleanField;
    BooleanField2: TBooleanField;
    BooleanField3: TBooleanField;
    BooleanField4: TBooleanField;
    dsIncursao1: TDataSource;
    btnIncluirCliente: TSpeedButton;
    btnEditarCliente: TSpeedButton;

    procedure btnGerarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbbTipoChange(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnGerarGradeClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnEditarClienteClick(Sender: TObject);

  private
    FDiasPrograma: TDiasSemanaPermitidos;

    procedure GerarGradeHorario(AHoraInicio, AHoraFim: TTime; AIntervalo: Integer);
    procedure CarregarDadosCliente;
    function DiaPermitido(const AData: TDate): Boolean;
    function TemAlgumDiaMarcado: Boolean;
    function GerarDatas(ADataInicial: TDate; QtdDias: Integer): TArray<TDate>;
    function MontarGrade(Datas: TArray<TDate>; Horarios: TArray<TTime>): TListaGrade;
    procedure GravarGrade(const Lista: TListaGrade; ClienteID, ProgramaID, JingleID: Integer);
    function GerarHorariosDoMemTable(Mem: TFDMemTable; HoraInicio, HoraFim: TTime): TArray<TTime>;
    procedure ExcluirTodos;
    procedure LimparDiasMarcado;
    function UnirHorarios(const AHorarios1, AHorarios2: TArray<TTime>): TArray<TTime>;
    function GerarHorariosDosMemTables: TArray<TTime>;
    procedure CarregarDiasMarcados;

  public
  end;

var
  frmManGerarIncursaoRadio: TfrmManGerarIncursaoRadio;
  vIdControle: Integer;

implementation

uses
  UntPesquisar, UClassCliente, UDMCliente, UClassGlobal, UDMBase,
  UClassProgramasRadio, UDMGerarIncursaoRadio, UDMProgramasRadio,
  UClassGerarIncursaoRadio, UManCliente;

{$R *.dfm}

procedure TfrmManGerarIncursaoRadio.LimparDiasMarcado;
begin
  FDiasPrograma.Domingo := False;
  FDiasPrograma.Segunda := False;
  FDiasPrograma.Terca   := False;
  FDiasPrograma.Quarta  := False;
  FDiasPrograma.Quinta  := False;
  FDiasPrograma.Sexta   := False;
  FDiasPrograma.Sabado  := False;
end;

function TfrmManGerarIncursaoRadio.TemAlgumDiaMarcado: Boolean;
begin
  Result :=
    FDiasPrograma.Domingo or
    FDiasPrograma.Segunda or
    FDiasPrograma.Terca or
    FDiasPrograma.Quarta or
    FDiasPrograma.Quinta or
    FDiasPrograma.Sexta or
    FDiasPrograma.Sabado;
end;

function TfrmManGerarIncursaoRadio.UnirHorarios(
  const AHorarios1, AHorarios2: TArray<TTime>
): TArray<TTime>;
var
  I, Tamanho1, Tamanho2: Integer;
begin
  Tamanho1 := Length(AHorarios1);
  Tamanho2 := Length(AHorarios2);

  SetLength(Result, Tamanho1 + Tamanho2);

  for I := 0 to Tamanho1 - 1 do
    Result[I] := AHorarios1[I];

  for I := 0 to Tamanho2 - 1 do
    Result[Tamanho1 + I] := AHorarios2[I];
end;

function TfrmManGerarIncursaoRadio.DiaPermitido(const AData: TDate): Boolean;
begin
  case DayOfTheWeek(AData) of
    1: Result := FDiasPrograma.Segunda;
    2: Result := FDiasPrograma.Terca;
    3: Result := FDiasPrograma.Quarta;
    4: Result := FDiasPrograma.Quinta;
    5: Result := FDiasPrograma.Sexta;
    6: Result := FDiasPrograma.Sabado;
    7: Result := FDiasPrograma.Domingo;
  else
    Result := False;
  end;
end;

procedure TfrmManGerarIncursaoRadio.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  ExcluirTodos;
end;

procedure TfrmManGerarIncursaoRadio.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ExcluirTodos;
  Self.Close;
end;

procedure TfrmManGerarIncursaoRadio.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManGerarIncursaoRadio.btnEditarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (StrtoIntDef(edtCodigoCliente.Text,0) > 0))then
    Exit;
  vAberturaCliente.pInteger01 := StrtoIntDef(edtCodigoCliente.Text,0);
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    if (edtCodigoCliente.Enabled) then
      edtCodigoCliente.SetFocus;
  end;
end;

procedure TfrmManGerarIncursaoRadio.btnGerarClick(Sender: TObject);
begin
  inherited;

  if edtCodigoCliente.Text = EmptyStr then
  begin
    edtCodigoCliente.SetFocus;
    raise Exception.Create('CLIENTE não pode ser vazio. Tente novamente!');
  end;

  if cbbTipo.Text = EmptyStr then
  begin
    cbbTipo.SetFocus;
    raise Exception.Create('TIPO não pode ser vazio. Tente novamente!');
  end;

  if (cbbTipo.ItemIndex = 0) and (not (edtJingle.Value > 0)) then
  begin
    edtJingle.SetFocus;
    raise Exception.Create('JINGLE não pode ser vazio. Tente novamente!');
  end;

  if edtDataInicial.Date = 0 then
  begin
    edtDataInicial.SetFocus;
    raise Exception.Create('DATA INICIAL não pode ser vazia. Tente novamente!');
  end;

  if edtFim.Time < edtInicio.Time then
  begin
    edtInicio.SetFocus;
    raise Exception.Create('HORA FIM não pode ser menor que a HORA INICIAL. Tente novamente!');
  end;

  if edtDias.Value = 0 then
  begin
    edtDias.SetFocus;
    raise Exception.Create('DIAS não pode ser vazio. Tente novamente!');
  end;

  grpCliente.Enabled := not (DMGerarIncursaoRadio.fdqryLISTA_INCURSAO_RADIO.RecordCount > 0);
  grpHorario.Enabled := not (DMGerarIncursaoRadio.fdqryLISTA_INCURSAO_RADIO.RecordCount > 0);

  GerarGradeHorario(edtInicio.Time, edtFim.Time, 15);
end;

procedure TfrmManGerarIncursaoRadio.btnGerarGradeClick(Sender: TObject);
var
  Datas: TArray<TDate>;
  Horarios: TArray<TTime>;
  Grade: TListaGrade;
begin
  inherited;

  LimparDiasMarcado;
  CarregarDiasMarcados;

  if not TemAlgumDiaMarcado then
  begin
    ShowMessage('Marque ao menos um dia da semana.');
    Exit;
  end;

  Datas := GerarDatas(edtDataInicial.Date, StrToIntDef(edtDias.Text, 0));
  Horarios := GerarHorariosDosMemTables;

  if Length(Horarios) = 0 then
  begin
    ShowMessage('Nenhum horário selecionado.');
    Exit;
  end;

  if Length(Datas) = 0 then
  begin
    ShowMessage('Nenhuma data válida encontrada para os dias marcados.');
    Exit;
  end;

  Grade := MontarGrade(Datas, Horarios);

  GravarGrade(
    Grade,
    StrToIntDef(edtCodigoCliente.Text, 0),
    0,
    StrToIntDef(edtJingle.Text, 0)
  );

  ShowMessage('Grade gerada com sucesso!');
end;


procedure TfrmManGerarIncursaoRadio.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    if (FrmManCliente.ShowModal = mrOk) then
      edtCodigoCliente.Text := IntToStr(frmManCliente.ParametroAbertura.pInteger01);
  finally
    FrmManCliente.Release;
    edtCodigoCliente.SetFocus;
  end;

  // Comita Transação Cliente para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMCliente.fdtrnsCliente.Active) then
    DMCliente.fdtrnsCliente.CommitRetaining;
end;

procedure TfrmManGerarIncursaoRadio.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if edtCodigoCliente.Text = EmptyStr then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;

  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;

    if vCliente.CliId = 0 then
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

procedure TfrmManGerarIncursaoRadio.CarregarDiasMarcados;
begin
  FDiasPrograma.Domingo := chk1.States[0] = cbsChecked;
  FDiasPrograma.Segunda := chk1.States[1] = cbsChecked;
  FDiasPrograma.Terca   := chk1.States[2] = cbsChecked;
  FDiasPrograma.Quarta  := chk1.States[3] = cbsChecked;
  FDiasPrograma.Quinta  := chk1.States[4] = cbsChecked;
  FDiasPrograma.Sexta   := chk1.States[5] = cbsChecked;
  FDiasPrograma.Sabado  := chk1.States[6] = cbsChecked;
end;

procedure TfrmManGerarIncursaoRadio.cbbTipoChange(Sender: TObject);
begin
  inherited;
  grpJingle.Enabled := (cbbTipo.ItemIndex = 0);
end;

procedure TfrmManGerarIncursaoRadio.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if FrmPesquisar.ShowModal = mrOk then
      begin
        edtCodigoCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
        CarregarDadosCliente;
        edtCodigoCliente.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmManGerarIncursaoRadio.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmManGerarIncursaoRadio.edtCodigoClienteKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoCliente.Text = EmptyStr) then
    edtCodigoClienteButtonClick(Self);
end;

procedure TfrmManGerarIncursaoRadio.ExcluirTodos;
var
  Qry: TFDQuery;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMBase.fdconBase;
    Qry.Transaction := DMProgramasRadio.fdtrnsProgamasRadio;

    Qry.SQL.Text :=
      ' delete from TB_GRADE_RADIO_MONTAGEM                                ' +
      ' where (GRM_EMPRESA = :GRM_EMPRESA)                                 ' +
      '   and (GRM_ID      = :GRM_ID)                                      ';

    Qry.ParamByName('GRM_EMPRESA').Value := TGlobal.GetInstance.EmpId;
    Qry.ParamByName('GRM_ID').AsInteger := vIdControle;
    Qry.ExecSQL;
    Qry.Close;
  finally
    Qry.Free;
    UClassGerarIncursaoRadio.AbrirQueryLista(vIdControle);
    pgcManutencao.ActivePage := tsDadosPrincipais;
  end;
end;

procedure TfrmManGerarIncursaoRadio.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassGerarIncursaoRadio.FecharQueryLista;
  fdmtbIncursao.Close;
  fdmtbIncursao1.Close;
end;

procedure TfrmManGerarIncursaoRadio.FormResize(Sender: TObject);
begin
  inherited;
  cxgrd.Width := Round(pnlCliente.Width / 2);
end;

procedure TfrmManGerarIncursaoRadio.FormShow(Sender: TObject);
begin
  inherited;
  LimparDiasMarcado;
  edtCodigoCliente.SetFocus;

  fdmtbIncursao.Close;
  fdmtbIncursao.Open;

  fdmtbIncursao1.Close;
  fdmtbIncursao1.Open;

  edtDataInicial.Date := Now;
  vIdControle := TGlobal.GetInstance.ProximoId('TB_GRADE_RADIO_MONTAGEM');
  UClassGerarIncursaoRadio.AbrirQueryLista(vIdControle);
  pgcManutencao.ActivePage := tsDadosPrincipais;
end;

function TfrmManGerarIncursaoRadio.GerarDatas(ADataInicial: TDate; QtdDias: Integer): TArray<TDate>;
var
  I: Integer;
  DataAtual: TDate;
  Lista: TList<TDate>;
begin
  Lista := TList<TDate>.Create;
  try
    for I := 0 to QtdDias - 1 do
    begin
      DataAtual := ADataInicial + I;
      if DiaPermitido(DataAtual) then
        Lista.Add(DataAtual);
    end;

    Result := Lista.ToArray;
  finally
    Lista.Free;
  end;
end;

procedure TfrmManGerarIncursaoRadio.GerarGradeHorario(AHoraInicio, AHoraFim: TTime; AIntervalo: Integer);
var
  HoraAtual: TTime;
  HoraBase: Integer;
  DST: TFDMemTable;
begin
  fdmtbIncursao.DisableControls;
  fdmtbIncursao1.DisableControls;
  try
    fdmtbIncursao.EmptyDataSet;
    fdmtbIncursao1.EmptyDataSet;

    HoraAtual := AHoraInicio;

    while HoraAtual <= AHoraFim do
    begin
      HoraBase := HourOf(HoraAtual);

      if HoraBase <= 12 then
        DST := fdmtbIncursao
      else
        DST := fdmtbIncursao1;

      if not DST.Locate('HORA_BASE', HoraBase, []) then
      begin
        DST.Append;
        DST.FieldByName('HORA_BASE').AsInteger := HoraBase;
        DST.Post;
      end;

      HoraAtual := IncMinute(HoraAtual, AIntervalo);
    end;
  finally
    fdmtbIncursao.EnableControls;
    fdmtbIncursao1.EnableControls;
  end;
end;

function TfrmManGerarIncursaoRadio.GerarHorariosDoMemTable(Mem: TFDMemTable;
  HoraInicio, HoraFim: TTime): TArray<TTime>;
var
  Lista: TList<TTime>;
  HoraBase: Integer;
  Horario: TTime;
begin
  Lista := TList<TTime>.Create;
  try
    Mem.First;
    while not Mem.Eof do
    begin
      HoraBase := Mem.FieldByName('HORA_BASE').AsInteger;

      Horario := EncodeTime(HoraBase, 0, 0, 0);
      if Horario < HoraInicio then
      begin
        Mem.Next;
        Continue;
      end;

      if Horario > HoraFim then
        Break;

      Horario := EncodeTime(HoraBase, 0, 0, 0);
      if Mem.FieldByName('H00_MARCADO').AsBoolean and
         (Horario >= HoraInicio) and (Horario <= HoraFim) then
        Lista.Add(Horario);

      Horario := EncodeTime(HoraBase, 15, 0, 0);
      if Mem.FieldByName('H15_MARCADO').AsBoolean and
         (Horario >= HoraInicio) and (Horario <= HoraFim) then
        Lista.Add(Horario);

      Horario := EncodeTime(HoraBase, 30, 0, 0);
      if Mem.FieldByName('H30_MARCADO').AsBoolean and
         (Horario >= HoraInicio) and (Horario <= HoraFim) then
        Lista.Add(Horario);

      Horario := EncodeTime(HoraBase, 45, 0, 0);
      if Mem.FieldByName('H45_MARCADO').AsBoolean and
         (Horario >= HoraInicio) and (Horario <= HoraFim) then
        Lista.Add(Horario);

      Mem.Next;
    end;

    Result := Lista.ToArray;
  finally
    Lista.Free;
  end;
end;

function TfrmManGerarIncursaoRadio.GerarHorariosDosMemTables: TArray<TTime>;
var
  Horarios1: TArray<TTime>;
  Horarios2: TArray<TTime>;
begin
  Horarios1 := GerarHorariosDoMemTable(fdmtbIncursao, edtInicio.Time, edtFim.Time);
  Horarios2 := GerarHorariosDoMemTable(fdmtbIncursao1, edtInicio.Time, edtFim.Time);
  Result := UnirHorarios(Horarios1, Horarios2);
end;

procedure TfrmManGerarIncursaoRadio.GravarGrade(const Lista: TListaGrade;
  ClienteID, ProgramaID, JingleID: Integer);
var
  Qry: TFDQuery;
  Item: TItemGrade;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMBase.fdconBase;
    Qry.Transaction := DMProgramasRadio.fdtrnsProgamasRadio;

    Qry.SQL.Text :=
      ' update or insert into TB_GRADE_RADIO_MONTAGEM (GRM_EMPRESA,        ' +
      '                                                GRM_ID,             ' +
      '                                                GRM_ID_PROGRAMA,    ' +
      '                                                GRM_INTERVALO,      ' +
      '                                                GRM_DIAS,           ' +
      '                                                GRM_DT_MONTAGEM,    ' +
      '                                                GRM_USUARIO,        ' +
      '                                                GRM_CLIENTE,        ' +
      '                                                GRM_TIPO,           ' +
      '                                                GRM_JINGLE,         ' +
      '                                                GRM_DATA_EXEC,      ' +
      '                                                GRM_HORA_EXEC)      ' +
      ' values (:GRM_EMPRESA,                                              ' +
      '         :GRM_ID,                                                   ' +
      '         :GRM_ID_PROGRAMA,                                          ' +
      '         :GRM_INTERVALO,                                            ' +
      '         :GRM_DIAS,                                                 ' +
      '         :GRM_DT_MONTAGEM,                                          ' +
      '         :GRM_USUARIO,                                              ' +
      '         :GRM_CLIENTE,                                              ' +
      '         :GRM_TIPO,                                                 ' +
      '         :GRM_JINGLE,                                               ' +
      '         :GRM_DATA_EXEC,                                            ' +
      '         :GRM_HORA_EXEC)                                            ' +
      ' matching (GRM_EMPRESA,                                             ' +
      '           GRM_ID_PROGRAMA,                                         ' +
      '           GRM_CLIENTE,                                             ' +
      '           GRM_DATA_EXEC,                                           ' +
      '           GRM_HORA_EXEC)                                           ';

    for Item in Lista do
    begin
      Qry.ParamByName('GRM_EMPRESA').Value := TGlobal.GetInstance.EmpId;
      Qry.ParamByName('GRM_ID').AsInteger := vIdControle;
      Qry.ParamByName('GRM_ID_PROGRAMA').AsInteger := ProgramaID;
      Qry.ParamByName('GRM_INTERVALO').AsInteger := 15;
      Qry.ParamByName('GRM_DIAS').AsInteger := StrToIntDef(edtDias.Text, 0);
      Qry.ParamByName('GRM_DT_MONTAGEM').AsDateTime := Now;
      Qry.ParamByName('GRM_USUARIO').AsInteger := TGlobal.GetInstance.UsuId;
      Qry.ParamByName('GRM_CLIENTE').AsInteger := ClienteID;
      Qry.ParamByName('GRM_TIPO').AsInteger := cbbTipo.ItemIndex;
      Qry.ParamByName('GRM_JINGLE').AsInteger := JingleID;
      Qry.ParamByName('GRM_DATA_EXEC').AsDate := Item.DataExecucao;
      Qry.ParamByName('GRM_HORA_EXEC').AsDateTime := Item.HoraExecucao;
      Qry.ExecSQL;
    end;
  finally
    Qry.Free;

    if DMProgramasRadio.fdtrnsProgamasRadio.Active then
      DMProgramasRadio.fdtrnsProgamasRadio.Commit;

    UClassGerarIncursaoRadio.AbrirQueryLista(vIdControle);
    pgcManutencao.ActivePageIndex := tsGerados.PageIndex;
    pgcManutencaoChange(Self);
  end;
end;

function TfrmManGerarIncursaoRadio.MontarGrade(Datas: TArray<TDate>;
  Horarios: TArray<TTime>): TListaGrade;
var
  D: TDate;
  H: TTime;
  I: Integer;
begin
  SetLength(Result, Length(Datas) * Length(Horarios));
  I := 0;

  for D in Datas do
    for H in Horarios do
    begin
      Result[I].DataExecucao := D;
      Result[I].HoraExecucao := H;
      Inc(I);
    end;
end;

procedure TfrmManGerarIncursaoRadio.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if pgcManutencao.ActivePage = tsDadosPrincipais then
    Self.WindowState := wsNormal
  else if pgcManutencao.ActivePage.Name = 'tsGerados' then
    Self.WindowState := wsMaximized;
end;

end.
