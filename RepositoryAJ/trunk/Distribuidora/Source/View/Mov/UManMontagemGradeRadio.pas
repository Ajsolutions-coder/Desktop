unit UManMontagemGradeRadio;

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
  System.Generics.Collections;

type
  TfrmManMontagemGradeRadio = class(TFrmManPadrao)
    pnlPrograma: TPanel;
    grpPrograma: TGroupBox;
    edtNomePrograma: TcxTextEdit;
    grpHorario: TGroupBox;
    edtInicio: TcxTimeEdit;
    edtFim: TcxTimeEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    grpDias: TGroupBox;
    btnGerar: TcxButton;
    pnlCliente: TPanel;
    grpCliente: TGroupBox;
    edtNomeCliente: TcxTextEdit;
    grpJingle: TGroupBox;
    grpTipo: TGroupBox;
    grpInicio: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    cbbTipo: TJvComboBox;
    edtJingle: TJvCalcEdit;
    edtCodigoPrograma: TJvComboEdit;
    edtDias: TJvSpinEdit;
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

    procedure btnGerarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbbTipoChange(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoProgramaButtonClick(Sender: TObject);
    procedure edtCodigoProgramaExit(Sender: TObject);
    procedure edtCodigoProgramaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtCodigoClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

type
  TItemGrade = record
    DataExecucao: TDate;
    HoraExecucao: TTime;
  end;

  TListaGrade = TArray<TItemGrade>;

  private
    { Private declarations }
    procedure GerarGradeHorario(AHoraInicio, AHoraFim: TTime; AIntervalo: Integer);
    procedure CarregarDadosCliente;
    procedure CarregarDadosPrograma;

    function GerarDatas(ADataInicial: TDate; QtdDias: Integer): TArray<TDate>;
    function GerarHorarios(HoraInicio, HoraFim: TTime; Check00, Check15, Check30, Check45: Boolean): TArray<TTime>;
    function MontarGrade(Datas: TArray<TDate>; Horarios: TArray<TTime>): TListaGrade;
    procedure GravarGrade(const Lista: TListaGrade; ClienteID, ProgramaID, JingleID: Integer; Tipo: String);
    function GerarHorariosDoMemTable(Mem: TFDMemTable; HoraInicio, HoraFim: TTime): TArray<TTime>;

  public
    { Public declarations }
  end;

var
  frmManMontagemGradeRadio: TfrmManMontagemGradeRadio;

implementation

uses
  UntPesquisar, UClassCliente, UDMCliente, UClassGlobal, UDMBase,
  UClassProgramasRadio;

{$R *.dfm}

procedure TfrmManMontagemGradeRadio.btnConfirmarClick(Sender: TObject);
var
  Datas: TArray<TDate>;
  Horarios: TArray<TTime>;
  Grade: TListaGrade;
begin
  inherited;
  Datas := GerarDatas(edtDataInicial.Date, StrToIntDef(edtDias.Text, 0));

  Horarios := GerarHorariosDoMemTable(
    fdmtbIncursao,                // seu TFDMemTable
    edtInicio.Time,
    edtFim.Time
  );

  if Length(Horarios) = 0 then
  begin
    ShowMessage('Nenhum horário selecionado.');
    Exit;
  end;

  Grade := MontarGrade(Datas, Horarios);

  GravarGrade(
    Grade,
    StrToIntDef(edtCodigoCliente.Text, 0),
    StrToIntDef(edtCodigoPrograma.Text, 0),
    StrToIntDef(edtJingle.Text, 0),
    cbbTipo.Text
  );

  ShowMessage('Grade gerada com sucesso!');
end;

procedure TfrmManMontagemGradeRadio.btnGerarClick(Sender: TObject);
begin
  inherited;
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtCodigoCliente.SetFocus;
    raise Exception.Create('CLIENTE não pode ser vazio. Tente novamente!');
  end;

  if (cbbTipo.Text = EmptyStr) then
  begin
    cbbTipo.SetFocus;
    raise Exception.Create('TIPO não pode ser vazio. Tente novamente!');
  end;

  if ((cbbTipo.ItemIndex = 0) and (not(edtJingle.Value > 0))) then
  begin
    edtJingle.SetFocus;
    raise Exception.Create('JINGLE não pode ser vazio. Tente novamente!');
  end;

  if (edtDataInicial.Date = 0) then
  begin
    edtDataInicial.SetFocus;
    raise Exception.Create('DATA INICIAL não pode ser vazia. Tente novamente!');
  end;

  if (edtCodigoPrograma.Text = EmptyStr) then
  begin
    edtCodigoPrograma.SetFocus;
    raise Exception.Create('PROGRAMA não pode ser vazio. Tente novamente!');
  end;

  if (edtFim.Time < edtInicio.Time) then
  begin
    edtInicio.SetFocus;
    raise Exception.Create('HORA FIM não pode ser menor que a HORA INICIAL. Tente novamente!');
  end;

  if (edtDias.Value = 0) then
  begin
    edtDias.SetFocus;
    raise Exception.Create('DIAS não pode ser vazio. Tente novamente!');
  end;

  GerarGradeHorario(edtInicio.Time, edtFim.Time, 15);
end;

procedure TfrmManMontagemGradeRadio.CarregarDadosCliente;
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

procedure TfrmManMontagemGradeRadio.CarregarDadosPrograma;
var
  vPrograma: TProgramasRadio;
begin
  if (edtCodigoPrograma.Text = EmptyStr) then
  begin
    edtNomePrograma.Clear;
    Exit;
  end;
  vPrograma := UClassProgramasRadio.RetornarDadosPrograma(StrToInt(edtCodigoPrograma.Text));
  try
    edtNomePrograma.Text := vPrograma.PrgDescricao;
    if (vPrograma.PrglId = 0) then
    begin
      edtCodigoPrograma.Clear;
      edtNomePrograma.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Programa informado não existe.');
    end;
  finally
    FreeAndNil(vPrograma);
  end;
end;

procedure TfrmManMontagemGradeRadio.cbbTipoChange(Sender: TObject);
begin
  inherited;
  grpJingle.Enabled := (cbbTipo.ItemIndex = 0);
end;

procedure TfrmManMontagemGradeRadio.edtCodigoClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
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
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManMontagemGradeRadio.edtCodigoClienteExit(Sender: TObject);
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

procedure TfrmManMontagemGradeRadio.edtCodigoClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoCliente.text = EmptyStr) then
    edtCodigoClienteButtonClick(self);
