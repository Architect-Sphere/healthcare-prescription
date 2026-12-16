FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY . .
RUN dotnet restore Healthcare.PrescriptionService/Healthcare.PrescriptionService.csproj
RUN dotnet publish Healthcare.PrescriptionService/Healthcare.PrescriptionService.csproj -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /app
COPY --from=build /app/publish .
EXPOSE 8080
ENTRYPOINT ["dotnet", "Healthcare.PrescriptionService.dll"]
