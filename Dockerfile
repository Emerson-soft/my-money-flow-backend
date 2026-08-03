#Estágio 1: build e publicação (utilizando o sdk do .net 10)
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS dev-env
WORKDIR /src

COPY *.csproj ./
RUN dotnet restore

COPY . .

EXPOSE 5000
EXPOSE 5001

ENV DOTNET_USE_POLLING_FILE_WATCHER=1
ENV DOTNET_WATCH_SUPPRESS_LAUNCH_BROWSER=true
ENV ASPNETCORE_URLS=http://+:5000

CMD ["dotnet", "watch", "run", "--non-interactive", "--urls", "http://+:5000"]

