Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025209;
	b=aHsNEo3dBTY/XGKlbYfELHFRd05MX+Id4aua3icmA/dJDGNzqg2O93C8FsQF0Xpro1H1
	 aLyxaIE88bL8D07H4u5Q54yHFOdly1YLqPu4ZLV/VcGvHxmmO/RqZJvA7Lyta9bwd8yGf
	 djp8r52elMar5z55EZEcGRgd4ohEDk20GVMTG1x+q0WCCO6EZ9KhgMGT/Mrm1QLYhtJmr
	 ZjhHYZnpgfqzD/Cy2Xw7o/Zaxc96SAxsyci2upYHrC/nXtvRNJWk2Z14Fx1rYpFBYItY3
	 cVc5bgfPuWzTmfxlETAUaWr209g3AjgOxHxswe6c2+Xs7nrvnnvyKJlklm9EzvXKsvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025209;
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
	bh=IqqI7TQI6Tjh6es6NgHvCgDvJvkbY5Rji5ulvTNed4w=;
	b=2sqOiTH2RRxIGlxBTzmJTW2qFEPWJxMRAA/rGb4r0VoIDUGaMgr9GJhma2+rZjWr1Rre
	 L6JfmNw1opA1OXw7WC4WLmpRWA6+L1MPkiiNwhu9xLnZP2qBaDc8ENADoerIQqDpHb6ND
	 OGUFpxtYBMGjlhCvvD/pEfijRbX5wlp5xw3zGSP1ZmplZ2lzbiewgaYUagiGVZHRHGK2O
	 6q2Bhkf2p7XsyWZW93I88mQRXZ3VxKY/FOZpodq3pSGCKF9Agt+b7iRaveAknawGbDQH3
	 FUaAEkDmIVDT5Bq0DteNSyuKZn5JgwJt+T7iBoV7XuSiSWgxoLurpDeAAPbsp/gunsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OPVR66xD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.1
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010001.outbound.protection.outlook.com [52.101.201.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1324F606A320
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1324F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OPVR66xD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rNWi5Al/w7b1J+TrhT0DkG7mcdJZFBNLtatsdo2bDf5Cbh4Ti0tJwG1ySADyaXa1k84PWfDI5l1mSd/il5fg0AeB2XpnolIz10xeWLlP730hpdyYvW8Lj6YeBbr2okotuS8GrvctIdillVUjecUdRhar59MCoY48Pxq4OpSCWc8uWO0lmS1yQCwuKfV23Y8/Q+mXpwxQXC0SYiZwedTKITRBg//E0g4bfQEFbiz7rYmCRpJH4glF/l00NYfNKG8AIIu6nJGkzBhTpUQdXxW6pIssOF9es6isKzX7tLGdjCa1HHxISqWfHJqt+c/OSABbgmjzN4OSmFGn26ACIEPMaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IqqI7TQI6Tjh6es6NgHvCgDvJvkbY5Rji5ulvTNed4w=;
 b=pi02TvC0/Bpl+tQAPiYzwERMdyH3g/T37BRS4DVxXunXxvOakKcclvd7QVL4/ffuHsrh2yW3BJfP34MaXA9WUhreNki735zzagqlARn56KU3LP4MHOgNqI9+PGrha19ARWC9rQN/BvC4XxkaTbg7AUJtho7a00v/O8ESYl3/G0L5H7sZj2QIJaR9YGF3rgmqwwMiINMmVhiDvB/Fnzr7Uq/Bd4PDQAYXL4Y7ACdCxS7tZZnkLQ9EFHZ0Jmfj827cj5OzONrwMrkL1jGjDKxmazWQ64vxLqQm5wgqKnI0ZaIh8wG/iUHyKDNL5bqawCMRVt2THltlwSfZo4QSqoQRJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IqqI7TQI6Tjh6es6NgHvCgDvJvkbY5Rji5ulvTNed4w=;
 b=OPVR66xDowUSPLdR+ipyhKjzWyMbKgUl+0Do4UUJnibMfrBHAxhz2MTlGyb95UEHrnaTiSmkAPoYxcuX7an15DaBDsu5zvdkV2KsmZe5ANsMxqRoGGU2jThjLJNi1ld8dzKlmUr4Q6Qe8biCx1Gys+WG9p3uYAymMUr9i9mSrPM=
Received: from PH0PR07CA0023.namprd07.prod.outlook.com (2603:10b6:510:5::28)
 by CY8PR12MB7123.namprd12.prod.outlook.com (2603:10b6:930:60::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 07:53:26 +0000
Received: from PH4PEPF0000B60F.namprd21.prod.outlook.com
 (2603:10b6:510:5:cafe::a6) by PH0PR07CA0023.outlook.office365.com
 (2603:10b6:510:5::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 07:53:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60F.mail.protection.outlook.com (10.167.243.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 30 Nov 2026 07:53:25 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:53:21 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v5 09/12] platform/x86/amd/pmf: Remap metrics table on resume for 1AH_M80H
Date: Mon, 30 Nov 2026 13:22:22 +0530
Message-ID: <20261130075225.3173698-10-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60F:EE_|CY8PR12MB7123:EE_
X-MS-Office365-Filtering-Correlation-Id: 631fd9ad-71d0-42f9-b51e-08df4eb703b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|10067099003|56012099006|261026121527099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	vwY5GOWm7lEcTFFuT/OUWedzNxRDf6EneRSjAD0x5jis5bJ0+8heQjBr7RRSGloWIVfkfMwhtSZyGLSmGG+f6FOKwb1ScyPLlDtM4qf1V3pIoDEDg8NflupFdcHXZHJvy6jBfS4TMdvvlWCPXQD6hm2K5a0IyAUCb4YQDPht7WoOldJOLq1gYbWCMEcgiAcakCKSLJg3sKUmrRFoh8gBGLfiU0khMTPJtUFboSDrCPRjLi3gJVIu6N+PVZW0DvylMc6vcWLMNEKFYeXlPjPN+HcmVS4jlTYWJr+K2SA5huWFijWmHn6/MwrkZnFwsuIKe/Exd/XoeLH9YeJh7JNZmlo74SdVQ+TdNsgVEBhef0TzALSLGNixDVwFswB0H/FJG1qKRCDzMPUIEUh/K6Y3lB1w7eEASInzuJY9MvSscqnLktz4eCspJMMxhX3rBw8QcwpCHeXgaJqYnrAjTJ1O0Q6DhzSDPTBA5G0n/OmptQ8fPJ5UD6HfrZB6plictGZC5JZ9FlbIo6HGSOg+jpC8JG5k9Z+onXW4QqDNFy/UcnWVUr+lV4fFXsnbRsssqSnbrI87cYFeswkZhsBFm3B2/274tV9lU8hAW1ZxkTmA2VT/DvePl32BLylq4y0MQiEDX48hzjuSAKkfSQh4Dk35GGYvJg4MYoWRp9vAi114bX6sZd3V76rLvhhG7Dt+KghBcMYdFenGRIaBlSXcpUpM5A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Cj/+ExUYjMs0CZIZzJ5lHVXf7VBRyxMk5Ql3ramK7ZuLzMSMCkwMntsuHAq4Oa2CgKv8T95q6dD4bpP93AX+2oZgMADvCUyt0D5ESgwTU2uUHIfaUUf1ViOFeOQfoBbGGBBfXxB9dG8ZgS7dDO3oYlwOhYvaiOLXkZTvlH0TvjegRAQgzD8aeRA4o0Mq0EISU6OHqu3pR23s5kuxjtteXkgw0VnZI34pTARQ+Wy/GSST317S8XA+ZzP0fbK/pBZOMnQTJgg9WdFbXHeezjVEQ1Gny5YlBDbX66Ejn3d/xUiGLoDI1+IWlHpmy2e25/p8seOahWNbqzxwyrqSJwBoynmuvTe8f6SmTp9bxJQ4RGYtlfjnh6qVEZk+cPwfMo53CKA8/s3j7FILwhfkq/Xg0nI6pZhoI3aDLUseKZZVrZ5Ib5RUkfecstXxx1nKahbB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:53:25.7242
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 631fd9ad-71d0-42f9-b51e-08df4eb703b9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7123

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

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/core.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/platform/x86/amd/pmf/core.c b/drivers/platform/x86/amd/pmf/core.c
index 55c893552050..26ce4132b809 100644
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

