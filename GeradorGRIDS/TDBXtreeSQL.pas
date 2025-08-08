unit TDBXtreeSQL;

interface

uses Windows, Messages, Controls, ComCtrls, DB, Classes, SysUtils,
  FireDAC.Comp.Client;

type

  PItemRec = ^ItemRec;

  ItemRec = record
    CdPasta: string;
    CdPastaMae: string;
    CCount: integer;
  end;

  TDBXTreeTelaSQL = class(TTreeView)
  private
    Conexao: TFDConnection;
    Transacao: TFDTransaction;
    NomeDaTabela: String;
    // CdEmpresa: integer;
    Relatorios: Boolean;
    Invisivel: Boolean;
    dts_SQL: TFDQuery;
    SrcNode, DstNode: TTreeNode;
    CanAccept: Boolean;
    procedure BuildNode(Node: TTreeNode);
  protected
    procedure Delete(Node: TTreeNode); override;
    function CanExpand(Node: TTreeNode): Boolean; override;
    procedure DragOver(Source: TObject; X, Y: integer; State: TDragState;
      var Accept: Boolean); override;
    procedure DoStartDrag(var DragObject: TDragObject); override;
    procedure DoEndDrag(Target: TObject; X, Y: integer); override;
    // Rebuild children for ParentNode
    procedure RebuildNode(ParentNode: TTreeNode; Node_Id: string); virtual;
  public
    procedure BuildTree(RootName: String);
    procedure LimpaTree;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure InsereConta(CdPasta, CdPastaMae, nome, descricao,
      Invisivel: String);
    procedure MoveConta(CdPasta, novoCdPastaMae: string);
    procedure RenomeiaConta(Node: TTreeNode;
      nome, descricao, Invisivel: String);
    procedure DeletaConta(Node: TTreeNode);
    function PegaCdPasta(Node: TTreeNode): String;
    function GetNode(Id: String): TTreeNode;
    function BuscaDescricao(Node: TTreeNode): String;
    function BuscaInvisivel(Node: TTreeNode): String;
  published
    property Tabela: string read NomeDaTabela write NomeDaTabela;
    property Transaction: TFDTransaction read Transacao write Transacao;
    property Connection: TFDConnection read Conexao write Conexao;
    property MostrarRelatorios: Boolean read Relatorios write Relatorios;
    property MostrarInvisivel: Boolean read Invisivel write Invisivel;
    // property CodigoEmpresa : integer read CdEmpresa write CdEmpresa;
  end;

procedure Register;

implementation

uses UClassGlobal;

function TDBXTreeTelaSQL.BuscaDescricao(Node: TTreeNode): String;
var
  R: PItemRec;
begin
  dts_SQL.Close;
  dts_SQL.Sql.Text := 'select * from ' + NomeDaTabela +
    ' where CDPASTA=:CdPasta';
  R := Node.Data;
  dts_SQL.ParamByName('CdPasta').asString := R^.CdPasta;
  dts_SQL.Open;
  Result := dts_SQL.FieldByName('DESCRICAO').asString;
end;

function TDBXTreeTelaSQL.BuscaInvisivel(Node: TTreeNode): String;
var
  R: PItemRec;
begin
  dts_SQL.Close;
  dts_SQL.Sql.Text := 'select * from ' + NomeDaTabela +
    ' where CDPASTA=:CdPasta';
  R := Node.Data;
  dts_SQL.ParamByName('CdPasta').asString := R^.CdPasta;
  dts_SQL.Open;
  Result := dts_SQL.FieldByName('INVISIVEL').asString;
end;

function TDBXTreeTelaSQL.PegaCdPasta(Node: TTreeNode): String;
var
  R: PItemRec;
begin
  R := PItemRec(Node.Data);
  Result := R^.CdPasta;
end;

function TDBXTreeTelaSQL.GetNode(Id: String): TTreeNode;
var
  R: PItemRec;
  i: integer;
