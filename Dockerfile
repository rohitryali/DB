FROM mysql/mysql-server:5.7
ENV MYSQL_USER=root
ENV MYSQL_ROOT_PASSWORD=admin@123
EXPOSE 3306
COPY init.sql docker-entrypoint-initdb.d/db_backup_sql
