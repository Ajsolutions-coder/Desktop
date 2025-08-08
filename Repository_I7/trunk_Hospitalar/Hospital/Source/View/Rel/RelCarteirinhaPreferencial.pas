unit RelCarteirinhaPreferencial;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  frxClass, frxDBSet;

type
  TfrmRelCarteirinhaPreferencial = class(TFrmRelPadrao)
    pnlFiltro2: TPanel;
    grpCliente: TGroupBox;
    edtNomeCliente: TEdit;
    edtCodigoCliente: TJvComboEdit;
    pnlTitular: TPanel;
    grpTitular: TGroupBox;
    cxgrdCadastro1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmn1: TcxGridDBColumn;
    cxgrdbclmn2: TcxGridDBColumn;
    cxgrdbclmn3: TcxGridDBColumn;
    cxgrdbclmn4: TcxGridDBColumn;
    cxgrdbclmn5: TcxGridDBColumn;
    cxgrdbclmn6: TcxGridDBColumn;
    cxgrdbclmn7: TcxGridDBColumn;
    cxgrdbclmn8: TcxGridDBColumn;
    cxgrdbclmn9: TcxGridDBColumn;
    cxgrdbclmn10: TcxGridDBColumn;
    cxgrdbclmn11: TcxGridDBColumn;
    cxgrdbclmn12: TcxGridDBColumn;
    cxgrdbclmn13: TcxGridDBColumn;
    cxgrdbclmn14: TcxGridDBColumn;
    cxgrdbclmn15: TcxGridDBColumn;
    cxgrdbclmn16: TcxGridDBColumn;
    cxgrdbclmn17: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLI_DT_NASCIMENTO: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    dsLISTA_COLABORADORES: TDataSource;
    fdqryLISTA_COLABORADORES: TFDQuery;
    fdqryLISTA_COLABORADORESCLI_EMPRESA: TIntegerField;
    fdqryLISTA_COLABORADORESCLI_ID: TIntegerField;
    fdqryLISTA_COLABORADORESCLI_TIPO_PESSOA: TStringField;
    fdqryLISTA_COLABORADORESCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_COLABORADORESCLI_FANTASIA_APELIDO: TStringField;
    fdqryLISTA_COLABORADORESCLI_CNPJ_CPF: TStringField;
    fdqryLISTA_COLABORADORESCLI_IE_RG: TStringField;
    fdqryLISTA_COLABORADORESCLI_ENDERECO: TStringField;
    fdqryLISTA_COLABORADORESCLI_COMPLEMENTO: TStringField;
    fdqryLISTA_COLABORADORESCLI_NUMERO: TStringField;
    fdqryLISTA_COLABORADORESCLI_BAIRRO: TStringField;
    fdqryLISTA_COLABORADORESCLI_CIDADE: TIntegerField;
    fdqryLISTA_COLABORADORESCLI_CEP: TStringField;
    fdqryLISTA_COLABORADORESCLI_TELEFONE: TStringField;
    fdqryLISTA_COLABORADORESCLI_FAX: TStringField;
    fdqryLISTA_COLABORADORESCLI_CELULAR: TStringField;
    fdqryLISTA_COLABORADORESCLI_EMAIL: TStringField;
    fdqryLISTA_COLABORADORESCLI_CONTATO: TStringField;
    fdqryLISTA_COLABORADORESCLI_DT_CADASTRO: TDateField;
    fdqryLISTA_COLABORADORESCLI_DT_NASCIMENTO: TDateField;
    fdqryLISTA_COLABORADORESCLI_STATUS: TStringField;
    fdqryLISTA_COLABORADORESCLI_NACIONALIDADE: TStringField;
    fdqryLISTA_COLABORADORESCLI_ESTADO_CIVIL: TStringField;
    fdqryLISTA_COLABORADORESCLI_PROFISSAO: TStringField;
    fdqryLISTA_COLABORADORESCLI_COMPRADOR_AUTORIZADO_1: TStringField;
    fdqryLISTA_COLABORADORESCLI_COMPRADOR_AUTORIZADO_2: TStringField;
    fdqryLISTA_COLABORADORESCLI_TEL_COMP_AUTORIZADO_1: TStringField;
    fdqryLISTA_COLABORADORESCLI_TEL_COMP_AUTORIZADO_2: TStringField;
    fdqryLISTA_COLABORADORESCLI_VENDEDOR: TIntegerField;
    fdqryLISTA_COLABORADORESVDR_FANTASIA_APELIDO: TStringField;
    fdqryLISTA_COLABORADORESEST_SIGLA: TStringField;
    fdqryLISTA_COLABORADORESCID_NOME: TStringField;
    fdqryLISTA_COLABORADORESCLI_REGIAO: TIntegerField;
    fdqryLISTA_COLABORADORESCLI_OBSERVACAO: TStringField;
    fdqryLISTA_COLABORADORESREG_DESCRICAO: TStringField;
    fdqryLISTA_COLABORADORESCLI_DT_INICIO: TDateField;
    fdqryLISTA_COLABORADORESCLIG_DESCRICAO: TStringField;
    fdqryLISTA_COLABORADORESCLI_GRUPO: TIntegerField;
    fdqryLISTA_COLABORADORESCLI_REDE: TIntegerField;
    fdqryLISTA_COLABORADORESCLI_CONTRATO: TStringField;
    fdqryLISTA_COLABORADORESCLI_GERAR_BOLETOS: TStringField;
    fdqryLISTA_COLABORADORESCLI_PARENTESCO: TStringField;
    fdqryLISTA_COLABORADORESCLI_LIMITE_CREDITO: TBCDField;
    fdmtbCarteirinha: TFDMemTable;
    frxDBCarteirinha: TfrxDBDataset;
    frxCarteirinha: TfrxReport;
    fdqryLISTA_COLABORADORESCLI_CARTEIRA: TStringField;
    fdqryCarteirinhaCLI_CARTEIRA: TStringField;
    fdqryCarteirinhaCLI_RSOCIAL_NOME: TStringField;
    fdqryCarteirinhaCLI_DT_CADASTRO: TDateField;
    fdqryCarteirinhaCLI_NOME_EMPRESA: TStringField;
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure CarregarDadosCliente;
    procedure AbrirQueryListaColaboradores(pEmpresa: Integer);
    procedure AbrirQueryListaDependente(pCliente: integer);
    procedure MontarTabelaTemporaria();
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  frmRelCarteirinhaPreferencial: TfrmRelCarteirinhaPreferencial;

