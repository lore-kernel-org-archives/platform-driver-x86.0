Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034041;
	b=QZw+aQpNy8nDT0CmmyoTYta5/MSPp50OGlUdDFfEKPHKYXDE5+mWHpQYKzACtZG3jjis
	 YXOVr0V4vDuWjceqgBgGN1cLuQW+poxOQHBu3deCwvfo65a3R5xltbIcwB2oQS68TkaWy
	 ogX/lGrmxUWpKwjF3p+PouQLZkVg1ogWGjqomGFXRk82U4KBJf8VEUggMLEN9ezr8ORKb
	 AoAembWmBfOnzJNhc2cwBQOCQO9VM19mMfdB2NsNT5tMydpeRF5t3g9F4BDbTU0vsXgUv
	 RvrYGhDCnxbUrAKCHhj8ieMuEr38IE9Qvh3wSdr6WisaIuFUjd+IkgUf8KaLmgjrlJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034041;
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
	bh=sZRWEPCyQUeBSje+2d9X0oGs/jjI9B+vO+9h/QXrjmE=;
	b=XVxoTx+sJb4gStr53Hc0UTnV/qqSnd1uBc5nUT4OsBv9iMEdLer0NvVlsdF7vlY3ga0d
	 Ata1tppoJy1CccuotUhN9Epkkw1bIHEAuF2iTweVcLCq7pDMKmNFcqkLQU//u74opw7AF
	 xkQbz5Dq2N8DQXSd1hhg7tKblsNuMJA9ydKAv9UMuqoK+W3OME44TtXBxCbHjXjji8CYO
	 D6TxIqcscxjvXRlQoY3S8Zq7MHZEznzy+HGFmBCzvErr6jRHImSstE9GqespthI6oT2G7
	 stZbv0+fEI3Gb1btXpitS3OKEs5oipPDIzNJYXV4h4BLjUUdVRc1UCvWO39iFJ4NfPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pB02C3ik;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.63
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012063.outbound.protection.outlook.com [52.101.48.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6865606A681
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 10:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6865606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pB02C3ik
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q8u1WlyQXHaa3P1mdVfDWMjmpmaOtz2QzJsQlP8123PGLGDTBwpG98xq7qtiuEQaOR/6QkjDl0DecLalPRvbPmJsPcEG7iATqeS9owc+IW4qWvmfkU5E6wTlHQDSuagUUp69YoAcUk3a9qePRRdkuaS9cGsD8cgrkG0wMte6aB3RVW9RFCMWprANZW0kt20bQk+5rE3mSpJ/yYZgyVxQZ/9uXjbQWHFmEq8XDax/p7WMKtxjSMvD9Jfj7xW7ZYdVsAT1Q1knLc+aEs2WziflIxK9hcV3dC2dnvkJAldtZGhwWu1mtYYQLYFTlD4DPHGbFtCAz53KoX5TBSlVWzz9ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sZRWEPCyQUeBSje+2d9X0oGs/jjI9B+vO+9h/QXrjmE=;
 b=RNpyw9enezOKBg/9tfAUfs3qsuNr9P+0GsUAZneio5+zGOKx0QXIvjdO18PSYHhwAeJJ1dkvdr+X2CrZG76oJa2xUKKrku3jYQ6fH4x467kCqHu3kNTjdibXJbpUA1WX6NqSYhVcZtHx40ixKoEnjGzFcY/xcYOjjReiVCNP1CJ5vkVlpo8dRu9i0n6B9AhHDHFIX/MZEO6DfWIMlwcf5w8l3EmLkBi+Lki/JjxJ6NQzkE6mfIWip2NrYVp5Da2csjN3zmRKmyccCvfE+4fTHz6gq3xtDdkIbHGtu2I3Y/K5GM+llyGp/JdRR/q6/sPiW7ADcKbNPkEkr7qbyzaZXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sZRWEPCyQUeBSje+2d9X0oGs/jjI9B+vO+9h/QXrjmE=;
 b=pB02C3ikGT9+9NcF2XcrIxkLSa6pR8wKgyhuMzOQfVePIXWwrAyltr9Mr7m5ZbOtgyfPeoyOO9FpxT4Ia4vbPP/Gpq9GWjT6emIXlRT5tBBU/uOCq6a3YVKXFv6nrhjEtrNNIv7Xvp9693j+wQ65qwuolBXh/nDbLvULz/j4tnA=
Received: from SJ0PR05CA0113.namprd05.prod.outlook.com (2603:10b6:a03:334::28)
 by CH3PR12MB502017.namprd12.prod.outlook.com (2603:10b6:610:347::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:20:37 +0000
Received: from SJ1PEPF00002320.namprd03.prod.outlook.com
 (2603:10b6:a03:334:cafe::17) by SJ0PR05CA0113.outlook.office365.com
 (2603:10b6:a03:334::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.4 via Frontend Transport; Mon, 30
 Nov 2026 10:20:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF00002320.mail.protection.outlook.com (10.167.242.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:20:36 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:20:34 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH 1/2] platform/x86/amd/pmf: Fix use-after-free in amd_pmf_get_npu_data()
Date: Mon, 30 Nov 2026 15:49:57 +0530
Message-ID: <20261130101958.3655850-2-Shyam-sundar.S-k@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101958.3655850-1-Shyam-sundar.S-k@amd.com>
References: <20261130101958.3655850-1-Shyam-sundar.S-k@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002320:EE_|CH3PR12MB502017:EE_
X-MS-Office365-Filtering-Correlation-Id: e206ecb2-9acd-47f5-c22f-08df4ecb938f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102130727099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	6Co/00jXAd+gz/19HA7i/VqjPu8m21SHavVQWSx/t7fO403QF23EEckk1PQIfPQLKJl3h1ywr/m6b4RtvO/KswlzNkL/9gxjyQaANCulydorIb4NI+hf3tEkFlbtbVTOgdVvPg8d2cTKcuCkw5WVssDqWtSsA3Q0CZbVos0rDtREQHotG2BT4kiSbbnKN/FcZh0rWyw6f3ri+IGShXfvWoNdiEwJzpWwyTxTP7TclvvlTOsw7cub+TMDJcIgVZ++E3lubu+doYRqKnl6GToFnKIhnGNDrG8z1BJgOySxVlG74g27evVoJaG4s+rjozyBEED4BPPN2BRgXvtDS9vDYJUY2E1OGWrjxxWDo5KV19wH2LF7j/jfW2p1kc+9N6a6hd89XDQWU7oh4OvZGEvPaOaHeDTWP+HO3YPoOdLQh7BfcYTpLElVSlc4WRDjZLipn3yYjepRIsfbA4PeZNUEYq6VrZ0Qa5ZdtCYlO89SWN6m3pfWeNXZLjKSUh/m5l0H+37pkgmNC+nRp4/SFetsrOR4SI+OvcILRzPwJe1SESrphE1cJHXVcysjjDW9BpVGe+fDFJqXQgLHANJ42V0zIJDYUbROtfP+8PpTym1IQGf+nlFdcyocpTsSjw/wtZz3bvAr9CaaMvTNqMzExj+CgQlyBLkLWW2IzqLL7tPec3oB8DQxu2Cjj4+eZ/4ez8tDbFfcTLv7t1LmNLNciBsuZw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102130727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8tJXRZw3MVAa2qDotNvGfADXdL/CdOCDMmTp8frPUYtNXEh5+ZITHHE1i6LWuuhEwt8Q5B4oO8NFQiU3CPZ+pHe52oGGdcJXQbbGk85kfvt3nR/e4wExj5owP54VuiPq8dh75QlRTznrIeb6CA5/FumxhWfvCJ8h6Yflp1y3BCDG4Y6XTO6kcF9chhxk82l9LyWGg2fmg+/ZhfKQYd7B1liPyC6jm/0XgyXWQpj/HhBTMuLk+J03eOIquYgQwDyWt7NCsS34feebdP+P4Cjwu6nt8n5pFZANYSsuHKkqtaoF6QM3vjpuiahOB2so1yBWKPdV8mtABDLtX6z7NrScdyarWt/AmWvlNQeJmUqsWSspkrho6F+p2x6gCzLSOdpqzx0VzNdyUNDGqFR/FRBcPsgKOw0sYUSG3JaAhfJEW74nVVGjF1e+kJ2fq6KcxMqF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:20:36.9636
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e206ecb2-9acd-47f5-c22f-08df4ecb938f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002320.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB502017

amd_pmf_get_npu_data() is exported to the amdxdna driver and reads the
metrics table through the global pmf_device. amd_pmf_remove() never
clears pmf_device, so a call that races with unbind, or comes after it,
uses the freed struct amd_pmf_dev.

Protect pmf_device with a mutex. Hold it in amd_pmf_get_npu_data() while
the device is in use, and clear pmf_device under the same lock in
amd_pmf_remove() before the device is freed.

Fixes: 118222e20d16 ("platform/x86/amd/pmf: Introduce new interface to export NPU metrics")
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/core.c    | 3 +++
 drivers/platform/x86/amd/pmf/metrics.c | 6 ++++++
 2 files changed, 9 insertions(+)

diff --git a/drivers/platform/x86/amd/pmf/core.c b/drivers/platform/x86/amd/pmf/core.c
index 926de4de2cdb..8413b4a2cafd 100644
--- a/drivers/platform/x86/amd/pmf/core.c
+++ b/drivers/platform/x86/amd/pmf/core.c
@@ -548,6 +548,9 @@ static void amd_pmf_remove(struct platform_device *pdev)
 {
 	struct amd_pmf_dev *dev = platform_get_drvdata(pdev);
 
+	/* Clear the global pointer before @dev is freed */
+	amd_pmf_set_device(NULL);
+
 	amd_pmf_cdev_unregister();
 	amd_pmf_deinit_features(dev);
 	if (is_apmf_func_supported(dev, APMF_FUNC_SBIOS_HEARTBEAT_V2))
diff --git a/drivers/platform/x86/amd/pmf/metrics.c b/drivers/platform/x86/amd/pmf/metrics.c
index 5c0e368ec8df..20eac0457711 100644
--- a/drivers/platform/x86/amd/pmf/metrics.c
+++ b/drivers/platform/x86/amd/pmf/metrics.c
@@ -19,6 +19,7 @@
 #include <linux/limits.h>
 #include <linux/math64.h>
 #include <linux/minmax.h>
+#include <linux/mutex.h>
 #include <linux/string.h>
 #include <linux/units.h>
 #include <linux/wordpart.h>
@@ -27,6 +28,7 @@
 #include "pmf.h"
 
 static struct device *pmf_device;
+static DEFINE_MUTEX(pmf_device_lock);
 
 static u16 amd_pmf_q10_acc_to_mW(u64 avg_acc)
 {
@@ -198,6 +200,7 @@ int amd_pmf_init_metrics_table(struct amd_pmf_dev *dev)
 
 void amd_pmf_set_device(struct device *p_device)
 {
+	guard(mutex)(&pmf_device_lock);
 	pmf_device = p_device;
 }
 
@@ -318,6 +321,9 @@ int amd_pmf_get_npu_data(struct amd_pmf_npu_metrics *info)
 	if (!info)
 		return -EINVAL;
 
+	/* Serialize against amd_pmf_remove() clearing pmf_device */
+	guard(mutex)(&pmf_device_lock);
+
 	if (!pmf_device)
 		return -ENODEV;
 
-- 
2.34.1

