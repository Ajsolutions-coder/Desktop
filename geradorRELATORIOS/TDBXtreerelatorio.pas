unit TDBXTreeRelatorio;

interface

uses Windows, Messages, Controls, ComCtrls, DB, Classes, SysUtils, FireDAC.Comp.Client,
  UClassGlobal;

type

  PItemRec = ^ItemRec;
  ItemRec = record
    CdPasta : string;
    CdPastaMae: string;
    CCount: integer;
  end;

  TDBXTreeRel=class(TTreeView)
  private
       Conexao : TFDConnection;
       Transacao  : TFDTransaction;
       NomeDaTabela : String;
       StringFiltro: String;
//       CdEmpresa: integer;
       Relatorios: Boolean;
       Invisivel: Boolean;
       dts_SQL : TFDQuery;
       SrcNode, DstNode: TTreeNode;
       CanAccept: boolean;
       procedure BuildNode(Node:TTreeNode);
  protected
       procedure Delete(Node: TTreeNode); override;
       function CanExpand(Node: TTreeNode): Boolean; override;
       procedure DragOver(Source: TObject; X, Y: Integer;
            State: TDragState; var Accept: Boolean); override;
       procedure DoStartDrag(var DragObject: TDragObject);override;
       procedure DoEndDrag(Target: TObject; X, Y: Integer);override;
       // Rebuild children for ParentNode
       procedure RebuildNode(ParentNode: TTreeNode; Node_Id: string); virtual;
  public
       procedure BuildTree(RootName: String);
       procedure LimpaTree;
       constructor Create(AOwner:TComponent); override;
       destructor  Destroy; override;
       procedure InsereConta(CdPasta, CdPastaMae, nome, descricao, invisivel: String);
       procedure MoveConta(CdPasta, novoCdPastaMae: string);
       procedure RenomeiaConta(Node:TTreeNode; Nome, Descricao, Invisivel: String);
       procedure DeletaConta(Node:TTreeNode);
       function  PegaCdPasta(Node: TTreeNode) : String;
       function GetNode(Id: String) : TTreeNode;
       function BuscaDescricao(Node:TTreeNode) : String;
       function BuscaInvisivel(Node:TTreeNode) : String;
  published
       property Tabela : string read NomeDaTabela write NomeDaTabela;
       property Filtro : string read StringFiltro write StringFiltro;
       property Transaction: TFDTransaction read Transacao write Transacao;
       property Connection: TFDConnection read Conexao write Conexao;
       property MostrarRelatorios: Boolean read Relatorios write Relatorios;
       property MostrarInvisivel: Boolean read Invisivel write Invisivel;
//       property CodigoEmpresa : integer read CdEmpresa write CdEmpresa;
  end;

procedure Register;

implementation

function TDBXTreeRel.BuscaDescricao(Node:TTreeNode) : String;
var R: PItemRec;
begin
  dts_SQL.Close;
  dts_SQL.Sql.Text := 'select * from '+NomeDaTabela+' where CDPASTA=:CdPasta';
  R:=Node.Data;
  dts_SQL.ParamByName('CdPasta').asString:=R^.CdPasta;
  dts_SQL.Open;
  Result := dts_SQL.FieldByName('DESCRICAO').asString;
end;


function TDBXTreeRel.BuscaInvisivel(Node: TTreeNode): String;
var R: PItemRec;
begin
  dts_SQL.Close;
  dts_SQL.Sql.Text := 'select * from '+NomeDaTabela+' where CDPASTA=:CdPasta';
  R:=Node.Data;
  dts_SQL.ParamByName('CdPasta').asString:=R^.CdPasta;
  dts_SQL.Open;
  Result := dts_SQL.FieldByName('INVISIVEL').asString;
end;

function TDBXTreeRel.PegaCdPasta(Node: TTreeNode) : String;
var R: PItemRec;
begin
     R:=PItemRec(Node.Data);
     Result := R^.CdPasta;
end;

function TDBXTreeRel.GetNode(Id: String) : TTreeNode;
var R: PItemRec;
    i: integer;
begin
     Result:=nil;
     i:=0;
     While i < Items.Count do begin
       R:=PItemRec(Items[i].Data);
       if R^.CdPasta = Id then begin
          Result := Items[i];
          break;
       end;
       inc(i);
     end;
end;

constructor TDBXTreeRel.Create(AOwner:TComponent);
begin
  inherited Create(AOwner);
  dts_SQL:=TFDQuery.Create(Self);
end;

procedure TDBXTreeRel.Delete(Node: TTreeNode);
begin
  inherited Delete(Node);
  if Assigned(Node) then
    if Assigned(Node.Data) then Dispose(PItemRec(Node.Data));
end;

