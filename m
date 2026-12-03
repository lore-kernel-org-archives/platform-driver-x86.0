Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796273959;
	b=skiyxytnUiDhsJhVVCcNdg1OfcKdj/Hq9VOrZBLROnFybdowjJhh2HIO9vpZEeY6TCxJ
	 0HyOQxLsHnObqkoMu2ceo7ibm/nCS3xy97a7YrThrF1njzvn4RdK++weAkoRIQZDSpkMG
	 ZB3jpRuOAe3kRkU19HXJVGoJvIhxyN/BtubZb2NmQXAysw3kO2rb3G01KNC0bv8Hga8nl
	 ua+1kTLe5CbYSEV1jyHl2+iliaiY3qgud5dXjzEMv7iO2vpjMXyIA7HFjvaX5bEl5GiYA
	 LWFAtXktBfoJb3yNpczS5gxSV029b3r00+nETKsUEaAo0fcUgTzAwjHuMU4xcHQk5ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273959;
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
	bh=relcXNrCZKMLzGgD0Qjzv0kqSAwtLy8Xj8g3D4hMJx0=;
	b=PY64llc+3oGLGzwFIx/3KGZ2YxdGTZZpchKNru0fG56sq1JDnBVeWYerQ1BwMVcwq2rq
	 ZLIjbpGKjIs87DXicuUzVgH/qHzCUreNHJFJnEBFNM0bp4ISH8GFRwEAhyGbZEUSvLMjp
	 TEAf7f9Pj/yIlybp0eMt8/WoVslcl9DBj5h9HP4plEjB4A9FafA4daZzXk+1FUVZKYMGJ
	 oYr26+6MlcBTKWwqEJptzK8hHnexM2gUSE8K3/nTFZ+sklIu8piyap/uY5h68y9DCl0f0
	 wxBp5dal9A/xq4UI2C69SAygBmTe2OH/+oiKH2RPg/3z477ujCNHR4x7Q4kgOzaoeEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AFAU3j5B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.47
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011047.outbound.protection.outlook.com [52.101.57.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119CE606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 04:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AFAU3j5B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ISXhGg0X4Xe6Mda/ORbe8JIpRVBjH9pkrYxDGgZsmBQGkcrXTJPAJfH3rwY5YGO7vIYku8FR3EXK1BQpB9kQz/Y7XDgRR28LsHDhBWkVQ48PCLvW6CdXMq7u3y81PGAyLrqdUOzMSzbmXY/18ugLtlHkhuu7xwVj7suRBPQrS1kMGVKaR8AKuzc5PegPF18qOzNFYeWVT1ToJyQxHIEB+Zf75mUTwalTM9f+4A8msnb36JCsMc+qSb4LSGiCtltGwv2MkpmlrvejEvlJcNUem2Tw+vkIFQQTQQMM8pxux/O+A6Gjqvwr8KlFngFRSPR69HIG4M5W+8MGLXMn9qDm8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=relcXNrCZKMLzGgD0Qjzv0kqSAwtLy8Xj8g3D4hMJx0=;
 b=Lanvd5znCoqfjNwgSDFjWzQ4dcC0Xu385FNwRgIov6pCIcO1jiHbauYCpHvbPYN9Bbd/4+Ur++kioTQsQM8K1/1QCirhmYM7+XMAuoHSSe2RjWRUlOO+5p/b8mqF8XahEWwbKZmvVVQxBfskym4IwYJptE0Di1uawj+aR1k0wnnbU1SH0AE23mNrsOLXxuNzbIxGfr9KYfPaVAIzpqL6Ys8Z9Br07vxNs7Brizm0dPrCrajNdBbhPvgFMaHod0btv4CQLnj4AqYMJLARyBYlnVdNRKdrWkE1to0YOb4FVYQoE+WgpJJGBgtkOmZbhAG57ZYlSXaGYCMh6eaNu7nBMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=relcXNrCZKMLzGgD0Qjzv0kqSAwtLy8Xj8g3D4hMJx0=;
 b=AFAU3j5BBqdqZodI9zWyj8XxwXIpyZ7h2cS0hZZU9E1LKY9ZMthuVST3dYbgYiZcBBwi0ogFKrxORTvFLchlAeXP1/vvB/uhqnUpk2az7f5Gos9x+59PgpnmoFxNrtjMYgQvfRWdaphyMsotu9TdWjSfZcc9EN4Rn6MbB9acSAo=
Received: from DM6PR12CA0035.namprd12.prod.outlook.com (2603:10b6:5:1c0::43)
 by SJ0PR12MB6759.namprd12.prod.outlook.com (2603:10b6:a03:44b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 04:59:15 +0000
Received: from CY7PEPF000000F7.namprd05.prod.outlook.com
 (2603:10b6:5:1c0:cafe::a1) by DM6PR12CA0035.outlook.office365.com
 (2603:10b6:5:1c0::43) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 04:59:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F7.mail.protection.outlook.com (10.167.247.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 04:59:14 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 22:59:11 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v6 09/13] platform/x86/amd/pmf: Remap metrics table on resume for 1AH_M80H
Date: Thu, 3 Dec 2026 10:28:31 +0530
Message-ID: <20261203045835.2332883-10-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F7:EE_|SJ0PR12MB6759:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b84473c-3966-4e1d-8e1c-08df50fa2d96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|261102123227099003|56012099006|261021123027099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	tmTq51+Afme1kiMOm/HGZ3WfvVoJpM0kcHlvDEKr3exgTdPS/xDUFUMZq5GFSSYdKfdpEDL2Fva9nDGOl2xX8q4rpFxcYzl3+OnjrPOraRDYkN7w37lGKfMDWY2YR4fIr3fINhNlAEp1214Kl35lYwaZf4lLcz63pkhXFZ2X48RdrrXyAMzU6/S0QOkk3JeQTIKz29O/8tEsVpw4RO9ItNXP4iJ65dfPmJpnxhFXt4SjBJlaxxqVxwC7v5z+ripXf8DpxRlZCx8rjCNnue8D21K3QSVERfz+82L3+B0xO9Dbq67bS6iEE6n31c49r4hnefo8csrRJ3j9HrxA57SSrx0um+EnVcyBCTeOnoTfo1aWltXTEpNHtOMsY4TNXxDNJ9IABHzx99/xKb/tgD2uylnKB0zNERsxbHUajzEvje+S2QvhX5Dhl9Wj7Mn0CTCEGPfyemvF5JlQKYDL51gRBJwS2/CqKxYJJiZ/rbtjuqovlBdU547yif5IoGfgvYSFnEAZwoLCnl3SQNUkkywPrh2HaNVbNtT9wh4H0JHisMJbMXs6q3C69J42YD6SSqbjY4YmxIekwvxl5Q5rLiP+opvM3xXlbkhWajCJJ5RHO2JiSDByUMfDof6o9fkdBd/A5sSzlKoZRG9kQchsIjlLNGi5MTDmC9Pj6+z+kgfu5p6CdPUO4BrRQnFN8Itkg0TJPSRrTA2yH++lNs/JRg6itg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bS49XBWEXCoBQeMolHbYTLvRNqTq7Za5pyDUqGimMvk9Z7R1mlC+EHy/qohnuQG6sfijiCTmigvMaLlRMihEB1ZPjeKrKT1CvQ7ndrsBQCAQ5OIZi96B88jLP6BlNdz0aotP+VZQPIJtvfzI1OpnQGoHbKE3M7KdXevKNbyDcEPSTPeDk7w96G5pXB/cylN1aOy1qEjW+MD0l1jP5rZGrKdRuUAKONfFhEArKxGTtoI63VV0qqqjjGGeKClrczQtK5SGPbzw1v9BQv+eKC1XlQvFk7hZInbiDhBE8C7QdWxrVyNI4rgy9nyyLzwoz1d76v4mYjzSjyAXpkr4LXI0/DVoo6MziPDQL2bQ9bwXOiIbDEcmeIPci2DIIsPRfpFYtqSnzkb6RmGu05FukQU2KiI74+Jr4wMokw5J6C9v9SU8bUygPH/WCNA5wux7TiA4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:59:14.5901
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b84473c-3966-4e1d-8e1c-08df50fa2d96
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6759

On 1AH_M80H the metrics table address is provided by PMFW, and PMFW may
place the table at a different address after a suspend/resume or
hibernate cycle. Reading through the old mapping then returns wrong
accumulator values, which end up as wrong inputs to the TA and the NPU
metrics interface.

Add amd_pmf_remap_metrics_table() and call it from the resume and
restore handlers. It gets the table address from PMFW again and maps
it under metrics_mutex. The previous samples of Smart PC and NPU
metrics are dropped, so that the first sample after resume starts a
new baseline.

A failure to get the new address is logged and does not fail the
resume, so that Smart PC keeps running with the other inputs.

Fixes: 641b41a7a125 ("platform/x86/amd/pmf: Add 1AH_M80H metrics table and NPU metrics support")
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/core.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/platform/x86/amd/pmf/core.c b/drivers/platform/x86/amd/pmf/core.c
index 9b1eebf2b8c7..b9570eba88d1 100644
--- a/drivers/platform/x86/amd/pmf/core.c
+++ b/drivers/platform/x86/amd/pmf/core.c
@@ -12,6 +12,7 @@
 #include <linux/cleanup.h>
 #include <linux/debugfs.h>
 #include <linux/dev_printk.h>
+#include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -277,6 +278,25 @@ static int amd_pmf_reinit_ta(struct amd_pmf_dev *pdev)
 	return 0;
 }
 
+static void amd_pmf_remap_metrics_table(struct amd_pmf_dev *pdev)
+{
+	if (!amd_pmf_supports_accumulator_metrics(pdev))
+		return;
+
+	guard(mutex)(&pdev->metrics_mutex);
+
+	if (pdev->metrics_table_virt) {
+		devm_iounmap(pdev->dev, pdev->metrics_table_virt);
+		pdev->metrics_table_virt = NULL;
+	}
+
+	pdev->smartpc_metrics_have_prev = false;
+	pdev->npu_metrics_have_prev = false;
+
+	/* On failure, metrics stay unavailable until the next resume */
+	amd_pmf_get_tbl_dram_addr(pdev);
+}
+
 static int amd_pmf_restore_handler(struct device *dev)
 {
 	struct amd_pmf_dev *pdev = dev_get_drvdata(dev);
@@ -288,6 +308,8 @@ static int amd_pmf_restore_handler(struct device *dev)
 			return ret;
 	}
 
+	amd_pmf_remap_metrics_table(pdev);
+
 	if (pdev->smart_pc_enabled)
 		amd_pmf_reinit_ta(pdev);
 
@@ -336,6 +358,8 @@ static int amd_pmf_resume_handler(struct device *dev)
 	if (is_apmf_func_supported(pdev, APMF_FUNC_SBIOS_HEARTBEAT_V2))
 		amd_pmf_notify_sbios_heartbeat_event_v2(pdev, ON_RESUME);
 
+	amd_pmf_remap_metrics_table(pdev);
+
 	if (pdev->smart_pc_enabled)
 		schedule_delayed_work(&pdev->pb_work, msecs_to_jiffies(2000));
 
-- 
2.34.1

