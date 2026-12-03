Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796273954;
	b=gsytOuO9+XsBWY5SjDs7GfIJgOy1d9FSAFwEDO+0a9O0iD0RF2P3H2Q7xNAO6kVUu9Ja
	 mlxG8BT+eQ73IB+nsSVix4Z9B974LOnGo+DPRBSzAdCQdbNpqLn6dOlRzC7JYxQwKzVEf
	 jTuMbWWmMBzUJBEAtpeqjRTzWYvQn+jvk6Rh4zcIXspzdnpjG1fK31swBomIMux25ML+Z
	 D4Xih4ueAF5MN1Q7n+Q7zXgjoZ+aVzCe1OiAMU2hOR5Ado5Whr77wmXO1Rrj5DKjpuFqB
	 ZjoisoxZui+z3X1Z/kUyjrhGBef0UP0XkF69b5cYQ5xdXde3XHuYxaDQkJtQq82RgJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273954;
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
	bh=RpYbgXPldA6YdQ03dofxWJCofn0foKUjqibHeb7LZc0=;
	b=U46f0MsUhc2Cr/f8FnPJ2B4Ji/Zlk8AI4Qb11hvnIYmn2FexVJa/FtseSr+eIScc/NI9
	 3yp9UySCVqjbd3/GCiL91rzEG6vd0AyFTZRZdYzEo3UmWvbM2MKhqqTQBXapg97Fa6lP/
	 YTpu475Rj1llmxh9wSUKg4Gmp9Zwk9yRn6TAiKf02iazscbhzmd7mxzrLjgNGAr/pObHx
	 79DqzsRnIZ7v9gALV5ee0qp9OzaDgQGAZD8bu/y7lGx0lKLq5/OuTa3wkPD2BX1H2AInm
	 jIIleiCj+eq94mpNDTiechJa5U/GOPcemgk6BBJVnqgQiJvOvIRzw+aSFgYx6LxQNLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1H5lSCJA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.52
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012052.outbound.protection.outlook.com [40.107.200.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9EA606A32C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 04:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9EA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1H5lSCJA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eyKh25pAiryZNwcytFkO3GXygzypk5Nw74IpD1rEAJB+xtxW4ZLrkq1HJt3kBBEgtgPtI7pF435COPm4mr9JgExBQONuYgIRWwS17gpxnPL440+do1rXhlIthavrDuv7v+5mGJLCxxmfbRQGPG1Gd87jLd/E+yDmpf9bogstQgmReRwfTGet7hzCNW3esa1LLoCVy9q+f9qXOCfeeM29BnaelWHAbInWhT7yqIBQUdSGVM0u/+aHa6Hwk3ruPGt3vTsg4962cZEBWwCtXSvB7Mn5JcWjdCc/8uZ/FZWzKZ/18KoQ9EXLd06eTl21jkqxjcHelC1NcwYVoDwCBddB3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RpYbgXPldA6YdQ03dofxWJCofn0foKUjqibHeb7LZc0=;
 b=U7c0/Xj/31xJP3OdbE0tSnHDM7svI/S7Ukj4xeNY93o3nGR2oxPazui3m37JuCjwpXzb2baWz0aXvrZak61+Og2Xn+mcOb2vQPVqzIrgyeZ7qre3X2IAlqrDjnRJBYJ8uBtIqs8hqHsFRGGpAeBEjLGc1aPUH97cJfq8/TnQ3tHpTUfIQOg9iFZrnT7IYyZqUwq7X1RSaBcW8m4tlES8gsC6G376zqviGhF6UAgcMVanuBvMsNEiemBWBRS++q4PNQBrdET2dm9CT+1K4yLA2uyCD4LEZWBOvMr4GbVwH3U/xjLgXnzwrLFIONBboll/la9E+SHwgQrhS9m3OsFiyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RpYbgXPldA6YdQ03dofxWJCofn0foKUjqibHeb7LZc0=;
 b=1H5lSCJADZ44Rq6vuACCJworUqW4CxRUyC64Cpk7Fj9oJCp6EHge+8GojtS+x+gd1t4ube5PEjMfdquwrU1lcyEPYeEZdgC+LhHoHc5zQs0wbtHXnCq36ly4Z7VVjlBTEji0yC633sowJxanGT6PgYkUdlB60nwZ533/EvknWYo=
Received: from CYZPR17CA0012.namprd17.prod.outlook.com (2603:10b6:930:8c::16)
 by CH0PR12MB8463.namprd12.prod.outlook.com (2603:10b6:610:187::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 04:59:02 +0000
Received: from CY7PEPF000000F3.namprd05.prod.outlook.com
 (2603:10b6:930:8c:cafe::f) by CYZPR17CA0012.outlook.office365.com
 (2603:10b6:930:8c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 04:59:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F3.mail.protection.outlook.com (10.167.247.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 04:59:02 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 22:58:59 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v6 04/13] platform/x86/amd/pmf: Add 1AH_M80H static slider support
Date: Thu, 3 Dec 2026 10:28:26 +0530
Message-ID: <20261203045835.2332883-5-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F3:EE_|CH0PR12MB8463:EE_
X-MS-Office365-Filtering-Correlation-Id: 24a9f1a5-1c2a-4291-6a57-08df50fa264d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	ubpxO8PFjQHrrkYWNnpTkvfTBEv2ghffo8mU7HZZl/fACJpKzI+hab25sUnyFKc6O+FmXYvMuLJm4uvACZ9FjEipbVMF/WkrjF3AmrDBDPBQf+asv7iluMBM8K7rmjor25TIEhVuHNk7Rzf/bnEyMJY2r8yMrVt5CecpAMFMlQC7+5YgayQauskMZI80ob+elf5HquTYHD9kCWmjtBlQfFL6zMIA21Z0YwejUE7n/mTkKmLcuAtbbT4GlVnmdJFwVnCNIBGfoXKgROEwBSivONqmWu1RXIcod55zb2pISkvJ38tDqfJMo1qaEDnGu4MB/vRnrZid1L3Cb6tcPXCNinQpEPFs5b1iMksdxDJaY4uDUJu+/poj/p8AqOs3tTG6SNX6uBZygucsEBqxPqXGRrKJ7agXe9odVvWlbBAe16E/v2AUqO/snQ7g3EQSvfDBVjC2TYEgWnqRX3pfQqnL5DV+xpmlIStCQAvSl59BVz/HXlQKCoFv8yjDS55jomtyoPgWk5eJtouSM7t8bswLbDdz+zNhaNg7vrfe0jCuZPThC+ziS9saOchKwDdoRbGDMI9hOV4GtvPQMUlMP9vEH5IKzeq7VdH/FZGPVBxsZNl0zIJLBI4krHVr6ZGdxFBT+XX2P3LKz4dzLUdRWaYcnNo5HwaGSn5zOOEjZUXjz5exEuiRtkAYsBha/uS3qM0IrZ8QBv6HDhOxOGKtgPnpUQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	S0wEPHoy/ftpG2jmcHxKUSmoSzWQV+q6jS3N8CgZM2hWTCyoFT///wdpLSdAruwPoSEAYN/3GK14PaXZJXRd01Omvr7F3tLqNF2jung1nKmRfijjbYv+0FRDF85u5U98FQJgBX4NVous9pHwYw3Plcy1DFqfhy0yA54KuhjwTwyARTE1e6aQQQyY2ri256ZJjWXTGeXmLyqkr7RqElnWsDnGKpZJgxbXNRej2F2vqF/F3e1Bgzg3/6FBZPPlYrDqk1v88eSqZq/j7emMFco+1G7hgdO3A0INVwiT+gtfKnOB7XosfJbS50T7b1Em06tA4egPejbNnaRCOaLsb9BNNFARm1gVy2fAptUz3fYmcRTVd8FHXSSHoreKm1jcsT1honlhqjzoOFsqhE2jfvbr0ybO0mt2L+nB/L5UhOg36Z8yegfr9Wo0TeKPcaa5Lhxv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:59:02.3390
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 24a9f1a5-1c2a-4291-6a57-08df50fa264d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8463

1AH_M80H follows APMF 2.03, which changes the APTS table layout and uses
new SMU messages to program the static slider power limits.

Add the APMF 2.03 APTS structures and a new set of static slider ops
that read the defaults with them and program the limits with the new
SMU messages. Select these ops on 1AH_M80H.

Move the APTS index lookup out of amd_pmf_update_sps_power_limits_v2()
into amd_pmf_get_apts_idx(), so that it can be shared with the new ops.

Make amd_pmf_load_defaults_sps_v2() return an error when the static
slider defaults cannot be read, instead of copying an uninitialized
buffer. If either table cannot be read on 1AH_M80H, keep the platform
profile but do not program the slider limits, so that wrong or zero
limits are not sent to the SMU.

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/pmf.h |  45 +++++++++
 drivers/platform/x86/amd/pmf/sps.c | 141 +++++++++++++++++++++++++++--
 2 files changed, 180 insertions(+), 6 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/pmf.h b/drivers/platform/x86/amd/pmf/pmf.h
index 215dedba5779..dcae081a4806 100644
--- a/drivers/platform/x86/amd/pmf/pmf.h
+++ b/drivers/platform/x86/amd/pmf/pmf.h
@@ -82,8 +82,15 @@ struct cookie_header {
 #define SET_PMF_PPT_APU_ONLY   0x26
 
 /* Message IDs for 1AH_M80H platform */
+#define SET_1AH_M80H_STT_MIN_LIMIT		0x06
+#define SET_1AH_M80H_STT_LIMIT_APU		0x07
+#define SET_1AH_M80H_STT_LIMIT_HS2		0x08
 #define GET_1AH_M80H_METRICS_TABLE_LOG_SAMPLE	0x0E
 #define GET_1AH_M80H_METRICS_TABLE_DRAM_ADDR	0x0F
+#define SET_1AH_M80H_PMF_FPPT_APU_ONLY		0x10
+#define SET_1AH_M80H_PMF_SPPT_APU_ONLY		0x11
+#define SET_1AH_M80H_PMF_FPPT_SPM		0x12
+#define SET_1AH_M80H_PMF_SPPT_SPM		0x13
 
 /* OS slider update notification */
 #define DC_BEST_PERF		0
@@ -173,11 +180,34 @@ struct amd_pmf_apts_output {
 	u8 stt_skin_temp_limit_hs2;
 } __packed;
 
+/* As per APMF Spec 2.03 */
+struct amd_pmf_apts_output_v2 {
+	u16 table_version;
+	u32 fan_table_idx;
+	u32 pmf_slow_ppt;
+	u32 ppt_pmf_apu_only;
+	u32 stt_min_limit;
+	u8 stt_skin_temp_limit_apu;
+	u8 stt_skin_temp_limit_hs2;
+	u32 pmf_fast_ppt;
+	u32 ppt_fast_pmf_apu_only;
+} __packed;
+
+struct amd_pmf_apts_granular_output_v2 {
+	u16 size;
+	struct amd_pmf_apts_output_v2 val;
+} __packed;
+
 struct amd_pmf_apts_granular_output {
 	u16 size;
 	struct amd_pmf_apts_output val;
 } __packed;
 
+struct amd_pmf_apts_granular_v2 {
+	u16 size;
+	struct amd_pmf_apts_output_v2 states[APTS_MAX_STATES];
+};
+
 struct amd_pmf_apts_granular {
 	u16 size;
 	struct amd_pmf_apts_output val[APTS_MAX_STATES];
@@ -1132,6 +1162,11 @@ static inline bool amd_pmf_supports_accumulator_metrics(struct amd_pmf_dev *pdev
 	}
 }
 
+static inline bool is_amd_pmf_1ah_m80h(struct amd_pmf_dev *pdev)
+{
+	return pdev->cpu_id == PCI_DEVICE_ID_AMD_1AH_M80H_ROOT;
+}
+
 /**
  * fixp_q88_fromint: Convert integer to Q8.8
  * @val: input value
@@ -1160,6 +1195,16 @@ const char *amd_pmf_source_as_str(unsigned int state);
 int apmf_update_fan_idx(struct amd_pmf_dev *pdev, bool manual, u32 idx);
 int amd_pmf_set_sps_power_limits(struct amd_pmf_dev *pmf);
 
+static inline int
+apts_get_static_slider_granular_v3(struct amd_pmf_dev *pdev,
+				   struct amd_pmf_apts_granular_output_v2 *data, u32 apts_idx)
+{
+	if (!is_apmf_func_supported(pdev, APMF_FUNC_STATIC_SLIDER_GRANULAR))
+		return -EINVAL;
+
+	return apts_if_call_store_buffer(pdev, apts_idx, data, sizeof(*data));
+}
+
 static inline int
 apts_get_static_slider_granular_v2(struct amd_pmf_dev *pdev,
 				   struct amd_pmf_apts_granular_output *data, u32 apts_idx)
diff --git a/drivers/platform/x86/amd/pmf/sps.c b/drivers/platform/x86/amd/pmf/sps.c
index 2006aca200c9..04396bc3d05c 100644
--- a/drivers/platform/x86/amd/pmf/sps.c
+++ b/drivers/platform/x86/amd/pmf/sps.c
@@ -8,11 +8,18 @@
  * Author: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
  */
 
+#include <linux/array_size.h>
+#include <linux/dev_printk.h>
+#include <linux/printk.h>
+#include <linux/string.h>
+
 #include "pmf.h"
 
 static struct amd_pmf_static_slider_granular_v2 config_store_v2;
 static struct amd_pmf_static_slider_granular config_store;
 static struct amd_pmf_apts_granular apts_config_store;
+static struct amd_pmf_apts_granular_v2 apts_config_store_v2;
+static bool apts_config_store_v2_valid;
 
 #ifdef CONFIG_AMD_PMF_DEBUG
 static const char *slider_v2_as_str(unsigned int state)
@@ -97,6 +104,27 @@ static void amd_pmf_dump_sps_defaults_v2(struct amd_pmf_static_slider_granular_v
 	pr_debug("Static Slider APTS state index data - END\n");
 }
 
+static void amd_pmf_dump_apts_sps_defaults_v2(struct amd_pmf_apts_granular_v2 *info)
+{
+	int i;
+
+	pr_debug("Static Slider APTS index default v2 values data - BEGIN\n");
+
+	for (i = 0; i < ARRAY_SIZE(info->states); i++) {
+		pr_debug("Table Version[%d] = %u\n", i, info->states[i].table_version);
+		pr_debug("Fan Index[%d] = %u\n", i, info->states[i].fan_table_idx);
+		pr_debug("PMF Slow PPT[%d] = %u\n", i, info->states[i].pmf_slow_ppt);
+		pr_debug("PPT PMF APU[%d] = %u\n", i, info->states[i].ppt_pmf_apu_only);
+		pr_debug("STT Min[%d] = %u\n", i, info->states[i].stt_min_limit);
+		pr_debug("STT APU[%d] = %u\n", i, info->states[i].stt_skin_temp_limit_apu);
+		pr_debug("STT HS2[%d] = %u\n", i, info->states[i].stt_skin_temp_limit_hs2);
+		pr_debug("PMF Fast PPT[%d] = %u\n", i, info->states[i].pmf_fast_ppt);
+		pr_debug("PPT Fast PMF APU[%d] = %u\n", i, info->states[i].ppt_fast_pmf_apu_only);
+	}
+
+	pr_debug("Static Slider APTS index default v2 values data - END\n");
+}
+
 static void amd_pmf_dump_apts_sps_defaults(struct amd_pmf_apts_granular *info)
 {
 	int i;
@@ -119,8 +147,31 @@ static void amd_pmf_dump_apts_sps_defaults(struct amd_pmf_apts_granular *info)
 static void amd_pmf_dump_sps_defaults(struct amd_pmf_static_slider_granular *data) {}
 static void amd_pmf_dump_sps_defaults_v2(struct amd_pmf_static_slider_granular_v2 *data) {}
 static void amd_pmf_dump_apts_sps_defaults(struct amd_pmf_apts_granular *info) {}
+static void amd_pmf_dump_apts_sps_defaults_v2(struct amd_pmf_apts_granular_v2 *info) {}
 #endif
 
+static void amd_pmf_load_apts_defaults_sps_v3(struct amd_pmf_dev *pdev)
+{
+	struct amd_pmf_apts_granular_output_v2 output;
+	int i, ret;
+
+	memset(&apts_config_store_v2, 0, sizeof(apts_config_store_v2));
+
+	for (i = 0; i < ARRAY_SIZE(apts_config_store_v2.states); i++) {
+		ret = apts_get_static_slider_granular_v3(pdev, &output, i);
+		if (ret) {
+			dev_err(pdev->dev, "Failed to read APTS v2 defaults: %d\n", ret);
+			return;
+		}
+
+		apts_config_store_v2.states[i] = output.val;
+	}
+
+	apts_config_store_v2_valid = true;
+
+	amd_pmf_dump_apts_sps_defaults_v2(&apts_config_store_v2);
+}
+
 static void amd_pmf_load_apts_defaults_sps_v2(struct amd_pmf_dev *pdev)
 {
 	struct amd_pmf_apts_granular_output output;
@@ -145,13 +196,18 @@ static void amd_pmf_load_apts_defaults_sps_v2(struct amd_pmf_dev *pdev)
 	amd_pmf_dump_apts_sps_defaults(&apts_config_store);
 }
 
-static void amd_pmf_load_defaults_sps_v2(struct amd_pmf_dev *dev)
+static int amd_pmf_load_defaults_sps_v2(struct amd_pmf_dev *dev)
 {
 	struct apmf_static_slider_granular_output_v2 output;
 	unsigned int i, j;
+	int ret;
 
 	memset(&config_store_v2, 0, sizeof(config_store_v2));
-	apmf_get_static_slider_granular_v2(dev, &output);
+	ret = apmf_get_static_slider_granular_v2(dev, &output);
+	if (ret) {
+		dev_err(dev->dev, "Failed to read static slider v2 defaults: %d\n", ret);
+		return ret;
+	}
 
 	config_store_v2.size = output.size;
 
@@ -161,6 +217,8 @@ static void amd_pmf_load_defaults_sps_v2(struct amd_pmf_dev *dev)
 							output.sps_idx.power_states[i][j];
 
 	amd_pmf_dump_sps_defaults_v2(&config_store_v2);
+
+	return 0;
 }
 
 static void amd_pmf_load_defaults_sps(struct amd_pmf_dev *dev)
@@ -190,6 +248,26 @@ static void amd_pmf_load_defaults_sps(struct amd_pmf_dev *dev)
 	amd_pmf_dump_sps_defaults(&config_store);
 }
 
+static void amd_pmf_update_slider_v3(struct amd_pmf_dev *dev, int idx)
+{
+	amd_pmf_send_cmd(dev, SET_1AH_M80H_PMF_SPPT_SPM, SET_CMD,
+			 apts_config_store_v2.states[idx].pmf_slow_ppt, NULL);
+	amd_pmf_send_cmd(dev, SET_1AH_M80H_PMF_SPPT_APU_ONLY, SET_CMD,
+			 apts_config_store_v2.states[idx].ppt_pmf_apu_only, NULL);
+	amd_pmf_send_cmd(dev, SET_1AH_M80H_STT_MIN_LIMIT, SET_CMD,
+			 apts_config_store_v2.states[idx].stt_min_limit, NULL);
+	amd_pmf_send_cmd(dev, SET_1AH_M80H_STT_LIMIT_APU, SET_CMD,
+			 fixp_q88_fromint(apts_config_store_v2.states[idx].stt_skin_temp_limit_apu),
+			 NULL);
+	amd_pmf_send_cmd(dev, SET_1AH_M80H_STT_LIMIT_HS2, SET_CMD,
+			 fixp_q88_fromint(apts_config_store_v2.states[idx].stt_skin_temp_limit_hs2),
+			 NULL);
+	amd_pmf_send_cmd(dev, SET_1AH_M80H_PMF_FPPT_SPM, SET_CMD,
+			 apts_config_store_v2.states[idx].pmf_fast_ppt, NULL);
+	amd_pmf_send_cmd(dev, SET_1AH_M80H_PMF_FPPT_APU_ONLY, SET_CMD,
+			 apts_config_store_v2.states[idx].ppt_fast_pmf_apu_only, NULL);
+}
+
 static void amd_pmf_update_slider_v2(struct amd_pmf_dev *dev, int idx)
 {
 	amd_pmf_send_cmd(dev, SET_PMF_PPT, SET_CMD, apts_config_store.val[idx].pmf_ppt, NULL);
@@ -246,7 +324,7 @@ static int amd_pmf_update_sps_power_limits_v1(struct amd_pmf_dev *pdev, int pwr_
 	return 0;
 }
 
-static int amd_pmf_update_sps_power_limits_v2(struct amd_pmf_dev *pdev, int pwr_mode)
+static int amd_pmf_get_apts_idx(struct amd_pmf_dev *pdev, int pwr_mode)
 {
 	int src, index;
 
@@ -271,11 +349,39 @@ static int amd_pmf_update_sps_power_limits_v2(struct amd_pmf_dev *pdev, int pwr_
 		return -EINVAL;
 	}
 
+	return index;
+}
+
+static int amd_pmf_update_sps_power_limits_v2(struct amd_pmf_dev *pdev, int pwr_mode)
+{
+	int index;
+
+	index = amd_pmf_get_apts_idx(pdev, pwr_mode);
+	if (index < 0)
+		return index;
+
 	amd_pmf_update_slider_v2(pdev, index);
 
 	return 0;
 }
 
+static int amd_pmf_update_sps_power_limits_v3(struct amd_pmf_dev *pdev, int pwr_mode)
+{
+	int index;
+
+	index = amd_pmf_get_apts_idx(pdev, pwr_mode);
+	if (index < 0)
+		return index;
+
+	/* Do not send zero limits when the APTS defaults were not read */
+	if (!apts_config_store_v2_valid)
+		return 0;
+
+	amd_pmf_update_slider_v3(pdev, index);
+
+	return 0;
+}
+
 static int amd_pmf_sps_load_defaults_v1(struct amd_pmf_dev *dev)
 {
 	amd_pmf_load_defaults_sps(dev);
@@ -291,6 +397,22 @@ static int amd_pmf_sps_load_defaults_v2(struct amd_pmf_dev *dev)
 	return 0;
 }
 
+static int amd_pmf_sps_load_defaults_v3(struct amd_pmf_dev *dev)
+{
+	/*
+	 * Keep the platform profile even if the BIOS tables cannot be read.
+	 * The APTS defaults then stay invalid and the slider limits are not
+	 * programmed.
+	 */
+	apts_config_store_v2_valid = false;
+	if (amd_pmf_load_defaults_sps_v2(dev))
+		return 0;
+
+	amd_pmf_load_apts_defaults_sps_v3(dev);
+
+	return 0;
+}
+
 static const struct amd_pmf_sps_ops amd_pmf_sps_ops_v1 = {
 	.load_defaults = amd_pmf_sps_load_defaults_v1,
 	.set_power_limits = amd_pmf_update_sps_power_limits_v1,
@@ -301,12 +423,19 @@ static const struct amd_pmf_sps_ops amd_pmf_sps_ops_v2 = {
 	.set_power_limits = amd_pmf_update_sps_power_limits_v2,
 };
 
+static const struct amd_pmf_sps_ops amd_pmf_sps_ops_v3 = {
+	.load_defaults = amd_pmf_sps_load_defaults_v3,
+	.set_power_limits = amd_pmf_update_sps_power_limits_v3,
+};
+
 static void amd_pmf_select_sps_ops(struct amd_pmf_dev *dev)
 {
-	if (dev->pmf_if_version == PMF_IF_V2)
-		dev->sps_ops = &amd_pmf_sps_ops_v2;
-	else
+	if (dev->pmf_if_version != PMF_IF_V2)
 		dev->sps_ops = &amd_pmf_sps_ops_v1;
+	else if (is_amd_pmf_1ah_m80h(dev))
+		dev->sps_ops = &amd_pmf_sps_ops_v3;
+	else
+		dev->sps_ops = &amd_pmf_sps_ops_v2;
 }
 
 int amd_pmf_set_sps_power_limits(struct amd_pmf_dev *pmf)
-- 
2.34.1

