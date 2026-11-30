Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034039;
	b=wYU/MVjmKPZpsHq9HjzcKkvzx5nrE7sUHEOlLf9sarGSWN50RUIjiuJAGj0PukmcGkfY
	 JwtVhmTiaLznHsEkvjcWSuiMbAcG9DJQn82PqG0FnRZFiEXakGkPaZNSxHHVintsQyfc+
	 CVqqB3CyK8YAVI6MfuagnE+VHjwIeYFoYdZ6TLwthhjPLvEK7aPKWPlWgZau9KncVazbU
	 O2a0ECIOoZ+OuG1gLu5xUjQhjTagB6ynVX3u+U3empCvT3FO/Ornx41fHWXiRrscrnmyz
	 5r1IM/aO3XXEmj9XNUhx4xOMkfjl6MFCEvZklObKYG4Xn8n7TfsbjqpsnJotLtvD69A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034039;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=tHG34cpnqwf1nuXB+hn/vmMJAO2wSTc9HRb1eZe3TQ4=;
	b=GPmt4AfvzdfXJ/IPippwf413I/uio+NBdf3zwbtRUmTwISiKTVQAiUo0MuIbVj4LWjCi
	 4m6xf/kgK1iSV1jiYjtWoXxD/n1GE6B3gx1UZZm89Sj4DgI4Xkh+omqfsD5KpSxnLrOAK
	 CL35hhwrr2nkm0sYVQHbeuaMBRz4w9V0R9v7frg9bNUIESSs2WjQKD8Inj0jkX5Dg7PhU
	 /IlUKJdPo9FzK745U0YXmnCSF9GLBHMXWBA0aBuXnRxWGWfU2vxUbEa/XgjDMSZTYeRN8
	 uDjay7IQisL4op+DKztAixJdEeuIdVfPCwOeCa6K1TGv6odRAa34NBx5IaA4naft1Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=InfnoiSD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.50
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013050.outbound.protection.outlook.com [40.107.201.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBD9606A331
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 10:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBD9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=InfnoiSD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I2SFXbE/3h55YyC+etbd7tzMJfyhx0zGAKCFRVPSGfGWvOPeO0eYLzch7ZIRv6WgviRfaJM+0zwPdmFabek83wo8ScuwIYObTq+V2zD2Mbb1z9w0fOtHSLL/Vcci6gb09osB8wP1WhlUewv6vtxPYjig5CH2PV96SpH9Yjbtp/QqHMSL8RswkO6lwVed+h5xE2QGmVn7ryn9wIZxl7jn7No4GrA0chNu42D312v/JsQpwpfuicr2U5r3js2uE9rDyrUMa+60wCNbsOGDImlTQHb5XniOd+wA3xgix4gS+zOfSoyUH1gLLSfVP/r5iGn0YMle9wVORNlo49H4oDwFlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tHG34cpnqwf1nuXB+hn/vmMJAO2wSTc9HRb1eZe3TQ4=;
 b=xsa76Tj2orJ4a/mfRFkX+WbxD1gSu4IhvBFrN6ZkeOplEJ0boJTJNNw/3DkuYAdPMZ0ugrzF1GBI6TiwR5blb8Jf30DATVwXak5LmBn6PXWLRbDJCoD7aZWK/ai/AMVFK/kZBgSu61etoSBUwV/hSgyFoJdfh2tgIrE7KtcHx0J/XMqBLee/afNTY/8YcnyBanTdXA8nXYplAHTckDIWp37WJvhOh0la7CY/bZB4EL7iClYyw7VLksqMma/xWkVB2Fe3AUl9WOWqq1RccKncHf7PSsQRAwp8PAuABRLglzROxX1xJlUpiangUrGbfs3ClLDRk183x0OxYGKVaCTOLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tHG34cpnqwf1nuXB+hn/vmMJAO2wSTc9HRb1eZe3TQ4=;
 b=InfnoiSDXWOruXGK9Z4plVNaXUvJDRVT9ULRs9iOXyWGQ54pA0A+KilxHcxMXCcjjAg6m5tWDDVhAdN0honcRfgLz1EHn0TE66bOmLvATj+ZF1o1t0iJT6jnGrQAsrxbkCIvVweUM4kJst1ifx03Kwn4BPsM8EylTui+owUmXSQ=
Received: from BYAPR07CA0054.namprd07.prod.outlook.com (2603:10b6:a03:12b::46)
 by LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:20:34 +0000
Received: from SJ1PEPF00002324.namprd03.prod.outlook.com
 (2603:10b6:a03:12b:cafe::1c) by BYAPR07CA0054.outlook.office365.com
 (2603:10b6:a03:12b::46) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 10:20:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF00002324.mail.protection.outlook.com (10.167.242.87) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:20:34 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:20:32 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH 0/2] platform/x86/amd/pmf: Fix use-after-free on unbind