end;

procedure TfrmManMontagemGradeRadio.edtCodigoProgramaButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassProgramasRadio.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoPrograma.Text := UClassProgramasRadio.RetornaQueryPesquisa.FieldByName('grr_id').AsString;
        CarregarDadosPrograma;
        edtCodigoPrograma.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassProgramasRadio.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManMontagemGradeRadio.edtCodigoProgramaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPrograma;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManMontagemGradeRadio.edtCodigoProgramaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoPrograma.text = EmptyStr) then
    edtCodigoProgramaButtonClick(self);
end;

procedure TfrmManMontagemGradeRadio.FormShow(Sender: TObject);
begin
  inherited;
  edtCodigoCliente.SetFocus;
  fdmtbIncursao.Close;
  fdmtbIncursao.Open;
  edtDataInicial.Date := Now;
end;

function TfrmManMontagemGradeRadio.GerarDatas(ADataInicial: TDate;
  QtdDias: Integer): TArray<TDate>;
var
  I: Integer;
begin
  SetLength(Result, QtdDias);

  for I := 0 to QtdDias - 1 do
    Result[I] := ADataInicial + I;
end;

procedure TfrmManMontagemGradeRadio.GerarGradeHorario(AHoraInicio, AHoraFim: TTime; AIntervalo: Integer);
var
  HoraAtual: TTime;
  HoraBase: Integer;
begin
  fdmtbIncursao.DisableControls;
  try
    fdmtbIncursao.EmptyDataSet;

    HoraAtual := AHoraInicio;

    while HoraAtual < AHoraFim do
    begin
      HoraBase := HourOf(HoraAtual);

      // cria nova linha para a hora se ainda não existir
      if not fdmtbIncursao.Locate('HORA_BASE', HoraBase, []) then
      begin
        fdmtbIncursao.Append;
        fdmtbIncursao.FieldByName('HORA_BASE').AsInteger := HoraBase;
        fdmtbIncursao.Post;
      end;

      HoraAtual := IncMinute(HoraAtual, AIntervalo);
    end;
  finally
    fdmtbIncursao.EnableControls;
  end;
