unit TDBXtreeAniversariantes;

interface

uses
  System.Classes, System.SysUtils, Vcl.ComCtrls, FireDAC.Comp.Client, Data.DB, System.StrUtils;

type
  TNodeKind = (nkMes, nkCliente);

  PNodeRec = ^TNodeRec;
  TNodeRec = record
    Kind: TNodeKind;
    Mes: Integer;
    CliId: Integer;
  end;

  TDBXTreeAniv = class(TTreeView)
  private
    FConn: TFDConnection;
    FTr: TFDTransaction;
    FQry: TFDQuery;
    FEmpresa: Integer;
    procedure BuildMeses;
    procedure BuildClientesDoMes(AMesNode: TTreeNode);
  protected
    procedure Delete(Node: TTreeNode); override;
    function CanExpand(Node: TTreeNode): Boolean; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure BuildTree(const ARootName: string);
  published
    property Connection: TFDConnection read FConn write FConn;
    property Transaction: TFDTransaction read FTr write FTr;
    property Empresa: Integer read FEmpresa write FEmpresa;
  end;

procedure Register;

implementation

uses
  System.DateUtils;

const
  MESES: array[1..12] of string =
    ('Janeiro','Fevereiro','Março','Abril','Maio','Junho',
     'Julho','Agosto','Setembro','Outubro','Novembro','Dezembro');

constructor TDBXTreeAniv.Create(AOwner: TComponent);
begin
  inherited;
  FQry := TFDQuery.Create(Self);
end;

destructor TDBXTreeAniv.Destroy;
begin
  FQry.Free;
  inherited;
end;

procedure TDBXTreeAniv.Delete(Node: TTreeNode);
begin
  inherited Delete(Node);
  if Assigned(Node) and Assigned(Node.Data) then
    Dispose(PNodeRec(Node.Data));
end;

procedure TDBXTreeAniv.BuildTree(const ARootName: string);
var
  Root: TTreeNode;
  R: PNodeRec;
begin
  if not Assigned(FConn) then
    raise Exception.Create('Connection não atribuída.');
  if not Assigned(FTr) then
    raise Exception.Create('Transaction não atribuída.');

  FQry.Connection := FConn;
  FQry.Transaction := FTr;

  Items.BeginUpdate;
  try
    Items.Clear;

    Root := Items.Add(nil, ARootName);
    New(R);
    R^.Kind := nkMes;   // raiz não precisa, mas mantém padrão
    R^.Mes := 0;
    R^.CliId := 0;
    Root.Data := R;

    BuildMeses;
    Root.Expand(False);
  finally
    Items.EndUpdate;
  end;
end;

procedure TDBXTreeAniv.BuildMeses;
var
  I: Integer;
  Node: TTreeNode;
  R: PNodeRec;
  Cnt: Integer;
begin
  for I := 1 to 12 do
  begin
    // conta quantos clientes no mês (pra decidir HasChildren)
    FQry.Close;
    FQry.SQL.Text :=
      'select count(*) as CNT '+
      'from tb_cliente c '+
      'where c.cli_empresa = :emp '+
      '  and c.cli_aniversario is not null '+
      '  and extract(month from c.cli_aniversario) = :mes';
    FQry.ParamByName('emp').AsInteger := FEmpresa;
    FQry.ParamByName('mes').AsInteger := I;
    FQry.Open;
    Cnt := FQry.FieldByName('CNT').AsInteger;

    Node := Items.AddChild(Items[0], MESES[I]);

    New(R);
    R^.Kind := nkMes;
    R^.Mes := I;
    R^.CliId := 0;
    Node.Data := R;

    Node.HasChildren := Cnt > 0;
  end;
end;

function TDBXTreeAniv.CanExpand(Node: TTreeNode): Boolean;
var
  R: PNodeRec;
begin
  Result := inherited CanExpand(Node);

  if not Assigned(Node) or not Assigned(Node.Data) then
    Exit;

  R := PNodeRec(Node.Data);

  // Só carrega clientes quando expande um nó de mês (1..12)
  if (R^.Kind = nkMes) and (R^.Mes in [1..12]) then
  begin
    Items.BeginUpdate;
    try
      BuildClientesDoMes(Node);
    finally
      Items.EndUpdate;
    end;
  end;
end;

procedure TDBXTreeAniv.BuildClientesDoMes(AMesNode: TTreeNode);
var
  RMes: PNodeRec;
  NewNode: TTreeNode;
  R: PNodeRec;
begin
  RMes := PNodeRec(AMesNode.Data);

  AMesNode.DeleteChildren;

  FQry.Close;
  FQry.SQL.Text :=
    'select c.cli_id, c.cli_rsocial_nome, c.cli_fantasia_apelido, c.cli_dt_nascimento '+
    'from tb_cliente c '+
    'where c.cli_empresa = :emp '+
    '  and c.cli_dt_nascimento is not null '+
    '  and extract(month from c.cli_dt_nascimento) = :mes '+
    'order by extract(day from c.cli_dt_nascimento), upper(coalesce(c.cli_fantasia_apelido, c.cli_rsocial_nome))';
  FQry.ParamByName('emp').AsInteger := FEmpresa;
  FQry.ParamByName('mes').AsInteger := RMes^.Mes;
  FQry.Open;

  while not FQry.Eof do
  begin
    New(R);
    R^.Kind := nkCliente;
    R^.Mes := RMes^.Mes;
    R^.CliId := FQry.FieldByName('cli_id').AsInteger;

    NewNode := Items.AddChild(AMesNode,
      Format('%2.2d - %s',
        [DayOf(FQry.FieldByName('cli_dt_nascimento').AsDateTime),
         Trim(IfThen(Trim(FQry.FieldByName('cli_fantasia_apelido').AsString) <> '',
                          FQry.FieldByName('cli_fantasia_apelido').AsString,
                           FQry.FieldByName('cli_rsocial_nome').AsString))]));
    NewNode.Data := R;
    NewNode.HasChildren := False;

    FQry.Next;
  end;

  FQry.Close;
end;

procedure Register;
begin
  RegisterComponents('FireDac', [TDBXTreeAniv]);
end;

end.
