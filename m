Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025202;
	b=P6dJXGslQjEbJEIOe1gn5PCFoNxcQghnECXdu0kIPtfc++S4+sqs4tns9zJ+tsJBavmW
	 QF8TC+JDiicysFRvRvQY/AL8ahpwTCFcWLBJ1xAkb0BkadVZ+f0hXBtlEzl0GG9LOdKFQ
	 JJeKTQy6/TYWwN5ZMly2w2Q7yZL/Rgv+kooh/MrXXvBDs2FDuRaRhdL6h0OHh6TvupGhJ
	 W+poL6oodnuhio+RUvD3dMG9PgIMY9ooiQdE8PZHK/r1T5Y3Pn7vDx22lWoTJeASO7+TZ
	 uHQFy9jAFHKjNNL19DkVWP2YrnFVZJh1npFnvG4BanTzP5CQDxQwwK+VjxcEYxnSQRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025202;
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
	bh=yeGhwXE4yk/aprhepku0w4NQN8tyZrT1FyDaFdqd91o=;
	b=vhWkzGwPw/pE5mG3oGrl4aOkeDkITirbdSmQVtvzL+WMYIV/wqC2qK5pLZyIZVK9DbDG
	 xWs8KAwmnqsNecL8gY58Es32+f4eKQp348vzhGukGpLX3eIknRREtJghtiEYfGWZTAWq2
	 Ud3CA3CtgpHJGefDDSywF6LkS5KTjvoidDY4eiflFdnF7QxurrUQONMWvKAyShZUpY9OW
	 EHnQU6W6eCQtTMOegYshnFWUTu4cs7jKgzOY9l4dhuadZG/ihD7Xr7jVtY5aL9S3bx11g
	 UXaJWZ5OlNL6L7z0a52Dd/GFwfi3dm3C1NZwq7SCyceL8LyfcDG1lVViZyf9Tu5RvJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TiKddeq6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.37
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011037.outbound.protection.outlook.com [52.101.57.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11106606A320
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11106606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TiKddeq6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g/AcUxFAzoVLDP2DOk8UUt+ddXGjxsFnksJmncCxCAkoZFkiTHIOEtAHwgWEl8AyA0V2fyWR21N+A6pfWhMuxfAWKWXgqoouoHS5TMrY3lQsjLeVsxjK4EqoyJ8utNcqY0sJohYcTC7QWsCTVD9YDfsUO4dhdhkV22TtIxb9KA1986b4T6rtFflXh0cKjpXJpp1Bmm9mITLGf1/XQ27ZobPdC+J6Hnp8PMJLkAPwjwGl7Y8AfbynBY8/1KC8k7ttrITJGa4Z5WH5oxESl2NgCT33XVoyFYqZ98/FyOo1LUhJwbAM5I86HvXhFCAJrJGQOAoLBXYcFVbTukxkpT2uCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yeGhwXE4yk/aprhepku0w4NQN8tyZrT1FyDaFdqd91o=;
 b=mCe6tpRF3+q7BWtq/07vn8JXOA9c46/zUU13K5MNz/R4GQ6jJWtKgd1ZPg1lOEv5Y7eBMSjsrA/i/RK4JEgeFljiG17bFEdpJKeeVthFPd+TJUAsNXzDggjNLoqsw9mGmRWH0hZxY9mDvzG3G2QAUbDyxepU1FvWyrqFxKevfm/ozrYfQqbIdLI5Tnp6WzqEWBGrvn9l2wP4WPlqU6x0l7Hlp/1GNDvL/H/pZ4NiYrNeR+dY8x+YvHQXyILLOnVvwvdF+RbY8QJ6/JoM0wWtjeBb//gnxXYULNuUJ4w+tteBWroboj+Xnzju70+HFkhX7xhJQcP5pFgdo1Hq5+gqkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yeGhwXE4yk/aprhepku0w4NQN8tyZrT1FyDaFdqd91o=;
 b=TiKddeq6qY0zP1vMd+abXrhCtcJnIS9WJqItli+ztJVaQZzzzaGazBFQLZv/VtnJDRujtLmYQKn639nOxxR64d3EiDqAPfZSJ7wS2ljphdofHdeU3rOnaA+r2zhwYH0BXhwjFINXZNxJd3gbefLEXljr3fParR59F6/8agb6NDE=
Received: from PH8P220CA0025.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:348::9)
 by CH8PR12MB9766.namprd12.prod.outlook.com (2603:10b6:610:2b6::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 07:53:18 +0000
Received: from PH4PEPF0000B611.namprd21.prod.outlook.com
 (2603:10b6:510:348:cafe::4d) by PH8P220CA0025.outlook.office365.com
 (2603:10b6:510:348::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 07:53:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B611.mail.protection.outlook.com (10.167.243.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 30 Nov 2026 07:53:18 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:53:14 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v5 06/12] platform/x86/amd/pmf: Get policy binary signature size from PSP header
Date: Mon, 30 Nov 2026 13:22:19 +0530
Message-ID: <20261130075225.3173698-7-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B611:EE_|CH8PR12MB9766:EE_
X-MS-Office365-Filtering-Correlation-Id: 067a7f66-4696-4794-086e-08df4eb6ff58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|5023799004|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	wI6ogyhMbf7cmgr9bxRFrXFCFqrVJJW2U8jCJvD/k2SX8sdw8U9LvpruSzdlp2GMpumAH8HbZdJRYP5SHeByQgMY1UaEuOBtO8+KwXljfnNDKOQpCutF/pvkVA9GKId/gM6h8LG8SOGvIT4RxiD23WCjv9kieI2RJgO32RNOdUqftJdp3HCu5ATY2oG03IAAdqO0l9fv1dxceVwvz+LtuLx9H8bUOegiKgKlIbQFHArMR1nOcFGnCFrCq0HYMuL+D03iJDkqRgKHj14687UpKcufRnWzT9CA1PIajzl5L7/lUi2pPcFeWRC+tS3jzKfgDQbaRfTLySGrLiDJyyzv9LlHcgK3jP+Emz7xQKmusYU/eHygoAFc8rVCJBw1IUkWROY5YZHSABOosZEPRdeMBjh0TzU+7Ux3MabPAWvd8CrNClxMBK1cJjZDCIARztGCa2ZK7x9MRunH2O87M4Oxh+xYhsXV55/RjZFb7J3jnnXgiLy2O3D+AB+kWLWo5Ogi5blx3zk0yJNU1zBwLdId2VGPCZrxhbAGHh+LzUP0hIrztoIC9hPgrYt1djaoi3SSitB3g+MEN9gJoQpS85K50ABlCc07qVI2iaBRdN661Y6A24HWw8/+s0FbtNd9C9rbUUiZfgu9ST8d/33NLDMt2OumWwv2i3Dxn0X2CzQsgzFsG6U47b/FXMbr8NppVgX7LIuRhGfiNnSDnaWKXrJ5xA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jXVKmC0NbAJp6DYPMK7yWbFA5rnf7RfIARMNlvydGGhZ2PMkinxyAlDNnYeuqphklgGsmmyvXDC2oAjUclsz/p6amlmPZFTdNmfXOM8vD0qYlW6KenykqSbtD8c56U2zyzaMv1kq6I/4YKoMXeAkQVxwXqRcAASRqmdPJiX6/7g0SoMhLVN3yeV83A+5Mua5xx0SuYOV0NioEDHTQzTnmcpVjjOG8hWkVVrfh6CfqFRn6DUO7Ho1nv152y4qUMXKAtirAy+u5cFX1FOibwrKdOBLeKjmIo80ZU5nnMBmsbJK71815yD+U+lm3pq6954+RpRFvxRghqUs65GDvVm1Nebf2viqHd+O1OPJFbzHauUK/3972Hl8ChGMn28AVjDnj4HbJ8ZbKWdPekthwEA6NxM41ctn+IZxKEtL3tQy/ySumDmMGcu+GP2sdHBXP2dH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:53:18.4125
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 067a7f66-4696-4794-086e-08df4eb6ff58
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B611.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9766

The policy binary size is calculated as the payload length plus a fixed
512 bytes, which assumes a 256 byte PSP header and a 256 byte RSA2K
signature. Newer policy binaries can be signed with RSA4K, which has a
512 byte signature, or with an alternative signing mechanism, which has
a signature size of its own.

Read the signature algorithm from the PSP header and use it to get the
signature size. Check that the buffer is large enough before reading
the header field, and that the size calculation does not overflow.

Policy binaries with an unknown signature algorithm are now rejected.

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/pmf.h    | 11 ++++++++
 drivers/platform/x86/amd/pmf/tee-if.c | 37 +++++++++++++++++++++++++--
 2 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/pmf.h b/drivers/platform/x86/amd/pmf/pmf.h
index 5de862187c4c..16ac9bac9496 100644
--- a/drivers/platform/x86/amd/pmf/pmf.h
+++ b/drivers/platform/x86/amd/pmf/pmf.h
@@ -23,12 +23,23 @@
 #include <linux/power_supply.h>
 #include <linux/platform_device.h>
 #include <linux/platform_profile.h>
+#include <linux/sizes.h>
 #include <linux/types.h>
 
 #define POLICY_BUF_MAX_SZ		0x4b000
 #define POLICY_SIGN_COOKIE		0x31535024
 #define POLICY_COOKIE_OFFSET		0x10
 
+/* Policy binary PSP header */
+#define POLICY_PSP_HEADER_SIZE		SZ_256
+#define POLICY_PSP_SIG_ALG_OFFSET	0x34
+#define POLICY_PSP_SIG_ALG_RSA2K	0
+#define POLICY_PSP_SIG_ALG_RSA4K	2
+#define POLICY_PSP_SIG_ALG_ALT		12
+#define POLICY_PSP_SIG_SIZE_RSA2K	SZ_256
+#define POLICY_PSP_SIG_SIZE_RSA4K	SZ_512
+#define POLICY_PSP_SIG_SIZE_ALT		1932
+
 /* List of supported CPU ids */
 #define AMD_CPU_ID_RMB                  0x14b5
 #define AMD_CPU_ID_PS                   0x14e8
diff --git a/drivers/platform/x86/amd/pmf/tee-if.c b/drivers/platform/x86/amd/pmf/tee-if.c
index a0f2b4be1369..3c26296a5815 100644
--- a/drivers/platform/x86/amd/pmf/tee-if.c
+++ b/drivers/platform/x86/amd/pmf/tee-if.c
@@ -11,7 +11,9 @@
 #include <linux/array_size.h>
 #include <linux/debugfs.h>
 #include <linux/dev_printk.h>
+#include <linux/overflow.h>
 #include <linux/tee_drv.h>
+#include <linux/unaligned.h>
 #include <linux/uuid.h>
 #include "pmf.h"
 
@@ -327,9 +329,35 @@ static void amd_pmf_invoke_cmd(struct work_struct *work)
 	schedule_delayed_work(&dev->pb_work, msecs_to_jiffies(pb_actions_ms));
 }
 
+static int amd_pmf_get_pb_sig_size(struct amd_pmf_dev *dev, u32 *sig_size)
+{
+	u32 sig_alg;
+
+	if (dev->policy_sz < POLICY_PSP_SIG_ALG_OFFSET + sizeof(sig_alg))
+		return -EINVAL;
+
+	sig_alg = get_unaligned_le32(dev->policy_buf + POLICY_PSP_SIG_ALG_OFFSET);
+
+	switch (sig_alg) {
+	case POLICY_PSP_SIG_ALG_RSA2K:
+		*sig_size = POLICY_PSP_SIG_SIZE_RSA2K;
+		return 0;
+	case POLICY_PSP_SIG_ALG_RSA4K:
+		*sig_size = POLICY_PSP_SIG_SIZE_RSA4K;
+		return 0;
+	case POLICY_PSP_SIG_ALG_ALT:
+		*sig_size = POLICY_PSP_SIG_SIZE_ALT;
+		return 0;
+	default:
+		dev_dbg(dev->dev, "Unknown PSP signature algorithm: %u\n", sig_alg);
+		return -EINVAL;
+	}
+}
+
 int amd_pmf_start_policy_engine(struct amd_pmf_dev *dev)
 {
 	struct cookie_header *header;
+	u32 sig_size, total_sz;
 	int res;
 
 	if (dev->policy_sz < POLICY_COOKIE_OFFSET + sizeof(*header))
@@ -342,11 +370,16 @@ int amd_pmf_start_policy_engine(struct amd_pmf_dev *dev)
 		return -EINVAL;
 	}
 
-	if (dev->policy_sz < header->length + 512)
+	res = amd_pmf_get_pb_sig_size(dev, &sig_size);
+	if (res)
+		return res;
+
+	if (check_add_overflow(header->length, POLICY_PSP_HEADER_SIZE + sig_size, &total_sz) ||
+	    dev->policy_sz < total_sz)
 		return -EINVAL;
 
 	/* Update the actual length */
-	dev->policy_sz = header->length + 512;
+	dev->policy_sz = total_sz;
 	res = dev->ta_ops->invoke_init(dev);
 	if (res == TA_PMF_TYPE_SUCCESS) {
 		/* Now its safe to announce that smart pc is enabled */
-- 
2.34.1

