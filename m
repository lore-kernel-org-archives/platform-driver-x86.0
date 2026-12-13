Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167600;
	b=DZS3R6o0LbKYQ0LKcvgBR6J+ylVUurqbLcrmuPQg8VIfV5ULAYx8akAzkEyrLwE3TtBf
	 8ZKr/siBk/N7IRXRHP2t27bba+4VBflTtspyWILA2hFEWSvi5Gg+eZLT2sNPXzNnxmwFf
	 dgX+aNHnpG3QCHuV2Uj012gV5GoUCIqQwJRjN4s394kvOuPdckc0eSOXgGv6sYGJzB4zs
	 HDmCClK/sHOuLHWqaBdkVshm1Cj67vPKEnj+XB4Id1nIDUExcOYusqF50FZqTp94al47z
	 h4Z88bEOOiePtRRI1M+f36/GEpngtB9mIWs7PnZNU8V+w5Lo8eAzA4eRPupGGOVvhfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167600;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ldKat0tj6gWJaLo0UBMt4aFoR7ojwq/eEHrv1FLq6g8=;
	b=G/T+aNTwLKlWsBSfJcECtlMxqJV/9VGxFWcWiCXbLVpGNJzzEnGrxjglNjFrxVlJvVpN
	 KAh4gdRPJi3i3kMQWHa8Zkl2PqietytWpu/7zZUaGVFBid0KEVcAqKuLaQfSIbu5DRF4D
	 XgT2xsUrU6nzvec9OSKzWSbEwN+D6vOeNp6jBv1PGvKGxHbJM2kLhEaZ8VSr1gdGD6rwZ
	 XImnMciAcoPB2MCSCEnrPjE9BLfJIEWuVSoYT+VroEsROZGlIqwkxqApgGZ6vyLRLa5Gz
	 s00+xK9IHl+GmC5ZE2CDxHJmiOsWHKvI4ewNKaeOkR37f/zAjkx1OPYtNV1SA04sukw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GAfAPNt3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.20
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010020.outbound.protection.outlook.com [52.101.46.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BB0606A327
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 13:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15BB0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GAfAPNt3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MBSUVMZLd7b3tbLIl/IjyxybXju/EmvHviTE9wdyEnB+N7yZHqNTZw384Pc4+vcDPLbfkLmCEN/PWrXBvEnWIvUlusnIx3HBl/ySl359GN5kOiODshySCpMytJdKNndipzCY27g1GpMc/vnpcuRE+NwgZWiGBklDdpaPQwMYDN9hNelcmEwrB2xYqRDCNm0zuoL+spSPQXCrj2HECnxe2yc1Phsi88RJb7EYOvK7F0yn2U0JgVUz+T/PzH8xjqjGPZLeL1zzUmrUAPEDTJrwPSjJm4dCGLZZTd4i4sdMqK50nOCjL3uMyopW+swNujYb2bRG9tgWUAXrTXcrQW/Kcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ldKat0tj6gWJaLo0UBMt4aFoR7ojwq/eEHrv1FLq6g8=;
 b=Wa7lpYjTLaqxftmTUQR2kgsnCkdnxdoqePATq0dfbIgYl/5nJnub5J8KCBZVxhCtq+WWOs925LrKeh2BWeM0fYiHXnlYsy1sXyXH/qL/hDfiKrLyYOzFHvtNaKeNs6ER5Ge4S3HUFHgiHvmCjWu6pWq279s/WGlDLqKUvqYoDbuehsTyfFDKAr7G23UlVsMRqQU1E4d8naFGgVeDXQ5f6ChUKuPZIV4M9ioZOYA0ahaOisSSD4p4oztCB1dz0M02s6h46jJ61iv0cBatwYraDaMNj8NnZuYPekWUiNgPHCfoSdOc3to9DL7iYRSTqaNhB+vyXr5zbvP/V99hoAXMyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=redhat.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ldKat0tj6gWJaLo0UBMt4aFoR7ojwq/eEHrv1FLq6g8=;
 b=GAfAPNt3SC5m0tm/tGdaC2YkNcvF5mylKteX+vaor6lEGX3GY0Q40YObX1yXjbwq352h4c14BzQpxZH1uptUp9e3ZyKd0E0igb834cAZSdaD8Pz6eLq7Oy0rOYg3PDxk6mcLZshx3TB7BHYQ6FtHdaBpZ9PfHp34LKmYQqRxPwF4dIA59LvnrjtZuzQyjK71y2KWq/9PTlQUaRWVFr8BGmyMGafRRMgBY5Yvn6p+W6qLJIhvFJscUbw1JsRIGh4k7xmyFIbgEGdu2L3sLoZTzAUnSgtkRZ0xdYUlF4lI8S2qDi2StQWvkDmcLzup1Z2gKWai9BllB0nny+3YJybY1w==
Received: from BN0PR03CA0032.namprd03.prod.outlook.com (2603:10b6:408:e7::7)
 by CY5PR12MB9053.namprd12.prod.outlook.com (2603:10b6:930:37::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 13:13:15 +0000
Received: from BN2PEPF0000A98D.namprd04.prod.outlook.com
 (2603:10b6:408:e7:cafe::31) by BN0PR03CA0032.outlook.office365.com
 (2603:10b6:408:e7::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:13:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN2PEPF0000A98D.mail.protection.outlook.com (10.167.248.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:13:14 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 05:13:03 -0800
Received: from r-build-bsp-02.mtr.labs.mlnx (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 05:13:01 -0800
From: Vadim Pasternak <vadimp@nvidia.com>
To: <hdegoede@redhat.com>, <ilpo.jarvinen@linux.intel.com>, <hansg@kernel.org>
CC: <fradensky@nvidia.com>, <platform-driver-x86@vger.kernel.org>, "Vadim
 Pasternak" <vadimp@nvidia.com>
Subject: [PATCH 1/2] platform/mellanox: mlxreg-io: Size attribute tables from platform data
Date: Sun, 13 Dec 2026 15:12:33 +0200
Message-ID: <20261213131234.2422244-2-vadimp@nvidia.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213131234.2422244-1-vadimp@nvidia.com>
References: <20261213131234.2422244-1-vadimp@nvidia.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A98D:EE_|CY5PR12MB9053:EE_
X-MS-Office365-Filtering-Correlation-Id: 4641f467-9b86-4260-a25a-08df591ad88a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|82310400026|36860700016|376014|18002099003|22082099003|6133799003|56012099006|11063799006|3023799007|10067099003|261102123227099003|261009223027099003|261026130827099003|261022113327099003|261022115727099003|261022075727099003|261022105027099003|261021130227099003|261026140227099003|261021123027099003|261021135927099003|261021133027099003|261028144727099003|261021121427099003|261026135527099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	TMslFEZUKB+M4mzO2nezlTCudS9kiD9c8PaQOGL9ScKkvSwl77d9IGOGiboc2GIQAzTOW6m9rTt3FRSd+SrB+rcZLxA3Tvk2YwsItRGHPi7iylFkgZv2u2SGrWs3Xtt3ho4juvoMXl0uSzmZp54yoVSAIT8AWvPEJa8xcOR3rhED/lta3FqOdkMKHatx/MUX05Hy/mdbxP04wzjPbimXAUYD1scLeldYmCE9X2jUfXgWDnDmvS7577HZegcaM1OncXLULJa8a6GlEcxlv1k+u6VxOTrf196g0R88UnySp1KeUnzp3nJ3w5ni46IKaokyBtlgFwTq1LOppqn5nsIIvfSEwZ30GPYlvPrfs5rKjQ0e0HOSa6YuGOX5Dsyveg7IUUggMKx3AFUbDbicJrrzGX9c54bpefufJVuYMxoByq1ZTDbd6entKHb7W0N83ghtv4uhiRkbT5x8u05B23nnTgtBY14CH53Mb3BYyQGqqu49dpet+qoVHrXX6vkudEpDEkGY7WBU/JtAbZ5Pw4e0Z45uxCeYYL994w5E1Ew1tBWmLgPJVulE+oyBQBLKUdJLjniWKHtq1idYxprMLfgtyFsesc4WXrR/DYbfezre25ta+Ih8cNuM0S3dgCD51rvfHjMmSgugDIIl2J2I8i5FTe11FKiiRXfee+1+WTUdiNFHbxIFksGuYTFiTfSWR2HrUijAfBc0Gfk8zBw5Jws+iQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(82310400026)(36860700016)(376014)(18002099003)(22082099003)(6133799003)(56012099006)(11063799006)(3023799007)(10067099003)(261102123227099003)(261009223027099003)(261026130827099003)(261022113327099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021130227099003)(261026140227099003)(261021123027099003)(261021135927099003)(261021133027099003)(261028144727099003)(261021121427099003)(261026135527099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	C3nNIhKHGFIxTv6t6YOjuATIwnPlroA4yoaSBxk9e179dBArFKXvD/I1X7Lg5UDErl5HJSswXepRmuWUeyIerKnXJu5H3srZK3zhY+XgvAPc0BDzAYYl84o7NDjh3xMhrygtFO2YaLD7jvDVCWH9ASnCwgVtREDCR1UbYyQzxVweVdfjeVw7OYH+BC9NUAVENqLex2A7thQdNR6it7utiDaGFWxXW8ilnq5CXuZdZLSoOL25svWpwqkOdbPuv1EKZpMe0zZlwfFMpZCcbgsTdJkn0YzQHJ4T9fPC6ntvh24Bc+228NePFrXgB4ZTsgnXDsxOjKskun5UpgyBPLqIQLHEdVw5jkrGeas2jGr+ZZms9Kd0jwhgtayOp3wR+WQ/gF+8qBAHRaQC7vv44igmv4gU5V7aOK/6I/+93kgyUN3Uxp/CM7k1lG2YfJpiLY/O
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:13:14.5206
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4641f467-9b86-4260-a25a-08df591ad88a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A98D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB9053

New NVIDIA BMC platforms will expose more mlxreg-io register
attributes than the fixed tables of MLXREG_IO_ATT_NUM. No platform
data in the tree passes more entries than that limit, so this does
not fix an existing overflow. It lets a later platform use a larger
count. Embedding those tables in struct mlxreg_io_priv_data makes
every device pay for the maximum.

Allocate the sensor attributes and a NULL-terminated attribute pointer
table in mlxreg_io_attr_init() from pdata->counter. Drop the fixed
limit. Also drop the devm allocation of group.attrs in that function.
The function overwrote it with mlxreg_io_attr, so the allocation was
never used.

Signed-off-by: Vadim Pasternak <vadimp@nvidia.com>
Reviewed-by: Felix Radensky <fradensky@nvidia.com>
---
 drivers/platform/mellanox/mlxreg-io.c | 31 +++++++++++++++++----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/mellanox/mlxreg-io.c b/drivers/platform/mellanox/mlxreg-io.c
index 1190861de1f6..b48068f0794a 100644
--- a/drivers/platform/mellanox/mlxreg-io.c
+++ b/drivers/platform/mellanox/mlxreg-io.c
@@ -17,7 +17,6 @@
 
 /* Attribute parameters. */
 #define MLXREG_IO_ATT_SIZE	10
-#define MLXREG_IO_ATT_NUM	96
 
 /**
  * struct mlxreg_io_priv_data - driver's private data:
@@ -25,8 +24,8 @@
  * @pdev: platform device;
  * @pdata: platform data;
  * @hwmon: hwmon device;
- * @mlxreg_io_attr: sysfs attributes array;
- * @mlxreg_io_dev_attr: sysfs sensor device attribute array;
+ * @mlxreg_io_attr: NULL-terminated sysfs attribute pointers;
+ * @mlxreg_io_dev_attr: sysfs sensor device attributes;
  * @group: sysfs attribute group;
  * @groups: list of sysfs attribute group for hwmon registration;
  * @regsize: size of a register value;
@@ -36,8 +35,8 @@ struct mlxreg_io_priv_data {
 	struct platform_device *pdev;
 	struct mlxreg_core_platform_data *pdata;
 	struct device *hwmon;
-	struct attribute *mlxreg_io_attr[MLXREG_IO_ATT_NUM + 1];
-	struct sensor_device_attribute mlxreg_io_dev_attr[MLXREG_IO_ATT_NUM];
+	struct attribute **mlxreg_io_attr;
+	struct sensor_device_attribute *mlxreg_io_dev_attr;
 	struct attribute_group group;
 	const struct attribute_group *groups[2];
 	int regsize;
@@ -179,15 +178,25 @@ static struct device_attribute mlxreg_io_devattr_rw = {
 
 static int mlxreg_io_attr_init(struct mlxreg_io_priv_data *priv)
 {
-	int i;
+	int i, count = priv->pdata->counter;
 
-	priv->group.attrs = devm_kzalloc_objs(&priv->pdev->dev,
-					      struct attribute *,
-					      priv->pdata->counter);
-	if (!priv->group.attrs)
+	if (count < 0)
+		return -EINVAL;
+
+	priv->mlxreg_io_dev_attr = devm_kzalloc_objs(&priv->pdev->dev,
+						     struct sensor_device_attribute,
+						     count);
+	if (!priv->mlxreg_io_dev_attr)
+		return -ENOMEM;
+
+	/* One extra slot for the NULL terminator. */
+	priv->mlxreg_io_attr = devm_kzalloc_objs(&priv->pdev->dev,
+						 struct attribute *,
+						 count + 1);
+	if (!priv->mlxreg_io_attr)
 		return -ENOMEM;
 
-	for (i = 0; i < priv->pdata->counter; i++) {
+	for (i = 0; i < count; i++) {
 		priv->mlxreg_io_attr[i] =
 				&priv->mlxreg_io_dev_attr[i].dev_attr.attr;
 		memcpy(&priv->mlxreg_io_dev_attr[i].dev_attr,
-- 
2.47.3

