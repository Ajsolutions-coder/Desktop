unit UManImportarDados;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, cxButtons, Vcl.ExtCtrls, ComObj,
  UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, System.StrUtils, ACBrCEP,
  Vcl.Mask, JvExMask, JvToolEdit;

type
  TfrmManImportarDados = class(TFrmManPadrao)
    grpOpcao: TGroupBox;
    chkClientes: TCheckBox;
    chkDependentes: TCheckBox;
    chkEmpresas: TCheckBox;
    chkMedicos: TCheckBox;
    chkProcedimentos: TCheckBox;
    edtCaminhoCliente: TEdit;
    btnCliente: TSpeedButton;
    edtCaminhoDependente: TEdit;
    btnDependente: TSpeedButton;
    edtCaminhoEmpresa: TEdit;
    btnEmpresa: TSpeedButton;
    edtCaminhoMedico: TEdit;
    btnMedico: TSpeedButton;
    btn24: TSpeedButton;
    edtCaminhoProcedimento: TEdit;
    btnProcedimento: TSpeedButton;
    lbl1: TLabel;
    dlgOpen3: TOpenDialog;
    lblStatus: TLabel;
    grpComplementar: TGroupBox;
    chkClientesComp: TCheckBox;
    edtCaminhoClienteComplementar: TEdit;
    lbl11: TLabel;
    btnClientesComplementar: TSpeedButton;
    chkEmpresasComp: TCheckBox;
    edtCaminhoEmpresaComplementar: TEdit;
    btnEmpresaComplemento: TSpeedButton;
    grpInativo: TGroupBox;
    chkClientesAtivo: TCheckBox;
    edtCaminhoClienteAtivo: TEdit;
    Label1: TLabel;
    btnClientesAtivo: TSpeedButton;
    chkDuplicidade: TCheckBox;
    chkConsultarCep: TCheckBox;
    grp1: TGroupBox;
    edtCaminhoRecebimento: TEdit;
    btnRecebimento: TSpeedButton;
    lbl2: TLabel;
    edtVencimento: TJvDateEdit;
    lbl5: TLabel;
    procedure btnMedicoClick(Sender: TObject);
    procedure btnProcedimentoClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnClienteClick(Sender: TObject);
    procedure btnDependenteClick(Sender: TObject);
    procedure btnEmpresaClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnClientesComplementarClick(Sender: TObject);
    procedure btnClientesAtivoClick(Sender: TObject);
    procedure btnEmpresaComplementoClick(Sender: TObject);
    procedure btnRecebimentoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AtualizarDadosCliente();
    procedure AtualizarDadosDependente();
    procedure AtualizarDadosEmpresa();
    procedure AtualizarDadosMedico();
    procedure AtualizarDadosProcedimento();

    procedure AtualizarDadosClienteComplemento();
    procedure AtualizarDadosEmpresaComplemento();

    procedure AtualizarDadosClienteAtivo();

    procedure RetirarDuplicidade();

    procedure ConsultarCEP();

    procedure AtualizarDadosRecebimento();

  public
    { Public declarations }
  end;

var
  frmManImportarDados: TfrmManImportarDados;
  Query: TFDQuery;

implementation

uses
  UClassFornecedor, UClassCliente, UClassDependente, UClassProcedimento, UClassCidade, UClassDiversos, UDMCidade;

{$R *.dfm}

{ TfrmManImportarDados }

procedure TfrmManImportarDados.AtualizarDadosCliente;
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r, i      : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador, vStatusCli, vCliAtual: String;

  objFornecedor : TFornecedor;

  vContador: Integer;
  vCampo:array[0..50] of String;

  QueryC, QueryA: TFDQuery;

begin
  lblStatus.Caption := 'AGUARDE... Preparando os dados para importação.';
  lblStatus.Refresh;

  for i := 0 to 50 do
  begin
    vCampo[i] := EmptyStr;
  end;

//  lblStatus.Caption := 'AGUARDE... Inativando os clientes.';
//  lblStatus.Refresh;
//
//  Query.Close;
//  Query.SQL.Clear;
//  Query.SQL.Add(' UPDATE tb_cliente                                        ');
//  Query.SQL.Add(' SET tb_cliente.cli_status = ''I''                        ');
//  Query.SQL.Add(' where                                                    ');
//  Query.SQL.Add('     (tb_cliente.cli_tipo_pessoa = ''F'')                 ');
//  Query.ExecSQL;
//  Query.Close;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objFornecedor := TFornecedor.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoCliente.Text;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    vContador := 0;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := '';

      for r := 1 to NrColunas do
      begin
        if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
        begin
          case (r) of
            // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
            // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
            1 : vCampo[1] := VarToStr(RangeMatrix[K, r]);    // id
            2 : vCampo[2] := VarToStr(RangeMatrix[K, r]);    // nome
            3 : vCampo[3] := VarToStr(RangeMatrix[K, r]);    // documento
            4 : vCampo[4] := VarToStr(RangeMatrix[K, r]);    // carteiraidentidade
            5 : vCampo[5] := VarToStr(RangeMatrix[K, r]);    // sexo
            6 : vCampo[6] := VarToStr(RangeMatrix[K, r]);    // endereco
            7 : vCampo[7] := VarToStr(RangeMatrix[K, r]);    // numero
            8 : vCampo[8] := VarToStr(RangeMatrix[K, r]);    // bairro
            9 : vCampo[9] := VarToStr(RangeMatrix[K, r]);    // cidade
           10 : vCampo[10] := VarToStr(RangeMatrix[K, r]);   // estado
           11 : vCampo[11] := VarToStr(RangeMatrix[K, r]);   // cep
           12 : vCampo[12] := VarToStr(RangeMatrix[K, r]);   // telefone
           13 : vCampo[13] := VarToStr(RangeMatrix[K, r]);   // codigoempresa
          end;
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      vContador := vContador + 1;
      //Carregar o objeto
      if k >= 2 then
      begin
        lblStatus.Caption := 'Importando registro ' +
                             IntToStr(vContador) +
                             ' de ' +
                             IntToStr(NrLinhas)+
                             sLineBreak +
                             vCampo[2];
        lblStatus.Refresh;

        if not(Trim(vCampo[2]) = EmptyStr) then
        begin
          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' UPDATE OR INSERT INTO TB_CLIENTE (CLI_EMPRESA,           ');
          Query.SQL.Add('                                  CLI_ID,                 ');
//          Query.SQL.Add('                                  CLI_STATUS,              ');
          Query.SQL.Add('                                  CLI_RSOCIAL_NOME,       ');
          Query.SQL.Add('                                  CLI_TIPO_PESSOA,        ');
          Query.SQL.Add('                                  CLI_CNPJ_CPF,           ');
          Query.SQL.Add('                                  CLI_IE_RG,              ');
          Query.SQL.Add('                                  CLI_SEXO,               ');
          Query.SQL.Add('                                  CLI_ENDERECO,           ');
          Query.SQL.Add('                                  CLI_NUMERO,             ');
          Query.SQL.Add('                                  CLI_BAIRRO,             ');
//          Query.SQL.Add('                                  CLI_CIDADE,             ');
          Query.SQL.Add('                                  CLI_CEP,                ');
          Query.SQL.Add('                                  CLI_TELEFONE,           ');
          Query.SQL.Add('                                  CLI_GRUPO)              ');
          Query.SQL.Add('                           values (:CLI_EMPRESA,          ');
          Query.SQL.Add('                                   :CLI_ID,               ');
//          Query.SQL.Add('                                   :CLI_STATUS,           ');
          Query.SQL.Add('                                   :CLI_RSOCIAL_NOME,     ');
          Query.SQL.Add('                                   :CLI_TIPO_PESSOA,      ');
          Query.SQL.Add('                                   :CLI_CNPJ_CPF,         ');
          Query.SQL.Add('                                   :CLI_IE_RG,            ');
          Query.SQL.Add('                                   :CLI_SEXO,             ');
          Query.SQL.Add('                                   :CLI_ENDERECO,         ');
          Query.SQL.Add('                                   :CLI_NUMERO,           ');
          Query.SQL.Add('                                   :CLI_BAIRRO,           ');
