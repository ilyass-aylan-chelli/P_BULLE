FOOTORIA SQL - INSTALLATION

1. Copie le dossier "footoria-sql-web" dans ton projet, ou remplace le contenu de :
   Footoria_P_BD_141/Footoria_SQL_Web_Only

2. Vérifie que ton compose.yaml construit le site avec :
   build: ./Footoria_P_BD_141/Footoria_SQL_Web_Only

3. Vérifie que le service web possède la variable :
   DATABASE_URL: "mysql+pymysql://root:${MYSQL_ROOT_PASSWORD}@database:3306/footoria"

4. Depuis le dossier où se trouve compose.yaml, lance :
   docker compose up --build

5. Ouvre dans ton navigateur :
   http://localhost:8080

SÉCURITÉ
- L'interface accepte uniquement les requêtes SELECT et WITH.
- Une seule requête à la fois.
- Maximum 500 lignes affichées.
- Pour un usage réel ou exposé sur Internet, ajoute une authentification et utilise un compte MySQL dédié en lecture seule.
