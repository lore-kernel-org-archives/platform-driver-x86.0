Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025199;
	b=mWkZMvNSXfYf0MBetJwuRxKjH71C/WNp4hu523nJh5WaNGPxEUyQYNMewaU6y9EGyuKh
	 wpRs5iWgIG7alazDMEckeFujy8n7fq3+nxva45tVUaQ4VRXJ94Kw6iphRr+ay0rVqBdst
	 YacKpkYUiyDUSHz4d3Qfzyjwd1NxvACPjjda/v8LedbxxF6MgstKhetCRz7K0nE9fQXc1
	 jKW0E/KU8Co4UQCMKurk7fvjxkQPMntZQSAVgocmBMEqSUnDpR4nFMuXCOWgx8NuTiyU4
	 nYvzLdw8tUpUQr0CmQie6L2haDBRBMh3CqgkwLEFp6J8O7mENSfjLd9Ua5eI6zckG2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025199;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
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
	bh=jCJDEbw7N2vFFeH4TgQ/BdBenIOsN7Ey1ZfYjLdIYUI=;
	b=MkIeZirv5tiu7qE38bkeItsevTvWacReehSy/j/XNHc6KSdxtnbSmN5B5VTwzoTYiZwT
	 ohBhnCxcL7RQzHKjsye2rZPiFwHLJI0igffV3Q6eYG7uWkUldeJTTm4GU01wzZLFO+AwR
	 xnvuDzkOjaPRfQXLwCaY9t/99Jl7BAHX9wJByUAEyXoD+y2RRVO6raUbMD57Gw29su+aG
	 mmSK3JO8W09I+BCdWFiYe783K20y2+OTtZrAUWA42K2/xI9HJbXsJ+cX8/svGTAaYJ2K4
	 wnvhxMUAkHdDB1gsNo4hQoalleOISb4X2C4pYfz1g38L+FNEfPJqZeMooh31E2USIGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZWFHvnp1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.43
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010043.outbound.protection.outlook.com [52.101.193.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D042606A32C
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D042606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZWFHvnp1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jYFa8mxuuJ9+J9pDORZyOw6qQQc4sNtHNGrSg8gFbNmIz6ozMsp157j7QK0F71JNngMEtTFZv/NIU9TTm8E8j8svxzkZAUL3gc8WueIRx/WyksHQN3AlOe5dsNkISDXO7oG/Vq8CoatTbTdTOM0E8EOCj2/8nE7tBmLej7yWJWTy26vgLDMUUgfUNAAzIps3ZuSTUGhHC1jVJpJ28lsZvndoNWrYxpd/NR2Z72jnW+MTA/FsOmh7nguPxQN2PztFwG5p31IRNX41FTS5DypTNSz8sbZz2lC2/kdkXyNfAxRdRXYF4o+KnM86mec0ZZ/RjqwaS68hv1YNJkS5ZJd8Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jCJDEbw7N2vFFeH4TgQ/BdBenIOsN7Ey1ZfYjLdIYUI=;
 b=T5WqeoHuo3ukhB7kiTlmRH9VVPVZ0AUvxzJZzQpHXScMRNYj20r/wWMILW6GlFdDHR13peoKe1uLUa6qju6llJ9UdgcPtcha6lps0NN8ZUlXKFgnNXczpGkNAzkZLrl6yCLzMYWan1VZQNieIaMGVa0ORXiXsSmUXwLb9r2CwOWf1a9sGy7BE6HSinfU3gugmQGLEk5efrs9PCy/3syFY2snsAxSDIuuTRQ7jha+HGah0Ws9rgjrk+eQMjN2euHZiAHFWYWonIeDQlM/cjensz9AB6jlft8P5276uyxoPJNRGItqtrDIKKpbi01Zdoc07aN6Q9QqaCAuJLUEj7c6uA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jCJDEbw7N2vFFeH4TgQ/BdBenIOsN7Ey1ZfYjLdIYUI=;
 b=ZWFHvnp14LELYuIwDXGjUdbeHTwvP5aZiZInayoa9QAcNmZWGoVZLltozhejXigp1NJZJzZsMeVCc2jnob1MmGmMoFU29UFWFwJEiiE6nFs8xSKIv4k+je6VtG52D+v3qW81mCfD49GGZQDj5Run8qU/V90tYkYmhUImoFX8zZ4=
Received: from PH8P220CA0030.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:348::15)
 by PH8PR12MB7158.namprd12.prod.outlook.com (2603:10b6:510:22a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 07:53:15 +0000
Received: from PH4PEPF0000B611.namprd21.prod.outlook.com
 (2603:10b6:510:348:cafe::73) by PH8P220CA0030.outlook.office365.com
 (2603:10b6:510:348::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 07:53:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B611.mail.protection.outlook.com (10.167.243.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 30 Nov 2026 07:53:15 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:53:06 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v5 03/12] platform/x86/amd/pmf: Abstract static slider handling through sps_ops
Date: Mon, 30 Nov 2026 13:22:16 +0530
Message-ID: <20261130075225.3173698-4-Shyam-sundar.S-k@amd.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B611:EE_|PH8PR12MB7158:EE_
X-MS-Office365-Filtering-Correlation-Id: 018dbf19-35bc-4cf0-a2cb-08df4eb6fda9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261009223027099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	rxVkYukfzHiHPGu2QDL+rUfwz7tjH/P+txrYnFAfYD2xsS/o3xwyuf//2Rj+LP3G//zZK2AueyUQlr2TsbjrsKA3rqpZzhtb2q1Nf/blzoqD3aprwVzMdiuEF7Jg/E0hY8mq23b+JISJFHCIjzeYhY/HrjEK4zEeYs47SEvWVPFfwpEY25gPnF6Le9LES59r6dA4WThwzLof/RPRMbJlWNUG1vK23jzUwwDvBYiPnmVLQOI3XDbavrPZVWlyQZm2T8ut6GrWwZWadoD5X3ibFY92aCgGRPPbDsFzEApdIXHq95qOdmCOG1tSqouDpycx9W4Hy4ojlDWjW2j07o98GGE9flzSS6pRg8JJfJUezry5Y1I+3HOjB5YS4519ynzYpvTTdcGDanxk1bWv96T9bk+BYOumgAF8dfAKnjf2b5d1RsvxxuXuIrBi81Rlidnxuf7+ht7/KC8BWwKzGF60DZR0ZWy7pjpwcphOlmF9Szgdv4nrS1F0cNSfr47bPO5Z8zXDdxIEHnJY4G+ZdAAcAAqiVVGEyKwiPXWUoGukOjnycPc69eI+K1luVH6VWqkY8oEospHqzCAJQqaNNE3z3cXgWh3MXF5rY8pTYZUAuCGYPXZuTuwJJib5w9Jkuo1XLzvVoWI/GOo2SzTYgCuyQJaebxF9mEAxzZ8baHnUeOS7aHXTB6r8EZuB7JkrItO3z9/M8Q2D/HC7E3ReG3Oh0Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rQgeul8WpO6eVMUp/Esi9JoexmD5PGyzBuzdH01WZ0OIz4IkqToVXv+aOeM9pOVTeh/VfXphX0SDD8uzzX6RUUjoaUWzXrj9pWGl17MU29SZk/anOpzdJ4EHXGzEvUmAQjdV7GMEhQE4q5hjP/YcTuU22RZM4ALlnuRVR3NclF8iYfklzIkRackqCoN3MzexXnmtV7Ew7m9o8jSPrV2ly9ZuJemJNGY6xgDCsZ+ucIxXfBbp041OCMTyVjYZmcNmCtndEcjk5wyQagnACnuUcDUfVMxWhQYrzTAEbk5gk8CLHqJUDoBJLM1jpKp5Dxpbw6hchNtH8f6iuX9m07scjXi4F80tlFiP7FMxO0eLhqC6+r5J63By8wEEvYyfb4aTYqqlIbI4ijGPIOgB5gJVk0v2fClcKx+bdoYgSAOplUQXjTcLyG2gXUHPW49v+AL3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:53:15.5918
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 018dbf19-35bc-4cf0-a2cb-08df4eb6fda9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B611.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7158

From: Patil Rajesh Reddy <Patil.Reddy@amd.com>

amd_pmf_init_sps() and amd_pmf_set_sps_power_limits() check the PMF
interface version to decide how to load the BIOS defaults and how to
program the static slider power limits.

Move these two operations into a per version struct amd_pmf_sps_ops and
select it once in amd_pmf_init_sps(). This makes it simple to add
platforms that have their own APTS table layout and SMU messages.

No functional changes.

Suggested-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/pmf.h | 17 +++++++++
 drivers/platform/x86/amd/pmf/sps.c | 59 ++++++++++++++++++++++++------
 2 files changed, 64 insertions(+), 12 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/pmf.h b/drivers/platform/x86/amd/pmf/pmf.h
index b29c5192d878..215dedba5779 100644
--- a/drivers/platform/x86/amd/pmf/pmf.h
+++ b/drivers/platform/x86/amd/pmf/pmf.h
@@ -620,6 +620,22 @@ struct amd_pmf_arg_data {
 	u32 size;
 };
 
+struct amd_pmf_dev;
+
+/**
+ * struct amd_pmf_sps_ops - Static slider operations
+ * @load_defaults: Read the static slider defaults advertised by the BIOS
+ * @set_power_limits: Program the power limits of the given power mode
+ *
+ * The layout of the static slider tables and the SMU messages used to
+ * program them differ between the PMF interface versions, so the static
+ * slider handling is selected per version.
+ */
+struct amd_pmf_sps_ops {
+	int (*load_defaults)(struct amd_pmf_dev *dev);
+	int (*set_power_limits)(struct amd_pmf_dev *dev, int pwr_mode);
+};
+
 struct amd_pmf_dev {
 	void __iomem *regbase;
 	void __iomem *smu_virt_addr;
@@ -630,6 +646,7 @@ struct amd_pmf_dev {
 	struct mutex lock; /* protects the PMF interface */
 	u32 supported_func;
 	enum platform_profile_option current_profile;
+	const struct amd_pmf_sps_ops *sps_ops;
 	struct device *ppdev; /* platform profile class device */
 	struct dentry *dbgfs_dir;
 	int hb_interval; /* SBIOS heartbeat interval */
diff --git a/drivers/platform/x86/amd/pmf/sps.c b/drivers/platform/x86/amd/pmf/sps.c
index b0031afae33b..2006aca200c9 100644
--- a/drivers/platform/x86/amd/pmf/sps.c
+++ b/drivers/platform/x86/amd/pmf/sps.c
@@ -239,6 +239,13 @@ void amd_pmf_update_slider(struct amd_pmf_dev *dev, bool op, int idx,
 	}
 }
 
+static int amd_pmf_update_sps_power_limits_v1(struct amd_pmf_dev *pdev, int pwr_mode)
+{
+	amd_pmf_update_slider(pdev, SLIDER_OP_SET, pwr_mode, NULL);
+
+	return 0;
+}
+
 static int amd_pmf_update_sps_power_limits_v2(struct amd_pmf_dev *pdev, int pwr_mode)
 {
 	int src, index;
@@ -269,6 +276,39 @@ static int amd_pmf_update_sps_power_limits_v2(struct amd_pmf_dev *pdev, int pwr_
 	return 0;
 }
 
+static int amd_pmf_sps_load_defaults_v1(struct amd_pmf_dev *dev)
+{
+	amd_pmf_load_defaults_sps(dev);
+
+	return 0;
+}
+
+static int amd_pmf_sps_load_defaults_v2(struct amd_pmf_dev *dev)
+{
+	amd_pmf_load_defaults_sps_v2(dev);
+	amd_pmf_load_apts_defaults_sps_v2(dev);
+
+	return 0;
+}
+
+static const struct amd_pmf_sps_ops amd_pmf_sps_ops_v1 = {
+	.load_defaults = amd_pmf_sps_load_defaults_v1,
+	.set_power_limits = amd_pmf_update_sps_power_limits_v1,
+};
+
+static const struct amd_pmf_sps_ops amd_pmf_sps_ops_v2 = {
+	.load_defaults = amd_pmf_sps_load_defaults_v2,
+	.set_power_limits = amd_pmf_update_sps_power_limits_v2,
+};
+
+static void amd_pmf_select_sps_ops(struct amd_pmf_dev *dev)
+{
+	if (dev->pmf_if_version == PMF_IF_V2)
+		dev->sps_ops = &amd_pmf_sps_ops_v2;
+	else
+		dev->sps_ops = &amd_pmf_sps_ops_v1;
+}
+
 int amd_pmf_set_sps_power_limits(struct amd_pmf_dev *pmf)
 {
 	int mode;
@@ -277,12 +317,7 @@ int amd_pmf_set_sps_power_limits(struct amd_pmf_dev *pmf)
 	if (mode < 0)
 		return mode;
 
-	if (pmf->pmf_if_version == PMF_IF_V2)
-		return amd_pmf_update_sps_power_limits_v2(pmf, mode);
-
-	amd_pmf_update_slider(pmf, SLIDER_OP_SET, mode, NULL);
-
-	return 0;
+	return pmf->sps_ops->set_power_limits(pmf, mode);
 }
 
 static int amd_pmf_profile_get(struct device *dev,
@@ -418,15 +453,15 @@ static const struct platform_profile_ops amd_pmf_profile_ops = {
 
 int amd_pmf_init_sps(struct amd_pmf_dev *dev)
 {
+	int ret;
+
 	dev->current_profile = PLATFORM_PROFILE_BALANCED;
+	amd_pmf_select_sps_ops(dev);
 
 	if (is_apmf_func_supported(dev, APMF_FUNC_STATIC_SLIDER_GRANULAR)) {
-		if (dev->pmf_if_version == PMF_IF_V2) {
-			amd_pmf_load_defaults_sps_v2(dev);
-			amd_pmf_load_apts_defaults_sps_v2(dev);
-		} else {
-			amd_pmf_load_defaults_sps(dev);
-		}
+		ret = dev->sps_ops->load_defaults(dev);
+		if (ret)
+			return ret;
 
 		/* update SPS balanced power mode thermals */
 		amd_pmf_set_sps_power_limits(dev);
-- 
2.34.1

