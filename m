Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025221;
	b=xj9QN9sc/l3QEQ5MXiISlKWuTu1NSDTkqnctdZNzFfKFCGkAI3Sgwm/lg7qIGLdbEoKl
	 tJdI3l4qs0N6AsbZxjEEpJxyQMUaPBeqF2PGZGwXJMaHi0sug54NUXOOCFQGROFAqS2td
	 3dy+jhw7UVvPnBIgWAKDPgDZ/gfvTWdbl/U4U258LZ4mXYAyW7heVbOqIM/aMZP+IVfmL
	 HZltV77AyBZO0Coml1oj3aQ1lYfb6JAuGk15Qh7EmMd1wyA2naVg++th47Ii/wxfmYyaz
	 0hOAK8cqUcIByDzsLR7TkXQg7qZSsW4+uTKGpT1C9oMYaLv0xq5ybNinWshTFuwDP4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025221;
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
	bh=RgGvKzEG3AwZ2g3iG2x5tdzG9XYNIQzh2a7jB/Dhtl8=;
	b=rVdsmAByejgsEOgNKz6Igc6bA9kcXeS6oZniKkXV/cKcm/8thlrfOIWqcyik3WBMG9jU
	 RPqeUsXJUy5VMfbMe48Y6yDJkDsaan/3dXDCb7HLWmC1wBGNK5B8KMRTBUuJD4KPRk38p
	 6L7XmK02HZOU9xI3CJy241o+o07s1WX9y6xefq7CSagSFmW5osKGvs3yEwExoxtI5Iblg
	 W2Qj8TsYRRMmmiCz9th4wk1wvJOWIoiZJvYtumpnK/KuE04K8onbAYdHwqczGIoJUEwVH
	 EgETD/+2d7Bos35BkNROk3RxFMvyhRB8qTqfjG5Myn+c4uGzZQSBE9yMsp7KV+wB97A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IucKutZX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.27
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011027.outbound.protection.outlook.com [40.93.194.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFF4606A320
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFF4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IucKutZX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NMHmVifV63qYgHZ54iuFRVlAsmG2BdCIgVKXm9isMZ6mOeAqH7YbiV4gfA6lbWJqvQAe2XZOmvz63Ok5fobkHjN0Sy8Qtqdov3+YBWo036GN+DtAPq6rHWHzlqDP+0doFncbnnhB7mOclejaux1tIC4jC2Obk10ONxQp4eVXm8LIeHcCsIbrLJVU1a1NUVOvSJRKK+tYOLU7w4lgrBtrgnD/KfsQkRDGlEk/+krNKZ/Q1WVp0nCBFxGl1S0t1kY00kzAmoIBSYFAa7Ub+I57kIqGMSzbraRpgHTIYiLhTWuf1cjXRoykdcxukbsQuvXqzGyRnymYNo61dWme4jQ4GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RgGvKzEG3AwZ2g3iG2x5tdzG9XYNIQzh2a7jB/Dhtl8=;
 b=dWIxA7Vln0cFBRKU15JvrLjICRN+1WKXQ7pKbEtssyJYAR6rO8kSRQfGI4XMP93YnNCoP5c1PtEP7+yUF0Ie1XCR4t7VFha+A2iA/w07LeyuwQghAurpLcBErXNl3QiEn3I6P0Mgv/bg/9qwZScMSnoaIWRrI0d33KCDcfjXoF8C1RkU7OG754mgZhaiTcRXfAVoyp0aZG18qE47XY/p7q3c0+wZz8zkwaTC6GxikOaGhTsXvXQpkKkdxraRF4uDcgx1fePs4tOCxAe01UNGmKCsHCrvPYVCBBetfuoxkW6TQxRgG7Nc/+d28IWWs7zbECTcqOlY8p8+EpDOW9xX9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RgGvKzEG3AwZ2g3iG2x5tdzG9XYNIQzh2a7jB/Dhtl8=;
 b=IucKutZXscGBSAYdC2ppl0MEYJC9pykXHotUZbpE94wxkSibkdcmnA6KWN+2dHQ/TWp2NkN8GQVcvH+y2Aa2Uz1FwxsZnyEfToDAlc80TWsZ6rA1qgqMtF0oBYEw53WIjdKJEsr/34sF2+u9FLqBU3dYbyFaSKFSBMa+KBFosqE=
Received: from PH0PR07CA0028.namprd07.prod.outlook.com (2603:10b6:510:5::33)
 by SA5PPFD911547FB.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8e4) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:53:32 +0000