begin
  Result := nil;
  i := 0;
  While i < Items.Count do
  begin
    R := PItemRec(Items[i].Data);
    if R^.CdPasta = Id then
    begin
      Result := Items[i];
      break;
    end;
    inc(i);
  end;
end;

constructor TDBXTreeTelaSQL.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  dts_SQL := TFDQuery.Create(Self);
end;

procedure TDBXTreeTelaSQL.Delete(Node: TTreeNode);
begin
  inherited Delete(Node);
  if Assigned(Node) then
    if Assigned(Node.Data) then
      Dispose(PItemRec(Node.Data));
end;

function TDBXTreeTelaSQL.CanExpand(Node: TTreeNode): Boolean;
begin
  Result := inherited CanExpand(Node);
  if Assigned(Node.Data) then
    Items.BeginUpdate;
  BuildNode(Node);
  Items.EndUpdate;
end;

destructor TDBXTreeTelaSQL.Destroy;
begin
  dts_SQL.Free;
  inherited;
end;

procedure TDBXTreeTelaSQL.BuildNode(Node: TTreeNode);
var
  NewNode: TTreeNode;
  R: PItemRec;
  vPastaMae: String;
  vPermissao: TPermissao;
begin
  if not Transaction.Active then
    Transaction.StartTransaction;
  dts_SQL.Close;
  dts_SQL.Sql.Clear;

  dts_SQL.Sql.Add('select * from ' + NomeDaTabela +
    ' where CDPASTAMAE=:CdPastaMae');
  if not(MostrarInvisivel) then
    dts_SQL.Sql.Add('and (coalesce(invisivel, ''N'') <> ''S'')');
  dts_SQL.Sql.Add('order by NOME');

  R := Node.Data;
  vPastaMae := R^.CdPasta;
  dts_SQL.ParamByName('CdPastaMae').asString := vPastaMae;
  // dts_SQL.ParamByName('Empresa').asInteger:= TGlobal.GetInstance.EmpId;
  Node.DeleteChildren;
  dts_SQL.Open;
  while not dts_SQL.EOF do
  begin
    New(R);
    R^.CdPasta := dts_SQL.FieldByName('CDPASTA').asString;
    R^.CdPastaMae := dts_SQL.FieldByName('CDPASTAMAE').asString;
    R^.CCount := dts_SQL.FieldByName('CCOUNT').asInteger;
    NewNode := Items.AddChild(Node, Trim(dts_SQL.FieldByName('NOME').asString));
    NewNode.Data := PItemRec(R);
    NewNode.HasChildren := R^.CCount = 0;
    NewNode.StateIndex := -1;
    if Assigned(Images) then
    begin
      NewNode.ImageIndex := 0;
      NewNode.SelectedIndex := 1;
    end;
    dts_SQL.Next;
  end;
  dts_SQL.Close;

  if (Self.MostrarRelatorios) then
  begin
    dts_SQL.Close;
    dts_SQL.Sql.Text :=
      'select * from SQLARQUIVO where CDPASTAMAE = :cdpastamae order by NOME';
    dts_SQL.ParamByName('CdPastaMae').asString := vPastaMae;
    dts_SQL.Open;
    while not dts_SQL.EOF do
    begin
      if not(MostrarInvisivel) and (TGlobal.GetInstance.UsuAdministrador <> 'S') then
      begin
         vPermissao := TGlobal.GetInstance.HabilitarFuncoesForm(dts_SQL.FieldByName('cdarquivo').asString);
         if (vPermissao.pNomeAcao <> dts_SQL.FieldByName('cdarquivo').asString) then
         begin
           dts_SQL.Next;
           continue;
         end;
      end;

      New(R);
      R^.CdPasta := dts_SQL.FieldByName('CDARQUIVO').asString;
      R^.CdPastaMae := dts_SQL.FieldByName('CDPASTAMAE').asString;
      R^.CCount := 0;
      NewNode := Items.AddChild(Node, Trim(dts_SQL.FieldByName('NOME').asString));
      NewNode.Data := PItemRec(R);
      NewNode.StateIndex := dts_SQL.FieldByName('CDARQUIVO').asInteger;
      NewNode.HasChildren := False;
      if Assigned(Images) then
      begin
        NewNode.ImageIndex := 2;
        NewNode.SelectedIndex := 2;
      end;
      dts_SQL.Next;
    end;
    dts_SQL.Close;
  end;
