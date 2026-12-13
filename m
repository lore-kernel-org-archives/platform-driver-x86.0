Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167607;
	b=LPdQsP4IV0lW8XYf4wFmm4yOeoysLZWZw79VGibY8xF6UqNESmnd/X9D4M/DQuo3umVH
	 e3HwWHvoCYkBD9a7ihJJpJ+kOOagpiWbZ1wGDwzk1ZO95DVlEEiSMOKb7FEeitkHVT6X8
	 DvRLkBtqT1PMMXcIoRASZNt3B0mZdGdy3l1auR8ctdjME2pQvVXmekNLDFhmuQ8rBpGw/
	 SOplyD6orw3moG/cYoVm2KOh9YTcCs3Cn2Km7+Xg/ZjaDSex6xd4KI+avpSMutWF9HDom
	 7x4xH0ebH7B7ehiHBGZylGcH31Vhsj8X+xSo6/vkTEiu02FohlO5dUnkqMeXM7YGHMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167607;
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
	bh=Nh1pzTBMFbTMQnbzAWLQTM6t3navcyiNYCw5XphheSI=;
	b=JSRTESRU5vGCPTtENwfRrqD5LWzik4OG9eDhazubrn/dOJLXMVf0DIBtyyzOICP+Xv5V
	 RRpyfv+oxim4k+DILdSNla3pbQoA+lzA/2krc8DTCnSMIXaDMjEYX++Ni5Lo84YKkajoq
	 ugVW7eCMP+DwZIDX+rCdtITUJn/mTdvDa24PNeOsdb2JgxF+0k2qfHSyOcyrCL+KBMEpI
	 V83sXFtWXMLta1MbM2mFcNWSqr+G4uwJdVgnxiKk6ZxFREBQK8bQAYhrCl0gnV0r5wkmV
	 NC7srF7ncMI3dVVroOwHv7TUKmST9qfw438+BtXLt+oW4LBUBd2zbSpBzwaaCUDHpGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="tQ/l9JUp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.7
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011007.outbound.protection.outlook.com [52.101.57.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16300606A31D
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 13:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16300606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tQ/l9JUp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qLVJ7t9YatAq8iqACqSad3i7a/aeFa/PYU+iaP3Y+i+cqk+qGKb2q8REW+E2v7UEDJaJ4Qc6wjw5csjSOUBSehx/2zt+UcImUZT6DM7nv2c35LpjmF94Rq1yUJUSHBAWoIfl6ANFST3f0RsjOODlyfTnznPRS+gOrg6cKTDKoFQ4HgOD3zVsuFlmBUFH8mprUm2Yn0Zenn/QZPNaCulgB6yAzvyuT8DbAT9HumX5YgGTOMMFLjkZEQJ3vPSoPJITZ6cJi0Gjgkg/eC/dp5B5yI/3HcNVE/ajW9Lz7wnD2j89lVM2GAz1DuFWoNgy0N6qDIebLagk94v8tef/UaZG+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nh1pzTBMFbTMQnbzAWLQTM6t3navcyiNYCw5XphheSI=;
 b=o8lluC1osuzHZfAt+Ek2Qxx+vf/yYfDMI9rT4LZvI7WXbO3KdVTDK5qke/Ci1vrJle8HJd9HcU9ax7O8EA3phwVfyJbI79lReiSSQtRslXm2IAnogu5ozs+O0L9SI7Ddhzv2L8CSGI1+IM5d4kY9u96fCMw9+UtOtPuUu1/jQITw9ER3e4y+gSxdOiy03xcWGXr6+IERczMHPlhoSpt6R/+DRQHOcJNbyhW6KXgQI5x0tTbb8DRkucgyYB+Zjur/p4EHSXxrdWz8DGcvhrguI3eFEkryV27yG4GIuoh6hDW15EOUqk5uOMFOu4mIEPu5xYy5r2H8GzQwXNpmPneJeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=redhat.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nh1pzTBMFbTMQnbzAWLQTM6t3navcyiNYCw5XphheSI=;
 b=tQ/l9JUpLj0wEimOAtPnbGiePPfgNr7nb6LA3txZ+3B1D2LJ4sdErWDxsXeiHv7GrBFGlYGlYfhRGstC5pQ6Mg+zYK5Stz2kqsPv0oZhUqp+y+8yTYsoEOxiGgiOIa1QcUaMxZuZCQ/PNbKtOOmPqssA5xeBSeWZlXvBCLpzqJHipfWj/XTLrL0SZU4sgdV+R8yZpLXFdRv2sLozOVSKeVyDvw0O5oOey8ZFrTwodsiTkHswnTjIINVJqnxINXOFumEwwElQnMC/wm1utRAnVY5h/ogtmfUEO14/MjeiF+XHsb5UpMqRdKTohbd43pUyQn9SB1AUpvugoNAJmDwzpg==
Received: from BN0PR04CA0070.namprd04.prod.outlook.com (2603:10b6:408:ea::15)
 by AT6PR12MB026081.namprd12.prod.outlook.com (2603:10b6:170:113::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 13:13:21 +0000
Received: from BN2PEPF0000A98F.namprd04.prod.outlook.com
 (2603:10b6:408:ea:cafe::8c) by BN0PR04CA0070.outlook.office365.com
 (2603:10b6:408:ea::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:13:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN2PEPF0000A98F.mail.protection.outlook.com (10.167.248.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:13:21 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 05:13:07 -0800
Received: from r-build-bsp-02.mtr.labs.mlnx (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 05:13:04 -0800
From: Vadim Pasternak <vadimp@nvidia.com>
To: <hdegoede@redhat.com>, <ilpo.jarvinen@linux.intel.com>, <hansg@kernel.org>
CC: <fradensky@nvidia.com>, <platform-driver-x86@vger.kernel.org>, "Vadim
 Pasternak" <vadimp@nvidia.com>
Subject: [PATCH 2/2] platform/mellanox: mlxreg-io: Initialize the I/O lock before registration
Date: Sun, 13 Dec 2026 15:12:34 +0200
Message-ID: <20261213131234.2422244-3-vadimp@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A98F:EE_|AT6PR12MB026081:EE_
X-MS-Office365-Filtering-Correlation-Id: b62c0da3-788f-4e38-c729-08df591adccc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261102123227099003|261028144727099003|261009223027099003|261026140227099003|261022075727099003|261021123027099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zS+Loxc+xCBy90pUuPecvHt7t+GHX5WWM4XB+OC2ZL05nHA0V8LOda09njtyJS0M1LzfPQ4AQ/9glohdAtmFxvvZg3u8+8UkpbIO/m3MNSAW2j+aN5ov8swYhZDAE//eUAMtN4dgGi67olifi1WbX2QER1ZZMKiU7rrak2Z0YLfT/nYiLn020heirswcAVI+mKn0Xp3+CFIFd90TkQQT9Zfs8SvRWMobGYKfSTSFxjFaZRw2ME/964vuFb3q8PG6Go3jmtZzTHTx/6SiDRsRDhsnHMi4ku69eWf5Cyp0/raPaZ0nw3BByD8pgauQvN/K9L1jSRSaYq9xq+fDa5tD0sCofi94XUEeD1sryxzvfzfzJU4mw8ZVAe6Rcz5fJhE6en/XNE2NdoR7dvS7v+JtQayP4d5sAnxizG2oGmJQEnOVwuTw08/nGxq6Lrq2DUyICs9jhR8f9B6hXUZK7/P0DYMXGo5yUrXZz+1QekMOcSgEcccuDshwIusvp3tCefQpCrtRe6/1m4MaRB4pr56b4MyOqmYZFWErMiAVq4lOs0h3ivWdnLN83NnmJh/SwNf4gx8KYvpYLx40kB7zNHuauj96OVKZs3MVGJNQGP2xJdE297EcmUddSqifu1vs8lCaQUwUjVj3NfiSuRHaiZC1NfykhqCBhXYiITfIzFj8whYtnSwf2vNwDnqLGAReHHVxEO5knnpECr6KYbDSty2mnQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IY5gDtsAyRFue4ouMxb7DNz4IXoYhJpkxwgsjTKZinKHEN8DUdXEwaZpeXOZnMAsG8uPt8T41lroe5OLOuqgP4dArupdzgFKPbl/c82ngj991EQ2BShOsCanoVMwsOwt1f7jl/29Z+OaNhzDfcbD4etzaGIk+oCpQEfWJraQ02dSMRDe5eDeue4MCPRzC6BHXh3VXxBud5+FYGJZODR0Gml/NQVGF4CH9PKxY2tRR+OcVzMNTlI2Z9zGVXQ9pfol+nKlW0XLJsboULKDpeEqQIiF4Z872es2kQUU4Au3KvyquZamVxg2YVZefi4h5ZH74tmW7EslPjgZZkWMuvot2SVpPPmb2qSq23tmZttUi8mkY0ShALPm7ctHLdUeIIeu9JI+GetRsBRtLIUTOjoiqwgfv5a0ei/NnZgPhAmuUUPKnYSDrjru5NjOhAcEbpSO
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:13:21.6610
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b62c0da3-788f-4e38-c729-08df591adccc
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A98F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB026081

Fix: mlxreg_io_probe() registers the hwmon device, which publishes the
attribute files, and only then calls mutex_init(). A show or store from
udev can lock io_lock before it is initialized. With lock debugging
that warns, and a contended lock walks a wait_list that was never set
up.

Initialize the mutex with devm_mutex_init() before registration. Drop
the remove callback, which only called mutex_destroy(). devm covers
that. Also drop dev_set_drvdata() on the platform device. The remove
callback was its only reader. The sysfs callbacks use the hwmon
device, and devm_hwmon_device_register_with_groups() sets that
drvdata.

Fixes: 7964f8fc52b1 ("platform/mellanox: mlxreg-io: Add locking for io operations")
Signed-off-by: Vadim Pasternak <vadimp@nvidia.com>
Reviewed-by: Felix Radensky <fradensky@nvidia.com>
---
 drivers/platform/mellanox/mlxreg-io.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/mellanox/mlxreg-io.c b/drivers/platform/mellanox/mlxreg-io.c
index b48068f0794a..7be5745fdfca 100644
--- a/drivers/platform/mellanox/mlxreg-io.c
+++ b/drivers/platform/mellanox/mlxreg-io.c
@@ -255,6 +255,15 @@ static int mlxreg_io_probe(struct platform_device *pdev)
 		return err;
 	}
 
+	/*
+	 * Publish the attributes only after io_lock is initialized.
+	 * Registration makes the sysfs files visible, and a show or
+	 * store locks io_lock.
+	 */
+	err = devm_mutex_init(&pdev->dev, &priv->io_lock);
+	if (err)
+		return err;
+
 	priv->hwmon = devm_hwmon_device_register_with_groups(&pdev->dev,
 							     "mlxreg_io",
 							      priv,
@@ -265,25 +274,14 @@ static int mlxreg_io_probe(struct platform_device *pdev)
 		return PTR_ERR(priv->hwmon);
 	}
 
-	mutex_init(&priv->io_lock);
-	dev_set_drvdata(&pdev->dev, priv);
-
 	return 0;
 }
 
-static void mlxreg_io_remove(struct platform_device *pdev)
-{
-	struct mlxreg_io_priv_data *priv = dev_get_drvdata(&pdev->dev);
-
-	mutex_destroy(&priv->io_lock);
-}
-
 static struct platform_driver mlxreg_io_driver = {
 	.driver = {
 	    .name = "mlxreg-io",
 	},
 	.probe = mlxreg_io_probe,
-	.remove = mlxreg_io_remove,
 };
 
 module_platform_driver(mlxreg_io_driver);
-- 
2.47.3

