Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025203;
	b=PC3ckDJ7smATdW8gAlwC/VYJYD6PuzYD5+V4C1bqRQ8KtWaZtayFdKFvsbT5E6+sca38
	 j6fNxyImxbplPGKCO4zkB0FhS24no4QkD+hMELR+cf5cN1bME8BBNIVcFEkxlFm/oO/aX
	 GKUTbNw51CLRN+wqz+15r3QzPhEebvaAmU8Ob/8xoQTKoTJh2fIWR14AS0fRAK1Zx/gOV
	 3ejow1cS+//uYVcdIgQjSVsbQ137U/cKxszD1Og9+qI1judE/PopCkDnvL4vn/Mvb/f47
	 sGT7gft6YDSAyN0pZGd7Gt+TFYX7RJ5gAaCyDsKp+YIYB/o6ZJ1LWeDEq2TpsnhO1Dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025203;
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
	bh=vJwA6F1UqbY3pVxvxrhjUs3+Q14ZvRBfiWBEKlxN/vg=;
	b=KVh/FIDq4kHlOTBtkPmiiqD8TcVeuPxtNr4EnMQp7dj6OxSRdTabFVWO3sorjO4Kly5N
	 ijg3DJl+FfYEwKVMA8nt6g2UgrtKVnuAgmgY1T1S5vf+th5/TlIrK6F2PXXfXbLzQ/lMO
	 ZQcQkWQEGYE2BtFZiIFTKRwPPG5eMsSIH/qsG/jYtLjjoCWf86VKifrNmDVss21aOBJkB
	 Z/Cf4kdRbiDXBx+gnjAWsuCTmiZJRVNDLFW6czwGlQEVjqTqfVk++2kLffUMfzmMms/vX
	 Iq90V8cOYBqbOCs4mLqWJ9/SElCMevI9CD2A16BOLilBvBLZ+b+Wd0j7jdB8pgpVD4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2js8l0n0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.17
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010017.outbound.protection.outlook.com [52.101.61.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF59606A330
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF59606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2js8l0n0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oudQB0W7pCB8shdK2KkfH+ROkwcFo2MByQ15ZQTBmxoT6oN+DItFUqd45RPwia/KOXtN/cVXBc5XmdDS5sCfkMvOrUQxP4dFK7znyiSYJ48zSJ3rCzHK/G91lyaBtmSQ+1PMMEJkMHLN84lFBgoVwcuVW6v04H21XXVq/nTXTq8clfzZpuABr+XSkhlv7Mdt2yzfgyrwYgc6A6VuQBhIgKwbCJehfmF51e1IIsbTXiGmVoIOlBJAGLYBFaTgn+gA7v6wyjqcz6d05/Lh62OE8YJcLhsFS8yphcnPgoH/yJO3AVn5oXsywNruCfqKJ/FFfb2VjlRFEy/VlcroKYCD5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vJwA6F1UqbY3pVxvxrhjUs3+Q14ZvRBfiWBEKlxN/vg=;
 b=fcoLMduuR2sG7u2mnwModwLPqS50T1DJLzoS8zUGxwazkoVDvR5ij5V1qiGFWjDrbqJyz6T6FHanP1kvQr9sixnaoF1bcOPBbD4An5qSVpEKyC30bwvgUZp4yo965+kkgFQggFVbcBMTXs3LB6O26/yMoBcYNYCVJ396TKkdJNFPsiSCG897/RIfDOIbz4yraTdbFz23OW7O5faafYfJATnF7fFp/MnHjplg/jzzCjbCiF4LRati7j+ke1ccpI6Myroag/ViaR9Ar69WdUOhFhLQ1D7CT9wrEoF2Ljm8hRiQC0FAnffhzzqL6hd7M9PkM3kFjBDH+HbAYZQHmThR3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vJwA6F1UqbY3pVxvxrhjUs3+Q14ZvRBfiWBEKlxN/vg=;
 b=2js8l0n0VloP6qgoMoTbDwXOtJytyPCB0J7fqSwhcnv/KArCVtKu7nk4A31FJVh/n4sL/rWDYC+tjljfkYFY5+2P7yld9ADmgvRZfx0e07UvQklwTyxz+GXK723kW3aRq6DhoQbRjoE4AIpu1TL/mu+5tVUM3Gyj+2rMg/1g5kU=
Received: from PH8PR05CA0010.namprd05.prod.outlook.com (2603:10b6:510:2cc::15)
 by DM4PR12MB9735.namprd12.prod.outlook.com (2603:10b6:8:225::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:53:11 +0000
Received: from PH4PEPF0000B60D.namprd21.prod.outlook.com
 (2603:10b6:510:2cc:cafe::36) by PH8PR05CA0010.outlook.office365.com
 (2603:10b6:510:2cc::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 07:53:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60D.mail.protection.outlook.com (10.167.243.88) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 30 Nov 2026 07:53:10 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:53:04 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v5 02/12] platform/x86/amd/pmf: Skip legacy DRAM address commands on 1AH_M80H
Date: Mon, 30 Nov 2026 13:22:15 +0530
Message-ID: <20261130075225.3173698-3-Shyam-sundar.S-k@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130075225.3173698-1-Shyam-sundar.S-k@amd.com>
References: <20261130075225.3173698-1-Shyam-sundar.S-k@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60D:EE_|DM4PR12MB9735:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ad73700-2370-4b10-3234-08df4eb6fab1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	0ooFTGCLO4Em+8oDfipOPGpYyksywuYyb08oT8PHPtAc7CSb8WcRNK2EaWgLVCInDeUlMl+FQvrhBAamYZIQU72JMQNpR8wrdhn2LBvxKR4XAVFDorlSLTn70hu0vF2IUQU3UnbQI7EjiZfpp4LH5xtmcZ9/btdBewyiTh8oaralO2CXI7vtr8kTdOiYSdQACjw23BMO0vpWkQy+jaAsYWAG18D5ronj+Z59tidR3jWyf9NcfsvWJtocsQKVlVlyPQxysuXMVQ34msaXIP/NqOV86ROAsHZFTd0o9V1Qnr7pLK2+PoUhyunwkWczhWW4Gmy+J55EHX0XcBK4AOm5tuCzFw/r/itwP13Nisb7I5CdGzpCMOyEQ+6QSdA/wQlgJ1GUuHITgNW332m4EicvxGM4DMNuzFTvdw0AHg3Ft3OydDXbSjR7rfh+5ckAs4Ig/fLUtSqAs7/xOdXJLZi8BBcHE/8Ywx+1ezUFUFZIM9/WAfQjT7UEpQzXkXvU9IPIisQmLqLhzNejD/TDEO3QXegSOQGewlPW9RVE+YtkL230ojP1GDzHh+AE7SmkIEFPHWNPdt8Hamh3191fu65+Cy0+ow/fxWB+NpfV6Ph2fozK+eDKw/pzsb9+UyD+apBtTRgAfMi86Fri9QU/1IDENq8f+SQLkrpsMKIi3Or9r+gX0AFum46n5owy4WiwE6awC5C6256N6u+TShW3RTqO1w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WW+wx5mnKC9YC3+zS0afvIF2M6qG9/7KXkw8m1M4tDGSoU8hS7ztSqbyWjxERrYI1JUWHy2P9Zv7KdpXhNnvAV1+Anv8k0BKYaAg+2vDv9CYo8InuF2Sl7W4vSuMWqlkt17w5GWJMzqWae7wHeqeCB2Dw0fwcec7d9dxS7aeXkvvuNFc/uZZ/niLKwTflpKuvNSuhE4DmAEQYj6BwuJ/xvBN66zwPLQcEGZINRWuV3L0UdHQGTGnQlwa85iPyITkuIcrXzWmHylUBfeA03FZ+Lu71jW+jqxhA6OwrKeOZNP0xHTYGM8kRDGQTVAeIiya+1fq2JefGVoLHK6BkcviFzZmqg+WNquDXXgfg8DMvyra2hLd076fdh2a02jQd/laNsbuCclJs7tc7dIOomCew1W1LmYHJMYYfcB74lyL+KgmwowWUHGk8lC/z3oCZSAF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:53:10.5669
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ad73700-2370-4b10-3234-08df4eb6fab1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB9735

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
index 926de4de2cdb..19b75609f554 100644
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
index 43064d8e1eef..a620272b6d67 100644
--- a/drivers/platform/x86/amd/pmf/metrics.c
+++ b/drivers/platform/x86/amd/pmf/metrics.c
@@ -158,6 +158,9 @@ int amd_pmf_set_dram_addr(struct amd_pmf_dev *dev, bool alloc_buffer)
 		case PCI_DEVICE_ID_AMD_1AH_M60H_ROOT:
 			dev->mtable_size = sizeof(dev->m_table_v2);
 			break;
+		case PCI_DEVICE_ID_AMD_1AH_M80H_ROOT:
+			dev->mtable_size = sizeof(dev->mtable_v3);
+			break;
 		default:
 			dev_err(dev->dev, "Invalid CPU id: 0x%x\n", dev->cpu_id);
 		}
@@ -167,6 +170,10 @@ int amd_pmf_set_dram_addr(struct amd_pmf_dev *dev, bool alloc_buffer)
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