end;

procedure TDBXTreeTelaSQL.InsereConta(CdPasta, CdPastaMae, nome, descricao,
  Invisivel: String);
var
  ParentNode: TTreeNode;
begin
  try
    if not Transaction.Active then
      Transaction.StartTransaction;
    dts_SQL.Close;
    dts_SQL.Sql.Text := 'insert into ' + NomeDaTabela +
      ' (CDPASTA,CDPASTAMAE,NOME,DESCRICAO,CCOUNT, INVISIVEL) values(:CdPasta,:CdPastaMae,:nome,:descricao,:ccount,:invisivel)';
    dts_SQL.ParamByName('CdPasta').asString := CdPasta;
    dts_SQL.ParamByName('CdPastaMae').asString := CdPastaMae;
    dts_SQL.ParamByName('descricao').asString := descricao;
    dts_SQL.ParamByName('nome').asString := nome;
    dts_SQL.ParamByName('invisivel').asString := Invisivel;
    dts_SQL.ParamByName('ccount').asString := '0';

    // dts_SQL.ParamByName('empresa').asinteger:= CodigoEmpresa;
    dts_SQL.ExecSQL;
    if Transaction.Active then
      Transaction.Commit;
  except
    if Transaction.Active then
      Transaction.Rollback;
  end;
  ParentNode := GetNode(CdPastaMae);
  if ParentNode <> nil then
    RebuildNode(ParentNode, '-1'); // if parent visible
end;

procedure TDBXTreeTelaSQL.MoveConta(CdPasta, novoCdPastaMae: string);
var
  Node, NodeParent: TTreeNode;
begin
  if CdPasta = novoCdPastaMae then
    raise exception.Create('Você não pode mover para o próprio!');
  if CdPasta = '0' then
    raise exception.Create('O Root não pode ser movido!');
  try
    if not Transaction.Active then
      Transaction.StartTransaction;
    dts_SQL.Close;
    // TEST CICLE NODE
    dts_SQL.Sql.Text := 'select * from GETPARENTSREL(:Id)';
    dts_SQL.ParamByName('Id').asString := novoCdPastaMae;
    dts_SQL.ExecSQL;
    while not dts_SQL.EOF do
    begin
      if dts_SQL.FieldByName('DID').asString = CdPasta then
        raise exception.Create('Cicle Node!');
      dts_SQL.Next;
    end;
    dts_SQL.Close;
    // UPDATE
    dts_SQL.Sql.Text := 'update ' + NomeDaTabela +
      ' set CDPASTAMAE=:CdPastaMae where CDPASTA=:CdPasta';
    dts_SQL.ParamByName('CdPastaMae').asString := novoCdPastaMae;
    dts_SQL.ParamByName('CdPasta').asString := CdPasta;
    // dts_SQL.ParamByName('cdempresa').asInteger:=CodigoEmpresa;
    dts_SQL.ExecSQL;
    if Transaction.Active then
      Transaction.Commit;
  except
    if Transaction.Active then
      Transaction.Rollback;
  end;
  Node := GetNode(CdPasta);
  if (Node <> nil) and Node.Parent.Expanded then
    Items.Delete(Node);
  NodeParent := GetNode(novoCdPastaMae);
  if (NodeParent <> nil) then
    RebuildNode(NodeParent, CdPasta); // if newparent visible
end;