Received: from PH4PEPF0000B60F.namprd21.prod.outlook.com
 (2603:10b6:510:5:cafe::18) by PH0PR07CA0028.outlook.office365.com
 (2603:10b6:510:5::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 07:53:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60F.mail.protection.outlook.com (10.167.243.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 30 Nov 2026 07:53:32 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:53:29 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v5 12/12] platform/x86/amd/pmf: Add extended custom BIOS inputs for 1AH_M80H
Date: Mon, 30 Nov 2026 13:22:25 +0530
Message-ID: <20261130075225.3173698-13-Shyam-sundar.S-k@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60F:EE_|SA5PPFD911547FB:EE_
X-MS-Office365-Filtering-Correlation-Id: e0085733-95e0-4e34-be24-08df4eb707a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|6133799003|22082099003|18002099003|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	1cBfEfgQqQLbe7ass7ImMfh3/SYAQ+3cIgJhTJjfXkB6T7RvtTh5EeHwth/jOMKBrGiCznuoV76PxRVH23m0WrxuWGe/7Ux+iSKCIV0tiS+V+MiMHcaruf5lWdmRsxWBmECmz7MNR2f2QpQxFQZisEWVdPGft71uzJzJ+1leZ2Ny4omCmLot3S9KFvDacaVLZIEh/lV1BPKfpz9jdSYPVMyC4kVeESup61u5qgMnA2Cs2vsSfbTceP+5Inw2dFlA7R1IY7EISOCjSgQtwHEuJKs828z848kLI126//rcAanO/jWXVbAyIPqUAIMGqPuFPXC5oOMr5lFNrWL968ods/jPW3EyTXURo3LsePRRj2iXk6rCbYPAFNDdCZBZpi5vpbLGmWAtS8DN8qOSf6ghis3bmFgwdAYD1j59SEpGGJL0rKhfnXEavWM5Euw/f+LK3s66HM7oj64MZA7jGGFtIghw6F0hIjqOyia4y2cDCswoCgorRV/hXrD3Ilr9HudrEPZJz+4soT6/GGFdI/UcjkTuPcbgLjsLc9MZDwe+OzPg23cuO0brGyJ9RVZfHxWcKzyiyB9yR/0MvsCewV9dGl7JXTXlmccyITCRW5KKPgjsqK+wJivpQrRCpISIW0zAJCvQjIuNAwlyvEmKBrAENpAVueOeWnMOFV6KioSHga/b9I+4GdEkeYB0RL3vZu1/vgIXEq5+TfSgHLWshPMI5g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(6133799003)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FZ9eZwdoZ7igCSC/zBuoizGuTC+MMDfwLs4irCP+HroBs4EGFftWPudpZrMn0vsqTpZnbYtLaScJbln0XvgVYKDb/oBz49gFoh9FslxcVpFO+ZxcXPb3/Bw3dYQ89pYizwLh9S8byFGMijIEI4ER/2ROWIJSGHG/znYT/QUJG7/O5oR8YTesh31bgE9fOlRq5ms8iSBljHwvcQveJNc6s4/5QYFo9fsHpmT76L+CT0XSgf5gVBHnwNVsUAyIRfS/52K234h3+iwagJqy54ta11H3htmY6jkPslNiOgUWXGeyytl3xi30UfqECvf1FRQ848k5IhqNJbbdUxir99XHyCQ4LKYNzDZj4Y8dRb+Mga7rs4vz7D/I7MO99N0Si5fDpnBbz/ZLYyrrmMLs+O2VHNwLIVkyCjTE99d/sA/i4Dk1ZMbHnoxkOj1HdW1Ewile
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:53:32.3194
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e0085733-95e0-4e34-be24-08df4eb707a7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFD911547FB

Earlier platforms support up to 10 custom BIOS inputs through the APMF
SBIOS requests function. APMF 2.03 extends this to 20 inputs on
1AH_M80H: the SBIOS request structure gets a second set of 10 values,
and inputs 11-20 have their own notification bits (16-25).

Add the APMF 2.03 SBIOS request structure and use it on 1AH_M80H. Size
the ring buffer entries and the saved values for 20 inputs. Older
platforms keep filling only the first 10 entries. Pass inputs 11-20 to
the TA in the bios_input_3 fields of the v2 condition table, which were
reserved until now.

Add apmf_get_custom_policy_ext() to get an input from the set it belongs
to, and read the SBIOS requests through amd_pmf_read_sbios_requests_v2()
so that the event handler stays the same for all platforms.

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/acpi.c | 31 ++++++++++++--
 drivers/platform/x86/amd/pmf/pmf.h  | 66 +++++++++++++++++++++++++++--
 drivers/platform/x86/amd/pmf/spc.c  | 11 +++--
 3 files changed, 98 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/acpi.c b/drivers/platform/x86/amd/pmf/acpi.c
index d2462ad7695d..c920e824a80a 100644
--- a/drivers/platform/x86/amd/pmf/acpi.c
+++ b/drivers/platform/x86/amd/pmf/acpi.c
@@ -278,11 +278,16 @@ static void amd_pmf_custom_bios_inputs_rb(struct amd_pmf_dev *pmf_dev)
 		break;
 	case PCI_DEVICE_ID_AMD_1AH_M20H_ROOT:
 	case PCI_DEVICE_ID_AMD_1AH_M60H_ROOT:
-	case PCI_DEVICE_ID_AMD_1AH_M80H_ROOT:
 		for (i = 0; i < ARRAY_SIZE(custom_bios_inputs); i++)
 			rb->data[rb->head].val[i] = pmf_dev->req.custom_policy[i];
 		rb->data[rb->head].preq = pmf_dev->req.pending_req;
 		break;
+	case PCI_DEVICE_ID_AMD_1AH_M80H_ROOT:
+		for (i = 0; i < ARRAY_SIZE(custom_bios_inputs_ext); i++)
+			rb->data[rb->head].val[i] =
+				apmf_get_custom_policy_ext(&pmf_dev->req_ext, i);
+		rb->data[rb->head].preq = pmf_dev->req_ext.pending_req;
+		break;
 	default:
 		return;
 	}
