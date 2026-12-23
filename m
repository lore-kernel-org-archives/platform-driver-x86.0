Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045612;
	b=CWZ69ihW+qyuOGgHFQH1uaoP+Qcm7CEWQn2jODJINETOygufAUGUz7qFRn3LX4EZXaSu
	 VIZozXxkTONTxEO3NA6sJfegjCbquqSOvp+/XPEIadN1PNbBe+KsMxJ1hoTJvG93Bm/lZ
	 See5Buw9PnfZ66RkeMLgrImllNuP7z+NBDPMJ6eZiFiwnF8BHOkL/8TvwiQlBDOC/gFo1
	 YzadNs7+5iZNgXXZDiQdiUB8RRcTF4O+5xLsDu8Z6CxSimOW4xGYrwurArudgxqQpVe1/
	 VBiATrQUxEKvwifgbDWypHrI3YEnHo9/2G2MCVQ7d+GZLlUNpMsxcIwlV6Q8r3Ehxkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045612;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ccOHg/ssYv6rh+aJrX9YQpy0GPsBePllFHrKeYSFt64=;
	b=qmOleV3Tpa+ZxJpdJV7X4CR133y1Ri7YQMYqf6ImPhux9ucq2R5q0k9WfQ07bzxUU8ZB
	 Iux8rqMD8TJCjv/tul8GobVJmT/dzbQqbGP7z/t66k9tEptw0CG8eSBUwd5f7RIDtkAXL
	 TrB9fSwXnbPGRFwva5LFMQOFqBh5R8K4WxISGPscjhFKoQ8QQzzT8zoy/uoRt/gOX+ulM
	 zbUt3mBicB/P7iMiPhmbOXrL/yLmSEax5XThMialAGC5DOAfWBp9dursKARGzA6fgUdRK
	 pO4y1g6+Ip6SVNV/24i1I/5b8Okg9F1Sv2lBUDYWZYg/eTxUo6wmjauA6CwvIi0j/3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VTBBE9vB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.29
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011029.outbound.protection.outlook.com [52.101.57.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DB9606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4DB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VTBBE9vB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wvzjXbS6tgarsm5nfJFclcNmqEGnDdFOFs8Hj7YirqJe/3XcY1eRTu5erEg693SqfAZnedt8P9xv7qf547n1SDSg4mUc8yuEjGp1H/iVJmbnby4EKy32o5b3dAvcD7H6hlQFBhpHGnMKAilP464v8OU5H9t2h82dNjZGVAogRl5qTRtDwIme4+5tw/YTdqmz7q/8UoibPnKPVrQF3zTpkELejMRelCwphoRzzEKQUxJP46rYpyDLQ/cLoj+baG+8I0munWa//hB8ScrJxcSsr2xnwmwVUoIF8ComRTJ1xYQruC//03ohHc1G21HMMjcQSYsfgcMDsZYU9XbRXhzbQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ccOHg/ssYv6rh+aJrX9YQpy0GPsBePllFHrKeYSFt64=;
 b=AZ5rIHQXUYZueD1FgIgpH/EXUSfFcY1uWscmmoQl1fvSywAfZwSxahHNI30GuGB/q5E0whOYIlhJyZHUQoNcn8uTa5PJdckNvKojeCLI1RTuDgpMYQ9KaygM/7AM3PiI/qPi8nvgLuxnrmot+Fcc9u4O5jGnGwInCfWRdghoonJLWsUfRGIvnBN4KS0CFsK3jJpVbgyEUgGRtEHvJfOONbB9bZ4SafalhVTY4tznCXKj/yJnoohcvwjl/yv6aY/q9zPTtIzc4/Cx7hZ2MqePrqHa5SdGHZep+I3RBz3JcC/ehjNXgR61XSyvAavk0AajDlYVmdh1i4dP+QPHLgti8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ccOHg/ssYv6rh+aJrX9YQpy0GPsBePllFHrKeYSFt64=;
 b=VTBBE9vB7bm44gDE2ZGxAoTKVR6qWuYYu4RfyGi4wyKzPYkkZ9fk7irejf7TKt+HPRsZKkBaqrGsRnpJ8hlwFlS6nr6A1eny8xE90gQAt82C1z/pYuL7PGPkEE+ouSTpI8D2HCTitu1PgQf4Xt3F30vPTi/lDJUsG7Tnvw0WQ/k=
Received: from PH8P222CA0018.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:2d7::13)
 by CH1PPF68E8581EB.namprd12.prod.outlook.com (2603:10b6:61f:fc00::611) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Wed, 23 Dec
 2026 17:06:44 +0000
