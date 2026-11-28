FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY src/OrdersApi/OrdersApi.csproj src/OrdersApi/
RUN dotnet restore src/OrdersApi/OrdersApi.csproj
COPY src/ src/
RUN dotnet publish src/OrdersApi/OrdersApi.csproj -c Release -o /app --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app .
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080
USER $APP_UID
ENTRYPOINT ["dotnet", "OrdersApi.dll"]