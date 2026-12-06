unit UFacadePedidos;

interface
Uses DB,UFacade, DBClient;
type
  {Facade}
  TFacadePedidos = class (TFacade)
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
Uses UControllerPedidos;
{ TFacadePedidos }

procedure TFacadePedidos.gravarItensPedido(CDSItens: TClientDataSet);
var Controller:TControllerPedidos;
begin
  Controller:=TControllerPedidos.Create;
  Controller.gravarItensPedido(CDSItens);
  Controller.Destroy;

end;

procedure TFacadePedidos.gravarPedido(CDSItensPedido:TClientDataSet;IDCLIENTE: integer; NOME, ENDERECO,
  CIDADE, TELEFONE:String; IDPRAZO: Integer; VALTOTAL: Currency; VENC01, VENC02, VENC03,
  VENC04: Integer; IDUSUARIO: Integer; BAIRRO,  NUMPED, ESTADO, CEP, OBS, BOLETO: String);
var Controller:TControllerPedidos;
begin
  Controller:=TControllerPedidos.Create;
  Controller.gravarPedido(CDSItensPedido,IDCLIENTE, NOME, ENDERECO, CIDADE, TELEFONE, IDPRAZO,
                           VALTOTAL, VENC01, VENC02, VENC03, VENC04,
                           IDUSUARIO, BAIRRO,  NUMPED, ESTADO, CEP,
                           OBS, BOLETO);
  Controller.Destroy;

end;

function TFacadePedidos.retornaDataSetConsultaPedido(
  IdPedido: Integer): TDataSet;
var Controller:TControllerPedidos;
begin
  Controller:=TControllerPedidos.Create;
  Result:=Controller.retornaDataSetConsultaPedido(IdPedido);
  Controller.Destroy;
end;

function TFacadePedidos.retornaIdPedido: Integer;
var Controller:TControllerPedidos;
begin
  Controller:=TControllerPedidos.Create;
  Result:=Controller.retornaIdPedido;
  Controller.Destroy;
end;

function TFacadePedidos.retornaIdPedidoPeloDO(DoPedido: String): Integer;
var Controller:TControllerPedidos;
begin
  Controller:=TControllerPedidos.Create;
  Result:=Controller.retornaIdPedidoPeloDO(DoPedido);
  Controller.Destroy;
end;

function TFacadePedidos.retornaNumeroNovoPedido: String;
var Controller:TControllerPedidos;
begin
  Controller:=TControllerPedidos.Create;
  Result:=Controller.retornaNumeroNovoPedido;
  Controller.Destroy;
end;

end.