//          Query.SQL.Add('                                   :CLI_CIDADE,           ');
          Query.SQL.Add('                                   :CLI_CEP,              ');
          Query.SQL.Add('                                   :CLI_TELEFONE,         ');
          Query.SQL.Add('                                   :CLI_GRUPO)            ');
          Query.SQL.Add('                          matching (CLI_EMPRESA, CLI_ID)  ');

          Query.ParamByName('CLI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          Query.ParamByName('CLI_ID').AsString := vCampo[1];
          //Query.ParamByName('CLI_STATUS').AsString := 'A';
          Query.ParamByName('CLI_TIPO_PESSOA').AsString := 'F';
          Query.ParamByName('CLI_RSOCIAL_NOME').AsString := UpperCase(vCampo[2]);
          Query.ParamByName('CLI_CNPJ_CPF').AsString := TGlobal.GetInstance.RemoveMascara(vCampo[3]);
          Query.ParamByName('CLI_IE_RG').AsString := Trim(Copy(Trim(TGlobal.GetInstance.RemoveMascara(vCampo[4])), 1, 18));
          Query.ParamByName('CLI_ENDERECO').AsString := UpperCase(vCampo[6]);
          Query.ParamByName('CLI_NUMERO').AsString :=  Trim(Copy(Trim(TGlobal.GetInstance.RemoveMascara(vCampo[7])), 1, 10));
          Query.ParamByName('CLI_BAIRRO').AsString := UpperCase(vCampo[8]);
          //Query.ParamByName('CLI_CIDADE').AsString := IfThen(UClassCidade.RetornarCodigoCidade(vCampo[9]) = EmptyStr, '2361', UClassCidade.RetornarCodigoCidade(vCampo[9]));
          Query.ParamByName('CLI_CEP').AsString := TGlobal.GetInstance.RemoveMascara(vCampo[11]);
          Query.ParamByName('CLI_SEXO').AsString := UpperCase(Copy(TGlobal.GetInstance.RemoveMascara(vCampo[5]), 1, 1));
          Query.ParamByName('CLI_TELEFONE').AsString := TGlobal.GetInstance.RemoveMascara(vCampo[12]);

          if (StrToIntDef(vCampo[13], 0) > 0) then
            Query.ParamByName('CLI_GRUPO').AsInteger := StrToIntDef(vCampo[13], 0) + 23000;

          Query.ExecSQL;
          Query.Close;
        end;
      end;
    end;
  finally
    // Destruir Objetos
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.CommitRetaining;

    FreeAndNil(objFornecedor);

//    lblStatus.Caption := 'AGUARDE... Inativando os clientes repetidos.';
//    lblStatus.Refresh;
//
//    QueryC := TFDQuery.Create(nil);
//    QueryC.Connection := DMBase.fdconBase;
//    QueryC.Transaction := DMBase.fdtrnsBase;
//
//    QueryA := TFDQuery.Create(nil);
//    QueryA.Connection := DMBase.fdconBase;
//    QueryA.Transaction := DMBase.fdtrnsBase;
//
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' select * from tb_cliente                                 ');
//    Query.SQL.Add(' where                                                    ');
//    Query.SQL.Add('     (tb_cliente.cli_tipo_pessoa = ''F'')                 ');
//    Query.Open;
//    if (Query.RecordCount > 0) then
//    begin
//      Query.FetchAll;
//      Query.First;
//      while not(Query.Eof) do
//      begin
//        QueryC.Close;
//        QueryC.SQL.Clear;
//        QueryC.SQL.Add(' SELECT tb_cliente.cli_id                   ');
//        QueryC.SQL.Add(' FROM tb_cliente                            ');
//        QueryC.SQL.Add(' where tb_cliente.cli_rsocial_nome = :pNome ');
//        QueryC.SQL.Add(' order by tb_cliente.cli_id desc            ');
//        QueryC.ParamByName('pNome').AsString := Query.FieldByName('cli_rsocial_nome').AsString;
//        QueryC.Open;
//        if (QueryC.RecordCount > 0) then
//        begin
//          QueryC.First;
//          i := 0;
//
//          lblStatus.Caption := 'Atualizando Status cliente duplicado ' + Query.FieldByName('cli_rsocial_nome').AsString;
//          lblStatus.Refresh;
//
//          vCliAtual := Query.FieldByName('cli_rsocial_nome').AsString;
//
//          while not(QueryC.Eof) do
//          begin
//            if (vCliAtual <> Query.FieldByName('cli_rsocial_nome').AsString) then
//              vCliAtual := Query.FieldByName('cli_rsocial_nome').AsString;
//
//            i := i + 1;
//
//            if (i = 1) then
//              vStatusCli := 'A'
//            else
//              vStatusCli := 'I';
//
//            QueryA.Close;
//            QueryA.SQL.Clear;
//            QueryA.SQL.Add(' UPDATE tb_cliente                              ');
//            QueryA.SQL.Add(' SET tb_cliente.cli_status = :pStatus           ');
//            QueryA.SQL.Add(' WHERE                                          ');
//            QueryA.SQL.Add('     tb_cliente.cli_id = :cli_id                ');
//            QueryA.ParamByName('cli_id').AsInteger := QueryC.FieldByName('cli_id').AsInteger;
//            QueryA.ParamByName('pStatus').AsString := vStatusCli;
//            QueryA.ExecSQL;
//
//            QueryC.Next;
//          end;
//        end;
//
//        Query.Next;
//      end;
//    end;

    lblStatus.Caption := 'CLIENTES importados com sucesso.';
    lblStatus.Refresh;
    chkClientes.Checked := False;
    btnCancelar.Enabled := True;
    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManImportarDados.AtualizarDadosClienteAtivo;
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r, i      : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador, vStatusCli, vCliAtual: String;

  objFornecedor : TFornecedor;

  vContador: Integer;
  vCampo:array[0..1] of String;

  QueryC, QueryA: TFDQuery;
begin
  lblStatus.Caption := 'AGUARDE... Preparando os dados para importação.';
  lblStatus.Refresh;

  for i := 0 to 1 do
  begin
    vCampo[i] := EmptyStr;
  end;

  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Add(' UPDATE TB_CLIENTE SET CLI_BLOQUEADO = ''S''       ');
  Query.SQL.Add(' where (CLI_EMPRESA = :CLI_EMPRESA) and            ');
  Query.SQL.Add('       (CLI_TIPO_PESSOA <> ''J'')                  ');
  Query.ParamByName('CLI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
  Query.ExecSQL;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objFornecedor := TFornecedor.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoClienteAtivo.Text;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    vContador := 0;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := '';

      for r := 1 to NrColunas do
      begin
        case (r) of
          // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
          // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
          1 : vCampo[1] := VarToStr(RangeMatrix[K, r]);    // nome
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      vContador := vContador + 1;
      //Carregar o objeto
      lblStatus.Caption := 'Importando registro ' +
                           IntToStr(vContador) +
                           ' de ' +
                           IntToStr(NrLinhas)+
                           sLineBreak +
                           vCampo[1];
      lblStatus.Refresh;

      if not(Trim(vCampo[1]) = EmptyStr) then
      begin
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' UPDATE TB_CLIENTE SET CLI_BLOQUEADO = ''N''          ');
        Query.SQL.Add(' where (CLI_EMPRESA = :CLI_EMPRESA) and            ');
        Query.SQL.Add('       (CLI_RSOCIAL_NOME = :CLI_RSOCIAL_NOME)      ');

        Query.ParamByName('CLI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
        Query.ParamByName('CLI_RSOCIAL_NOME').AsString := Trim(vCampo[1]);
        try
          Query.ExecSQL;
        except
          //
        end;
        Query.Close;
      end;

    end;
  finally
    // Destruir Objetos
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.CommitRetaining;
    FreeAndNil(objFornecedor);

//    lblStatus.Caption := 'AGUARDE... Inativando os clientes repetidos.';
//    lblStatus.Refresh;
//
//    QueryC := TFDQuery.Create(nil);
//    QueryC.Connection := DMBase.fdconBase;
//    QueryC.Transaction := DMBase.fdtrnsBase;
//
//    QueryA := TFDQuery.Create(nil);
//    QueryA.Connection := DMBase.fdconBase;
//    QueryA.Transaction := DMBase.fdtrnsBase;
//
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' select * from tb_cliente                                 ');
//    Query.SQL.Add(' where                                                    ');
//    Query.SQL.Add('     (tb_cliente.cli_tipo_pessoa = ''F'')                 ');
//    Query.Open;
//    if (Query.RecordCount > 0) then
//    begin
//      Query.FetchAll;
//      Query.First;
//      while not(Query.Eof) do
//      begin
//        QueryC.Close;
//        QueryC.SQL.Clear;
//        QueryC.SQL.Add(' SELECT tb_cliente.cli_id                   ');
//        QueryC.SQL.Add(' FROM tb_cliente                            ');
//        QueryC.SQL.Add(' where tb_cliente.cli_rsocial_nome = :pNome ');
//        QueryC.SQL.Add(' order by tb_cliente.cli_id desc            ');
//        QueryC.ParamByName('pNome').AsString := Query.FieldByName('cli_rsocial_nome').AsString;
//        QueryC.Open;
//        if (QueryC.RecordCount > 0) then
//        begin
//          QueryC.First;
//          i := 0;
//
//          lblStatus.Caption := 'Atualizando Status cliente duplicado ' + Query.FieldByName('cli_rsocial_nome').AsString;
//          lblStatus.Refresh;
//
//          vCliAtual := Query.FieldByName('cli_rsocial_nome').AsString;
//
//          while not(QueryC.Eof) do
//          begin
//            if (vCliAtual <> Query.FieldByName('cli_rsocial_nome').AsString) then
//              vCliAtual := Query.FieldByName('cli_rsocial_nome').AsString;
//
//            i := i + 1;
//
//            if (i = 1) then
//              vStatusCli := 'A'
//            else
//              vStatusCli := 'I';
//
//            QueryA.Close;
//            QueryA.SQL.Clear;
//            QueryA.SQL.Add(' UPDATE tb_cliente                              ');
//            QueryA.SQL.Add(' SET tb_cliente.cli_status = :pStatus           ');
//            QueryA.SQL.Add(' WHERE                                          ');
//            QueryA.SQL.Add('     tb_cliente.cli_id = :cli_id                ');
//            QueryA.ParamByName('cli_id').AsInteger := QueryC.FieldByName('cli_id').AsInteger;
//            QueryA.ParamByName('pStatus').AsString := vStatusCli;
//            QueryA.ExecSQL;
//
//            QueryC.Next;
//          end;
//        end;
//
//        Query.Next;
//      end;
//    end;

    lblStatus.Caption := 'DADOS CLIENTES ATIVO importados com sucesso.';
    lblStatus.Refresh;
    chkClientesAtivo.Checked := False;
    btnCancelar.Enabled := True;
    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManImportarDados.AtualizarDadosClienteComplemento;
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r, i      : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objFornecedor : TFornecedor;

  vContador: Integer;
  vCampo:array[0..100] of String;

