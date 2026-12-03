Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796273973;
	b=vPmwswd1hFFlEEQug3EK1VsE9a4Y5hqT/BWfVeWGv8XpaItZZAb8mE61OujSTfRFpelf
	 J44RYdoTqZF5AhB5Xw6X6jbeHDqxPk3zNqiRTlHEWL4p4nUdGpyVPNxGZkKDwNDYUB2p8
	 Zfq9H4cc2v4BCUkS0fEgwO4XStG3WZ5aolOMfy9J1CpvoKGeULWaX9BdHygs/ZqKe8pyW
	 QjL5M7AzJ6bu34zu9MHT+9/FDna6fXxA8YGYhxUp13128JizaRo0AtRuEV7q6E91XpXpD
	 H1ugNXaCTLeszWndZu1pbwwbdFT8SxE1YYQaaHTdzolvlQNYJxfJzDU4JH8vTPWUqvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273973;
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
	bh=1I2He5hamWQmixw0muMhFHlJ8zB2AHvuZP3cdZQXWjM=;
	b=xl1iwepZd6Zg0TaWCkIUjItEYaaoKeM/hhZ22cRQWt/yG6fO/WvGjK+IKEBUk1teMhr9
	 lUiSwFxCAGVhDpxisg1rVAE3tgV5bC2jrE65F70R7/5qmmR2Y+bQXAIUQXnEHRGCV6HGs
	 /7dyfsNnVy6HCo5MMNTV7jF73YInDY5dH2WvLpkYbFikOAHzDfPfQ6x4miSww0Iy8/GHN
	 sK7f/XUIRbSLDmxByadND/17FGIjP9xwbqoJiod9IF5N2Xc/zPifE+8gL6ftoWDpJAxhA
	 806Vd438rQ4XeVgGaBCXDXzAIsOHtWsRXwVUcjJFi1PAtGbTRafs0KLKWX5lFjeBHYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LLVCB8j3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.62
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013062.outbound.protection.outlook.com [40.93.196.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81496606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 04:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81496606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LLVCB8j3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o7qFvRSjHW3HIuvGDk2tjYgVOLaoXzYnwbDleFEl3HHrFYdWiJtBfggP90RI1wu5IcFHrZVoafSdMzfeIFPCXdy4XgVsOwQzdra/5XiOUHRqCH3GQn3kBqS37CU7RmzvyyLcNaZNHDX4O3RaZtM4FTkC03UzHDp5Hf21HJIxQY9AM/KFdwKNec2PO+etQyJW4vNYzvwTWTeCgLfRxNj9ZPo9VlRGMOnq9UTSs+dr/iEK8MB0QehyAAKQ+BeQL5fqF4QjGi2nUQ7o++0HCqJCBHaNif3zbtaDUkgSTmW1qkslDYpQYG5AKt+2UK+x7LQazZe3GQx+K8aB7TF/eA/xMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1I2He5hamWQmixw0muMhFHlJ8zB2AHvuZP3cdZQXWjM=;
 b=YrrHcfrkrzl1T6eBnAS7EVH8hLvVV1PjXwuIVcJcekr6x52dPGpOf9W0o+WBRg6FUQTAdeb+lTn/cksmKQjYWy63dr5Nx/JTNWUVQzBdX7XLdGOgIKO0bdla35Vkk8nzZ3DTo5cAE7/Iic+YB0tuIrZbiitLF23LFqF1JP2kyg93PFwPH0nn7liPr4mS+c6psprTOVQeZ7C168bFGRKAyyirx1K/oQexYIdTr2Pr8rmqbUZ8hlJOZfYOgW8iHy+OtX8+Wik3cmEdeJvhapWfKb06uQN/uY6/hC6NmUdI56m1lag/P/iHojrSwq2+0UOGaR0HcTVDeY7ykVYTKS+SMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1I2He5hamWQmixw0muMhFHlJ8zB2AHvuZP3cdZQXWjM=;
 b=LLVCB8j3t3+4LHNNLo1Iwh0p7NPj4X6RAZOkGD/I2MjqoJtg2mvBoZJgMd9a7dmuAhuh8RcdyHhktAZ8E7eO/NbZppZqgveSZ5k4VGXxKx4VF8C2rnLGeYwR2OE+AyNbd9YW6DTdXTj9VIvOgTgOCnvK+c/i5y+vQr2MUrIA2hI=
Received: from CY5PR13CA0080.namprd13.prod.outlook.com (2603:10b6:930:8::16)
 by PH8PR12MB7158.namprd12.prod.outlook.com (2603:10b6:510:22a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 04:59:24 +0000
Received: from CY7PEPF000000F5.namprd05.prod.outlook.com
 (2603:10b6:930:8:cafe::2a) by CY5PR13CA0080.outlook.office365.com
 (2603:10b6:930:8::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Thu, 3
 Dec 2026 04:59:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F5.mail.protection.outlook.com (10.167.247.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Thu, 3 Dec 2026 04:59:24 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 22:59:21 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v6 13/13] platform/x86/amd/pmf: Report extended custom BIOS inputs to userspace
Date: Thu, 3 Dec 2026 10:28:35 +0530
Message-ID: <20261203045835.2332883-14-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F5:EE_|PH8PR12MB7158:EE_
X-MS-Office365-Filtering-Correlation-Id: 3973200c-4627-4998-09f5-08df50fa3357
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|22082099003|6133799003|18002099003|3023799007|10067099003|261021123027099003|56012099006|11063799006|261028144727099003|261026121527099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	sZl2+6zK/GiMDOMz4wUPcqAT2weCs6HsLklt1+Om+ND37yAceJk6G+X1FI0OCoVcpqwuwu/e83KibBeyq6ZHCOdu4XBJtz5UTGIki19RR2fe14cIITnSDNGpSEdkNND02S44vNPpe/RP60TJjeCCGExVnQoyp4DvCnrIzr7PmpzDRLJjEWNbg2LeLh7QHCIC+PEblwmOeZcIjopug9m5vXLPIvH+qtZPNpEdIApT/YzO4WEZjfVz9GoxyFtI/8LGssNwBztYvdCiWb9z2DBPeWa+FSu5pA2EatOwCFre7RmBeNVbOMDfp7RHUb5Bulls1SsOqwGCaOqYnmMPQMtfVx3CeqpiPJsz5ib4+NOn0KXoIeIonBFtNiXIpnDOg2pmmwuT7NZtI4uQSKpOVbFexpx8C7w099HJIH/R/+Fytc53YiyOSxlEpvqGoJxlVdAJ7nZP+Vq6/m/qKsScuZ1W31qOV3wtQsiLJXyP2N0VkAf7bMQitSASxnqWVZ9zTmuQUZ8XUSULyHloYsl0Ttno3SrRgBGeaXyg7BuHxbtgGeKkY3aqrw0VMK0ilAI/RpH5RTWzpgUjrLcSEV98ssCcSHIO2SnZi9WSwNxMG6lUdQxHsoaKLuAztp9tHwGRBi8Cq0v89IJLBDf/FEpp/aIO/uBsvGUOk8UxMQi1jhMwH4CBRseANxBPm8dxBXRQgSd87nT0AyVPHXWf2Rjafk42Dg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(22082099003)(6133799003)(18002099003)(3023799007)(10067099003)(261021123027099003)(56012099006)(11063799006)(261028144727099003)(261026121527099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3gBqi5VCfzoWBCV3Pi6y4OzQ98rfCNgFDy2M96YG8lOz/9qi+4HcbFuHkBFDTcl5Fhtj0Ksba3RYzB7y/nWVIyEDBK1g5x/57ajwWu8YZA9JI4eB1CqsmsMPa68ktnbPh47YlSQUc1SjrIgC/g+aJLvO5+vGslhC0E/WvTcDalAf1Evh2h1qgA0ZP1OXI37W62N3N/PdU+YiFppADyngmPAcSYYa15Q1tpjP2cTDfgMMSEws9il6QhNiyy94Vn5hpL2tIxpmjsa6cDyljCj2K9rZon9Xya4+gaeKHfX3oGEGqAlZQw9sZCec+n1rM+cC1p2ab8yY+Sx+SKhx0LQZ6gyMJYCe5wRfuCqZXzmmnDt7MCKX/1NNGaiRWxq+tlb6NhtkxBn+3tvEn1C5iIv/6B7KC1IUEqBXrzBxtEbO6hO5lFtn+38Is2i7cqQsKYNG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:59:24.2400
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3973200c-4627-4998-09f5-08df50fa3357
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7158

APMF 2.03 on 1AH_M80H extends the custom BIOS inputs from 10 to 20 and
the driver already passes all of them to the TA. struct amd_pmf_info
only carries 10 inputs, so the util interface reports inputs 1-10 and
drops 11-20.

Add bios_input_ext[] for inputs 11-20 at the end of struct amd_pmf_info
and fill it on 1AH_M80H. The ioctl copies min(size, sizeof(info)), so
existing userspace that passes the old size keeps getting the same
layout, and only new userspace gets the extra inputs.

Update the ABI documentation and make test-pmf print inputs 11-20 when
the kernel filled them.

Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 Documentation/ABI/testing/amdpmf-interface |  2 ++
 drivers/platform/x86/amd/pmf/util.c        |  5 ++++-
 include/uapi/linux/amd-pmf.h               |  3 +++
 tools/platform/x86/amd/test-pmf.c          | 15 ++++++++++-----
 4 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/Documentation/ABI/testing/amdpmf-interface b/Documentation/ABI/testing/amdpmf-interface
index 625f90a013d0..d97368f720eb 100644
--- a/Documentation/ABI/testing/amdpmf-interface
+++ b/Documentation/ABI/testing/amdpmf-interface
@@ -45,6 +45,8 @@ Description:
 		socket_power		__u32	   Socket power consumption
 		bios_input[10]		__u32	   Custom BIOS input parameters
 		bios_output[10]		__u32	   Custom BIOS output parameters
+		bios_input_ext[10]	__u32	   Custom BIOS input parameters
+						   11-20 (APMF 2.03)
 		======================= ========== ================================
 
 		Feature Support Flags (features_supported bitmask):
diff --git a/drivers/platform/x86/amd/pmf/util.c b/drivers/platform/x86/amd/pmf/util.c
index b90698b98fd9..1f092d571efe 100644
--- a/drivers/platform/x86/amd/pmf/util.c
+++ b/drivers/platform/x86/amd/pmf/util.c
@@ -76,8 +76,11 @@ static void amd_pmf_populate_ta_data_v2(struct amd_pmf_dev *pdev, struct amd_pmf
 	info->socket_power = in->ev_info.socket_power;
 
 	/* Custom BIOS input parameters */
-	for (idx = 0; idx < AMD_PMF_BIOS_PARAMS_MAX; idx++)
+	for (idx = 0; idx < AMD_PMF_BIOS_PARAMS_MAX; idx++) {
 		info->bios_input[idx] = amd_pmf_get_ta_custom_bios_inputs_v2(in, idx);
+		info->bios_input_ext[idx] =
+			amd_pmf_get_ta_custom_bios_inputs_v2(in, idx + AMD_PMF_BIOS_PARAMS_MAX);
+	}
 }
 
 static int amd_pmf_populate_data(struct amd_pmf_dev *pdev, struct amd_pmf_info *info)
diff --git a/include/uapi/linux/amd-pmf.h b/include/uapi/linux/amd-pmf.h
index 151f264cd7d6..e16ec0bfc0a7 100644
--- a/include/uapi/linux/amd-pmf.h
+++ b/include/uapi/linux/amd-pmf.h
@@ -202,6 +202,9 @@ struct amd_pmf_info {
 
 	/* align to 64 bit boundary */
 	__u32 __pad;
+
+	/* Custom BIOS inputs 11-20 (APMF 2.03) */
+	__u32 bios_input_ext[AMD_PMF_BIOS_PARAMS_MAX];
 };
 
 #endif /* _UAPI_LINUX_AMD_PMF_H */
diff --git a/tools/platform/x86/amd/test-pmf.c b/tools/platform/x86/amd/test-pmf.c
index 82978afa6e1b..ee94f1f08d04 100644
--- a/tools/platform/x86/amd/test-pmf.c
+++ b/tools/platform/x86/amd/test-pmf.c
@@ -13,6 +13,7 @@
 #include <fcntl.h>
 #include <inttypes.h>
 #include <stdbool.h>
+#include <stddef.h>
 #include <stdint.h>
 #include <stdio.h>
 #include <string.h>
@@ -47,13 +48,13 @@ static void pmf_print_features(uint32_t flags)
 		printf("  [%c] %s\n", (flags & (1U << i)) ? 'x' : ' ', feature_names[i]);
 }
 
-/* Print BIOS parameters */
-static void pmf_print_bios_params(const char *type, const __u32 *params)
+/* Print BIOS parameters, numbered from first */
+static void pmf_print_bios_params(const char *type, const __u32 *params, int first)
 {
 	int i;
 
 	for (i = 0; i < AMD_PMF_BIOS_PARAMS_MAX; i++)
-		printf("  Custom BIOS %s%d: %u\n", type, i + 1, params[i]);
+		printf("  Custom BIOS %s%d: %u\n", type, first + i, params[i]);
 }
 
 /* Open the PMF device */
@@ -113,9 +114,13 @@ static void pmf_print_info(const struct amd_pmf_info *info)
 
 	/* BIOS parameters */
 	printf("\nCustom BIOS Input Parameters:\n");
-	pmf_print_bios_params("Input", info->bios_input);
+	pmf_print_bios_params("Input", info->bios_input, 1);
+	/* Older kernels do not fill inputs 11-20 */
+	if (info->size >= offsetof(struct amd_pmf_info, bios_input_ext) +
+			  sizeof(info->bios_input_ext))
+		pmf_print_bios_params("Input", info->bios_input_ext, AMD_PMF_BIOS_PARAMS_MAX + 1);
 	printf("\nCustom BIOS Output Parameters:\n");
-	pmf_print_bios_params("Output", info->bios_output);
+	pmf_print_bios_params("Output", info->bios_output, 1);
 
 	printf("\n=================================================\n");
 }
-- 
2.34.1