Received: from SJ1PEPF000026C6.namprd04.prod.outlook.com
 (2603:10b6:510:2d7:cafe::3c) by PH8P222CA0018.outlook.office365.com
 (2603:10b6:510:2d7::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 17:06:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000026C6.mail.protection.outlook.com (10.167.244.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 17:06:44 +0000
Received: from trento15c5.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 11:06:41 -0600
From: Suma Hegde <suma.hegde@amd.com>
To: <platform-driver-x86@vger.kernel.org>
CC: <ilpo.jarvinen@linux.intel.com>, <Muthusamy.Ramalingam@amd.com>,
	<NaveenKrishna.Chatradhi@amd.com>, <Anand.Umarji@amd.com>, Suma Hegde
	<Suma.Hegde@amd.com>
Subject: [PATCH v2 06/12] platform/x86/amd/hsmp: Make the socket name buffer large enough
Date: Wed, 23 Dec 2026 17:05:53 +0000
Message-ID: <f05da89cdc4a7d69ef5cbcb76f64759f02d6cfc4.1798010065.git.Suma.Hegde@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1798010065.git.Suma.Hegde@amd.com>
References: <cover.1798010065.git.Suma.Hegde@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C6:EE_|CH1PPF68E8581EB:EE_
X-MS-Office365-Filtering-Correlation-Id: c7c93fe3-0654-4b20-0e49-08df61171efd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|11063799006|56012099006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	OkYA7jin9MTpEKp4/wLgahbO28CYi4qDBQj86J7U2ojfbg+LYqHiGD3oadf00IvXCEl4gx9gjph6YBQy7a9KZ616y8k4qpCjUDXaR0bwzdOEqfy6jE+UDrn3VKdiWj5DwJXlN4ZPdtVGgutex1yR23khwD5WADxYoqiqhzsBC1/8BlfhvHWOg2Yl1o7K0KlBoICmTJK2rXan1Nhe0TCNIkEbilOYYUEjdDTtIIMtgT6FIQ5MxP8raSP4BOXm1qiKbeUyjmi+QVTadOz6T7NimqasWOxW5DWFSo5wWnLkcuA23WCUAfRzoarhDmpp/ajKXr7Qm620dfGKClktEWMv99RrBidqBjYKa9d/GEtOypqNTb0q/ulw5+CT5AZVF8rrvVtjJ1fT9IHa18jvAqJQKjyVGQC8ILQO3xZcgXHT7l3owrPBC2bmiqNkIGi+OURwJM/F4LUeyEW9hblPoZpIZ+hVlJ/wR2EmxADCFqsnJxviNDXdFeoIBJ5qOL/XT9HZMMHrNbtrFay68xOUv3fZnOWqqkZWvA/B9hFwXIWJyOG+V7uQ1Ws8SE3bOMKd4nzhU63Bg00TE3xXjnM0lNuqGpra86ZOLLUOaMYQiXZXFrpeUA92d9bC4ruqyrYRbRmO3lvgTce79CnNJRIzX2oWjSnrchfR6NFQdYpTQ2DU5QYBmpf/jC91PFx3n3SCb0IurYjInB3a8Ij2jF1x1uF9zg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nEh8KiOSKb9WhFrDNvhiS3kKQQSXKbrFv6LLAlBHM8zqeUKB1WZneUq1FDIi309WlMsVr1ePjqBgHXjaFRp8LWoMu6hB7BeDpeFUjBvB0NVgyRVejYZRLEddkMSn0FfreEF4QERfhEuiTKUBtsceTg1YOySbAz7wC8r2Pz8PeuuH0+czETJIK11bDHvQrLgFkLTxsgVmHCdfsMN+XcOvfsLt4f0iRm0im2qVwd39JpOR7htPGxpJn6s27qSa/bf/6bQgBPBq6VXRoAR+dTGahU5bZeCc3eMs38rRryzqJug2s9DC/2VQBLon/vzilEqhbNphDeg0RfSiIQbIqhhDNFUizaiKdPBWuI3B0unWXMpGrLORT+Y6EEEmIgiYC/k+pTVkGB7v9XtDJ/Wfax9x9qcv1xouWj7gcrEoUjT44JUjiaWkWGMtZNhYqIVScWVI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:06:44.1206
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c7c93fe3-0654-4b20-0e49-08df61171efd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C6.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF68E8581EB

From: Suma Hegde <Suma.Hegde@amd.com>

From: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>

HSMP_ATTR_GRP_NAME_SIZE is 10 bytes, which holds "socket" plus a
3-digit index and the NUL. The sock_ind field is a u16, so the
compiler assumes it can be up to 5 digits. With W=1 this triggers a
-Wformat-truncation warning on the snprintf() of "socket%u" into
sock->name in acpi.c.

Size the buffer for "socket", a 5-digit u16 index and the NUL, which
is 12 bytes. This removes the warning.

Signed-off-by: Muthusamy Ramalingam <Muthusamy.Ramalingam@amd.com>
Signed-off-by: Suma Hegde <Suma.Hegde@amd.com>
---

Changes since v1:
- New patch. The "socket%u" name written to sock->name in acpi.c made
  W=1 builds warn with -Wformat-truncation. v1 did not address it.
- The patch is authored by Muthusamy Ramalingam.

 drivers/platform/x86/amd/hsmp/hsmp.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/amd/hsmp/hsmp.h b/drivers/platform/x86/amd/hsmp/hsmp.h
index ee2bb95b66221..1d2f528e33e6a 100644
--- a/drivers/platform/x86/amd/hsmp/hsmp.h
+++ b/drivers/platform/x86/amd/hsmp/hsmp.h
@@ -32,7 +32,8 @@
 
 #define HSMP_METRICS_TABLE_NAME	"metrics_bin"
 
-#define HSMP_ATTR_GRP_NAME_SIZE	10
+/* "socket", a 5-digit u16 index and the NUL */
+#define HSMP_ATTR_GRP_NAME_SIZE	12
 
 #define HSMP_CDEV_NAME		"hsmp_cdev"
 #define HSMP_DEVNODE_NAME	"hsmp"
-- 
2.34.1