procedure TDBXTreeTelaSQL.RenomeiaConta(Node: TTreeNode;
  nome, descricao, Invisivel: String);
var
  R: PItemRec;
begin
  if Node.Parent = nil then
    raise exception.Create('O Root não pode ser renomeado!');
  try
    if not Transaction.Active then
      Transaction.StartTransaction;
    dts_SQL.Close;
    dts_SQL.Sql.Text := 'update ' + NomeDaTabela +
      ' set DESCRICAO=:descricao,NOME=:nome, INVISIVEL =:invisivel where CDPASTA=:CdPasta';
    R := Node.Data;
    dts_SQL.ParamByName('CdPasta').asString := R^.CdPasta;
    dts_SQL.ParamByName('descricao').asString := descricao;
    dts_SQL.ParamByName('nome').asString := nome;
    dts_SQL.ParamByName('invisivel').asString := Invisivel;
    dts_SQL.ExecSQL;
    if Transaction.Active then
      Transaction.Commit;
  except
    if Transaction.Active then
      Transaction.Rollback;
  end;
  RebuildNode(Node.Parent, R^.CdPasta);
end;

procedure TDBXTreeTelaSQL.DeletaConta(Node: TTreeNode);
var
  R: PItemRec;
begin
  if Node.Parent = nil then
    raise exception.Create('O Root não pode ser deletado!');
  if Node.HasChildren then
    raise exception.Create('Essa Conta tem raizes, impossível apagar!');
  try
    if not Transaction.Active then
      Transaction.StartTransaction;
    dts_SQL.Close;
    dts_SQL.Sql.Text := 'delete from ' + NomeDaTabela +
      ' where CDPASTA=:CdPasta';
    R := PItemRec(Node.Data);
    dts_SQL.ParamByName('CdPasta').asString := R^.CdPasta;
    // dts_SQL.ParamByName('cdempresa').asInteger:=CodigoEmpresa;
    dts_SQL.ExecSQL;
    if Transaction.Active then
      Transaction.Commit;
  except
    if Transaction.Active then
      Transaction.Rollback;
  end;
  RebuildNode(Node.Parent, '-1');
end;

procedure TDBXTreeTelaSQL.BuildTree(RootName: String);
var
  RootNode: TTreeNode;
  R: PItemRec;
begin
  dts_SQL.Connection := Connection;
  dts_SQL.Transaction := Transaction;
  Items.BeginUpdate;
  LimpaTree;
  RootNode := Items.Add(nil, RootName);
  if Assigned(Images) then
  begin
    RootNode.ImageIndex := 0;
    RootNode.SelectedIndex := 0;
  end;
  New(R);
  R^.CdPasta := '11'; // id root = 0 !!!
  RootNode.Data := R;
  BuildNode(RootNode);
  RootNode.Expand(False);
  Items.EndUpdate;
end;

{ Rebuild children for ParentNode }
procedure TDBXTreeTelaSQL.RebuildNode(ParentNode: TTreeNode; Node_Id: string);
var
  Node: TTreeNode;
begin
  if ParentNode <> nil then
  begin
    Items.BeginUpdate;
    BuildNode(ParentNode);
    ParentNode.Expand(False);
    if (Node_Id <> '0') and (Node_Id <> '-1') then
    begin
      Node := GetNode(Node_Id);
      if Node <> nil then
        Node.Selected := True;
    end;
    Items.EndUpdate;
  end;
end;

procedure TDBXTreeTelaSQL.LimpaTree;
begin
  While Items.Count > 0 do
    Items.Delete(Items[0]);
end;

procedure TDBXTreeTelaSQL.DragOver(Source: TObject; X, Y: integer;
  State: TDragState; var Accept: Boolean);
var
  Node: TTreeNode;
  Info: TScrollInfo;