begin
  lblStatus.Caption := 'AGUARDE... Preparando os dados para importação.';
  lblStatus.Refresh;

  for i := 0 to 100 do
  begin
    vCampo[i] := EmptyStr;
  end;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objFornecedor := TFornecedor.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoClienteComplementar.Text;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    vContador := 0;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := '';

      for r := 1 to NrColunas do
      begin
        if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
        begin
          case (r) of
            // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
            // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
            2 : vCampo[2] := VarToStr(RangeMatrix[K, r]);    // nome
            3 : vCampo[3] := VarToStr(RangeMatrix[K, r]);    // cnpj
            5 : vCampo[5] := VarToStr(RangeMatrix[K, r]);    // situação
            6 : vCampo[6] := VarToStr(RangeMatrix[K, r]);    // dt exclusao
            9 : vCampo[9] := VarToStr(RangeMatrix[K, r]);    // dt cadastro
           10 : vCampo[10] := VarToStr(RangeMatrix[K, r]);    // dt aniversario
           13 : vCampo[13] := VarToStr(RangeMatrix[K, r]);    // carteirinha
           17 : vCampo[1] := VarToStr(RangeMatrix[K, r]);    // nacionalidade
           18 : vCampo[18] := VarToStr(RangeMatrix[K, r]);    // naturalidade
           19 : vCampo[19] := VarToStr(RangeMatrix[K, r]);    // nome pai
           20 : vCampo[20] := VarToStr(RangeMatrix[K, r]);   // nome mae
           51 : vCampo[51] := VarToStr(RangeMatrix[K, r]);   // dia vencimento
           55 : vCampo[55] := VarToStr(RangeMatrix[K, r]);   // motivo exclusao
          end;
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      vContador := vContador + 1;
      //Carregar o objeto
      if k >= 2 then
      begin
        lblStatus.Caption := 'Importando registro ' +
                             IntToStr(vContador) +
                             ' de ' +
                             IntToStr(NrLinhas)+
                             sLineBreak +
                             vCampo[2];
        lblStatus.Refresh;

        if not(Trim(vCampo[2]) = EmptyStr) then
        begin
          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' UPDATE TB_CLIENTE SET CLI_STATUS = :CLI_STATUS,                       ');
          Query.SQL.Add('                       CLI_DT_EXCLUSAO = :CLI_DT_EXCLUSAO,             ');
          Query.SQL.Add('                       CLI_DT_CADASTRO = :CLI_DT_CADASTRO,             ');
          Query.SQL.Add('                       CLI_DT_NASCIMENTO = :CLI_DT_NASCIMENTO,         ');
          Query.SQL.Add('                       CLI_CARTEIRA = :CLI_CARTEIRA,                   ');
          Query.SQL.Add('                       CLI_NACIONALIDADE = :CLI_NACIONALIDADE,         ');
          Query.SQL.Add('                       CLI_NATURALIDADE = :CLI_NATURALIDADE,           ');
          Query.SQL.Add('                       CLI_NOME_PAI = :CLI_NOME_PAI,                   ');
          Query.SQL.Add('                       CLI_NOME_MAE = :CLI_NOME_MAE,                   ');
          Query.SQL.Add('                       CLI_VCTO_BOLETO = :CLI_VCTO_BOLETO,             ');
          Query.SQL.Add('                       CLI_MOTIVO_EXCLUSAO = :CLI_MOTIVO_EXCLUSAO      ');
          Query.SQL.Add(' where (CLI_EMPRESA = :CLI_EMPRESA) and (CLI_CNPJ_CPF = :CLI_CNPJ_CPF) ');

          Query.ParamByName('CLI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          Query.ParamByName('CLI_CNPJ_CPF').AsString := TGlobal.GetInstance.RemoveMascara(vCampo[3]);
          Query.ParamByName('CLI_STATUS').AsString := 'A';

          if not(Trim(vCampo[6]) = EmptyStr) then
            Query.ParamByName('CLI_DT_EXCLUSAO').AsString := StringReplace(Copy(vCampo[6], 1,10), '/', '.', [rfreplaceall]);

          if not(Trim(vCampo[9]) = EmptyStr) then
            Query.ParamByName('CLI_DT_CADASTRO').AsString := StringReplace(Copy(vCampo[9], 1,10), '/', '.', [rfreplaceall]);

          if not(Trim(vCampo[10]) = EmptyStr) then
            Query.ParamByName('CLI_DT_NASCIMENTO').AsString := StringReplace(Copy(vCampo[10], 1,10), '/', '.', [rfreplaceall]);

          Query.ParamByName('CLI_CARTEIRA').AsString := vCampo[13];
          Query.ParamByName('CLI_NACIONALIDADE').AsString := 'BRASILEIRA';
          Query.ParamByName('CLI_NATURALIDADE').AsString := vCampo[18];
          Query.ParamByName('CLI_NOME_PAI').AsString := vCampo[19];
          Query.ParamByName('CLI_NOME_MAE').AsString := vCampo[20];
          Query.ParamByName('CLI_VCTO_BOLETO').AsString :=  vCampo[51];
          Query.ParamByName('CLI_MOTIVO_EXCLUSAO').AsString := vCampo[55];
          try
            Query.ExecSQL;
          except
            //
          end;
          Query.Close;
        end;
      end;
    end;
  finally
    // Destruir Objetos
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.CommitRetaining;
    FreeAndNil(objFornecedor);
    lblStatus.Caption := 'DADOS CLIENTES COMPLEMENTARES importados com sucesso.';
    lblStatus.Refresh;
    chkClientesComp.Checked := False;
    btnCancelar.Enabled := True;
    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManImportarDados.AtualizarDadosDependente;
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r, i      : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objFornecedor : TFornecedor;

  vContador: Integer;
  vCampo:array[0..50] of String;
  vParente: TParametro;

begin
  lblStatus.Caption := 'AGUARDE... Preparando os dados para importação.';
  lblStatus.Refresh;

  for i := 0 to 50 do
  begin
    vCampo[i] := EmptyStr;
  end;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objFornecedor := TFornecedor.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoDependente.Text;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    vContador := 0;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := '';

      for r := 1 to NrColunas do
      begin
        if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
        begin
          case (r) of
            // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
            // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
            1 : vCampo[1] := VarToStr(RangeMatrix[K, r]);    // idcliente
            2 : vCampo[2] := VarToStr(RangeMatrix[K, r]);    // nome
            3 : vCampo[3] := VarToStr(RangeMatrix[K, r]);    // documento
            4 : vCampo[4] := VarToStr(RangeMatrix[K, r]);    // carteiraidentidade
            5 : vCampo[5] := VarToStr(RangeMatrix[K, r]);    // sexo
            6 : vCampo[6] := VarToStr(RangeMatrix[K, r]);    // parentesco
          end;
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      vContador := vContador + 1;
      //Carregar o objeto
      if k >= 2 then
      begin
        lblStatus.Caption := 'Importando registro ' +
                             IntToStr(vContador) +
                             ' de ' +
                             IntToStr(NrLinhas)+
                             sLineBreak +
                             vCampo[2];
        lblStatus.Refresh;

        if not(Trim(vCampo[2]) = EmptyStr) then
        begin
          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' UPDATE OR INSERT INTO TB_DEPENDENTE (DEP_EMPRESA,            ');
          Query.SQL.Add('                                      DEP_ID,                 ');
          Query.SQL.Add('                                      DEP_STATUS,             ');
          Query.SQL.Add('                                      DEP_NOME,               ');
          Query.SQL.Add('                                      DEP_CPF,                ');
          Query.SQL.Add('                                      DEP_RG,                 ');
          Query.SQL.Add('                                      DEP_SEXO,               ');
          Query.SQL.Add('                                      DEP_CLIENTE,            ');
          Query.SQL.Add('                                      DEP_PARENTESCO)         ');
          Query.SQL.Add('                           values (:DEP_EMPRESA,              ');
          Query.SQL.Add('                                   :DEP_ID,                   ');
          Query.SQL.Add('                                   :DEP_STATUS,               ');
          Query.SQL.Add('                                   :DEP_NOME,                 ');
          Query.SQL.Add('                                   :DEP_CPF,                  ');
          Query.SQL.Add('                                   :DEP_RG,                   ');
          Query.SQL.Add('                                   :DEP_SEXO,                 ');
          Query.SQL.Add('                                   :DEP_CLIENTE,              ');
          Query.SQL.Add('                                   :DEP_PARENTESCO)           ');
          Query.SQL.Add('                          matching (DEP_EMPRESA, DEP_ID)      ');

          Query.ParamByName('DEP_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          Query.ParamByName('DEP_ID').AsInteger := TGlobal.GetInstance.proximoID('TB_DEPENDENTE');
          Query.ParamByName('DEP_STATUS').AsString := 'A';
          Query.ParamByName('DEP_NOME').AsString := vCampo[2];
          Query.ParamByName('DEP_CPF').AsString := Copy(Trim(TGlobal.GetInstance.RemoveMascara(vCampo[3])), 1, 11);
          Query.ParamByName('DEP_RG').AsString := Trim(Copy(Trim(TGlobal.GetInstance.RemoveMascara(vCampo[4])), 1, 18));
          Query.ParamByName('DEP_SEXO').AsString := UpperCase(Copy(TGlobal.GetInstance.RemoveMascara(vCampo[5]), 1, 1));
          Query.ParamByName('DEP_CLIENTE').AsString := vCampo[1];
          Query.ParamByName('DEP_PARENTESCO').AsString := vCampo[6];

          if not(Trim(vCampo[6]) = EmptyStr) then
          begin
            if (UClassDiversos.ExisteParentesco(Trim(vCampo[6])) = 0) then
            begin
              vParente.pString01 := Trim(vCampo[6]);
              UClassDiversos.IniciarCadastroParentesco('I', vParente);
              UClassDiversos.FinalizarCadastroParentesco('CON', 'I');
            end;
          end;

          Query.ExecSQL;
          Query.Close;
        end;
      end;
    end;
  finally
    // Destruir Objetos
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.CommitRetaining;
    FreeAndNil(objFornecedor);
    lblStatus.Caption := 'DEPENDENTES importados com sucesso.';
    lblStatus.Refresh;
    chkDependentes.Checked := False;
    btnCancelar.Enabled := True;
    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManImportarDados.AtualizarDadosEmpresa;
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r, i      : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objFornecedor : TFornecedor;

  vContador: Integer;
  vCampo:array[0..50] of String;

begin
  lblStatus.Caption := 'AGUARDE... Preparando os dados para importação.';
  lblStatus.Refresh;

  for i := 0 to 50 do
  begin
    vCampo[i] := EmptyStr;
  end;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objFornecedor := TFornecedor.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoEmpresa.Text;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    vContador := 0;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := '';

      for r := 1 to NrColunas do
      begin
        if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
        begin
          case (r) of
            // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
            // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
            1 : vCampo[1] := VarToStr(RangeMatrix[K, r]);    // id
            2 : vCampo[2] := VarToStr(RangeMatrix[K, r]);    // razaosocial
            3 : vCampo[3] := VarToStr(RangeMatrix[K, r]);    // nome
            4 : vCampo[4] := VarToStr(RangeMatrix[K, r]);    // endereco
            5 : vCampo[5] := VarToStr(RangeMatrix[K, r]);    // numero
            6 : vCampo[6] := VarToStr(RangeMatrix[K, r]);    // complemento
            7 : vCampo[7] := VarToStr(RangeMatrix[K, r]);    // bairro
            8 : vCampo[8] := VarToStr(RangeMatrix[K, r]);    // cidade
            9 : vCampo[9] := VarToStr(RangeMatrix[K, r]);    // cep
           10 : vCampo[10] := VarToStr(RangeMatrix[K, r]);   // documento
           11 : vCampo[11] := VarToStr(RangeMatrix[K, r]);   // celular
           12 : vCampo[12] := VarToStr(RangeMatrix[K, r]);   // telefone
           13 : vCampo[13] := VarToStr(RangeMatrix[K, r]);   // email
           14 : vCampo[14] := VarToStr(RangeMatrix[K, r]);   // inscricaoestadual
          end;
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      vContador := vContador + 1;
      //Carregar o objeto
      if k >= 2 then
      begin
        lblStatus.Caption := 'Importando registro ' +
                             IntToStr(vContador) +
                             ' de ' +
                             IntToStr(NrLinhas)+
                             sLineBreak +
                             vCampo[2];
        lblStatus.Refresh;

//        if not(Trim(vCampo[2]) = EmptyStr) then
//        begin
          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' UPDATE OR INSERT INTO TB_CLIENTE (CLI_EMPRESA,           ');
          Query.SQL.Add('                                  CLI_ID,                 ');
          Query.SQL.Add('                                  CLI_STATUS,              ');
          Query.SQL.Add('                                  CLI_RSOCIAL_NOME,       ');
          Query.SQL.Add('                                  CLI_TIPO_PESSOA,        ');
          Query.SQL.Add('                                  CLI_CNPJ_CPF,           ');
          Query.SQL.Add('                                  CLI_IE_RG,              ');
          Query.SQL.Add('                                  CLI_EMAIL,               ');
          Query.SQL.Add('                                  CLI_ENDERECO,           ');
          Query.SQL.Add('                                  CLI_NUMERO,             ');
          Query.SQL.Add('                                  CLI_BAIRRO,             ');
