Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025192;
	b=gO2PDvYFYSXnjk8XXWpHsfAKiXCsDjzOH6hOKYOiMS1AfdQXRfKz3crS/VxNdDt008PQ
	 udYcOkSLUy24h7pCzwNjrBWXTkGlKEHkGQlKuCRPlye6m0EgDtzf/+s3AFPPfL6NVKReH
	 iUS7GAbIn9RBBs2L9rEm9Ku+uwFhAr7Zs9Icwtje7zvoeypS7cAeMg7IpYtG0IMnAJdgW
	 J4qWqzDf+UyqzBUOKWMJt4WHhD4FO3igq8+88UvyiXSljVGZuyK4bo/g4+ebxWvHOfttC
	 KYSqDn45U/mP9JFcN1PCf8/QyrsZQOVgkiOW9qInJSc3G8Hvw+G0Xhn+Tq80kHUxBag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025192;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=F/QAsSOw1BnHKebXByQ6tABBNiSV6aIerQuKjxSnz4o=;
	b=FDmvWeTe44YKesMdc6/5PAoiHTuHROMldemGjXbgA9+Xh8l9kAtul7DQTtc/FfEggRzG
	 NhOjWO8RH2a6li1tef/8ZekZqOWcTp1f5Db48vBsy0nN8Zif4bVcGQPB+g+5mBF/yzWua
	 XuxZaEzduoQOzcos7GqUfER4W/RZzsYJklxMhwHTQjWgGVTk08XsDtxVPNpvu3m4qJPAJ
	 AdNODf0QyJXReEi/OpRBcxjhvUcMygpixaMWzY5C877emhfQdWvVrmy+qOuE5UHdSAPpq
	 bjCSaDOOyYF/jJJExOke+nYHDFZE6WCHvAmdpd+57q5MdVOcqIl1Bf9fvYyne7yyQnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="ppJpKnf/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.67
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011067.outbound.protection.outlook.com [40.107.208.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15ED606A320
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15ED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ppJpKnf/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cr1FEG9GXpwHUrQxS7ufqgFE7xVq06nWqaZ+fnnVzKK7jiWqWRySlMseo9V0dauLA8hhlXaXjFdiZd1mqPqLvokr6RUy97hj8Gln1lnzXLQjpJ5hbfHXnBZkX4ObXxB3UW3I8eZ30+Xz087t7WVo2+WtE11O94U2Zk+LZ2cloFtTF+TkwpagppfnXamMTh+ocVune+3sCK9oZC+VukBLmSX+jqV4N0hwlaOCtLTH1VqLcHtOYPJCDUQymJ46HSpFWDAfuCsCgPnXZooVLoieCfmYmvgPl6WkvDS0b5p760B5k/qkS0rqogCUlGwBn8LzrjdIh7FLKyxcTrO++x29iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F/QAsSOw1BnHKebXByQ6tABBNiSV6aIerQuKjxSnz4o=;
 b=T1+NrlupQHgdZ/AisDSRpYq8V5e9Nuof+Ij3EJijdBiW285hAapuGJKIX8RlvkSxUgiDxFXXm5gnH8U0/q8pqajT3aFOogpas6c4WuK/Zx7S9d5/lS24tWin9vXuON4afVCzEHoiAq/DAKkSDQ9WuU+XZN6qeXB+Wg0NBnPkHnFfeF/mCDNMjJ0BdCd/dbq4yQ+h5n+F5j42Aia5eFHn98mFzI83BRxsY5aUwzTxI+S//SGiQfmyZgu+wtkVeppIUVP7B5iRgjKh8EgP0hVGta8nxpc6YjIi4u4UbOdSAfYoCQf6PJz4oga+LVVYpHGRZ32rXRvVpMiC35UJs1ZW+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F/QAsSOw1BnHKebXByQ6tABBNiSV6aIerQuKjxSnz4o=;
 b=ppJpKnf/iHYtIeFmkgXu+FMXjSsAW3fqN8ehDAGxdBzTWWri8HHIQf7UaRr3eWL5cHB1snvr2n1wWUfq+UYaII+3PZ5UK560vTB8SL2TiPLS9PR1iiPR4fGakkCj+Q51uOu3XzSpkFB8prd810necr8dIDMyrjf4EU4Ze2M85Gc=
Received: from PH8PR05CA0021.namprd05.prod.outlook.com (2603:10b6:510:2cc::9)
 by CH3PR12MB8535.namprd12.prod.outlook.com (2603:10b6:610:160::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:53:07 +0000
Received: from PH4PEPF0000B60D.namprd21.prod.outlook.com
 (2603:10b6:510:2cc:cafe::a1) by PH8PR05CA0021.outlook.office365.com
 (2603:10b6:510:2cc::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 07:53:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60D.mail.protection.outlook.com (10.167.243.88) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 30 Nov 2026 07:53:07 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:52:59 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v5 00/12] platform/x86/amd/pmf: Add 1AH_M80H support
Date: Mon, 30 Nov 2026 13:22:13 +0530
Message-ID: <20261130075225.3173698-1-Shyam-sundar.S-k@amd.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60D:EE_|CH3PR12MB8535:EE_
X-MS-Office365-Filtering-Correlation-Id: 03459a95-7f97-4793-32fd-08df4eb6f8af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|3023799007|13003099007|10067099003|56012099006|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	fwLRN9uDA1SoUsYMr8fy2KgT+s3zjxSR2DY9mA/r4rEO9PesSkZfzcoknllYftIT/mJeXWafXttx/ejuHrNJ3MPeWxc7rilJbJIwE5+h7NXzHdqZZ/w1TWERHP85eX/KHf8F1EOfN1PcmdEcxPOX9+do1d+4PNFgdy0u+22U4FmwrIXy2OWC6PzuzU9CvfQ1Ixi/FUo7TD+mnz/e53A06f7+pCdlK1XFIYcNcAH4SQWX8dtJF5uisVDhReMVVffbraRc/0VEvGQGiOOXGnYZjMkPVpxwLIe15fxt2ZJtWPlvX/WtiGFfydC56xZ0RbB8nvotUT/wR5XSng3+MoO6T1nTDiujDiYMKs7J6ojElpO4UmCDDzuXQ+mv0XPzIs+F7A2xmMMSCpQtlDmUe9ulW15e4y9RBiCD/fZUxrEQuV7VvUTwb0oByjb7MdPkLb+faZIZDUCkahZJyC9cAjOvFLE53twiC1AoaRv3l4xjGGbOyZ0aCyT30NA9cepQnXnW5n5m72u/HS1sBYdcSHBN3R/j5aO3zYal8ZL7+gt4ZUrTgRRHr8bg86GRWS/YJ27q46ZyCBk/mwH4Rb3UvmAlD3uBK/bzkhI1CGU/uGiAKuLYMLg2tMgJyrdns/AFixIql9ihpDcXFWp4F9vwh9Plow==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(3023799007)(13003099007)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	A/kYVKdxQJ5DXa/ELvrYOh1vLrn0936K760fnZ2w7ErlGPt9ncP5XE4y49AVZTpAWcwrjxy7ke0A9qFRuZSRq8EYAUxXTPPORdiDX5SSGyZBsVV/yBrBvnJ3CMg1NHbMKSb41RAfFdWBBTeN9XFuch3r4YX0jOK+DbD5H8r9sqfZhOdiQmcMRKZ/vki5HW1iMlWGESRRxT2o4xQWaOphnEXorma2n8UT2gxszI4jQ/XGmb7gs3oRb7BAWFZq7820TnghNLYS1yGPmUh+z7wTF9QCq9Hg4taxhTc5RFp1gZG9Q5AVcTGlM2VLl2VK+UBg8aOVYF5cCEPPMQ3u1b/JGq5fRSvJ1Sz64tl7CxHiskIhoos9w5eOKlSLuFIQN5QNUHkHg9EMiedlk+ttee5Kc0QsnVSt7nrOjmUCeVN0HFk/Ukvq1qHVLD/Xk+ypvTcg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:53:07.2021
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03459a95-7f97-4793-32fd-08df4eb6f8af
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8535

This series enables the PMF driver features on the 1AH_M80H platform.

Patch 1 fixes the clamping of the Q10 accumulator values.
Patch 2 stops sending the legacy DRAM address commands on 1AH_M80H.
Patches 3-4 move the static slider handling to per version ops and add
the 1AH_M80H static slider support as per APMF 2.03.
Patches 5-6 add per-platform TA ops and the signature size handling for
RSA4K and alternatively signed policy binaries.
Patch 7 uses the system state enum in the TA policy action code.
Patch 8 adds the Smart PC builder support for the new TA.
Patch 9 remaps the metrics table on resume.
Patch 10 passes the custom BIOS inputs to the TA on 1AH_M80H.
Patch 11 shares the TA policy apply code between the TA versions.
Patch 12 extends the custom BIOS inputs to 20 on 1AH_M80H (APMF 2.03).

---
v5:
 - Rebase on the latest review-ilpo-next
 - New patch 1: use min() instead of min_t(u16, ...) in the Q10
   accumulator helpers, which truncated the value before clamping (Ilpo)
 - Patch 4: drop the fan index handling from the 1AH_M80H static slider,
   the existing v2 static slider does not set it either
 - Patch 8: report a TA init/enact failure as an error when the TEE call
   itself succeeded, and pass the skin temperature in centidegrees

v4: https://lore.kernel.org/all/20261124075213.2317127-1-Shyam-sundar.S-k@amd.com/
 - Rebase on the latest review-ilpo-next
 - New patch 2: move the static slider handling to per version sps_ops (Ilpo)
 - Patch 3: add the 1AH_M80H static slider support as a new set of sps_ops
 - Patch 11: add apmf_get_custom_policy_ext() and read the SBIOS requests
   through one helper so that the event handler has a single path (Ilpo)
 - Pick Mario's Reviewed-by for patch 5

v3: https://lore.kernel.org/all/20261118143034.3566684-1-Shyam-sundar.S-k@amd.com/
 - Rebase on the latest review-ilpo-next
 - Patch 4: also handle policy binaries signed with the alternative
   signing mechanism
 - Pick Mario's Reviewed-by for patches 5 and 10

v2: https://lore.kernel.org/all/20261106164429.30738-1-Shyam-sundar.S-k@amd.com/
 - Rebase on the latest review-ilpo-next
 - Pick Mario's Reviewed-by
 - Use ARRAY_SIZE() and rename the APTS state array to states[] (Ilpo)
 - Use SZ_256/SZ_512 for the PSP header and signature sizes (Ilpo)
 - Use max(), sizeof() of the destination, and a single update of the
   previous sample in amd_pmf_get_smu_info_v2() (Ilpo)
 - New patch 5: use enum system_state instead of literals (Ilpo)
 - Keep allocating the metrics buffer on 1AH_M80H and only skip the
   SET_DRAM_ADDR commands, the existing metrics paths still use it
 - Keep the power source notifier registration unchanged, skip the
   1AH_M80H slider update instead when the APTS defaults were not read
 - Read the v2 TA layout in the util interface on 1AH_M80H
 - Do not fail resume/restore when the metrics table remap fails
 - New patch 10: add the custom BIOS inputs 11-20 of APMF 2.03

v1: https://lore.kernel.org/all/20261011100554.1841309-1-Shyam-sundar.S-k@amd.com/

Patil Rajesh Reddy (1):
  platform/x86/amd/pmf: Abstract static slider handling through sps_ops

Shyam Sundar S K (11):
  platform/x86/amd/pmf: Fix clamping of Q10 accumulator values
  platform/x86/amd/pmf: Skip legacy DRAM address commands on 1AH_M80H
  platform/x86/amd/pmf: Add 1AH_M80H static slider support
  platform/x86/amd/pmf: Abstract TA dispatch through ta_ops table
  platform/x86/amd/pmf: Get policy binary signature size from PSP header
  platform/x86/amd/pmf: Use enum system_state for the TA system state
    action
  platform/x86/amd/pmf: Add Smart PC builder support for 1AH_M80H
  platform/x86/amd/pmf: Remap metrics table on resume for 1AH_M80H
  platform/x86/amd/pmf: Add custom BIOS input support for 1AH_M80H
  platform/x86/amd/pmf: Share TA policy apply code between TA versions
  platform/x86/amd/pmf: Add extended custom BIOS inputs for 1AH_M80H

 drivers/platform/x86/amd/pmf/acpi.c    |  32 ++-
 drivers/platform/x86/amd/pmf/core.c    |  38 ++-
 drivers/platform/x86/amd/pmf/metrics.c |  20 +-
 drivers/platform/x86/amd/pmf/pmf.h     | 328 ++++++++++++++++++++++++-
 drivers/platform/x86/amd/pmf/spc.c     | 211 ++++++++++++++++
 drivers/platform/x86/amd/pmf/sps.c     | 177 ++++++++++++-
 drivers/platform/x86/amd/pmf/tee-if.c  | 261 +++++++++++++++++---
 drivers/platform/x86/amd/pmf/util.c    |  83 +++++--
 8 files changed, 1056 insertions(+), 94 deletions(-)


base-commit: 6fc627bda235ac5b6f43b5f784b81d6c2450ae5a
-- 
2.34.1

