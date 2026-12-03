Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796273962;
	b=BuW+xVbUgAedb6Xlqfzkz0cYX9svI0j4UG9cBIxllsuDUqdb6Vrb2w8qizf23jD1Ncfu
	 h4bQh20T83qTjIrWCYJsTukDqyqT3/zHPQI/Zn18wkHAnU/eWci8saZ/9BSXBSkXgbG3b
	 6ElbrpfED6yiTrUoUev0+ONaeg09lmA+c0e5+XIOtFtbXiMsku4C+hVFBHATYKW0fcQ0w
	 y/GNY+Xvp94ZQnBcyrpLB2h3pJiKbIvrtjlLIvk7HidCLvmQYe8ksjo7JL5LHjS3TZt4Q
	 7OjP/q6LQ3erN+gfgQkUAqesEecQHAoTV/5n2AQr4YJ1wrxuTk4hRuExfsba6RLgieQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273962;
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
	bh=dXCcSJA7/ix0vAgjCvuwwHRAjQB/V6qewTjsnh7igkM=;
	b=I7bZr9fEf+im/CaBzojlqU8kyBATPWEjsIOmBp70FZvTwTNbtTGREMvKymM3kSuSqSAf
	 dk8x20/a7YRrnTegQ7BjFcjCqRlBa/y6eA7mBjB9fD7/kpKzmpPqs5rvakC/81/kXsZNl
	 QbzD1a1TDii4YdorWSbVSkg9h2M7lHzGlyVvLLaiv3fzoP1wx+qTMMRbd9ymKuzEpKWMN
	 qiTCBJ+OFmdMsOUtmjpimwBTsoPwwBWh/YL/qHVSBT8PWDI67jxQ3qUsVr8FN6XmL7EYN
	 atOWEgEVTgzCRGJKsMIT/5/Dd8O9rFpPLwTbzRwNMNwDEx9KIdrTklUkYdhE+IgO8jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cwO5ZmAK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.38
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010038.outbound.protection.outlook.com [52.101.61.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7101606A32C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 04:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7101606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cwO5ZmAK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SHD+Vxl5My3INr5nYDzRLHQqAjcxn4TNynY7LazQId9uacNTRiPbted5cdwRjnCXjzI5vpf+ruvywiZLbZVUx4L4oBimusnkHmJntL3XyW9njignhBxPFw0TIuGVrh8mR/rpgVDSeR+zEwMGyL9tDfF+1gHwG1mtnWzk1epperH3jaI95izpmmmJA7Q0lbB5Bf4xgsZIEvumjPbZRDPk1cWRpYdhLbUQQsCHtnCqZiafpSc4pIRmElf3VBhbmbpxs+tLxdNfBmhbvpiNKTk3l0KT24pMq/9dmra/gnp1MFw84X4NsjCQKWpX662O9X9fMv9rIkNTMyZ0hIuITOUemQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dXCcSJA7/ix0vAgjCvuwwHRAjQB/V6qewTjsnh7igkM=;
 b=G3sGpUARjD1D7/lnw/Q4xu4NY/xnz8cu80P1yCGs0XKBq/lAakOjJsDtVb/PGqAe0whr6K/9O4dLYGs6F8do+uEERAuVDipVrMwp4gA9BUG//ezP1SXV/K70xQWzipuDTNjx9Lt3W+7HRz22lr68NWKog/WQn4nlYr1DkzcaAKqiiT/EiJf1hMpAmmTOYbuncsNF1KxeDsgkbbNN63saBZ3iSl3bg1Rmbdt7JyI1TAC01un6J5Y/G/GExo+dl19Jsv59Rmmi3gw/BlaQlvtU+TsK4/h3eibv06plcpaRI3Gvxewfl6R0s4v5l24zrwpDw+Cl+xET3g13C1urKre0gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dXCcSJA7/ix0vAgjCvuwwHRAjQB/V6qewTjsnh7igkM=;
 b=cwO5ZmAKRjn6wII4YRpHPr34KKcaSSp8KjpzafaI345ki6UCNa/EW3sAK7tOZ8yYnVYQ9SPERRMRjulusyRm0I5HKcu0KPQPzMpA9HQl8poCb7C6BSuVMHZdiqlxhzqpBdnSP4wNEyVTPhVQT5cIHax7QVis7zc7GmoBNn3ZYkk=
Received: from CY8P220CA0012.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:46::29)
 by IA3PR12MB024753.namprd12.prod.outlook.com (2603:10b6:208:53f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 04:59:17 +0000
Received: from CY7PEPF000000F1.namprd05.prod.outlook.com
 (2603:10b6:930:46:cafe::6e) by CY8P220CA0012.outlook.office365.com
 (2603:10b6:930:46::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 04:59:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F1.mail.protection.outlook.com (10.167.247.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 04:59:17 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 22:59:14 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v6 10/13] platform/x86/amd/pmf: Add custom BIOS input support for 1AH_M80H
Date: Thu, 3 Dec 2026 10:28:32 +0530
Message-ID: <20261203045835.2332883-11-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F1:EE_|IA3PR12MB024753:EE_
X-MS-Office365-Filtering-Correlation-Id: 779940de-9142-4a6b-59e8-08df50fa2f0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	D5ldoOjjUwgT3t8N25Gc/RCvxjavgK9vKC3F78HFDLBOCA3Y4lTRWC0AEVRPaeCdknw1kcAtdz3bZK/6vo7Git6Ku1F3kTnAVNS+pt14JKSpEEhEfZfYnNcVdydB+wZpUNNTXJcA0gJIN6K4bJfiScHC0kLBQ7CZpf8bQHSUI3zdIPwNC6y++Q0O3587mSPWhQfFEfZ6LIB92k12wfPPPMNBS03DK1Gy7P7Odh5q4KGCZDu1SLLR91zqHE3TLyrsyaxtJ4/8gaP8wCLQ6FUzwUl5uUajwOkcnb1a5SMDfTYeCBrTo3BdndCWT+mthlJNlaDfanTKehXDeE7yLIgwwrvnRuD1hvIprscNzzCMMccxT+BNQgpFAKOSxic9Rm7Gs28L2DWpRYpU/fdrB5kS8HVXGt8fm4PCImgnQcy7mFczdAu5HhBvVJUfDLnbiizv2tjiuA8FdaGf4Gb8Z3FrP0U4uWWDpVsCo4FhmMCd3yrqebRjEJiIXv+hgkkBQXthPAU1ngG6pdHCidSBcmsdSJEdqdNQ/FMNkVOfiCYJPc02dCumccmsfWCgkGTPD/mfE5FFo84ZjSfNrJoAQL/fqcEpX1Q+rcoodZWm7orYdkfdJjcvHuiYuL2dTjQ59/HBV9Zdyey7e0XRTt44WiV8S7ZaXscoS07pTaPu9ViCvX+Vk6+Xe7MNFs5l3XHJoGXkGl1PRAJMZ3W++VKMSmKW4A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	46KTp8xFkQMeF0kK84bdM81zKmLKe3aCZ9GGtPAImS9Uk5rlm101oarRyC/9B2hdo1UKkF8zH1iRWEiHUEgKFXC0pfAofmQ77iQnqK3Ls8nwkyj6NyrJqZ0nSbfmcBl6KtAc0qqCMiZpwWUwOfFeuzJNRNRXQ/gejXm5g40Z6D728vWo4Sb6YQ4L6VbwZ9SU5T4H9vxE141VZdhbFYzlkCFCIMOHnFCOKcSChpBO0O15e0qfvzSHpwj81FN4FSTajjhc+FX0gTRSoc1x2wEnf8Z4KpqEuC9ah84FXEBihDFqjYpDi8aKncgv0HD4pnKxm8GFt99zoaF9tAxjLwnUEkO/eHCGC6JJLznev8iXkxfB1ZpKh/EpzV6iZawfnFM0ocE/2/x9YCa+5l/FHQHVjeaUJpJOjPVQdguciCweqJuunaR3rzba9Ct62HejflNM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:59:17.0344
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 779940de-9142-4a6b-59e8-08df50fa2f0b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB024753

Custom BIOS inputs 1-10 are reported through the APMF SBIOS requests
function in the same way as on 1AH_M20H and 1AH_M60H, but on 1AH_M80H
they are not passed to the TA yet.

Store the inputs in the existing ring buffer on 1AH_M80H and fill them
into the v2 TA condition table. Also report them through the util
interface. The SBIOS request layout up to the custom inputs is the
same, so the existing structure is used.

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/acpi.c |  1 +
 drivers/platform/x86/amd/pmf/pmf.h  | 12 ++++++
 drivers/platform/x86/amd/pmf/spc.c  | 61 +++++++++++++++++++++++++++++
 drivers/platform/x86/amd/pmf/util.c |  5 +++
 4 files changed, 79 insertions(+)

diff --git a/drivers/platform/x86/amd/pmf/acpi.c b/drivers/platform/x86/amd/pmf/acpi.c
index 11df1b74bb18..d2462ad7695d 100644
--- a/drivers/platform/x86/amd/pmf/acpi.c
+++ b/drivers/platform/x86/amd/pmf/acpi.c
@@ -278,6 +278,7 @@ static void amd_pmf_custom_bios_inputs_rb(struct amd_pmf_dev *pmf_dev)
 		break;
 	case PCI_DEVICE_ID_AMD_1AH_M20H_ROOT:
 	case PCI_DEVICE_ID_AMD_1AH_M60H_ROOT:
+	case PCI_DEVICE_ID_AMD_1AH_M80H_ROOT:
 		for (i = 0; i < ARRAY_SIZE(custom_bios_inputs); i++)
 			rb->data[rb->head].val[i] = pmf_dev->req.custom_policy[i];
 		rb->data[rb->head].preq = pmf_dev->req.pending_req;
diff --git a/drivers/platform/x86/amd/pmf/pmf.h b/drivers/platform/x86/amd/pmf/pmf.h
index 3871ecd97ff8..789d01b4a557 100644
--- a/drivers/platform/x86/amd/pmf/pmf.h
+++ b/drivers/platform/x86/amd/pmf/pmf.h
@@ -1488,6 +1488,18 @@ static inline u32 amd_pmf_get_ta_custom_bios_inputs(struct ta_pmf_enact_table *i
 	}
 }
 
+static inline u32 amd_pmf_get_ta_custom_bios_inputs_v2(struct ta_pmf_enact_table_v2 *in, int index)
+{
+	switch (index) {
+	case 0 ... 1:
+		return in->ev_info.bios_input_1[index];
+	case 2 ... 9:
+		return in->ev_info.bios_input_2[index - 2];
+	default:
+		return 0;
+	}
+}
+
 #ifdef CONFIG_AMD_PMF_DEBUG
 void amd_pmf_dump_ta_inputs(struct amd_pmf_dev *dev, struct ta_pmf_enact_table *in);
 void amd_pmf_dump_ta_inputs_v2(struct amd_pmf_dev *dev, struct ta_pmf_enact_table_v2 *in);
diff --git a/drivers/platform/x86/amd/pmf/spc.c b/drivers/platform/x86/amd/pmf/spc.c
index d533e7aa5cbd..8f5da42a8c48 100644
--- a/drivers/platform/x86/amd/pmf/spc.c
+++ b/drivers/platform/x86/amd/pmf/spc.c
@@ -32,6 +32,8 @@ static const u8 core_type_to_ccx[AMD_PMF_METRIC_CORE_TYPE_MAX] = { 0, 0, 0, 1 };
 #ifdef CONFIG_AMD_PMF_DEBUG
 void amd_pmf_dump_ta_inputs_v2(struct amd_pmf_dev *dev, struct ta_pmf_enact_table_v2 *in)
 {
+	int i;
+
 	dev_dbg(dev->dev, "==== TA v2 inputs START ====\n");
 	dev_dbg(dev->dev, "Slider State: %s\n",
 		amd_pmf_get_slider_position(in->ev_info.power_slider));
@@ -52,6 +54,9 @@ void amd_pmf_dump_ta_inputs_v2(struct amd_pmf_dev *dev, struct ta_pmf_enact_tabl
 		amd_pmf_get_platform_type(in->ev_info.platform_type));
 	dev_dbg(dev->dev, "Laptop placement: %s\n",
 		amd_pmf_get_laptop_placement(in->ev_info.device_state));
+	for (i = 0; i < ARRAY_SIZE(custom_bios_inputs); i++)
+		dev_dbg(dev->dev, "Custom BIOS input%d: %u\n", i + 1,
+			amd_pmf_get_ta_custom_bios_inputs_v2(in, i));
 	dev_dbg(dev->dev, "==== TA v2 inputs END ====\n");
 }
 
@@ -86,6 +91,19 @@ void amd_pmf_dump_ta_inputs(struct amd_pmf_dev *dev, struct ta_pmf_enact_table *
 }
 #endif
 
+static void amd_pmf_set_ta_custom_bios_input_v2(struct ta_pmf_enact_table_v2 *in,
+						int index, u32 value)
+{
+	switch (index) {
+	case 0 ... 1:
+		in->ev_info.bios_input_1[index] = value;
+		break;
+	case 2 ... 9:
+		in->ev_info.bios_input_2[index - 2] = value;
+		break;
+	}
+}
+
 /*
  * This helper function sets the appropriate BIOS input value in the TA enact
  * table based on the provided index. We need this approach because the custom
@@ -105,6 +123,21 @@ static void amd_pmf_set_ta_custom_bios_input(struct ta_pmf_enact_table *in, int
 	}
 }
 
+static void amd_pmf_update_bios_inputs_v2(struct amd_pmf_dev *pdev,
+					  struct pmf_bios_input_entry *data,
+					  struct ta_pmf_enact_table_v2 *in)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(custom_bios_inputs); i++) {
+		if (!(data->preq & custom_bios_inputs[i].bit_mask))
+			continue;
+		amd_pmf_set_ta_custom_bios_input_v2(in, i, data->val[i]);
+		pdev->cb_prev.custom_bios_inputs[i] = data->val[i];
+		dev_dbg(pdev->dev, "Custom BIOS Input[%d]: %u\n", i, data->val[i]);
+	}
+}
+
 static void amd_pmf_update_bios_inputs(struct amd_pmf_dev *pdev, struct pmf_bios_input_entry *data,
 				       const struct amd_pmf_pb_bitmap *inputs,
 				       struct ta_pmf_enact_table *in)
@@ -120,6 +153,33 @@ static void amd_pmf_update_bios_inputs(struct amd_pmf_dev *pdev, struct pmf_bios
 	}
 }
 
+static void amd_pmf_get_custom_bios_inputs_v2(struct amd_pmf_dev *pdev,
+					      struct ta_pmf_enact_table_v2 *in)
+{
+	struct pmf_cbi_ring_buffer *rb = &pdev->cbi_buf;
+	unsigned int i;
+
+	guard(mutex)(&pdev->cbi_mutex);
+
+	for (i = 0; i < ARRAY_SIZE(custom_bios_inputs); i++)
+		amd_pmf_set_ta_custom_bios_input_v2(in, i, pdev->cb_prev.custom_bios_inputs[i]);
+
+	if (CIRC_CNT(rb->head, rb->tail, CUSTOM_BIOS_INPUT_RING_ENTRIES) == 0)
+		return;
+
+	/* If no active custom BIOS input pending request, do not consume further work */
+	if (!rb->data[rb->tail].preq)
+		goto out_rbadvance;
+
+	if (!pdev->smart_pc_enabled)
+		return;
+
+	amd_pmf_update_bios_inputs_v2(pdev, &rb->data[rb->tail], in);
+
+out_rbadvance:
+	rb->tail = (rb->tail + 1) & (CUSTOM_BIOS_INPUT_RING_ENTRIES - 1);
+}
+
 static void amd_pmf_get_custom_bios_inputs(struct amd_pmf_dev *pdev,
 					   struct ta_pmf_enact_table *in)
 {
@@ -414,6 +474,7 @@ void amd_pmf_populate_ta_inputs_v2(struct amd_pmf_dev *dev, struct ta_pmf_enact_
 	in->ev_info.device_state = tmp.ev_info.device_state;
 
 	amd_pmf_get_smu_info_v2(dev, in);
+	amd_pmf_get_custom_bios_inputs_v2(dev, in);
 }
 
 void amd_pmf_populate_ta_inputs(struct amd_pmf_dev *dev, struct ta_pmf_enact_table *in)
diff --git a/drivers/platform/x86/amd/pmf/util.c b/drivers/platform/x86/amd/pmf/util.c
index cbac8c8277a7..b90698b98fd9 100644
--- a/drivers/platform/x86/amd/pmf/util.c
+++ b/drivers/platform/x86/amd/pmf/util.c
@@ -54,6 +54,7 @@ static void amd_pmf_populate_ta_data_v2(struct amd_pmf_dev *pdev, struct amd_pmf
 {
 	struct ta_pmf_shared_memory_v2 *ta_sm = NULL;
 	struct ta_pmf_enact_table_v2 *in = NULL;
+	int idx;
 
 	ta_sm = pdev->shbuf;
 	in = &ta_sm->pmf_input.enact_table;
@@ -73,6 +74,10 @@ static void amd_pmf_populate_ta_data_v2(struct amd_pmf_dev *pdev, struct amd_pmf
 	info->avg_c0_residency = in->ev_info.avg_c0residency;
 	info->max_c0_residency = in->ev_info.max_c0residency;
 	info->socket_power = in->ev_info.socket_power;
+
+	/* Custom BIOS input parameters */
+	for (idx = 0; idx < AMD_PMF_BIOS_PARAMS_MAX; idx++)
+		info->bios_input[idx] = amd_pmf_get_ta_custom_bios_inputs_v2(in, idx);
 }
 
 static int amd_pmf_populate_data(struct amd_pmf_dev *pdev, struct amd_pmf_info *info)
-- 
2.34.1

