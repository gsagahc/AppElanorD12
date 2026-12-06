unit UControllerPedidos;

interface
Uses   DB, uController,DBClient;
Type
{ Controller }
  TControllerPedidos = class(TController)
  public
  procedure gravarItensPedido(CDSItens:TClientDataSet);
  function retornaIdPedido:Integer;
  function retornaNumeroNovoPedido:String;
  procedure gravarPedido(CDSItensPedido:TClientDataSet;IDCLIENTE:integer;NOME,ENDERECO,CIDADE,TELEFONE:String
                                         ;IDPRAZO:Integer;VALTOTAL:Currency;VENC01,VENC02,VENC03,VENC04:Integer;
                                         IDUSUARIO:Integer;BAIRRO,NUMPED,ESTADO,CEP,OBS,BOLETO:String);
  function retornaDataSetConsultaPedido(IdPedido:Integer):TDataSet;
  function retornaIdPedidoPeloDO(DoPedido:String):Integer;
 end;
implementation
Uses URepositoryPedidos;
{ TControllerPedidos }

procedure TControllerPedidos.gravarItensPedido(CDSItens: TClientDataSet);
var Repository:TRepositoryPedidos;
begin
   Repository:=TRepositoryPedidos.Create;
   Repository.gravarItensPedido(CDSItens);
   Repository.Destroy;
end;

procedure TControllerPedidos.gravarPedido(CDSItensPedido:TClientDataSet; IDCLIENTE: integer; NOME, ENDERECO,
  CIDADE, TELEFONE:String;IDPRAZO: Integer; VALTOTAL: Currency; VENC01, VENC02, VENC03,
  VENC04: Integer; IDUSUARIO: Integer; BAIRRO, NUMPED, ESTADO, CEP, OBS, BOLETO: String);
var Repository:TRepositoryPedidos;
begin
   Repository:=TRepositoryPedidos.Create;
   Repository.gravarPedido(CDSItensPedido,IDCLIENTE, NOME, ENDERECO, CIDADE, TELEFONE, IDPRAZO,
                           VALTOTAL, VENC01, VENC02, VENC03, VENC04,
                           IDUSUARIO, BAIRRO,  NUMPED, ESTADO, CEP, OBS, BOLETO);
   Repository.Destroy;
end;

function TControllerPedidos.retornaDataSetConsultaPedido(
  IdPedido: Integer): TDataSet;
var Repository:TRepositoryPedidos;
begin
   Repository:=TRepositoryPedidos.Create;
   Result:=Repository.retornaDataSetConsultaPedido(IdPedido);
   Repository.Destroy;
end;

function TControllerPedidos.retornaIdPedido: Integer;
var Repository:TRepositoryPedidos;
begin
   Repository:=TRepositoryPedidos.Create;
   Result:=Repository.retornaIdPedido;
   Repository.Destroy;
end;

function TControllerPedidos.retornaIdPedidoPeloDO(DoPedido: String): Integer;
var Repository:TRepositoryPedidos;
begin
   Repository:=TRepositoryPedidos.Create;
   Result:=Repository.retornaIdPedidoPeloDO(DoPedido);
   Repository.Destroy;
end;

function TControllerPedidos.retornaNumeroNovoPedido: String;
var Repository:TRepositoryPedidos;
begin
   Repository:=TRepositoryPedidos.Create;
   Result:=Repository.retornaNumeroNovoPedido;
   Repository.Destroy;

end;

end.