function TDBXTreeRel.CanExpand(Node: TTreeNode): Boolean;
begin
  Result:=inherited CanExpand(Node);
  if Assigned(Node.Data) then
  Items.BeginUpdate;
  BuildNode(Node);
  Items.EndUpdate;
end;

destructor TDBXTreeRel.Destroy;
begin
  dts_SQL.Free;
  inherited;
end;

procedure TDBXTreeRel.BuildNode(Node:TTreeNode);
var NewNode: TTreeNode;
    R: PItemRec;
    vPastaMae: String;
    vPermissao: TPermissao;
begin
  if not Transaction.Active then
    Transaction.StartTransaction;
  dts_SQL.Close;
  dts_SQL.SQL.Clear;

  dts_SQL.SQL.Add('select * from ' + NomeDaTabela + ' where CDPASTAMAE=:CdPastaMae');
  if not(MostrarInvisivel) then
    dts_SQL.SQL.Add('and (coalesce(invisivel, ''N'') <> ''S'')');
  dts_SQL.SQL.Add('order by NOME');
  dts_SQL.SQL.text;
  R:=Node.Data;
  vPastaMae := R^.CdPasta;
  dts_SQL.ParamByName('CdPastaMae').asString := vPastaMae;
//  dts_SQL.ParamByName('Empresa').asInteger:= TGlobal.GetInstance.EmpId;
  Node.DeleteChildren;
  dts_SQL.open;
  while not dts_SQL.EOF do
  begin
    New(R);
    R^.CdPasta:=dts_SQL.FieldByName('CDPASTA').asString;
    R^.CdPastaMae:=dts_SQL.FieldByName('CDPASTAMAE').asString;
    R^.CCount:=dts_SQL.FieldByName('CCOUNT').asInteger;
    NewNode:=Items.AddChild(Node,Trim(dts_SQL.FieldByName('NOME').asString));
    NewNode.Data:=PItemRec(R);
    NewNode.HasChildren:=R^.CCount = 0;
    NewNode.StateIndex := -1;
    if assigned(Images) then
    begin
       NewNode.ImageIndex:=0;
       NewNode.SelectedIndex:=1;
    end;
    dts_SQL.Next;
  end;
  dts_SQL.Close;

  if (Self.MostrarRelatorios) then
  begin
    dts_SQL.Close;
    dts_SQL.SQL.text := 'select cdarquivo, cdpastamae, nome, descricao from RELATORIOARQUIVO ';
    dts_SQL.SQL.add(' where CDPASTAMAE = :cdpastamae ');

    if StringFiltro <> '' then
    dts_SQL.SQL.Add('and (UPPER(NOME) like ' + QuotedStr('%' + UpperCase(StringFiltro) + '%') + ')' );

    dts_SQL.SQL.add( ' order by NOME ');


    dts_SQL.ParamByName('CdPastaMae').asString := vPastaMae;
    dts_SQL.open;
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
      NewNode := Items.AddChild(Node,Trim(dts_SQL.FieldByName('NOME').asString));
      NewNode.Data := PItemRec(R);
      NewNode.StateIndex := dts_SQL.FieldByName('CDARQUIVO').Asinteger;
      NewNode.HasChildren := False;
      if assigned(Images) then
      begin
         NewNode.ImageIndex:=2;
         NewNode.SelectedIndex:=2;
      end;
      dts_SQL.Next;
    end;
    dts_SQL.Close;
  end;
end;

procedure TDBXTreeRel.InsereConta(CdPasta, CdPastaMae, nome, descricao, invisivel: String);
var
  ParentNode: TTreeNode;
begin
  try
    if not Transaction.Active then
      Transaction.StartTransaction;
    dts_SQL.Close;
    dts_SQL.SQL.Text := 'insert into '+NomeDaTabela+' (CDPASTA,CDPASTAMAE,NOME,DESCRICAO,CCOUNT, INVISIVEL) values(:CdPasta,:CdPastaMae,:nome,:descricao,:ccount,:invisivel)';
    dts_SQL.ParamByName('CdPasta').asString:=CdPasta;
    dts_SQL.ParamByName('CdPastaMae').asString:=CdPastaMae;
    dts_SQL.ParamByName('descricao').asString:=descricao;
    dts_SQL.ParamByName('nome').asString:=nome;
    dts_SQL.ParamByName('invisivel').asString:=invisivel;
    dts_SQL.ParamByName('ccount').asString:= '0';

    //dts_SQL.ParamByName('empresa').asinteger:= CodigoEmpresa;
    dts_SQL.ExecSQL;
    if Transaction.Active then
      Transaction.Commit;
  except
    if Transaction.Active then
      Transaction.Rollback;
  end;
  ParentNode:=GetNode(CdPastaMae);
  if ParentNode <> nil then RebuildNode(ParentNode, '-1'); // if parent visible
