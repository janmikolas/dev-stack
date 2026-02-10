DO
$$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'ehh') THEN
        CREATE ROLE ehh LOGIN PASSWORD 'ehh';
    END IF;
    IF NOT EXISTS (SELECT FROM pg_database WHERE datname = 'ehh') THEN
        CREATE DATABASE ehh OWNER ehh;
    END IF;
END;
$$;

DO
$$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'webdo') THEN
        CREATE ROLE webdo LOGIN PASSWORD 'webdo';
    END IF;
    IF NOT EXISTS (SELECT FROM pg_database WHERE datname = 'webdo') THEN
        CREATE DATABASE webdo OWNER webdo;
    END IF;
END;
$$;

DO
$$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'takeres') THEN
        CREATE ROLE takeres LOGIN PASSWORD 'takeres';
    END IF;
    IF NOT EXISTS (SELECT FROM pg_database WHERE datname = 'takeres') THEN
        CREATE DATABASE takeres OWNER takeres;
    END IF;
END;
$$;

DO
$$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'webgenerator') THEN
        CREATE ROLE webgenerator LOGIN PASSWORD 'webgenerator';
    END IF;
    IF NOT EXISTS (SELECT FROM pg_database WHERE datname = 'webgenerator') THEN
        CREATE DATABASE webgenerator OWNER webgenerator;
    END IF;
END;
$$;

DO
$$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'csgoskins') THEN
        CREATE ROLE csgoskins LOGIN PASSWORD 'csgoskins';
    END IF;
    IF NOT EXISTS (SELECT FROM pg_database WHERE datname = 'csgoskins') THEN
        CREATE DATABASE csgoskins OWNER csgoskins;
    END IF;
END;
$$;

DO
$$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'pdf2doc') THEN
        CREATE ROLE pdf2doc LOGIN PASSWORD 'pdf2doc';
    END IF;
    IF NOT EXISTS (SELECT FROM pg_database WHERE datname = 'pdf2doc') THEN
        CREATE DATABASE pdf2doc OWNER pdf2doc;
    END IF;
END;
$$;

DO
$$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'crypto') THEN
        CREATE ROLE crypto LOGIN PASSWORD 'crypto';
    END IF;
    IF NOT EXISTS (SELECT FROM pg_database WHERE datname = 'crypto') THEN
        CREATE DATABASE crypto OWNER crypto;
    END IF;
END;
$$;
