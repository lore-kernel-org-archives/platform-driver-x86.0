Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796273950;
	b=Y8j/RStGsuhFEtMC4CwOy2tJadxUYy4UhpXqBZDNM0iT5BSB038ceJeSWx0Pb3bsLbuX
	 biFyRAycXAjewElcPiSB7Ne0zPlw9NwiaMo2WsPG+4Amz/js24En2gi48zBx56QyyTy+i
	 89cJsrSvFaUXKxS81sytDTb9AEw3wPUbSNfDiDa42wawaUjIHABF9kKUj+dTgvua2bKT/
	 ZBavrZcpO49PiXyr34dfoasm8Ow/L8BdXRnFVoo86Aai3zxGo0xCFpCvdLhyXcjtMBo14
	 xF2/nnzrCu1vVhwPw5v+9Ev33dZWTwVWzH+SpkseOVe8GFq8UjQBEhex9hemS0rSHSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273950;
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
	bh=GsTBDCRcOqfZUKhH3D+CjuLi/Ri3ySHkifqhpbNukfA=;
	b=bLoQVmnx6GfnnjUAKoEK5Z8QMnq3mNGlKaXPfHjYkXRtFTqWgByU3Qwe0ZHLpF6DQ7jZ
	 12/UrbhS/b390ne7r9f3eL72Bm0rNLDqK2kDJNigqurz1e1mTk2tbvemuA5suu1Rik3zf
	 8dlOBee4ODXCGm+FWsF/X/cUNtsLjkoWe4PW8xbvtV0xbIREmpi5/3x0HOx+q9kB4Mck0
	 5CCsxENOLCj9BYPc1WTmOZSde7gGN3yxjIr86L7r8oY9DTtDVVxE6QfHqZStF/qZtEfDi
	 8cyPUPY5Tbu2mt5Mk/+V0x1rab7cqkKfeea/abWKHOI6QspfwLrsnBaHvl54iKEeeAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dwPOdytA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.26
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010026.outbound.protection.outlook.com [52.101.193.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550F1606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 04:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dwPOdytA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dGDrEjymKXkwDPjqWW4P574rVgQZal18CDktiydS7Ro6loEzJRZFrlFiqLChJC3OaTMXZ38KP+10bM58spgtsGGVFofGVr9He50A2gFaSwE7exeq+Y2pdluEFSMFOhR760MTE+2NySe/KFtvfTffDfdXJptIqy6OO21eKaOrpnYE+KaTWuV/5iyX1w+XPpAL03fPcoMIp1lRHTL+Y0m35FlJtKhLhswj1zssK0lJN8hJ9VaNbfKz3MRCRJUYBFjNMHQv/soADmvbxpg+mwJta9q8aCAVeMBtHukYDL4qLgkNiOPUo1So+dHraCXf6y9YDl0Zrmo8PWQkhrM4NmvkXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GsTBDCRcOqfZUKhH3D+CjuLi/Ri3ySHkifqhpbNukfA=;
 b=GehRpzsERZET5LMwDwtnyQ6/AfMatp6dt16YZfkFPc2sqxxCbcbfkCpVIa0fiEdgiVK2D09e9V1eEzjTof84pPKr+RrEk9KPqygoIAUGI8Q6DLgH5CNfZFBn5yvDvyWKYUr5VAcAOgzGbeuNOnw20NxYp/LOiE/J/yz1+XiyFMopx+UIGSmTPCzqAaxTDEizQL8lZfv7q0GsWSk1Csc7MOWV51HZ6oDAFFT1Lr94YaU2qmG1C7gj4VO8NFjaCMFsjWnoLaYQNRnzoBceF2xZly8wflaZjzPbZJSFVXSgdqyM2F/cpiil2BGPIN0mRkAPkW9FZOZCBYuMbpxRH+S4Yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GsTBDCRcOqfZUKhH3D+CjuLi/Ri3ySHkifqhpbNukfA=;
 b=dwPOdytAji5vQO2dx49S/c4yd8KPxZxuOeAXCcLVVNMnPpwvZUchLs7iHbVkeCIyUWk6P6gLvthzZBOlQumlz7QLmgdUDBnyaFuZM8sDBC16cHSd6IpAvu25SINl8JeX0OmLFlwhlBI1SnTEJ7lRgbd5AVmd+IwZsFDZtUTVk1Y=
Received: from CYZPR17CA0016.namprd17.prod.outlook.com (2603:10b6:930:8c::25)
 by BL1PR12MB5849.namprd12.prod.outlook.com (2603:10b6:208:384::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.4; Thu, 3 Dec 2026
 04:59:04 +0000
Received: from CY7PEPF000000F3.namprd05.prod.outlook.com
 (2603:10b6:930:8c:cafe::3a) by CYZPR17CA0016.outlook.office365.com
 (2603:10b6:930:8c::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 04:59:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F3.mail.protection.outlook.com (10.167.247.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 04:59:04 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 22:59:01 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v6 05/13] platform/x86/amd/pmf: Abstract TA dispatch through ta_ops table
Date: Thu, 3 Dec 2026 10:28:27 +0530
Message-ID: <20261203045835.2332883-6-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F3:EE_|BL1PR12MB5849:EE_
X-MS-Office365-Filtering-Correlation-Id: 4bb0ddb3-8049-4110-b086-08df50fa2776
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|261022105027099003|6133799003|18002099003|22082099003|261009223027099003|56012099006|261022075727099003|261021121427099003|5023799004|11063799006|261026140227099003|261028144727099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jgtF7bu5dF6xiGsyrYPoZwwvG8yA/llrUrUBuFT3NzbZ5VFvh1GD8eVret0dfBTq2xoYJmcyN5JZ81ZZU+K1DW6kttbt0bZdcR8PAGi38gy7RPmIO/dUQ9Mgwo9ikS/JoOm/8jqzJsY5sb1vFtGnSztmBNa1VTeAzEpTfNwzHHcU/Pexdk3+u7dAPe8DjJt8k5CvoC1sSBBn7Tp6Fhq0erknPYdYFdhdPew5OIBo3AuupO+JmIqlM3yrZq4zXMyI+UHVw7P9B1Oq/TzTW8kNB3WpRrPywzxjEZJQqSpovws4jaee5O2Se6Y2D1p195dDQ2gmM41lrYntlgkNRJyw3g67g9vO33sD8iCM/BMbDsH9BdFiozL8eaJCvErXOYmhhlGs7A6cCaOTvaDiRRE+Yu/3dXoWgG8ngTSXJLwt1grkLg/BCrliWlRUFGgVrqDMS0b+O4MfyoEJWFphGsWEFchvYK8TCoHEKy+XJJ9tsHf8C/jstC/hTMjXYaeZvv59LscwnedFVMcEV32ySmll8t5ln2xJMqWcEEb1eOxguDo1cipJKHpak/q80g6i2Ny3asTZAViKaf5m9zGjQqQPqqXaBxxqhHagk7lL4t0QEUjfPuhdnti9BWED8HfF6a9L5atI5HoFE6+WZyU8tq3o6t3QbVei9a40piuD3Pf081Fb+HBhenyRGOeSKauoFX8zGojMUHPHvNm20OFupzI0ig==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(261022105027099003)(6133799003)(18002099003)(22082099003)(261009223027099003)(56012099006)(261022075727099003)(261021121427099003)(5023799004)(11063799006)(261026140227099003)(261028144727099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W+UQ736zS8ePtJ43xra1Aj5BU19BmLUAo7n8UY2GghV3TmxeZ2Jy+kCZj7Doh/jCTFAGyPKDEwnHU5ZTWHyYjPjrYX1ZP8xq+xyPmKyfzoQFWOz7ZFeN3T+6Qs4Bjeya49Rtt8HF1NvWbbz4ktFDTfpcU/3asWiWEdsXRm2xf4CQQH3sfk3oT2ydGjn/JeSQUPG9IYNEXHdHY73P/JJSnfwrwVHUdau1xaQeh5FOdxVtmjH7q/b+k+qZVucbrlhwHacW3jfeSLBfKL1KJoUJkDzCM+CykVxOcvS3BZTdbU32/iRBUyt6yjUIl2i3WuW5nZZro3x+UIMHg+GQ3Cknlq3xqmDRp/nHIXf7mTDnXRDlpyHsq6BUYw9bPDFXc5XChEvejX/6GoF/dI06ahJ+HsEczgAxsXKki3fGPXiDy0oUAVmNigeh9o5eF4XiNJ9B
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:59:04.3150
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bb0ddb3-8049-4110-b086-08df50fa2776
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5849

The UUID list, the shared memory size and the init/enact calls of the
PMF Trusted Application (TA) are hardcoded in the driver. Upcoming
platforms use a different TA with its own shared memory layout, so
these need to be selected per platform.

Add struct amd_pmf_ta_ops to hold the per-platform TA details and use
it in place of the direct calls. All existing platforms use the
default ops, which point to the current functions.

No functional changes.

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/acpi.c   |  2 +-
 drivers/platform/x86/amd/pmf/core.c   |  4 ++--
 drivers/platform/x86/amd/pmf/pmf.h    |  9 +++++++++
 drivers/platform/x86/amd/pmf/tee-if.c | 27 +++++++++++++++++++++------
 4 files changed, 33 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/acpi.c b/drivers/platform/x86/amd/pmf/acpi.c
index d71d592857c7..11df1b74bb18 100644
--- a/drivers/platform/x86/amd/pmf/acpi.c
+++ b/drivers/platform/x86/amd/pmf/acpi.c
@@ -300,7 +300,7 @@ static void amd_pmf_handle_early_preq(struct amd_pmf_dev *pdev)
 	if (!pdev->cb_flag)
 		return;
 
-	amd_pmf_invoke_cmd_enact(pdev);
+	pdev->ta_ops->invoke_enact(pdev);
 	pdev->cb_flag = false;
 }
 
diff --git a/drivers/platform/x86/amd/pmf/core.c b/drivers/platform/x86/amd/pmf/core.c
index d0c245266e4b..9b1eebf2b8c7 100644
--- a/drivers/platform/x86/amd/pmf/core.c
+++ b/drivers/platform/x86/amd/pmf/core.c
@@ -259,8 +259,8 @@ static int amd_pmf_reinit_ta(struct amd_pmf_dev *pdev)
 	bool status;
 	int ret, i;
 
-	for (i = 0; i < ARRAY_SIZE(amd_pmf_ta_uuid); i++) {
-		ret = amd_pmf_tee_init(pdev, &amd_pmf_ta_uuid[i]);
+	for (i = 0; i < pdev->ta_ops->num_uuids; i++) {
+		ret = amd_pmf_tee_init(pdev, &pdev->ta_ops->uuids[i]);
 		if (ret) {
 			dev_err(pdev->dev, "TEE init failed for UUID[%d] ret: %d\n", i, ret);
 			return ret;
diff --git a/drivers/platform/x86/amd/pmf/pmf.h b/drivers/platform/x86/amd/pmf/pmf.h
index dcae081a4806..5de862187c4c 100644
--- a/drivers/platform/x86/amd/pmf/pmf.h
+++ b/drivers/platform/x86/amd/pmf/pmf.h
@@ -666,6 +666,14 @@ struct amd_pmf_sps_ops {
 	int (*set_power_limits)(struct amd_pmf_dev *dev, int pwr_mode);
 };
 
+struct amd_pmf_ta_ops {
+	const uuid_t *uuids;
+	int num_uuids;
+	size_t shm_size;
+	int (*invoke_init)(struct amd_pmf_dev *dev);
+	int (*invoke_enact)(struct amd_pmf_dev *dev);
+};
+
 struct amd_pmf_dev {
 	void __iomem *regbase;
 	void __iomem *smu_virt_addr;
@@ -726,6 +734,7 @@ struct amd_pmf_dev {
 	struct amd_pmf_arg_data dram_addr;
 	struct amd_pmf_metrics_v3 prev_metrics;	/* Previous metrics for delta calculation */
 	bool npu_metrics_have_prev;
+	const struct amd_pmf_ta_ops *ta_ops;
 };
 
 struct apmf_sps_prop_granular_v2 {
diff --git a/drivers/platform/x86/amd/pmf/tee-if.c b/drivers/platform/x86/amd/pmf/tee-if.c
index 2ed2ea4abeb6..a0f2b4be1369 100644
--- a/drivers/platform/x86/amd/pmf/tee-if.c
+++ b/drivers/platform/x86/amd/pmf/tee-if.c
@@ -55,7 +55,7 @@ static void amd_pmf_prepare_args(struct amd_pmf_dev *dev, int cmd,
 	arg->num_params = MAX_TEE_PARAM;
 
 	/* Fill invoke cmd params */
-	param[0].u.memref.size = sizeof(struct ta_pmf_shared_memory);
+	param[0].u.memref.size = dev->ta_ops->shm_size;
 	param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INOUT;
 	param[0].u.memref.shm = dev->fw_shm_pool;
 	param[0].u.memref.shm_offs = 0;
@@ -323,7 +323,7 @@ static void amd_pmf_invoke_cmd(struct work_struct *work)
 {
 	struct amd_pmf_dev *dev = container_of(work, struct amd_pmf_dev, pb_work.work);
 
-	amd_pmf_invoke_cmd_enact(dev);
+	dev->ta_ops->invoke_enact(dev);
 	schedule_delayed_work(&dev->pb_work, msecs_to_jiffies(pb_actions_ms));
 }
 
@@ -347,7 +347,7 @@ int amd_pmf_start_policy_engine(struct amd_pmf_dev *dev)
 
 	/* Update the actual length */
 	dev->policy_sz = header->length + 512;
-	res = amd_pmf_invoke_cmd_init(dev);
+	res = dev->ta_ops->invoke_init(dev);
 	if (res == TA_PMF_TYPE_SUCCESS) {
 		/* Now its safe to announce that smart pc is enabled */
 		dev->smart_pc_enabled = true;
@@ -503,7 +503,7 @@ int amd_pmf_tee_init(struct amd_pmf_dev *dev, const uuid_t *uuid)
 		goto out_ctx;
 	}
 
-	size = sizeof(struct ta_pmf_shared_memory) + dev->policy_sz;
+	size = dev->ta_ops->shm_size + dev->policy_sz;
 	dev->fw_shm_pool = tee_shm_alloc_kernel_buf(dev->tee_ctx, size);
 	if (IS_ERR(dev->fw_shm_pool)) {
 		dev_err(dev->dev, "Failed to alloc TEE shared memory\n");
@@ -541,6 +541,19 @@ void amd_pmf_tee_deinit(struct amd_pmf_dev *dev)
 	dev->tee_ctx = NULL;
 }
 
+static const struct amd_pmf_ta_ops amd_pmf_ta_default_ops = {
+	.uuids = amd_pmf_ta_uuid,
+	.num_uuids = ARRAY_SIZE(amd_pmf_ta_uuid),
+	.shm_size = sizeof(struct ta_pmf_shared_memory),
+	.invoke_init = amd_pmf_invoke_cmd_init,
+	.invoke_enact = amd_pmf_invoke_cmd_enact,
+};
+
+static void amd_pmf_select_ta_ops(struct amd_pmf_dev *dev)
+{
+	dev->ta_ops = &amd_pmf_ta_default_ops;
+}
+
 int amd_pmf_init_smart_pc(struct amd_pmf_dev *dev)
 {
 	bool status;
@@ -584,8 +597,10 @@ int amd_pmf_init_smart_pc(struct amd_pmf_dev *dev)
 	if (!dev->prev_data)
 		return -ENOMEM;
 
-	for (i = 0; i < ARRAY_SIZE(amd_pmf_ta_uuid); i++) {
-		ret = amd_pmf_tee_init(dev, &amd_pmf_ta_uuid[i]);
+	amd_pmf_select_ta_ops(dev);
+
+	for (i = 0; i < dev->ta_ops->num_uuids; i++) {
+		ret = amd_pmf_tee_init(dev, &dev->ta_ops->uuids[i]);
 		if (ret)
 			return ret;
 
-- 
2.34.1

