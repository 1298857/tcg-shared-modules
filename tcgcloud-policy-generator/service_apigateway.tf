locals {
  api_gateway_allowed = [
    "apigateway:*",
    "execute-api:InvalidateCache",
    "execute-api:Invoke",
    "execute-api:ManageConnections"
  ]

  api_gateway_denied = []
}