implementation

uses
  UDMCliente, UClassCliente, UntPesquisar, UClassGlobal, UDMBase;

{$R *.dfm}

procedure TfrmRelCarteirinhaPreferencial.AbrirQueryListaColaboradores(
  pEmpresa: Integer);
begin
  Self.fdqryLISTA_COLABORADORES.Close;
  Self.fdqryLISTA_COLABORADORES.ParamByName('cli_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Self.fdqryLISTA_COLABORADORES.ParamByName('cli_grupo').AsInteger := pEmpresa;
  Self.fdqryLISTA_COLABORADORES.Open();
end;

procedure TfrmRelCarteirinhaPreferencial.AbrirQueryListaDependente(
  pCliente: integer);
begin
//  Self.fdqryLISTA_DEPENDENTE.Close;
//  Self.fdqryLISTA_DEPENDENTE.ParamByName('dep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
//  Self.fdqryLISTA_DEPENDENTE.ParamByName('dep_cliente').AsInteger := StrToIntDef(edtCodigoCliente.Text,0);
//  Self.fdqryLISTA_DEPENDENTE.Open();
end;

procedure TfrmRelCarteirinhaPreferencial.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  MontarTabelaTemporaria;
  if (Self.fdmtbCarteirinha.RecordCount > 0) then
    GerarRelatorio;
end;

procedure TfrmRelCarteirinhaPreferencial.CarregarDadosCliente;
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
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    Self.AbrirQueryListaColaboradores(StrToIntDef(edtCodigoCliente.Text,0));
    Self.fdqryLISTA_COLABORADORES.Refresh;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmRelCarteirinhaPreferencial.edtCodigoClienteButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa('J'), 800, 600);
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

procedure TfrmRelCarteirinhaPreferencial.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Self.fdmtbCarteirinha.Close;
end;

procedure TfrmRelCarteirinhaPreferencial.FormShow(Sender: TObject);
begin
  inherited;
  Self.fdmtbCarteirinha.Close;
  Self.fdmtbCarteirinha.Open;
  Self.fdmtbCarteirinha.EmptyDataSet;
  edtCodigoCliente.SetFocus;
end;

procedure TfrmRelCarteirinhaPreferencial.GerarRelatorio;
begin
  try
    frxCarteirinha.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelCarteirinhaPreferencial.MontarTabelaTemporaria();
var
  i, j: Integer;
  vCampo : TField;
begin
 if not(Self.fdmtbCarteirinha.Active) then
  Self.fdmtbCarteirinha.Open;

  for i := 0 to (cxgrdbtblvw1.Controller.SelectedRecordCount - 1) do
  begin
    Self.fdmtbCarteirinha.Insert;

      for j := 0 to Self.fdmtbCarteirinha.FieldCount - 1 do
      begin
        vCampo := self.fdqryLISTA_COLABORADORES.FindField(Self.fdmtbCarteirinha.Fields[J].FieldName);
        if (vCampo <> nil)then
        begin
          self.fdmtbCarteirinha.Fields[J].value := vCampo.value;
        end;
      end;

      //Self.fdqryCarteirinhaCLI_CARTEIRA.AsString
      //Self.fdqryCarteirinhaCLI_RSOCIAL_NOME.AsString
      Self.fdqryCarteirinhaCLI_NOME_EMPRESA.AsString := edtNomeCliente.Text;
      //Self.fdqryCarteirinhaCLI_DT_CADASTRO.AsDateTime

    Self.fdmtbCarteirinha.Post;
  end;


end;

end.