end;

function TfrmManMontagemGradeRadio.GerarHorarios(HoraInicio, HoraFim: TTime;
  Check00, Check15, Check30, Check45: Boolean): TArray<TTime>;
var
  H: TTime;
  Lista: TList<TTime>;
begin
  Lista := TList<TTime>.Create;
  try
    H := HoraInicio;

    while H <= HoraFim do
    begin
      if (MinuteOf(H) = 0)  and Check00 then Lista.Add(H);
      if (MinuteOf(H) = 15) and Check15 then Lista.Add(H);
      if (MinuteOf(H) = 30) and Check30 then Lista.Add(H);
      if (MinuteOf(H) = 45) and Check45 then Lista.Add(H);

      H := IncMinute(H, 15);
    end;

    Result := Lista.ToArray;
  finally
    Lista.Free;
  end;
end;

function TfrmManMontagemGradeRadio.GerarHorariosDoMemTable(Mem: TFDMemTable;
  HoraInicio, HoraFim: TTime): TArray<TTime>;
var
  Lista: TList<TTime>;
  HoraBase: Integer;
begin
  Lista := TList<TTime>.Create;
  try
    Mem.First;
    while not Mem.Eof do
    begin
      HoraBase := Mem.FieldByName('HORA').AsInteger;

      if EncodeTime(HoraBase, 0, 0, 0) < HoraInicio then
      begin
        Mem.Next;
        Continue;
      end;

      if EncodeTime(HoraBase, 0, 0, 0) > HoraFim then
        Break;

      if Mem.FieldByName('M00').AsBoolean then
        Lista.Add(EncodeTime(HoraBase, 0, 0, 0));

      if Mem.FieldByName('M15').AsBoolean then
        Lista.Add(EncodeTime(HoraBase, 15, 0, 0));

      if Mem.FieldByName('M30').AsBoolean then
        Lista.Add(EncodeTime(HoraBase, 30, 0, 0));

      if Mem.FieldByName('M45').AsBoolean then
        Lista.Add(EncodeTime(HoraBase, 45, 0, 0));

      Mem.Next;
    end;

    Result := Lista.ToArray;
  finally
    Lista.Free;
  end;

end;

procedure TfrmManMontagemGradeRadio.GravarGrade(const Lista: TListaGrade;
  ClienteID, ProgramaID, JingleID: Integer; Tipo: String);
var
  Qry: TFDQuery;
  Item: TItemGrade;
begin
  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMBase.fdconBase;



    Qry.SQL.Text := ' update or insert into TB_GRADE_RADIO_MONTAGEM (GRM_EMPRESA,        ' +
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
      Qry.ParamByName('GRM_EMPRESA').Value          := TGlobal.Getinstance.EmpId;
      Qry.ParamByName('GRM_ID').AsInteger           := TGlobal.GetInstance.ProximoId('TB_GRADE_RADIO_MONTAGEM');
      Qry.ParamByName('GRM_ID_PROGRAMA').AsInteger  := StrToIntDef(edtCodigoPrograma.Text, 0);
      Qry.ParamByName('GRM_INTERVALO').AsInteger    := 15;
      Qry.ParamByName('GRM_DIAS').AsInteger         := StrToIntDef(edtDias.Text, 0);
      Qry.ParamByName('GRM_DT_MONTAGEM').AsDateTime := Date;
      Qry.ParamByName('GRM_USUARIO').AsInteger      := TGlobal.GetInstance.UsuId;
      Qry.ParamByName('GRM_CLIENTE').AsInteger      := StrToIntDef(edtCodigoCliente.Text, 0);
      Qry.ParamByName('GRM_TIPO').AsInteger         := cbbTipo.Itemindex;
      Qry.ParamByName('GRM_JINGLE').AsInteger       := StrToIntDef(edtJingle.Text, 0);
      Qry.ParamByName('GRM_DATA_EXEC').AsDate       := Item.DataExecucao;
      Qry.ParamByName('GRM_HORA_EXEC').AsDateTime   := Item.HoraExecucao;
      Qry.ExecSQL;
    end;
  finally
    Qry.Free;
  end;
end;

function TfrmManMontagemGradeRadio.MontarGrade(Datas: TArray<TDate>;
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

end.
