-- MySQL dump 10.13  Distrib 8.4.9, for macos15 (x86_64)
--
-- Host: localhost    Database: cafe7
-- ------------------------------------------------------
-- Server version	8.4.9

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `Corte_caja`
--

DROP TABLE IF EXISTS `Corte_caja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Corte_caja` (
  `IdCorte` int NOT NULL AUTO_INCREMENT,
  `Fecha` date NOT NULL,
  `HoraApertura` time DEFAULT NULL,
  `HoraCierre` time DEFAULT NULL,
  `MontoInicial` decimal(10,2) DEFAULT NULL,
  `MontoFinal` decimal(10,2) DEFAULT NULL,
  `TotalVentas` decimal(10,2) DEFAULT NULL,
  `IdEmpleado` int DEFAULT NULL,
  PRIMARY KEY (`IdCorte`),
  KEY `IdEmpleado` (`IdEmpleado`),
  CONSTRAINT `corte_caja_ibfk_1` FOREIGN KEY (`IdEmpleado`) REFERENCES `Empleado` (`IdEmpleado`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Corte_caja`
--

LOCK TABLES `Corte_caja` WRITE;
/*!40000 ALTER TABLE `Corte_caja` DISABLE KEYS */;
INSERT INTO `Corte_caja` VALUES (1,'2026-05-12','08:00:00',NULL,500.00,NULL,NULL,1);
/*!40000 ALTER TABLE `Corte_caja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DetalleVenta`
--

DROP TABLE IF EXISTS `DetalleVenta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DetalleVenta` (
  `idDetalle` int NOT NULL AUTO_INCREMENT,
  `Cantidad` int NOT NULL,
  `SubTotal` decimal(10,2) DEFAULT NULL,
  `idVenta` int DEFAULT NULL,
  `IdProducto` int DEFAULT NULL,
  PRIMARY KEY (`idDetalle`),
  KEY `idVenta` (`idVenta`),
  KEY `IdProducto` (`IdProducto`),
  CONSTRAINT `detalleventa_ibfk_1` FOREIGN KEY (`idVenta`) REFERENCES `Venta` (`idVenta`),
  CONSTRAINT `detalleventa_ibfk_2` FOREIGN KEY (`IdProducto`) REFERENCES `Producto` (`IdProducto`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DetalleVenta`
--

LOCK TABLES `DetalleVenta` WRITE;
/*!40000 ALTER TABLE `DetalleVenta` DISABLE KEYS */;
INSERT INTO `DetalleVenta` VALUES (4,1,65.00,2,3),(5,2,110.00,2,3);
/*!40000 ALTER TABLE `DetalleVenta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Empleado`
--

DROP TABLE IF EXISTS `Empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Empleado` (
  `IdEmpleado` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `Telefono` varchar(20) DEFAULT NULL,
  `Turno` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`IdEmpleado`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Empleado`
--

LOCK TABLES `Empleado` WRITE;
/*!40000 ALTER TABLE `Empleado` DISABLE KEYS */;
INSERT INTO `Empleado` VALUES (1,'Alberto','9811234567','Matutino'),(2,'Royfran','9817654321','Vespertino'),(3,'Brayan','9810001111','Nocturno'),(4,'Alberto','981-000-0001','Matutino'),(5,'Cesar','981-000-0002','Matutino'),(6,'Erbet','981-000-0003','Vespertino'),(7,'Jose','981-000-0004','Vespertino'),(8,'Juan','981-000-0005','Nocturno'),(9,'Andres','981-000-0006','Nocturno'),(10,'Royfran','981-000-0007','Mixto'),(11,'Brayan','981-000-0008','Mixto'),(12,'Alberto','9811234567','Matutino'),(13,'Royfran','9817654321','Vespertino'),(14,'Brayan','9810001111','Nocturno');
/*!40000 ALTER TABLE `Empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Insumo`
--

DROP TABLE IF EXISTS `Insumo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Insumo` (
  `IdInsumo` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `UnidadMedida` varchar(20) DEFAULT NULL,
  `StockActual` int DEFAULT NULL,
  `StockMinimo` int DEFAULT NULL,
  `IdProvedor` int DEFAULT NULL,
  PRIMARY KEY (`IdInsumo`),
  KEY `IdProvedor` (`IdProvedor`),
  CONSTRAINT `insumo_ibfk_1` FOREIGN KEY (`IdProvedor`) REFERENCES `Provedor` (`IdProvedor`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Insumo`
--

LOCK TABLES `Insumo` WRITE;
/*!40000 ALTER TABLE `Insumo` DISABLE KEYS */;
INSERT INTO `Insumo` VALUES (1,'Café en Grano Arabica','kg',50,10,1),(2,'Leche Entera','Litros',24,5,2),(3,'Azúcar Refinada','kg',15,3,1),(4,'Vasos Desechables 12oz','Pzas',500,100,3),(5,'Grano Café','kg',20,5,1),(6,'Leche','Lts',15,3,2),(7,'Harina','kg',10,2,2);
/*!40000 ALTER TABLE `Insumo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Producto`
--

DROP TABLE IF EXISTS `Producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Producto` (
  `IdProducto` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `Precio` decimal(10,2) NOT NULL,
  `Tipo` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`IdProducto`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Producto`
--

LOCK TABLES `Producto` WRITE;
/*!40000 ALTER TABLE `Producto` DISABLE KEYS */;
INSERT INTO `Producto` VALUES (1,'Espresso Americano',35.00,'Bebida Caliente'),(2,'Cappuccino Grande',55.00,'Bebida Caliente'),(3,'Frapuccino Vainilla',65.00,'Bebida Fría'),(4,'Bagel de Queso',45.00,'Alimento'),(5,'Americano',35.00,'Café'),(6,'Capuchino',50.00,'Café'),(7,'Latte Frío',55.00,'Bebida'),(8,'Muffin Chocolate',40.00,'Panadería'),(9,'Sándwich Jamón',60.00,'Comida');
/*!40000 ALTER TABLE `Producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Provedor`
--

DROP TABLE IF EXISTS `Provedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Provedor` (
  `IdProvedor` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `Telefono` varchar(20) DEFAULT NULL,
  `Direccion` text,
  PRIMARY KEY (`IdProvedor`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Provedor`
--

LOCK TABLES `Provedor` WRITE;
/*!40000 ALTER TABLE `Provedor` DISABLE KEYS */;
INSERT INTO `Provedor` VALUES (1,'Granos del Sur','800-CAFE-01','Calle 10, Centro Histórico'),(2,'Lácteos Campeche','981-LECHE-02','Av. Resurgimiento 45'),(3,'Panificadora Central','981-PAN-03','Colonia Santa Ana'),(4,'Distribuidora Café Real','800-123-456','Calle 12, Campeche'),(5,'Panadería La Esperanza','981-987-654','Av. Central');
/*!40000 ALTER TABLE `Provedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Utiliza`
--

DROP TABLE IF EXISTS `Utiliza`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Utiliza` (
  `IdProducto` int NOT NULL,
  `IdInsumo` int NOT NULL,
  PRIMARY KEY (`IdProducto`,`IdInsumo`),
  KEY `IdInsumo` (`IdInsumo`),
  CONSTRAINT `utiliza_ibfk_1` FOREIGN KEY (`IdProducto`) REFERENCES `Producto` (`IdProducto`),
  CONSTRAINT `utiliza_ibfk_2` FOREIGN KEY (`IdInsumo`) REFERENCES `Insumo` (`IdInsumo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Utiliza`
--

LOCK TABLES `Utiliza` WRITE;
/*!40000 ALTER TABLE `Utiliza` DISABLE KEYS */;
INSERT INTO `Utiliza` VALUES (2,1),(2,2);
/*!40000 ALTER TABLE `Utiliza` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Venta`
--

DROP TABLE IF EXISTS `Venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Venta` (
  `idVenta` int NOT NULL AUTO_INCREMENT,
  `Fecha` date NOT NULL,
  `hora` time NOT NULL,
  `MetodoPago` varchar(50) DEFAULT NULL,
  `Total` decimal(10,2) DEFAULT NULL,
  `IdEmpleado` int DEFAULT NULL,
  `IdCorte` int DEFAULT NULL,
  PRIMARY KEY (`idVenta`),
  KEY `IdEmpleado` (`IdEmpleado`),
  KEY `IdCorte` (`IdCorte`),
  CONSTRAINT `venta_ibfk_1` FOREIGN KEY (`IdEmpleado`) REFERENCES `Empleado` (`IdEmpleado`),
  CONSTRAINT `venta_ibfk_2` FOREIGN KEY (`IdCorte`) REFERENCES `Corte_caja` (`IdCorte`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Venta`
--

LOCK TABLES `Venta` WRITE;
/*!40000 ALTER TABLE `Venta` DISABLE KEYS */;
INSERT INTO `Venta` VALUES (1,'2026-05-12','08:30:00','Efectivo',85.00,2,1),(2,'2026-05-12','10:00:00','Efectivo',65.00,1,1),(3,'2026-05-12','09:15:00','Efectivo',90.00,1,1),(4,'2026-05-12','10:30:00','Tarjeta',65.00,1,1),(5,'2026-05-12','11:00:00','Efectivo',50.00,1,1),(6,'2026-05-12','11:00:00','Efectivo',50.00,1,1);
/*!40000 ALTER TABLE `Venta` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-12 20:55:33