end;

procedure TDBXTreeRel.MoveConta(CdPasta, novoCdPastaMae: string);
var Node,NodeParent: TTreeNode;
begin
  if CdPasta = novoCdPastaMae then raise exception.create('Você não pode mover para o próprio!');
  if CdPasta = '0' then raise exception.create('O Root não pode ser movido!');
  try
    if not Transaction.Active then
      transaction.StartTransaction;
    dts_SQL.Close;
    // TEST CICLE NODE
    dts_SQL.SQL.Text := 'select * from GETPARENTSREL(:Id)';
    dts_SQL.ParamByName('Id').asString:=novoCdPastaMae;
    dts_SQL.ExecSQL;
    while not dts_SQL.EOF do begin
      if dts_SQL.FieldByName('DID').asString = CdPasta then
        raise exception.create('Cicle Node!');
      dts_SQL.Next;
    end;
    dts_SQL.Close;
    // UPDATE
    dts_SQL.SQL.Text := 'update '+NomeDaTabela+' set CDPASTAMAE=:CdPastaMae where CDPASTA=:CdPasta';
    dts_SQL.ParamByName('CdPastaMae').asString:=novoCdPastaMae;
    dts_SQL.ParamByName('CdPasta').asString:=CdPasta;
    //dts_SQL.ParamByName('cdempresa').asInteger:=CodigoEmpresa;
    dts_SQL.ExecSQL;
    if transaction.Active then
      transaction.Commit;
  except
    if transaction.Active then
      transaction.Rollback;
  end;
  Node:=GetNode(CdPasta);
  if (Node <> nil) and Node.Parent.Expanded then items.delete(Node);
  NodeParent:=GetNode(novoCdPastaMae);
  if (NodeParent <> nil) then RebuildNode(NodeParent,CdPasta);  // if newparent visible
end;

procedure TDBXTreeRel.RenomeiaConta(Node:TTreeNode; Nome, Descricao, Invisivel: String);
var R: PItemRec;
begin
  if Node.Parent = nil then raise exception.create('O Root não pode ser renomeado!');
  try
    if not transaction.Active then
      transaction.StartTransaction;
    dts_SQL.Close;
    dts_SQL.SQL.text := 'update '+NomeDaTabela+' set DESCRICAO=:descricao,NOME=:nome, INVISIVEL =:invisivel where CDPASTA=:CdPasta';
    R:=Node.Data;
    dts_SQL.ParamByName('CdPasta').asString:=R^.CdPasta;
    dts_SQL.ParamByName('descricao').asString:= Descricao;
    dts_SQL.ParamByName('nome').asString:= Nome;
    dts_SQL.ParamByName('invisivel').asString:= Invisivel;
    dts_SQL.ExecSQL;
    if transaction.Active then
      transaction.Commit;
  except
    if transaction.Active then
      transaction.Rollback;
  end;
  RebuildNode(Node.Parent,R^.CdPasta);
end;

procedure TDBXTreeRel.DeletaConta(Node:TTreeNode);
var R: PItemRec;
begin
  if Node.Parent = nil then raise exception.create('O Root não pode ser deletado!');
  if Node.HasChildren then raise exception.Create('Essa Conta tem raizes, impossível apagar!');
  try
    if not transaction.Active then
      transaction.StartTransaction;
    dts_SQL.Close;
    dts_SQL.SQL.text := 'delete from '+NomeDaTabela+' where CDPASTA=:CdPasta';
    R:=PItemRec(Node.Data);
    dts_SQL.ParamByName('CdPasta').asString:=R^.CdPasta;
    //dts_SQL.ParamByName('cdempresa').asInteger:=CodigoEmpresa;
    dts_SQL.ExecSQL;
    if transaction.Active then
      transaction.Commit;
  except
    if transaction.Active then
      transaction.Rollback;
  end;
  RebuildNode(Node.Parent,'-1');
end;

procedure TDBXTreeRel.BuildTree(RootName: String);
var RootNode: TTreeNode;
    R: PItemRec;
begin
  dts_SQL.Connection := Connection;
  dts_SQL.Transaction := Transaction;
  items.BeginUpdate;
  LimpaTree;
  RootNode:=items.Add(nil, RootName);
  if assigned(Images) then begin
     RootNode.ImageIndex:=0;
     RootNode.SelectedIndex:=0;
  end;
  new(r);
  r^.CdPasta:='12';    // id root = 0 !!!
  RootNode.Data:=r;
  BuildNode(RootNode);
  RootNode.Expand(False);
  Items.EndUpdate;
end;