begin
  inherited DragOver(Source, X, Y, State, Accept);

  if Y > Height - 20 then
  begin
    Info.cbSize := SizeOf(Info);
    Info.fMask := sif_Pos;
    GetScrollInfo(Handle, sb_Vert, Info);
    if Info.nPos <> Info.nMax then
    begin
      Items.BeginUpdate;
      Info.nPos := Info.nPos + 1;
      SendMessage(Handle, wm_VScroll, MakeLong(sb_ThumbPosition, Info.nPos), 0);
      SetScrollInfo(Handle, sb_Vert, Info, True);
      Items.EndUpdate;
    end;
  end;
  if Y < 20 then
  begin
    Info.cbSize := SizeOf(Info);
    Info.fMask := sif_Pos;
    GetScrollInfo(Handle, sb_Vert, Info);
    if Info.nPos <> Info.nMin then
    begin
      Items.BeginUpdate;
      Info.nPos := Info.nPos - 1;
      SendMessage(Handle, wm_VScroll, MakeLong(sb_ThumbPosition, Info.nPos), 0);
      SetScrollInfo(Handle, sb_Vert, Info, True);
      Items.EndUpdate;
    end;
  end;
  if X > Width - 40 then
  begin
    Info.cbSize := SizeOf(Info);
    Info.fMask := sif_Pos;
    GetScrollInfo(Handle, SB_HORZ, Info);
    if Info.nPos <> Info.nMax then
    begin
      Items.BeginUpdate;
      Info.nPos := Info.nPos + 2;
      SendMessage(Handle, WM_HSCROLL, MakeLong(sb_ThumbPosition, Info.nPos), 0);
      SetScrollInfo(Handle, SB_HORZ, Info, True);
      Items.EndUpdate;
    end;
  end;
  if X < 20 then
  begin
    Info.cbSize := SizeOf(Info);
    Info.fMask := sif_Pos;
    GetScrollInfo(Handle, SB_HORZ, Info);
    if Info.nPos <> Info.nMin then
    begin
      Items.BeginUpdate;
      Info.nPos := Info.nPos - 2;
      SendMessage(Handle, WM_HSCROLL, MakeLong(sb_ThumbPosition, Info.nPos), 0);
      SetScrollInfo(Handle, SB_HORZ, Info, True);
      Items.EndUpdate;
    end;
  end;
  Node := GetNodeAt(X, Y);
  CanAccept := False;
  if Assigned(Node) and (Node.DropTarget) and Assigned(Node.Data) and
    Assigned(SrcNode) and (Node <> SrcNode) and (SrcNode.Parent <> Node) and
    (not Node.HasAsParent(SrcNode)) then
    CanAccept := True;
  Accept := CanAccept;
end;

procedure TDBXTreeTelaSQL.DoStartDrag(var DragObject: TDragObject);
begin
  inherited DoStartDrag(DragObject);
  SrcNode := Selected;
end;

procedure TDBXTreeTelaSQL.DoEndDrag(Target: TObject; X, Y: integer);
var
  MesText: string;
begin
  if not CanAccept then
    exit;
  DstNode := GetNodeAt(X, Y);
  if Assigned(DstNode) and Assigned(DstNode.Data) and Assigned(SrcNode) and
    (DstNode <> SrcNode) and (SrcNode.Parent <> DstNode) and
    (not DstNode.HasAsParent(SrcNode)) then
    try
      MesText := 'Mover Conta Caixa ' + SrcNode.Text + ' para ' +
        DstNode.Text + '?';
      if MessageBox(Self.Handle, PChar(MesText), 'Confirmação', MB_YESNO) <> IDYES
      then
        exit;
      MoveConta(PegaCdPasta(SrcNode), PegaCdPasta(DstNode)); // move
    finally
      SrcNode := nil;
      DstNode := nil;
    end;
  inherited DoEndDrag(Target, X, Y);
end;

procedure Register;
begin
  RegisterComponents('FireDac', [TDBXTreeTelaSQL]);
end;

end.