Date: Mon, 30 Nov 2026 15:49:56 +0530
Message-ID: <20261130101958.3655850-1-Shyam-sundar.S-k@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002324:EE_|LV8PR12MB9358:EE_
X-MS-Office365-Filtering-Correlation-Id: e94cc6d9-3a9e-46f7-1510-08df4ecb921e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|18002099003|11063799006|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261009223027099003|261102130727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	lFTrv9aGgI+0axHsk5iY3LVG5y7NERPRzbnyEM7mgZIdez8WWLi0+6cNAcepCqcmRUQciKVEY6tW61UtOMRF1y9kUKGbCyxm6oaRajAQQBhf8VlF3DwC1Pgemk+XE4I3S1epqKNOV0fW7iI9iytKT9LiET4VOI6ndQzizNvqI8IPEDr5WDynEu1fVqhZcndbQBkdRVPZsQxscCQMrFN2oUot4iesoCbvZCkZSTTeoaOq7M8u6gtx1+wf7En8fJKNRjwsBGONB8IZTUfof4/u2zClAuyyc4I1BWOmIE42Txgi95B+FeEUunXbjmwq3BboiMzQ1goJ3b9ANiSlLN5ukVzL0x7hwmtLeFVElS9Z0Zi4QXP7P9AhJJkec5qpfd6gA0d+PpnXP/kLP8w0fx6KQXjJ+Ic8OjShSAroj5f13m34VZdb0xRasP7CYEyq7q1a0h0t3uwEom8i0N4I/cYTucGNJ9YE8Fm38g/u98940SB+n4ElxwcESf1MPiSaisIx44pP+BdvVw46kELvmB9ecD3YbUSYEOR0XF/U9Nh6ku/D7lXHCviGEzeDJU/vNc6tCtKwoNb9sUaJHVASbj70XeXJkINnaQeb7j24j6H1SUSyMh79/wB5z8SWGi6K4la2GhJxC7X3MvdVyhgBq6WWWkg/YymRtiA+EukPFVhY9h0zdqv6vxsgMwrS/Q8gWbZkYZy0zfSfK+/if5KdZGWg+A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(18002099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102130727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+JbYWJOIJElKhobj2EKo+fvfR5BZTqx+TCW2aorfh1F6eg7WhR8XnaGCvmcex/Dw+fx9HHIvzuQCXfOpJ6OiKzyy+1gi7bHZ2EsdKnc/A8OfwCMQUbAe8NRk7+Ml+79NWkGVAq9nf3FeT03dkcrZmQeHPZB83ETG70ZJUVB2gVS1n0mjHmfOti8Fr/PQc/3/ojZp3xQrTd9pSzy2jN6pq0yZrPMqaTdFk7B8+RbTECT57hxECUNvYZ8dsLt8A6nPqGXic95Gi7YCayEQzYum819145jNpGH7pduBkOMA1Nt88N/AMv9WTGj82kXhguPI2ooFEvOwdS5PoYlCDvnwKkT1EH14BewmeAL5ObazrUnrL1hol9O5QI2npkCkJoxiG5cPSOQPK/q4o7M32J/dIPBg48KAWEjFwzNkfH2GsvUVrIMSKT87qteagG+wGTbk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:20:34.5393
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e94cc6d9-3a9e-46f7-1510-08df4ecb921e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002324.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9358

This series fixes two use-after-free issues in the PMF driver that can be
hit when the driver is unbound while a user is still active.

Patch 1 fixes amd_pmf_get_npu_data(), which is exported to the amdxdna
driver and keeps using the PMF device after unbind.
Patch 2 fixes the util layer ioctl, which uses the device pointer of an
already open file after unbind.

Shyam Sundar S K (2):
  platform/x86/amd/pmf: Fix use-after-free in amd_pmf_get_npu_data()
  platform/x86/amd/pmf: Fix use-after-free in amd_pmf_set_ioctl()

 drivers/platform/x86/amd/pmf/core.c    | 3 +++
 drivers/platform/x86/amd/pmf/metrics.c | 6 ++++++
 drivers/platform/x86/amd/pmf/util.c    | 7 +++++--
 3 files changed, 14 insertions(+), 2 deletions(-)


base-commit: d4000e7b99e06e92f21a3c92098a0476d316e9d6
-- 
2.34.1

