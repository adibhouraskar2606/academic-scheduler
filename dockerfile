
# Stage 1: Build and publish
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

COPY AcademicScheduler.csproj ./

RUN dotnet restore AcademicScheduler.csproj

COPY . .

RUN dotnet publish AcademicScheduler.csproj \
    -c Release \
    -o /app/publish \
    --no-restore

# Stage 2: Runtime
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime

WORKDIR /app

COPY --from=build /app/publish .

RUN mkdir -p /app/data

ENV ASPNETCORE_HTTP_PORTS=8080

EXPOSE 8080

ENTRYPOINT ["dotnet", "AcademicScheduler.dll"]
