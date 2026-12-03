Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796273946;
	b=pBKdUw0leXYEU5EgI4elYwj0UcVLybEM9LlVyF4/ioiZdLLVQLgwOUHf4qAXMx1CGX79
	 ambMUxBLeF86apUuYnbk8O10gaWz7yMA2dKzHAlhAevq0bbDSqAk9SE9WueS+hKdVqUHo
	 uW7WkfLR1213x/suK4OS6oZHnbwekehEdTNgB0pgmKtFo3ZXNoihFjpqDGZC2Sp0Rx8wD
	 UoMJoAowyrxHKXHOA7+po3GHHmKxhHnChKH3wTULEPBp3k61E0HivWWStnlN8zZU3ljvy
	 VYz1VJ0Ti5qkFFHRBbUGTyQkRCFHtKz9AqsN8yyTJDxHYd1EBhB4UP9SB5QUYK3GSzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273946;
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
	b=bmCzsvNTWvGce5EwcNXjmwT1I5wKNbHH7OUR9lcZ+SrGkR8VpLyT+L2o5HvIPJ0C2cNc
	 8M2RJWYs19URjQce1laJf82Gi+jGHJIqjZ7IYBYz8RFxj/4tpvioVUfrSlZdcgN5XB+5E
	 Ha1uXdKfq2SKwg5AdcLUSRhBCc//tESTqeToT/mao4OGzdyGUDtCPZKtc3wcxdjGlrKOD
	 pdDsLi+MHvYO7HrHMRwE2JzykWppGYpQ1r19pD0EDRLsxBACREi9iqBtwqF8Iafz9Nm4s
	 1MA9ErZNxGIxIKWue+7pxUk16S7NbdqWSNGi462hRktQL3mEsghJO08MAi9lq8oj8MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M+VcE99B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.28
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013028.outbound.protection.outlook.com [40.93.196.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496B0606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 04:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496B0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M+VcE99B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PHxiyv6R7UiM++aLHa1PK088sv4jaRrG6agJ+W7a26Yilc2apFwU31IDGILw5gbukMMKJ7T8dXVf0xre9LX5BKq1PB/MFVif47TteQj5oLx9TIQAv3d8owBuvoRyTO0jnzH3iZBbRT37vD1pa/loLej+xJS4GPUJmamBckd20qKdih9Mm83aMPTOJ44C4uy2nXEh/H7/P2kAO2OFQc0/cG9v48jw72lbZBYkQNC6lWl2DcNGWq3pONpW/qM6FrUMW4KCz2eUema4jxabI9uhhyirs5j20MJoQR7f1bCj/KVY/qnbLp1TCsitv5J8EPWWUNmVomMCK/gvD3BawI1c2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jCJDEbw7N2vFFeH4TgQ/BdBenIOsN7Ey1ZfYjLdIYUI=;
 b=MrY1C4kKY5NFE7ruXJWqzVp9og1lj3r2MCt2xbb3M7TFfCqI0QdZVSJ6rIUKjVufyPzlNAEOY7+3UGtdFMbGZbcG3dQRysGsqpXboXy2WPoltq0zwMNBerPaaT5gq3/nb7trX9RKxVoyFHxfy47jJ2NlhrlLDEALNEB4V3pYVUDBtVevY0P7ak7tMogadM/NOadZgf1x0KixWicCV8POhDuZZv5ujWG9HDdDnk2aTbhDAy5Y+Mk3CUnEqzo/nftyJKW90VCVpKBL34ln8WerwWO/5/Irs3YnJeq47OcJcfVvQhcnEeerznhu8MGrKdfkG1JgR3zhZtA86yDIpaGE3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jCJDEbw7N2vFFeH4TgQ/BdBenIOsN7Ey1ZfYjLdIYUI=;
 b=M+VcE99BgKzGwQD+GK7scCzQusR6i1RD+92YKufkAmJ83I/SmzcNl/Qa0gqVS78MKHRlkTQr9JL55cXt0r/7bEChRHKqz6j8QJy0UpohTmHO3C8g4WBcOF5UJ9FARVwhELhPp9r3NqVSAaU56FAx0WPVYkGFN5IR/nEE61dFvJM=
Received: from CYZPR17CA0006.namprd17.prod.outlook.com (2603:10b6:930:8c::7)
 by IA1PR12MB7614.namprd12.prod.outlook.com (2603:10b6:208:429::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 04:59:01 +0000
Received: from CY7PEPF000000F3.namprd05.prod.outlook.com
 (2603:10b6:930:8c:cafe::92) by CYZPR17CA0006.outlook.office365.com
 (2603:10b6:930:8c::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 04:58:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F3.mail.protection.outlook.com (10.167.247.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 04:58:59 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 22:58:56 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v6 03/13] platform/x86/amd/pmf: Abstract static slider handling through sps_ops
Date: Thu, 3 Dec 2026 10:28:25 +0530
Message-ID: <20261203045835.2332883-4-Shyam-sundar.S-k@amd.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F3:EE_|IA1PR12MB7614:EE_
X-MS-Office365-Filtering-Correlation-Id: 70b2a5de-b54a-45d8-7fe4-08df50fa2488
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|36860700016|82310400026|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|11063799006|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	uqdLge7n9t6KTJEkFpELQzkaZ7eLagn0gX1bBP9id5I9ooXtvB9cIWPU0ahMODQ9rPIYHfxkqLhDv2d8Y8mR6BkNj9tOBWjUde+o7B+1Bq31ERfGGs6lajImt/7cmqut5anY0ue5L++yfdXrSVyrUx8UpyWFBzsSS5fFuZ7NoeuiSFYsPXHnVKQ4JVCh3JNDPog6Asg7JmfL97kGPcRd56wEEcy9HjJ5WlaQ3h10HBghrxPtZJzzRKHKZZIoz3qWKNGra72O0wFgsnmkpEmYTwCnEDFhgqxshKxtY8C6MOc6lrH8GJqXAWdJV5YSpa6xLbBOksriTVpbShQFQBeZEDGxKRNEHoYMRsrIJ6sB5sDgwnMkF0XYSa+R3x4iQ5uaE5YgZgwNzXK8AVdYOL+4iB338XeXe91lXLnEWSldlDQQKneRljnnbACYRtzx7UW5fnifCDoHOLq8lFSznUexb8Z2VAt4Q1h439UxIA3JF4lbADZXpXV8A7LZ7uuMpySJbBmWN3vg4dB6g6CU2d46qn/HkCwskabP80dHtj88MM0OGyxLlaDUAYxANm8MMXYBLNMx8u9mLsY3NyE50wnI7sEaetzvUr1mxgde3wzf/b1nAteyVnC6bB+j8EIqy82n+rFbmNA6kRQ7k7jxrJQq+mjnZHFci4pQ2N3zy3C+q1sBdQLjKsLcFslE3M4ozrk5yGsv3NwrrdRiBnKmVK0Alw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(36860700016)(82310400026)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(11063799006)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GlOacnGOo7pz0sY1h5Qv8BMSinjIjzs4a0/LWmtt27hBVddeULyBpevU0GWtjFaL4C/br4vnhnrPAUnnQ75lPUkfpv6YCAwM8McBmMulcktnop6wg4idooLt+fpF9MfG3URVFIfWWrO0CX1eneJR+N8SlrOfRbh6JNi8XvEESIpOcoify+FRU4N6gWEaTmTx5lQcVK1stYK+KBSI/bFHj0gNcF2yDTK+bvlWokMB8lEQGHASfcJtUCejUvWQOts+JMdcAfl8pQhaJ175ut6a8uTsZHiNdaEX23vfUzF/0tOd0436bf50jJiRYNN82gQpFWw56GmzNn+EJBrNK032cEOzCHkf4iEpW1XGQoQaxBexW8WzdxJJY+XXN1T8FO2KWKXfrlrgDFQWg+SW1UE+vp4lOWk09pJrt9/c7Rq7gfFnP0YgfgnnSkEx5XjwB7OM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:58:59.3991
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 70b2a5de-b54a-45d8-7fe4-08df50fa2488
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7614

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