{Rebuild children for ParentNode}
procedure TDBXTreeRel.RebuildNode(ParentNode: TTreeNode; Node_Id: string);
var Node: TTreeNode;
begin
  if ParentNode <> nil then begin
     items.BeginUpdate;
     BuildNode(ParentNode);
     ParentNode.Expand(False);
     if (Node_Id <> '0') and (Node_Id <> '-1') then begin
        Node:=GetNode(Node_Id);
        if Node <> nil then Node.Selected:=True;
     end;
     items.EndUpdate;
  end;
end;

procedure TDBXTreeRel.LimpaTree;
begin
  While Items.Count>0 do Items.Delete(Items[0]);
end;

procedure TDBXTreeRel.DragOver(Source: TObject; X, Y: Integer;
  State: TDragState; var Accept: Boolean);
var node:TTreeNode;
    Info: TScrollInfo;
begin
  inherited DragOver(Source, X, Y, State, Accept);

  if y>Height-20 then
  begin
    Info.cbSize := SizeOf( Info );
    Info.fMask := sif_Pos;
    GetScrollInfo( Handle, sb_Vert, Info );
    if Info.nPos<>Info.nMax then
    begin
      Items.BeginUpdate;
      Info.nPos := Info.nPos + 1;
      SendMessage( Handle, wm_VScroll, MakeLong( sb_ThumbPosition, Info.nPos ), 0 );
      SetScrollInfo( Handle, sb_Vert, Info, True );
      Items.EndUpdate;
    end;
  end;
  if y<20 then
  begin
    Info.cbSize := SizeOf( Info );
    Info.fMask := sif_Pos;
    GetScrollInfo( Handle, sb_Vert, Info );
    if Info.nPos <> Info.nMin then
    begin
      Items.BeginUpdate;
      Info.nPos := Info.nPos - 1;
      SendMessage( Handle, wm_VScroll, MakeLong( sb_ThumbPosition, Info.nPos ), 0 );
      SetScrollInfo( Handle, sb_Vert, Info, True );
      Items.EndUpdate;
    end;
  end;
  if x>Width-40 then
  begin
    Info.cbSize := SizeOf( Info );
    Info.fMask := sif_Pos;
    GetScrollInfo( Handle, SB_HORZ, Info );
    if Info.nPos<>Info.nMax then
    begin
      Items.BeginUpdate;
      Info.nPos := Info.nPos + 2;
      SendMessage( Handle, WM_HSCROLL, MakeLong( sb_ThumbPosition, Info.nPos ), 0 );
      SetScrollInfo( Handle, SB_HORZ, Info, True );
      Items.EndUpdate;
    end;
  end;
  if x<20 then
  begin
    Info.cbSize := SizeOf( Info );
    Info.fMask := sif_Pos;
    GetScrollInfo( Handle, SB_HORZ, Info );
    if Info.nPos<>Info.nMin then
    begin
      Items.BeginUpdate;
      Info.nPos := Info.nPos - 2;
      SendMessage( Handle, WM_HSCROLL, MakeLong( sb_ThumbPosition, Info.nPos ), 0 );
      SetScrollInfo( Handle, SB_HORZ, Info, True );
      Items.EndUpdate;
    end;
  end;
  Node:=GetNodeAt(x, y);
  CanAccept := False;
  if Assigned(Node) and (Node.DropTarget) and Assigned(Node.Data) and
     Assigned(SrcNode) and (Node<>SrcNode) and (SrcNode.Parent<>Node) and
     (not Node.HasAsParent(SrcNode)) then CanAccept:=true;
  Accept:=CanAccept;
end;

procedure TDBXTreeRel.DoStartDrag(var DragObject: TDragObject);
begin
  inherited DoStartDrag(DragObject);
  SrcNode:=Selected;
end;

procedure TDBXTreeRel.DoEndDrag(Target: TObject; X, Y: Integer);
var MesText:string;
begin
  if not CanAccept then exit;
  DstNode:=GetNodeAt(x,y);
  if Assigned(DstNode) and Assigned(DstNode.Data) and
     Assigned(SrcNode) and (DstNode<>SrcNode) and
     (SrcNode.Parent<>DstNode) and (not DstNode.HasAsParent(SrcNode)) then
  try
    MesText:='Mover Conta Caixa '+ SrcNode.Text + ' para ' + DstNode.Text + '?';
    if MessageBox(Self.Handle, PChar(MesText), 'Confirmação',MB_YESNO)<>IDYES then exit;
    MoveConta(PegaCdPasta(SrcNode), PegaCdPasta(DstNode)); // move
  finally
    SrcNode:=nil;
    DstNode:=nil;
  end;
  inherited DoEndDrag(Target, X, Y);
end;


procedure Register;
begin
  RegisterComponents('FireDac', [TDBXTreeRel]);
end;

end.