//          Query.SQL.Add('                                  CLI_CIDADE,             ');
          Query.SQL.Add('                                  CLI_CEP,                ');
          Query.SQL.Add('                                  CLI_CELULAR,            ');
          Query.SQL.Add('                                  CLI_TELEFONE,           ');
          Query.SQL.Add('                                  CLI_FANTASIA_APELIDO)   ');
          Query.SQL.Add('                           values (:CLI_EMPRESA,          ');
          Query.SQL.Add('                                   :CLI_ID,               ');
          Query.SQL.Add('                                   :CLI_STATUS,           ');
          Query.SQL.Add('                                   :CLI_RSOCIAL_NOME,     ');
          Query.SQL.Add('                                   :CLI_TIPO_PESSOA,      ');
          Query.SQL.Add('                                   :CLI_CNPJ_CPF,         ');
          Query.SQL.Add('                                   :CLI_IE_RG,            ');
          Query.SQL.Add('                                   :CLI_EMAIL,             ');
          Query.SQL.Add('                                   :CLI_ENDERECO,         ');
          Query.SQL.Add('                                   :CLI_NUMERO,           ');
          Query.SQL.Add('                                   :CLI_BAIRRO,           ');
//          Query.SQL.Add('                                   :CLI_CIDADE,           ');
          Query.SQL.Add('                                   :CLI_CEP,              ');
          Query.SQL.Add('                                   :CLI_TELEFONE,         ');
          Query.SQL.Add('                                   :CLI_CELULAR,          ');
          Query.SQL.Add('                                   :CLI_FANTASIA_APELIDO) ');
          Query.SQL.Add('                          matching (CLI_EMPRESA, CLI_ID)  ');

          Query.ParamByName('CLI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          Query.ParamByName('CLI_ID').AsInteger := (StrToIntDef(vCampo[1], 0) + 23000);
          Query.ParamByName('CLI_STATUS').AsString := 'A';
          Query.ParamByName('CLI_TIPO_PESSOA').AsString := 'J';
          Query.ParamByName('CLI_RSOCIAL_NOME').AsString := UpperCase(vCampo[2]);
          Query.ParamByName('CLI_FANTASIA_APELIDO').AsString := UpperCase(vCampo[3]);
          Query.ParamByName('CLI_CNPJ_CPF').AsString := TGlobal.GetInstance.RemoveMascara(vCampo[10]);
          Query.ParamByName('CLI_IE_RG').AsString := Trim(Copy(Trim(TGlobal.GetInstance.RemoveMascara(vCampo[14])), 1, 18));
          Query.ParamByName('CLI_ENDERECO').AsString := UpperCase(vCampo[4]);
          Query.ParamByName('CLI_NUMERO').AsString :=  Trim(Copy(Trim(TGlobal.GetInstance.RemoveMascara(vCampo[5])), 1, 10));
          Query.ParamByName('CLI_BAIRRO').AsString := UpperCase(vCampo[7]);
          //Query.ParamByName('CLI_CIDADE').AsString := IfThen(UClassCidade.RetornarCodigoCidade(vCampo[8]) = EmptyStr, '2361', UClassCidade.RetornarCodigoCidade(vCampo[8]));
          Query.ParamByName('CLI_CEP').AsString := TGlobal.GetInstance.RemoveMascara(vCampo[9]);
          Query.ParamByName('CLI_EMAIL').AsString := UpperCase(vCampo[13]);
          Query.ParamByName('CLI_TELEFONE').AsString := Copy(Trim(TGlobal.GetInstance.RemoveMascara(vCampo[12])), 1,20);
          Query.ParamByName('CLI_CELULAR').AsString := Copy(Trim(TGlobal.GetInstance.RemoveMascara(vCampo[11])), 1,20);
          Query.ExecSQL;
          Query.Close;
//        end;
      end;
    end;
  finally
    // Destruir Objetos
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.CommitRetaining;
    FreeAndNil(objFornecedor);
    lblStatus.Caption := 'EMPRESAS importadas com sucesso.';
    lblStatus.Refresh;
    chkEmpresas.Checked := False;
    btnCancelar.Enabled := True;
    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManImportarDados.AtualizarDadosEmpresaComplemento;
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r, i      : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objFornecedor : TFornecedor;

  vContador: Integer;
  vCampo:array[0..100] of String;

begin
  lblStatus.Caption := 'AGUARDE... Preparando os dados para importação.';
  lblStatus.Refresh;

  for i := 0 to 100 do
  begin
    vCampo[i] := EmptyStr;
  end;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objFornecedor := TFornecedor.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoEmpresaComplementar.Text;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    vContador := 0;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := '';

      for r := 1 to NrColunas do
      begin
        if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
        begin
          case (r) of
            // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
            // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
            2 : vCampo[2] := VarToStr(RangeMatrix[K, r]);    // nome
            3 : vCampo[3] := VarToStr(RangeMatrix[K, r]);    // situacao
           11 : vCampo[11] := VarToStr(RangeMatrix[K, r]);    // documento
           19 : vCampo[19] := VarToStr(RangeMatrix[K, r]);    // dt cadastro
           22 : vCampo[22] := VarToStr(RangeMatrix[K, r]);    // dt exclusao
           23 : vCampo[23] := VarToStr(RangeMatrix[K, r]);    // dia vencimento
          end;
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      vContador := vContador + 1;
      //Carregar o objeto
      if k >= 2 then
      begin
        lblStatus.Caption := 'Importando registro ' +
                             IntToStr(vContador) +
                             ' de ' +
                             IntToStr(NrLinhas)+
                             sLineBreak +
                             vCampo[2];
        lblStatus.Refresh;

        if not(Trim(vCampo[2]) = EmptyStr) then
        begin
          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' UPDATE TB_CLIENTE SET CLI_STATUS = :CLI_STATUS,                       ');
          Query.SQL.Add('                       CLI_DT_EXCLUSAO = :CLI_DT_EXCLUSAO,             ');
          Query.SQL.Add('                       CLI_DT_CADASTRO = :CLI_DT_CADASTRO,             ');
          Query.SQL.Add('                       CLI_VCTO_BOLETO = :CLI_VCTO_BOLETO              ');
          Query.SQL.Add(' where (CLI_EMPRESA = :CLI_EMPRESA) and (CLI_CNPJ_CPF = :CLI_CNPJ_CPF) ');

          Query.ParamByName('CLI_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          Query.ParamByName('CLI_CNPJ_CPF').AsString := TGlobal.GetInstance.RemoveMascara(vCampo[11]);
          Query.ParamByName('CLI_STATUS').AsString := IfThen(vCampo[3] = '1', 'I', 'A');

          if not(Trim(vCampo[6]) = EmptyStr) then
            Query.ParamByName('CLI_DT_EXCLUSAO').AsString := StringReplace(Copy(vCampo[22], 1,10), '/', '.', [rfreplaceall]);

          if not(Trim(vCampo[9]) = EmptyStr) then
            Query.ParamByName('CLI_DT_CADASTRO').AsString := StringReplace(Copy(vCampo[19], 1,10), '/', '.', [rfreplaceall]);

          Query.ParamByName('CLI_VCTO_BOLETO').AsString :=  vCampo[23];
          try
            Query.ExecSQL;
          except
            //
          end;
          Query.Close;
        end;
      end;
    end;
  finally
    // Destruir Objetos
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.CommitRetaining;
    FreeAndNil(objFornecedor);
    lblStatus.Caption := 'DADOS EMPRESAS COMPLEMENTARES importados com sucesso.';
    lblStatus.Refresh;
    chkEmpresasComp.Checked := False;
    btnCancelar.Enabled := True;
    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManImportarDados.AtualizarDadosMedico;
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r, i      : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador, vTipoPessoa: String;

  objFornecedor : TFornecedor;

  vContador: Integer;
  vCampo:array[0..50] of String;

begin

  lblStatus.Caption := 'AGUARDE... Preparando os dados para importação.';
  lblStatus.Refresh;

  for i := 0 to 50 do
  begin
    vCampo[i] := EmptyStr;
  end;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objFornecedor := TFornecedor.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoMedico.Text;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    vContador := 0;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := '';

      for r := 1 to NrColunas do
      begin
        if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
        begin
          case (r) of
            // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
            // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
            1 : vCampo[1] := VarToStr(RangeMatrix[K, r]);    //A
            2 : vCampo[2] := VarToStr(RangeMatrix[K, r]);    //B
            3 : vCampo[3] := VarToStr(RangeMatrix[K, r]);    //C
            4 : vCampo[4] := VarToStr(RangeMatrix[K, r]);    //D
            5 : vCampo[5] := VarToStr(RangeMatrix[K, r]);    //E
            6 : vCampo[6] := VarToStr(RangeMatrix[K, r]);    //F
            7 : vCampo[7] := VarToStr(RangeMatrix[K, r]);    //G
            8 : vCampo[8] := VarToStr(RangeMatrix[K, r]);    //H
            9 : vCampo[9] := VarToStr(RangeMatrix[K, r]);    //I
           10 : vCampo[10] := VarToStr(RangeMatrix[K, r]);   //J
           11 : vCampo[11] := VarToStr(RangeMatrix[K, r]);   //K
           12 : vCampo[12] := VarToStr(RangeMatrix[K, r]);   //L
           13 : vCampo[13] := VarToStr(RangeMatrix[K, r]);   //M
           14 : vCampo[14] := VarToStr(RangeMatrix[K, r]);   //N
           15 : vCampo[15] := VarToStr(RangeMatrix[K, r]);   //O
           16 : vCampo[16] := VarToStr(RangeMatrix[K, r]);   //P
           17 : vCampo[17] := VarToStr(RangeMatrix[K, r]);   //Q
           18 : vCampo[18] := VarToStr(RangeMatrix[K, r]);   //R
           19 : vCampo[19] := VarToStr(RangeMatrix[K, r]);   //S
           20 : vCampo[20] := VarToStr(RangeMatrix[K, r]);   //T
           21 : vCampo[21] := VarToStr(RangeMatrix[K, r]);   //U
           22 : vCampo[22] := VarToStr(RangeMatrix[K, r]);   //V
           23 : vCampo[23] := VarToStr(RangeMatrix[K, r]);   //X
           24 : vCampo[24] := VarToStr(RangeMatrix[K, r]);   //W
           25 : vCampo[25] := VarToStr(RangeMatrix[K, r]);   //Y
           26 : vCampo[26] := VarToStr(RangeMatrix[K, r]);   //Z
          end;
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      vContador := vContador + 1;
      //Carregar o objeto
      if k >= 2 then
      begin
        lblStatus.Caption := 'Importando registro ' +
                             IntToStr(vContador) +
                             ' de ' +
                             IntToStr(NrLinhas)+
                             sLineBreak +
                             vCampo[1];
        lblStatus.Refresh;

        if not(Trim(vCampo[1]) = EmptyStr) then
        begin
          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' update or insert into TB_FORNECEDOR (FOR_EMPRESA,                        ');
          Query.SQL.Add('                                      FOR_ID,                             ');
          Query.SQL.Add('                                      FOR_STATUS,                         ');
          Query.SQL.Add('                                      FOR_TIPO_PESSOA,                    ');
          Query.SQL.Add('                                      FOR_RSOCIAL_NOME,                   ');
          Query.SQL.Add('                                      FOR_FANTASIA_APELIDO,               ');
          Query.SQL.Add('                                      FOR_CNPJ_CPF,                       ');
          Query.SQL.Add('                                      FOR_IE_RG,                          ');
          Query.SQL.Add('                                      FOR_ENDERECO,                       ');
          Query.SQL.Add('                                      FOR_COMPLEMENTO,                    ');
          Query.SQL.Add('                                      FOR_NUMERO,                         ');
          Query.SQL.Add('                                      FOR_BAIRRO,                         ');
          Query.SQL.Add('                                      FOR_CIDADE,                         ');
          Query.SQL.Add('                                      FOR_CEP,                            ');
          Query.SQL.Add('                                      FOR_TELEFONE,                       ');
          Query.SQL.Add('                                      FOR_FAX,                            ');
          Query.SQL.Add('                                      FOR_EMAIL,                          ');
          Query.SQL.Add('                                      FOR_OBSERVACAO,                     ');
          Query.SQL.Add('                                      FOR_DT_CADASTRO)                    ');
          Query.SQL.Add('                              values (:FOR_EMPRESA,                       ');
          Query.SQL.Add('                                      :FOR_ID,                            ');
          Query.SQL.Add('                                      :FOR_STATUS,                        ');
          Query.SQL.Add('                                      :FOR_TIPO_PESSOA,                   ');
          Query.SQL.Add('                                      :FOR_RSOCIAL_NOME,                  ');
          Query.SQL.Add('                                      :FOR_FANTASIA_APELIDO,              ');
          Query.SQL.Add('                                      :FOR_CNPJ_CPF,                      ');
          Query.SQL.Add('                                      :FOR_IE_RG,                         ');
          Query.SQL.Add('                                      :FOR_ENDERECO,                      ');
          Query.SQL.Add('                                      :FOR_COMPLEMENTO,                   ');
          Query.SQL.Add('                                      :FOR_NUMERO,                        ');
          Query.SQL.Add('                                      :FOR_BAIRRO,                        ');
          Query.SQL.Add('                                      :FOR_CIDADE,                        ');
          Query.SQL.Add('                                      :FOR_CEP,                           ');
          Query.SQL.Add('                                      :FOR_TELEFONE,                      ');
          Query.SQL.Add('                                      :FOR_FAX,                           ');
          Query.SQL.Add('                                      :FOR_EMAIL,                         ');
          Query.SQL.Add('                                      :FOR_OBSERVACAO,                    ');
          Query.SQL.Add('                                      :FOR_DT_CADASTRO)                   ');
          Query.SQL.Add('                               matching (FOR_EMPRESA, FOR_ID)             ');

          vCampo[12] := TGlobal.GetInstance.RemoveMascara(vCampo[12]);

          Query.ParamByName('FOR_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
          Query.ParamByName('FOR_ID').AsInteger := TGlobal.GetInstance.proximoID('TB_FORNECEDOR');
          Query.ParamByName('FOR_STATUS').AsString := IfThen(vCampo[23] = '1', 'I', 'A');
          Query.ParamByName('FOR_TIPO_PESSOA').AsString := IfThen(Length(vCampo[12]) < 14, 'F', 'J');
          Query.ParamByName('FOR_RSOCIAL_NOME').AsString := vCampo[1];
          Query.ParamByName('FOR_FANTASIA_APELIDO').AsString := vCampo[2];
          Query.ParamByName('FOR_CNPJ_CPF').AsString := vCampo[12];
          Query.ParamByName('FOR_IE_RG').AsString := vCampo[14];
          Query.ParamByName('FOR_ENDERECO').AsString := vCampo[4];
          Query.ParamByName('FOR_COMPLEMENTO').AsString := vCampo[3];
          Query.ParamByName('FOR_NUMERO').AsString := vCampo[5];
          Query.ParamByName('FOR_BAIRRO').AsString := vCampo[6];
          Query.ParamByName('FOR_CIDADE').AsString := IfThen(UClassCidade.RetornarCodigoCidade(vCampo[8]) = EmptyStr, '2361', UClassCidade.RetornarCodigoCidade(vCampo[8]));
          Query.ParamByName('FOR_CEP').AsString := TGlobal.GetInstance.RemoveMascara(vCampo[7]);
          Query.ParamByName('FOR_TELEFONE').AsString := TGlobal.GetInstance.RemoveMascara(vCampo[10]);
          Query.ParamByName('FOR_FAX').AsString := TGlobal.GetInstance.RemoveMascara(vCampo[11]);
          Query.ParamByName('FOR_EMAIL').AsString := vCampo[17];
          Query.ParamByName('FOR_OBSERVACAO').AsString := vCampo[15] +
                                                          sLineBreak +
                                                          vCampo[22];
          if not(Trim(vCampo[13]) = EmptyStr) then
          Query.ParamByName('FOR_DT_CADASTRO').AsString := Copy(vCampo[13], 9,2) + '.'+
                                                           Copy(vCampo[13], 6,2) + '.'+
                                                           Copy(vCampo[13], 1,4);

          Query.ExecSQL;
          Query.Close;
        end;
      end;
    end;
  finally
    // Destruir Objetos
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.CommitRetaining;
    FreeAndNil(objFornecedor);
    lblStatus.Caption := 'MÉDICOS importados com sucesso.';
    lblStatus.Refresh;
    chkMedicos.Checked := False;
    btnCancelar.Enabled := True;
    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManImportarDados.AtualizarDadosProcedimento;
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r, i      : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador, vCoProc: String;

  objFornecedor : TFornecedor;

  vContador: Integer;
  vCampo:array[0..50] of String;

begin
  lblStatus.Caption := 'AGUARDE... Preparando os dados para importação.';
  lblStatus.Refresh;

  for i := 0 to 50 do
  begin
    vCampo[i] := EmptyStr;
  end;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objFornecedor := TFornecedor.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoProcedimento.Text;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    vContador := 0;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := '';

      for r := 1 to NrColunas do
      begin
        if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
        begin
          case (r) of
            // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
            // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
            1 : vCampo[1] := VarToStr(RangeMatrix[K, r]);
            2 : vCampo[2] := VarToStr(RangeMatrix[K, r]);
            3 : vCampo[3] := VarToStr(RangeMatrix[K, r]);
            4 : vCampo[4] := VarToStr(RangeMatrix[K, r]);
            5 : vCampo[5] := VarToStr(RangeMatrix[K, r]);
            6 : vCampo[6] := VarToStr(RangeMatrix[K, r]);
            7 : vCampo[7] := VarToStr(RangeMatrix[K, r]);
          end;
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      vContador := vContador + 1;
      //Carregar o objeto
      if k >= 2 then
      begin
        lblStatus.Caption := 'Importando registro ' +
                             IntToStr(vContador) +
                             ' de ' +
                             IntToStr(NrLinhas);
        lblStatus.Refresh;
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update or insert into TB_PROCEDIMENTO (PRO_EMPRESA,                        ');
        Query.SQL.Add('                                        PRO_STATUS,                         ');
        Query.SQL.Add('                                        PRO_CO_PROCEDIMENTO,                ');
        Query.SQL.Add('                                        PRO_VL_SH,                          ');
        Query.SQL.Add('                                        PRO_NO_PROCEDIMENTO)                ');
        Query.SQL.Add('                                values (:PRO_EMPRESA,                       ');
        Query.SQL.Add('                                        :PRO_STATUS,                        ');
        Query.SQL.Add('                                        :PRO_CO_PROCEDIMENTO,               ');
        Query.SQL.Add('                                        :PRO_VL_SH,                         ');
        Query.SQL.Add('                                        :PRO_NO_PROCEDIMENTO)               ');
        Query.SQL.Add('                               matching (PRO_EMPRESA, PRO_CO_PROCEDIMENTO)  ');
        Query.ParamByName('PRO_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;

        vCoProc := StringReplace(vCampo[2], '.', '', [rfReplaceAll, rfIgnoreCase]);
        vCoProc := StringReplace(vCoProc, '-', '', [rfReplaceAll, rfIgnoreCase]);

        Query.ParamByName('PRO_CO_PROCEDIMENTO').AsString := vCoProc;
        Query.ParamByName('PRO_NO_PROCEDIMENTO').AsString := vCampo[3];
        Query.ParamByName('PRO_VL_SH').AsCurrency := StrToCurr(StringReplace(vCampo[6], '.', ',', [rfReplaceAll, rfIgnoreCase]));
        Query.ParamByName('PRO_STATUS').AsString := 'A';
        Query.ExecSQL;
        Query.Close;
      end;
    end;
  finally
    // Destruir Objetos
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.CommitRetaining;
    FreeAndNil(objFornecedor);
    lblStatus.Caption := 'PROCEDIMENTOS importados com sucesso.';
    lblStatus.Refresh;
    chkProcedimentos.Checked := False;
    btnCancelar.Enabled := True;
    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManImportarDados.AtualizarDadosRecebimento;
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r, i,vIdRec      : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador, vCoProc: String;

  objFornecedor : TFornecedor;
  objCliente: TCliente;

  vContador, pParcela: Integer;
  vCampo:array[0..50] of String;
  vNovoVcto: TDate;

begin
  lblStatus.Caption := 'AGUARDE... Preparando os dados para importação.';
  lblStatus.Refresh;

  for i := 0 to 50 do
  begin
    vCampo[i] := EmptyStr;
  end;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objFornecedor := TFornecedor.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
    {Esconde Excel}
    Excel.Visible := False;

    {Abre o Workbook}
    AXLSFile := edtCaminhoRecebimento.Text;
    Excel.Workbooks.Open(AXLSFile);

    Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
    Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

    {Pegar o número da última linha}
    NrLinhas := Excel.ActiveCell.Row;

    {Pegar o número da última coluna}
    NrColunas := Excel.ActiveCell.Column;

    {Associa a variant WorkSheet com a variant do Delphi}
    RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

    {Cria o loop para listar os registros no TStringGrid}
    k := 1;
    vContador := 0;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_RECEBIMENTO_ITEM                                                                         ');
    Query.SQL.Add(' where (exists (select tb_recebimento.rec_id                                                             ');
    Query.SQL.Add('                             from tb_recebimento                                                         ');
    Query.SQL.Add('                             where                                                                       ');
    Query.SQL.Add('                                  (tb_recebimento.rec_id = tb_recebimento_item.rit_recebimento)          ');
    Query.SQL.Add('                                and                                                                      ');
    Query.SQL.Add('                                  (tb_recebimento.rec_origem = ''IMPORTACAO'')                           ');
    Query.SQL.Add('                                )                                                                        ');
    Query.SQL.Add('        )                                                                                                ');
    Query.ExecSQL;

    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_recebimento                          ');
    Query.SQL.Add(' where (tb_recebimento.rec_origem = ''IMPORTACAO'')  ');
    Query.ExecSQL;

    for k := 1 to NrLinhas do
    begin
      ConteudoLinha := '';

      for r := 1 to NrColunas do
      begin
        if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
        begin
          case (r) of
            // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
            // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
            1 : vCampo[1] := VarToStr(RangeMatrix[K, r]);  //id
            2 : vCampo[2] := VarToStr(RangeMatrix[K, r]);  //emissao
            3 : vCampo[3] := VarToStr(RangeMatrix[K, r]);  //vencimento
            4 : vCampo[4] := VarToStr(RangeMatrix[K, r]);  //cliente
            7 : vCampo[7] := VarToStr(RangeMatrix[K, r]);  //duplicata
            9 : vCampo[9] := VarToStr(RangeMatrix[K, r]);  //valor
          end;
        end;
        Separador := ' / ';
        ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
      end;

      vContador := vContador + 1;
      //Carregar o objeto
      if k >= 2 then
      begin
        lblStatus.Caption := 'Importando registro ' +
                             IntToStr(vContador) +
                             ' de ' +
                             IntToStr(NrLinhas);
        lblStatus.Refresh;

        pParcela := StrToIntDef(Copy(vCampo[7], Pos('-', vCampo[7]) + 1, 10), 0);

        if pParcela = 1 then
          vNovoVcto := StrToDateDef(copy(vCampo[2],1,10), 0) + 30
        else
        if pParcela = 2 then
          vNovoVcto := StrToDateDef(copy(vCampo[2],1,10), 0) + 60
        else
        if pParcela = 3 then
          vNovoVcto := StrToDateDef(copy(vCampo[2],1,10), 0) + 90
        else
        if pParcela = 4 then
          vNovoVcto := StrToDateDef(copy(vCampo[2],1,10), 0) + 120;


        if StrToIntDef(vCampo[4],0) = 10112 then
          Sleep(10);


        if (vNovoVcto >= edtVencimento.Date) then
        begin
          try
            objCliente := TCliente.Create;
            objCliente := UClassCliente.RetornarDadosCliente(StrToIntDef(vCampo[4],0));

            if (objCliente.CliId > 0) then
            begin
              Query.Close;
              Query.SQL.Clear;

              Query.SQL.Add(' insert into TB_RECEBIMENTO           (REC_ID,                 ');
              Query.SQL.Add('                                       REC_EMPRESA,            ');
              Query.SQL.Add('                                       REC_TIPO,               ');
              Query.SQL.Add('                                       REC_STATUS,             ');
              Query.SQL.Add('                                       REC_CLIENTE,            ');
              Query.SQL.Add('                                       REC_DT_EMISSAO,         ');
              Query.SQL.Add('                                       REC_DT_VENCIMENTO,      ');
              Query.SQL.Add('                                       REC_DT_LANCAMENTO,      ');
              Query.SQL.Add('                                       REC_DOCUMENTO,          ');
              Query.SQL.Add('                                       REC_VALOR,              ');
              Query.SQL.Add('                                       REC_USUARIO,            ');
              Query.SQL.Add('                                       REC_ABERTO,             ');
              Query.SQL.Add('                                       REC_OBSERVACAO,         ');
              Query.SQL.Add('                                       REC_ORIGEM,             ');
              Query.SQL.Add('                                       REC_FORMA_PAGTO,        ');
              Query.SQL.Add('                                       REC_PARCELA,            ');
              Query.SQL.Add('                                       REC_QTDE_PARCELA,       ');
              Query.SQL.Add('                                       REC_VALOR_DESCONTO,     ');
              Query.SQL.Add('                                       REC_VALOR_DESC_CARTAO,  ');
              Query.SQL.Add('                                       REC_VALOR_ACRESCIMO,    ');
              Query.SQL.Add('                                       REC_VALOR_JUROS,        ');
              Query.SQL.Add('                                       REC_VALOR_MULTA,        ');
              Query.SQL.Add('                                       REC_JUROS,              ');
              Query.SQL.Add('                                       REC_COBRAR_JUROS,       ');
              Query.SQL.Add('                                       REC_MULTA,              ');
              Query.SQL.Add('                                       REC_ID_ORIGEM)          ');
              Query.SQL.Add('                              values (:REC_ID,                 ');
              Query.SQL.Add('                                      :REC_EMPRESA,            ');
              Query.SQL.Add('                                      :REC_TIPO,               ');
              Query.SQL.Add('                                      :REC_STATUS,             ');
              Query.SQL.Add('                                      :REC_CLIENTE,            ');
              Query.SQL.Add('                                      :REC_DT_EMISSAO,         ');
              Query.SQL.Add('                                      :REC_DT_VENCIMENTO,      ');
              Query.SQL.Add('                                      :REC_DT_LANCAMENTO,      ');
              Query.SQL.Add('                                      :REC_DOCUMENTO,          ');
              Query.SQL.Add('                                      :REC_VALOR,              ');
              Query.SQL.Add('                                      :REC_USUARIO,            ');
              Query.SQL.Add('                                      :REC_ABERTO,             ');
              Query.SQL.Add('                                      :REC_OBSERVACAO,         ');
              Query.SQL.Add('                                      :REC_ORIGEM,             ');
              Query.SQL.Add('                                      :REC_FORMA_PAGTO,        ');
              Query.SQL.Add('                                      :REC_PARCELA,            ');
              Query.SQL.Add('                                      :REC_QTDE_PARCELA,       ');
              Query.SQL.Add('                                      :REC_VALOR_DESCONTO,     ');
              Query.SQL.Add('                                      :REC_VALOR_DESC_CARTAO,  ');
              Query.SQL.Add('                                      :REC_VALOR_ACRESCIMO,    ');
              Query.SQL.Add('                                      :REC_VALOR_JUROS,        ');
              Query.SQL.Add('                                      :REC_VALOR_MULTA,        ');
              Query.SQL.Add('                                      :REC_JUROS,              ');
              Query.SQL.Add('                                      :REC_COBRAR_JUROS,       ');
              Query.SQL.Add('                                      :REC_MULTA,              ');
              Query.SQL.Add('                                      :REC_ID_ORIGEM)          ');

              vIdRec := TGlobal.GetInstance.proximoID('TB_RECEBIMENTO');

              Query.ParamByName('REC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
              Query.ParamByName('REC_ID').AsInteger := vIdRec;
              Query.ParamByName('REC_TIPO').AsString := 'DP';
              Query.ParamByName('REC_STATUS').AsString := 'AB';
              Query.ParamByName('REC_CLIENTE').AsInteger := StrToIntDef(vCampo[4],0);
              Query.ParamByName('REC_DT_EMISSAO').AsDate := StrToDateDef(copy(vCampo[2],1,10), 0);
              Query.ParamByName('REC_DT_VENCIMENTO').AsDate := vNovoVcto;
              Query.ParamByName('REC_DT_LANCAMENTO').AsDate := getNow;
              Query.ParamByName('REC_DOCUMENTO').AsString := vCampo[7];
              Query.ParamByName('REC_VALOR').AsCurrency := StrToCurr(StringReplace(vCampo[9], '.', ',', [rfReplaceAll, rfIgnoreCase]));
              Query.ParamByName('REC_USUARIO').AsInteger := TGlobal.GetInstance.UsuId;
              Query.ParamByName('REC_ABERTO').AsString := 'S';
              Query.ParamByName('REC_OBSERVACAO').AsString := 'IMPORTADO DO SISTEMA ANTIGO';
              Query.ParamByName('REC_ORIGEM').AsString := 'IMPORTACAO';
              Query.ParamByName('REC_FORMA_PAGTO').AsInteger := 4;
              Query.ParamByName('REC_PARCELA').AsInteger := 1;
              Query.ParamByName('REC_QTDE_PARCELA').AsInteger := 1;
              Query.ParamByName('REC_ID_ORIGEM').AsInteger := StrToIntDef(vCampo[1], 0);
              Query.ParamByName('REC_VALOR_DESCONTO').AsCurrency := 0;
              Query.ParamByName('REC_VALOR_DESC_CARTAO').AsCurrency := 0;
              Query.ParamByName('REC_VALOR_ACRESCIMO').AsCurrency := 0;
              Query.ParamByName('REC_VALOR_JUROS').AsCurrency := 0;
              Query.ParamByName('REC_VALOR_MULTA').AsCurrency := 0;
              Query.ParamByName('REC_JUROS').AsCurrency := 0;
              Query.ParamByName('REC_MULTA').AsCurrency := 0;
              Query.ParamByName('REC_COBRAR_JUROS').AsString := 'S';
              Query.ExecSQL;

              Query.Close;
              Query.SQL.Clear;
              Query.SQL.Add('insert into TB_RECEBIMENTO_ITEM (RIT_EMPRESA,            ');
              Query.SQL.Add('                                 RIT_RECEBIMENTO,        ');
              Query.SQL.Add('                                 RIT_SEQUENCIAL,         ');
              Query.SQL.Add('                                 RIT_ACAO,               ');
              Query.SQL.Add('                                 RIT_DT_ACAO,            ');
              Query.SQL.Add('                                 RIT_VALOR,              ');
              Query.SQL.Add('                                 RIT_HISTORICO,          ');
              Query.SQL.Add('                                 RIT_DT_LANCAMENTO,      ');
              Query.SQL.Add('                                 RIT_ORIGEM_MOVIMENTO,   ');
              Query.SQL.Add('                                 RIT_ORIGEM_NUMERO,      ');
              Query.SQL.Add('                                 RIT_ESPECIE_MOEDA,      ');
              Query.SQL.Add('                                 RIT_FORMA_PAGTO_NFE,    ');
              Query.SQL.Add('                                 RIT_CAIXA,              ');
              Query.SQL.Add('                                 RIT_USUARIO)            ');
              Query.SQL.Add('                        values (:RIT_EMPRESA,            ');
              Query.SQL.Add('                                :RIT_RECEBIMENTO,        ');
              Query.SQL.Add('                                :RIT_SEQUENCIAL,         ');
              Query.SQL.Add('                                :RIT_ACAO,               ');
              Query.SQL.Add('                                :RIT_DT_ACAO,            ');
              Query.SQL.Add('                                :RIT_VALOR,              ');
              Query.SQL.Add('                                :RIT_HISTORICO,          ');
              Query.SQL.Add('                                :RIT_DT_LANCAMENTO,      ');
              Query.SQL.Add('                                :RIT_ORIGEM_MOVIMENTO,   ');
              Query.SQL.Add('                                :RIT_ORIGEM_NUMERO,      ');
              Query.SQL.Add('                                :RIT_ESPECIE_MOEDA,      ');
              Query.SQL.Add('                                :RIT_FORMA_PAGTO_NFE,    ');
              Query.SQL.Add('                                :RIT_CAIXA,              ');
              Query.SQL.Add('                                :RIT_USUARIO)            ');
              // Prencher Parametros
              Query.ParamByName('RIT_EMPRESA').AsInteger         := TGlobal.GetInstance.EmpId;
              Query.ParamByName('RIT_RECEBIMENTO').AsInteger     := vIdRec;
              Query.ParamByName('RIT_SEQUENCIAL').AsInteger      := 1;
              Query.ParamByName('RIT_ACAO').AsString             := 'IN';
              Query.ParamByName('RIT_DT_ACAO').AsDate            := getNow;
              Query.ParamByName('RIT_VALOR').AsFloat             := StrToCurr(StringReplace(vCampo[9], '.', ',', [rfReplaceAll, rfIgnoreCase]));
              Query.ParamByName('RIT_HISTORICO').AsString        := 'INCLUSÃO PELA IMPORTAÇÃO SISTEMA ANTIGO';
              Query.ParamByName('RIT_DT_LANCAMENTO').AsDateTime  := getNow;
              Query.ParamByName('RIT_ORIGEM_MOVIMENTO').AsString := 'IMPORTACAO';
              Query.ParamByName('RIT_ORIGEM_NUMERO').AsInteger   := StrToIntDef(vCampo[1], 0);
              Query.ParamByName('RIT_ESPECIE_MOEDA').AsString    := 'BL';
              Query.ParamByName('RIT_USUARIO').AsInteger         := TGlobal.GetInstance.UsuId;
              Query.ParamByName('RIT_CAIXA').IsNull;
              Query.ParamByName('RIT_FORMA_PAGTO_NFE').AsString    := '15';

              Query.ExecSQL;
              Query.Close;
            end;
          finally
            FreeAndNil(objCliente);
          end;
        end;

        Query.Close;
      end;
    end;
  finally
    // Destruir Objetos
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.CommitRetaining;
    FreeAndNil(objFornecedor);
    lblStatus.Caption := 'RECEBIMENTOS importados com sucesso.';
    lblStatus.Refresh;
    btnCancelar.Enabled := True;
    {Fecha o Excel}
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
      Sheet := Unassigned;
    end;
  end;
end;

procedure TfrmManImportarDados.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManImportarDados.btnClientesAtivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpen3.execute then
  begin
    edtCaminhoClienteAtivo.Text := dlgOpen3.FileName;
  end
  else
    ShowMessage('Favor selecionar o arquivo de importação dos Clientes!');
end;

procedure TfrmManImportarDados.btnClientesComplementarClick(Sender: TObject);
begin
  inherited;
  if dlgOpen3.execute then
  begin
    edtCaminhoClienteComplementar.Text := dlgOpen3.FileName;
  end
  else
    ShowMessage('Favor selecionar o arquivo de importação dos Clientes!');
end;

procedure TfrmManImportarDados.btnClienteClick(Sender: TObject);
begin
  inherited;
  if dlgOpen3.execute then
  begin
    edtCaminhoCliente.Text := dlgOpen3.FileName;
  end
  else
    ShowMessage('Favor selecionar o arquivo de importação dos Clientes!');
end;

procedure TfrmManImportarDados.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (FileExists(Trim(edtCaminhoCliente.Text)) and (chkClientes.Checked)) then
    AtualizarDadosCliente;

  if (FileExists(Trim(edtCaminhoDependente.Text)) and (chkDependentes.Checked)) then
    AtualizarDadosDependente;

  if (FileExists(Trim(edtCaminhoEmpresa.Text)) and (chkEmpresas.Checked)) then
    AtualizarDadosEmpresa;

  if (FileExists(Trim(edtCaminhoMedico.Text)) and (chkMedicos.Checked)) then
    AtualizarDadosMedico;

  if (FileExists(Trim(edtCaminhoProcedimento.Text)) and (chkProcedimentos.Checked)) then
    AtualizarDadosProcedimento;

  if (FileExists(Trim(edtCaminhoClienteComplementar.Text)) and (chkClientesComp.Checked)) then
    AtualizarDadosClienteComplemento;

  if (FileExists(Trim(edtCaminhoEmpresaComplementar.Text)) and (chkEmpresasComp.Checked)) then
    AtualizarDadosEmpresaComplemento;

  if (FileExists(Trim(edtCaminhoClienteAtivo.Text)) and (chkClientesAtivo.Checked)) then
    AtualizarDadosClienteAtivo;

  if (chkDuplicidade.Checked) then
    RetirarDuplicidade;

  if (chkConsultarCep.Checked) then
    ConsultarCEP;

  if FileExists(Trim(edtCaminhoRecebimento.Text)) then
    AtualizarDadosRecebimento;
end;

procedure TfrmManImportarDados.btnDependenteClick(Sender: TObject);
begin
  inherited;
  if dlgOpen3.execute then
  begin
    edtCaminhoDependente.Text := dlgOpen3.FileName;
  end
  else
    ShowMessage('Favor selecionar o arquivo de importação dos Dependentes!');
end;

procedure TfrmManImportarDados.btnEmpresaComplementoClick(Sender: TObject);
begin
  inherited;
 if dlgOpen3.execute then
  begin
    edtCaminhoEmpresa.Text := dlgOpen3.FileName;
  end
  else
    ShowMessage('Favor selecionar o arquivo de importação das Empresas dos Clientes!');
end;

procedure TfrmManImportarDados.btnEmpresaClick(Sender: TObject);
begin
  inherited;
  if dlgOpen3.execute then
  begin
    edtCaminhoEmpresa.Text := dlgOpen3.FileName;
  end
  else
    ShowMessage('Favor selecionar o arquivo de importação das Empresas dos Clientes!');
end;

procedure TfrmManImportarDados.btnMedicoClick(Sender: TObject);
begin
  inherited;
  if dlgOpen3.execute then
  begin
    edtCaminhoMedico.Text := dlgOpen3.FileName;
  end
  else
    ShowMessage('Favor selecionar o arquivo de importação dos Médicos!');
end;

procedure TfrmManImportarDados.btnProcedimentoClick(Sender: TObject);
begin
  inherited;
  if dlgOpen3.execute then
  begin
    edtCaminhoProcedimento.Text := dlgOpen3.FileName;
  end
  else
  ShowMessage('Favor selecionar o arquivo de importação dos Procedimentos!');
end;

procedure TfrmManImportarDados.btnRecebimentoClick(Sender: TObject);
begin
  inherited;
  if dlgOpen3.execute then
  begin
    edtCaminhoRecebimento.Text := dlgOpen3.FileName;
  end
  else
    ShowMessage('Favor selecionar o arquivo de importação dos Recebimentos!');
end;

procedure TfrmManImportarDados.ConsultarCEP;
var
	i, vContador: Integer;
  vStatusCli, vCliAtual: String;
  QueryC, QueryA: TFDQuery;
  pEstado, pCidade: string;
begin
  vContador := 0;

  lblStatus.Caption := 'AGUARDE... filtrando os clientes.';
  lblStatus.Refresh;

  QueryC := TFDQuery.Create(nil);
  QueryC.Connection := DMBase.fdconBase;
  QueryC.Transaction := DMBase.fdtrnsBase;

  QueryA := TFDQuery.Create(nil);
  QueryA.Connection := DMBase.fdconBase;
  QueryA.Transaction := DMBase.fdtrnsBase;

  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Add(' select * from tb_cliente                                 ');
  Query.SQL.Add(' where                                                    ');
  Query.SQL.Add('     (((tb_cliente.cli_tipo_pessoa = ''F'') and             ');
  Query.SQL.Add('     (tb_cliente.cli_grupo = ''23888'')) or               ');
  Query.SQL.Add('     (tb_cliente.cli_tipo_pessoa = ''J''))                 ');
  Query.Open;
  if (Query.RecordCount > 0) then
  begin
    Query.FetchAll;
    Query.First;
   UClassCidade.AbrirQueryLista;
    while not(Query.Eof) do
    begin
      vContador := vContador + 1;
      lblStatus.Caption := 'Consultando Cidade ' +
                           IntToStr(vContador) +
                           ' de ' +
                           IntToStr(Query.RecordCount)+
                           sLineBreak;
      lblStatus.Refresh;

      try
        DMBase.ACBrCEP.WebService := TACBrCEPWebService(TGlobal.GetInstance.EmpcBuscaCEP);
        DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', query.FieldByName('CLI_CEP').AsString));

        for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
        begin
          pCidade := DMBase.ACBrCEP.Enderecos[i].Municipio;
          pEstado := DMBase.ACBrCEP.Enderecos[i].UF;

          if (pCidade = 'Diamante-Ubá') then
            pCidade := 'DIAMANTE';

          if (pCidade = EmptyStr) then
          begin
            pCidade := 'UBA';
            pEstado := 'MG';
          end;

          pCidade := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(pCidade, False)));

          //Procuro estado
          if (DMCidade.fdqryLISTA_ESTADO.Locate('EST_SIGLA', pEstado)) then
          begin
            if (DMCidade.fdqryLISTA_CIDADE.Locate('CID_NOME; CID_ESTADO', VarArrayOf([pCidade, DMCidade.fdqryLISTA_ESTADOEST_ID.AsInteger]), [])) then
            begin
              QueryA.Close;
              QueryA.SQL.Clear;
              QueryA.SQL.Add(' UPDATE tb_cliente                              ');
              QueryA.SQL.Add(' SET tb_cliente.cli_cidade = :cli_cidade        ');
              QueryA.SQL.Add(' WHERE                                          ');
              QueryA.SQL.Add('     tb_cliente.cli_id = :cli_id                ');
              QueryA.ParamByName('cli_id').AsInteger := Query.FieldByName('cli_id').AsInteger;
              QueryA.ParamByName('cli_cidade').AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
              QueryA.ExecSQL;
            end;
          end
        end;
      except
        if (query.FieldByName('CLI_CEP').AsString = '36500000') then
        begin
          QueryA.Close;
          QueryA.SQL.Clear;
          QueryA.SQL.Add(' UPDATE tb_cliente                              ');
          QueryA.SQL.Add(' SET tb_cliente.cli_cidade = :cli_cidade        ');
          QueryA.SQL.Add(' WHERE                                          ');
          QueryA.SQL.Add('     tb_cliente.cli_id = :cli_id                ');
          QueryA.ParamByName('cli_id').AsInteger := Query.FieldByName('cli_id').AsInteger;
          QueryA.ParamByName('cli_cidade').AsInteger := 2361;
          QueryA.ExecSQL;
        end;
      end;

      Query.Next;
    end;

    // Destruir Objetos
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.CommitRetaining;
  end;

  UClassCidade.FecharQueryLista;
  lblStatus.Caption := 'DADOS CLIENTES atualizado com sucesso.';
  lblStatus.Refresh;
  chkClientesAtivo.Checked := False;
  btnCancelar.Enabled := True;
end;

procedure TfrmManImportarDados.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(Query);
end;

procedure TfrmManImportarDados.FormShow(Sender: TObject);
begin
  inherited;
  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;
end;

procedure TfrmManImportarDados.RetirarDuplicidade;
var
	i: Integer;
  vStatusCli, vCliAtual: String;
  QueryC, QueryA: TFDQuery;
begin
  lblStatus.Caption := 'AGUARDE... Inativando os clientes repetidos.';
  lblStatus.Refresh;

  QueryC := TFDQuery.Create(nil);
  QueryC.Connection := DMBase.fdconBase;
  QueryC.Transaction := DMBase.fdtrnsBase;

  QueryA := TFDQuery.Create(nil);
  QueryA.Connection := DMBase.fdconBase;
  QueryA.Transaction := DMBase.fdtrnsBase;

  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Add(' select * from tb_cliente                                 ');
  Query.SQL.Add(' where                                                    ');
  Query.SQL.Add('     (tb_cliente.cli_tipo_pessoa = ''F'')                 ');
  Query.Open;
  if (Query.RecordCount > 0) then
  begin
    Query.FetchAll;
    Query.First;
    while not(Query.Eof) do
    begin
      QueryC.Close;
      QueryC.SQL.Clear;
      QueryC.SQL.Add(' SELECT tb_cliente.cli_id                   ');
      QueryC.SQL.Add(' FROM tb_cliente                            ');
      QueryC.SQL.Add(' where tb_cliente.cli_rsocial_nome = :pNome ');
      QueryC.SQL.Add(' order by tb_cliente.cli_id desc            ');
      QueryC.ParamByName('pNome').AsString := Query.FieldByName('cli_rsocial_nome').AsString;
      QueryC.Open;
      if (QueryC.RecordCount > 0) then
      begin
        QueryC.Last;
        QueryC.First;
        i := 0;

        lblStatus.Caption := 'Atualizando Status cliente duplicado ' + Query.FieldByName('cli_rsocial_nome').AsString;
        lblStatus.Refresh;

        while not(QueryC.Eof) do
        begin
          i := i + 1;

          if (i = 1) then
          begin
            QueryA.Close;
            QueryA.SQL.Clear;
            QueryA.SQL.Add(' UPDATE tb_cliente                              ');
            QueryA.SQL.Add(' SET tb_cliente.cli_status = ''A''              ');
            QueryA.SQL.Add(' WHERE                                          ');
            QueryA.SQL.Add('     tb_cliente.cli_id = :cli_id                ');
            QueryA.ParamByName('cli_id').AsInteger := QueryC.FieldByName('cli_id').AsInteger;
          end
          else
          begin
            QueryA.Close;
            QueryA.SQL.Clear;
            QueryA.SQL.Add(' delete from TB_CLIENTE                         ');
            QueryA.SQL.Add(' WHERE                                          ');
            QueryA.SQL.Add('     tb_cliente.cli_id = :cli_id                ');
            QueryA.ParamByName('cli_id').AsInteger := QueryC.FieldByName('cli_id').AsInteger;
          end;

          QueryA.ExecSQL;

          QueryC.Next;
        end;
      end;

      Query.Next;
    end;

    // Destruir Objetos
    if (DMBase.fdtrnsBase.Active) then
      DMBase.fdtrnsBase.CommitRetaining;
  end;

  lblStatus.Caption := 'DADOS CLIENTES ATIVO importados com sucesso.';
  lblStatus.Refresh;
  chkClientesAtivo.Checked := False;
  btnCancelar.Enabled := True;
end;

end.