@@ -305,20 +310,40 @@ static void amd_pmf_handle_early_preq(struct amd_pmf_dev *pdev)
 	pdev->cb_flag = false;
 }
 
+static int amd_pmf_read_sbios_requests_v2(struct amd_pmf_dev *pdev, u32 *preq)
+{
+	int ret;
+
+	if (is_amd_pmf_1ah_m80h(pdev)) {
+		ret = apmf_get_sbios_requests_v2_ext(pdev, &pdev->req_ext);
+		if (ret)
+			return ret;
+		*preq = pdev->req_ext.pending_req;
+	} else {
+		ret = apmf_get_sbios_requests_v2(pdev, &pdev->req);
+		if (ret)
+			return ret;
+		*preq = pdev->req.pending_req;
+	}
+
+	return 0;
+}
+
 static void apmf_event_handler_v2(acpi_handle handle, u32 event, void *data)
 {
 	struct amd_pmf_dev *pmf_dev = data;
+	u32 preq;
 	int ret;
 
 	guard(mutex)(&pmf_dev->cb_mutex);
 
-	ret = apmf_get_sbios_requests_v2(pmf_dev, &pmf_dev->req);
+	ret = amd_pmf_read_sbios_requests_v2(pmf_dev, &preq);
 	if (ret) {
 		dev_err(pmf_dev->dev, "Failed to get v2 SBIOS requests: %d\n", ret);
 		return;
 	}
 
-	dev_dbg(pmf_dev->dev, "Pending request (preq): 0x%x\n", pmf_dev->req.pending_req);
+	dev_dbg(pmf_dev->dev, "Pending request (preq): 0x%x\n", preq);
 
 	amd_pmf_handle_early_preq(pmf_dev);
 
diff --git a/drivers/platform/x86/amd/pmf/pmf.h b/drivers/platform/x86/amd/pmf/pmf.h
index 00e2b161c4e5..4412f9e47e84 100644
--- a/drivers/platform/x86/amd/pmf/pmf.h
+++ b/drivers/platform/x86/amd/pmf/pmf.h
@@ -165,6 +165,7 @@ struct cookie_header {
 #define APTS_MAX_STATES		16
 #define CUSTOM_BIOS_INPUT_BITS	GENMASK(16, 7)
 #define BIOS_INPUTS_MAX		10
+#define BIOS_INPUTS_EXT_MAX	20
 #define CUSTOM_BIOS_INPUT_RING_ENTRIES	64	/* Must be power of two for CIRC_* macros */
 
 /* amd_pmf_send_cmd() set/get */
@@ -314,6 +315,21 @@ struct apmf_sbios_req_v2 {
 	u32 custom_policy[BIOS_INPUTS_MAX];
 } __packed;
 
+/* As per APMF 2.03 */
+struct apmf_sbios_req_v2_ext {
+	u16 size;
+	u32 pending_req;
+	u8 rsvd;
+	u32 ppt_pmf;
+	u32 ppt_pmf_apu_only;
+	u32 stt_min_limit;
+	u8 skin_temp_apu;
+	u8 skin_temp_hs2;
+	u32 custom_policy[BIOS_INPUTS_MAX];	/* inputs 1-10 */
+	u8 asm_lite_ctrl;
+	u32 custom_policy_ext[BIOS_INPUTS_MAX];	/* inputs 11-20 */
+} __packed;
+
 struct apmf_fan_idx {
 	u16 size;
 	u8 fan_ctl_mode;
@@ -643,7 +659,7 @@ enum power_modes_v2 {
 };
 
 struct pmf_bios_inputs_prev {
-	u32 custom_bios_inputs[BIOS_INPUTS_MAX];
+	u32 custom_bios_inputs[BIOS_INPUTS_EXT_MAX];
 };
 
 /**
@@ -652,7 +668,7 @@ struct pmf_bios_inputs_prev {
  * @preq: Pending request value associated with this event
  */
 struct pmf_bios_input_entry {
-	u32 val[BIOS_INPUTS_MAX];
+	u32 val[BIOS_INPUTS_EXT_MAX];
 	u32 preq;
 };
 
@@ -765,6 +781,7 @@ struct amd_pmf_dev {
 	const struct amd_pmf_ta_ops *ta_ops;
 	struct amd_pmf_metrics_v3 smartpc_prev_metrics;	/* Smart PC delta baseline */
 	bool smartpc_metrics_have_prev;
+	struct apmf_sbios_req_v2_ext req_ext;
 };
 
 struct apmf_sps_prop_granular_v2 {
@@ -1034,6 +1051,29 @@ static const struct amd_pmf_pb_bitmap custom_bios_inputs_v1[] __used = {
 	{"NOTIFY_CUSTOM_BIOS_INPUT10",    BIT(16)},
 };
 
+static const struct amd_pmf_pb_bitmap custom_bios_inputs_ext[] __used = {
+	{"NOTIFY_CUSTOM_BIOS_INPUT1",  BIT(5)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT2",  BIT(6)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT3",  BIT(7)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT4",  BIT(8)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT5",  BIT(9)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT6",  BIT(10)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT7",  BIT(11)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT8",  BIT(12)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT9",  BIT(13)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT10", BIT(14)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT11", BIT(16)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT12", BIT(17)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT13", BIT(18)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT14", BIT(19)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT15", BIT(20)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT16", BIT(21)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT17", BIT(22)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT18", BIT(23)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT19", BIT(24)},
+	{"NOTIFY_CUSTOM_BIOS_INPUT20", BIT(25)},
+};
+
 /* Command ids for TA communication */
 enum ta_pmf_command {
 	TA_PMF_COMMAND_POLICY_BUILDER_INITIALIZE,
@@ -1223,7 +1263,7 @@ struct ta_pmf_condition_info_v2 {
 	u32 workload_class;
 	u32 video_enc_sessions;
 	u32 video_dec_sessions;
-	u32 rsvd[10];
+	u32 bios_input_3[10];
 };
 
 struct ta_pmf_enact_table_v2 {
@@ -1431,6 +1471,24 @@ static inline int apmf_get_auto_mode_def(struct amd_pmf_dev *pdev, struct apmf_a
 	return apmf_if_call_store_buffer(pdev, APMF_FUNC_AUTO_MODE, data, sizeof(*data));
 }
 
+static inline u32 apmf_get_custom_policy_ext(struct apmf_sbios_req_v2_ext *req, int index)
+{
+	switch (index) {
+	case 0 ... BIOS_INPUTS_MAX - 1:
+		return req->custom_policy[index];
+	case BIOS_INPUTS_MAX ... BIOS_INPUTS_EXT_MAX - 1:
+		return req->custom_policy_ext[index - BIOS_INPUTS_MAX];
+	default:
+		return 0;
+	}
+}
+
+static inline int apmf_get_sbios_requests_v2_ext(struct amd_pmf_dev *pdev,
+						 struct apmf_sbios_req_v2_ext *req)
+{
+	return apmf_if_call_store_buffer(pdev, APMF_FUNC_SBIOS_REQUESTS, req, sizeof(*req));
+}
+
 static inline int apmf_get_sbios_requests_v2(struct amd_pmf_dev *pdev,
 					     struct apmf_sbios_req_v2 *req)
 {
@@ -1499,6 +1557,8 @@ static inline u32 amd_pmf_get_ta_custom_bios_inputs_v2(struct ta_pmf_enact_table
 		return in->ev_info.bios_input_1[index];
 	case 2 ... 9:
 		return in->ev_info.bios_input_2[index - 2];
+	case 10 ... 19:
+		return in->ev_info.bios_input_3[index - 10];
 	default:
 		return 0;
 	}
diff --git a/drivers/platform/x86/amd/pmf/spc.c b/drivers/platform/x86/amd/pmf/spc.c
index da3793b77fd7..24b289f715f8 100644
--- a/drivers/platform/x86/amd/pmf/spc.c
+++ b/drivers/platform/x86/amd/pmf/spc.c
@@ -53,7 +53,7 @@ void amd_pmf_dump_ta_inputs_v2(struct amd_pmf_dev *dev, struct ta_pmf_enact_tabl
 		amd_pmf_get_platform_type(in->ev_info.platform_type));
 	dev_dbg(dev->dev, "Laptop placement: %s\n",
 		amd_pmf_get_laptop_placement(in->ev_info.device_state));
-	for (i = 0; i < ARRAY_SIZE(custom_bios_inputs); i++)
+	for (i = 0; i < ARRAY_SIZE(custom_bios_inputs_ext); i++)
 		dev_dbg(dev->dev, "Custom BIOS input%d: %u\n", i + 1,
 			amd_pmf_get_ta_custom_bios_inputs_v2(in, i));
 	dev_dbg(dev->dev, "==== TA v2 inputs END ====\n");
@@ -100,6 +100,9 @@ static void amd_pmf_set_ta_custom_bios_input_v2(struct ta_pmf_enact_table_v2 *in
 	case 2 ... 9:
 		in->ev_info.bios_input_2[index - 2] = value;
 		break;
+	case 10 ... 19:
+		in->ev_info.bios_input_3[index - 10] = value;
+		break;
 	}
 }
 
@@ -128,8 +131,8 @@ static void amd_pmf_update_bios_inputs_v2(struct amd_pmf_dev *pdev,
 {
 	unsigned int i;
 
-	for (i = 0; i < ARRAY_SIZE(custom_bios_inputs); i++) {
-		if (!(data->preq & custom_bios_inputs[i].bit_mask))
+	for (i = 0; i < ARRAY_SIZE(custom_bios_inputs_ext); i++) {
+		if (!(data->preq & custom_bios_inputs_ext[i].bit_mask))
 			continue;
 		amd_pmf_set_ta_custom_bios_input_v2(in, i, data->val[i]);
 		pdev->cb_prev.custom_bios_inputs[i] = data->val[i];
@@ -160,7 +163,7 @@ static void amd_pmf_get_custom_bios_inputs_v2(struct amd_pmf_dev *pdev,
 
 	guard(mutex)(&pdev->cbi_mutex);
 
-	for (i = 0; i < ARRAY_SIZE(custom_bios_inputs); i++)
+	for (i = 0; i < ARRAY_SIZE(custom_bios_inputs_ext); i++)
 		amd_pmf_set_ta_custom_bios_input_v2(in, i, pdev->cb_prev.custom_bios_inputs[i]);
 
 	if (CIRC_CNT(rb->head, rb->tail, CUSTOM_BIOS_INPUT_RING_ENTRIES) == 0)
-- 
2.34.1

