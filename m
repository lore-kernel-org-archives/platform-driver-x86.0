Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796273947;
	b=iNEi7nIWcUW3kJuxG1hzvp0G7xiNY+aCgjjkuGkE+fCQJSkPLSeaAaV6FxNN0dxNrteA
	 Ny6CCIoGv0st5jvPSmplG/H+Zi8GfW5Ig2x7ty8H55/BLOUfLVjdiNTDExczjzEgvhsaS
	 FMnpEnl3+0xkad8ispXxlKT4yuqw+5HYAbEjmok+GHwSBGqB5by8Zx8i4AXTAmMMVHF/r
	 J5qoZRz+vG10k82Y6aJHGYD969bpnDG0Vs3C2RmHdnxU+p5WnAF7ti48M054VBwEfojX6
	 mibGn9/ikjGWSoTaqF9HtkthkIo7lrGHXiPbbWlnUTnJx23EM4H66XN9OQVP9Bmc5zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273947;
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
	bh=oBSeQYZO7NzhivcdvsL8hTnfYbMVrlS7p3d74lqM+W8=;
	b=SFVbO0emuOovHR4k6JWSJfCPVwYlUi+mfOz3DwKp0vnVowrFrNfrzSo0YTeVDqtRItY1
	 DsOiUNzA2CoZ5wBV5TkWakerlPkJyoua3Qatoklk7LvLhXqgXi74V120kjgctc7J59fDJ
	 DrBws609LF85kkUdUQq3UY2kqqScQMeWz4eJKFU8gDyBSa+qHsNjXkesdp2LyoyL40GjF
	 4RKlY1T+OSANYZUeBiNjk2TG7DwtgYRpZOoSOHGGpnQ4Y/OIQ+tAk4y9K99T5aqO4cNlt
	 5rge0POrMYjyVkwx5muiFY5GLwOC2qhBQ7TDiXoeRcd2VquusVXdm+DY+H8r3NHC/ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1FvcZ6sw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.50
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010050.outbound.protection.outlook.com [52.101.85.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497DF606A32C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 04:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497DF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1FvcZ6sw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s8PROC8ZLfuuZq3BMniCdQavPbOnAy3HhSAiVOjitlkKFZVJHCoPl5sudfJuMMksChnkk+0ao+Q6AcTdoYXzxb+inAbBSWeEn6W5NwBDoCer6xLiFedOwB4Ki7lsQrMLdi+aoZqjArf5FBa0FNMfPwlQp3JiCTZ0RR+hJ0BxzedNS1uIxkaYMAckwoaM8GpmQcL5+jxVR7czww1DPd8nwx9D/dkJF8vyuNUisLMdAO4YEWidlh85KhZiORxcu4ZKqiIPOcKmqcqINdoj4n5TIzWa8rK7E1c7eWKYTCVWtqgs31SKwaBKrUdJGuy8BZSxhSQdyU+a0+27FBitxApvvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oBSeQYZO7NzhivcdvsL8hTnfYbMVrlS7p3d74lqM+W8=;
 b=W4Lps0BVr6uDV0oyRM862JJD9TZSItuCiQ0y3CKIXtEVmU0JdmrIEtNyD/uYHB4m01lI1lQux2pVZUGoyaUfK27sZ0PzIYTou6b8cV4/R8idb0qI7yxon06Sm/Lt3bRME/uSEENaRgUnhOkFLdSLhzfRfdI61Ik6gqE13m+0iHBsT2spRw6zFiPEUIsCdndRjk+y47Sd+HtRuwHcy+acMRFnMKZ76nnogNOqT3c80SUUelYu4p7MoBf4XG+1ElS6OTVKNOGkhCw9iGW0CtO77TZ1/X+7kvWas1p6LlVwFi6LNPYFB0yjLzBCesMks2uyLPchNMJrt7VmvTSIvB28Bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oBSeQYZO7NzhivcdvsL8hTnfYbMVrlS7p3d74lqM+W8=;
 b=1FvcZ6swfLH8yv8hu412ikroGt1FxyxtJER9QzoqOS/4IEngN1+AJbRtsPqHdT9wiJCo01fz3MlbU9KK3iCAIHULWC30gNArYN5U4VgvlD5h5ORNDb1WnxKfvlsSptBvyiLpPbOvpm1QMbtirrgcI/knJ/QNZak4rtProNFHWag=
Received: from DS7P220CA0109.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:25d::6) by
 FT1PR12MB475569.namprd12.prod.outlook.com (2603:10b6:170:33::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 04:58:57 +0000
Received: from CY7PEPF000000F2.namprd05.prod.outlook.com
 (2603:10b6:8:25d:cafe::70) by DS7P220CA0109.outlook.office365.com
 (2603:10b6:8:25d::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 04:58:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F2.mail.protection.outlook.com (10.167.247.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 04:58:57 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 22:58:54 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v6 02/13] platform/x86/amd/pmf: Skip legacy DRAM address commands on 1AH_M80H
Date: Thu, 3 Dec 2026 10:28:24 +0530
Message-ID: <20261203045835.2332883-3-Shyam-sundar.S-k@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203045835.2332883-1-Shyam-sundar.S-k@amd.com>
References: <20261203045835.2332883-1-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F2:EE_|FT1PR12MB475569:EE_
X-MS-Office365-Filtering-Correlation-Id: aad6a13f-5cfe-421a-42a7-08df50fa232f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|261009223027099003|3023799007|56012099006|10067099003|261021123027099003|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	iK5Aq9uTPMuF25nawDqQTBuUAnjVTGcUXDL9F3WKOQ63ANvoPN19uraYL7QDZ88Q7Yr1weuZWg3SSZaICXl+HhtlP4ge7JUHz1mdiS4ivCAQIHgPaUMFYSJ9chyBS/0KI9havJO6xXus+DegyxEowrbhid9hcbzIIzsOCtqzIKswZmNhEPFdbZEL8ipuDKTM2qaT0ntyMvMigvvYyntBHQ80hrw6ZLe9qcdZAsKc0XVhKfS5tuZH0I1igtP3Sw2I70UGiv786vVaOeboWffRsQPc620fNOKT2IBTIGnA/+uX2rSxQynG02vdK230PoJYg9DFxD3rMd7zMbsADg5Oa3Di0EPY+HcOihOU7B3gcUq9rppwubVIzmjkBIDXAPHppZXZvAbfiQbEb2osG39uhp9zcDJB1hwU33cpi4pp+ImY9VVOXlQhqCpvVVKo0OCXyEM1gf7Vzz0yjNA2Q4Jt6MiGCqsq1tSozrPt6xJ0Jty77jML8S/d6mvZG7vZghy4g9tDrofdD3v29zaCPUoTM/qIej+vQkdohXMRvukdiGAL7UialfGjCfKlzSuMVgrYY2t0lgTxgP3nqbKmRZF6PmhDNSFq4v5nNcSaYcwsZ3ldD7zkxqAv2HX5VZoaeab4JtfBUref4mCzUwuXj4H0jhGRJOawlo9WWv9jbrU2iOrPA4h+xFc3ekXyBPe4B7ktMRDEeliXXnIcZzPxNBjQ0w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(56012099006)(10067099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UY3lym9tgEXMbmzbEqTUHcsTE7xB6K8x/uUuawNzulJaly3ePjpFWo4MTkH55cNAPoCr0AkedhA6Ch6nkdbgJt/crXnza6W9PVIaKqqEMXd4V7a6s/bJ9hS7BieOD6c9kGauIa8INL+juPTFR/GozUN33lSo9W6XFo9nieCLsOIqWu/ogJTu3wn2er44NSpJHWRiMtHCcJFpvTQx20RkkHyW1gVD9OGoH9vTraYMXTXJGMQpVmLK0id8/9UnQMkZ+j5/MHcC6bASMNQ/S0lx+wUbxxRga1tM6mPdoz42atPMOImIRzmv8JBZBpyR6GMoe99GH+MSneliTWmW6Opuv5epW9q5YBkkTnHzeoH0NHAun2Q5rTaSTH/kdsHfU6FkDjLlDnbmRBIpYSEutmQnlVwPMev5sixE+usuYbOug1svSiEaofUhpM5JxtmMUvtO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:58:57.1363
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aad6a13f-5cfe-421a-42a7-08df50fa232f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB475569

1AH_M80H gets the metrics table address from PMFW through
GET_1AH_M80H_METRICS_TABLE_DRAM_ADDR and does not support the
SET_DRAM_ADDR_HIGH/LOW commands used by earlier platforms.

amd_pmf_set_dram_addr() is still called on this platform from the
Smart PC and auto mode/CnQF init paths. It logs an "Invalid CPU id"
error and sends the address of its local buffer to PMFW using message
IDs that mean something else on 1AH_M80H.

Do not send these commands on platforms that use accumulator based
metrics. The buffer is still allocated, as the existing metrics paths
use it. Add the 1AH_M80H case to the size switch, and move
amd_pmf_supports_accumulator_metrics() to pmf.h so that it can be used
from metrics.c.

Fixes: 641b41a7a125 ("platform/x86/amd/pmf: Add 1AH_M80H metrics table and NPU metrics support")
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/core.c    | 10 ----------
 drivers/platform/x86/amd/pmf/metrics.c |  7 +++++++
 drivers/platform/x86/amd/pmf/pmf.h     | 10 ++++++++++
 3 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/core.c b/drivers/platform/x86/amd/pmf/core.c
index 8413b4a2cafd..d0c245266e4b 100644
--- a/drivers/platform/x86/amd/pmf/core.c
+++ b/drivers/platform/x86/amd/pmf/core.c
@@ -68,16 +68,6 @@ static bool smart_pc_support = true;
 module_param(smart_pc_support, bool, 0444);
 MODULE_PARM_DESC(smart_pc_support, "Smart PC Support (default = true)");
 
-static bool amd_pmf_supports_accumulator_metrics(struct amd_pmf_dev *pdev)
-{
-	switch (pdev->cpu_id) {
-	case PCI_DEVICE_ID_AMD_1AH_M80H_ROOT:
-		return true;
-	default:
-		return false;
-	}
-}
-
 static int amd_pmf_pwr_src_notify_call(struct notifier_block *nb, unsigned long event, void *data)
 {
 	struct amd_pmf_dev *pmf = container_of(nb, struct amd_pmf_dev, pwr_src_notifier);
diff --git a/drivers/platform/x86/amd/pmf/metrics.c b/drivers/platform/x86/amd/pmf/metrics.c
index acf29cac8998..fde5238e733b 100644
--- a/drivers/platform/x86/amd/pmf/metrics.c
+++ b/drivers/platform/x86/amd/pmf/metrics.c
@@ -160,6 +160,9 @@ int amd_pmf_set_dram_addr(struct amd_pmf_dev *dev, bool alloc_buffer)
 		case PCI_DEVICE_ID_AMD_1AH_M60H_ROOT:
 			dev->mtable_size = sizeof(dev->m_table_v2);
 			break;
+		case PCI_DEVICE_ID_AMD_1AH_M80H_ROOT:
+			dev->mtable_size = sizeof(dev->mtable_v3);
+			break;
 		default:
 			dev_err(dev->dev, "Invalid CPU id: 0x%x\n", dev->cpu_id);
 		}
@@ -169,6 +172,10 @@ int amd_pmf_set_dram_addr(struct amd_pmf_dev *dev, bool alloc_buffer)
 			return -ENOMEM;
 	}
 
+	/* Accumulator based platforms get the table address from PMFW instead */
+	if (amd_pmf_supports_accumulator_metrics(dev))
+		return 0;
+
 	phys_addr = virt_to_phys(dev->buf);
 	hi = upper_32_bits(phys_addr);
 	low = lower_32_bits(phys_addr);
diff --git a/drivers/platform/x86/amd/pmf/pmf.h b/drivers/platform/x86/amd/pmf/pmf.h
index 9f64ab833c08..b29c5192d878 100644
--- a/drivers/platform/x86/amd/pmf/pmf.h
+++ b/drivers/platform/x86/amd/pmf/pmf.h
@@ -1105,6 +1105,16 @@ static inline int amd_pmf_get_power_source(void)
 		return POWER_SOURCE_DC;
 }
 
+static inline bool amd_pmf_supports_accumulator_metrics(struct amd_pmf_dev *pdev)
+{
+	switch (pdev->cpu_id) {
+	case PCI_DEVICE_ID_AMD_1AH_M80H_ROOT:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /**
  * fixp_q88_fromint: Convert integer to Q8.8
  * @val: input value
-- 
2.34.1

