Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796273940;
	b=s2uxCM3otgJ8dP2m7gv5qgN+9uFxdtCohSxDxcba/h6SkRQIdIfEbuVUEbP9o3p5wtH6
	 C5NKh5TI2kg2P0QxJD7EPpwwywyW4BgZrRA2j4icKuL1MEyUnTYJlez68IDLendmZzWvi
	 IhFKS4i1vTzwpnC6HpH1TJDtijgQV8j8azlJVkdfJgJ2qn0ZsdLMhz66gjnNAuhslsM01
	 L2mSctKyq9s1KwjNXtK+zq520CnXIN0iIUUr1WSVcRakB3CznCcrUyYr/kPl1gWvkIlgS
	 nqM9XB7IzumA9r3DF6QofBvt8gZ+SVsSgyNH3I6zTuwgu+QhGtTtHXVc0yCZ2Cd5TdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273940;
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
	bh=2+VN2GfjWKDm141e0kqBUKTjcPB4OJmItchKP8Xya0c=;
	b=tTXMLDnTqQyZaSenDqtR53Bev5L2jJjZyv9EOzkIkdqdgHvaVM26MPpz/cj1vEK5ek3E
	 cTRREZFOU/k+uTAZpfYKhrCH0z7LKv+/nbfCw10iw9vSvPPymNgKPl7JL+L4o4TWpOFX+
	 /fqbJuyzbD0OUhC0uh8eRxKBuiq8JPDBSPHFXx7FJ3UwJzlx2EfqgFF163kuAD69dc5OO
	 ikgM6gnnp8RlpIXOsAZWSMMKV76Ey1JBk1ZnSGoteW5maa2hGWf50c8pU07FGJhrcTWmd
	 h+M+rO1XkwzJBueFeccsGHHvKWH/8YZFFCivIR4tcKStpxdKYAkxuGyftiNFwTWgMAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F2IZmAjv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.51
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011051.outbound.protection.outlook.com [52.101.52.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDACD606A32C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 04:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDACD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F2IZmAjv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c+JQKO4q+sdoJUPIuSNUNKm4MG+YZXTThoESzVkCvmCJWgPQ9hWHdoYl8MR8T9zYo4vx2iviNg2CASc+fCHhXmlWNiar8YBeUSg2EHagc1WZHER7p3YhZaM9D+INYW+Io43VITEDx2ndlBKtmqZR9rI0uxrds/rcSONPTcu3Ox5ZjyOR14ZuSQUi/775FnMecd2dChXcFqmNvhRhx+FTLwaj3dQdDVSiUn8dmzlJTG/Spu6IIhZP6Hpnh5sBw02EFgo3ceV2AnnLQl2iJ/To8pmhMm8TBmiE2mS6HeWNDaV6hA5i/+9IgdhOu3O9zV7j6CzkKc+wwGd+kVJdP32F1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2+VN2GfjWKDm141e0kqBUKTjcPB4OJmItchKP8Xya0c=;
 b=JMyFP/MD76sTAWn09C7ab1eySRDmpayQ5nslWL7qVxZ6lWV3eN3wTv3ubdzs27J6pudFc6YDt0FlADg8Q29tReB8UbP3KOhYYfX7v4cbjMlSOa5qWiG4C3bQuxk4j1VuWq/4+IFpI0XAE3uaa/zIsXqlWLJEGa2nJlP9mYrtpVG76c7wSHGyFDB9RfQhK4MtMkQGb+sBFPKYiYaa+LWpNbO4/UqNT/vqfEuFJ40XKagXF+brGw9o92Onogx+Ce35tDxj450HPs/FA2mshqhtsXroehAP89jRpDaPf0uEO5/KqnAoBydLVN8HOiRzsez63pWF6sPdzrYzv3LOK/F/5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2+VN2GfjWKDm141e0kqBUKTjcPB4OJmItchKP8Xya0c=;
 b=F2IZmAjvKfDJaeDTLUQXWvmgXBYOEK3ERPCz6G4Z7a7+WpXWptXlkA2WUbx9LBQ59DVRybr8UWIt0g05oxfoYaDsh2WI4La/LwkyPr1NRIN4EO48sc81A0082TcpQ8hUD3S+bfp9AB7BKDH0l6GgB88LDDrHjYNIqUQfIXY+iz8=
Received: from DS7P220CA0107.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:25d::11) by
 SJ2PR12MB8956.namprd12.prod.outlook.com (2603:10b6:a03:53a::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 04:58:53 +0000
Received: from CY7PEPF000000F2.namprd05.prod.outlook.com
 (2603:10b6:8:25d:cafe::1d) by DS7P220CA0107.outlook.office365.com
 (2603:10b6:8:25d::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 04:58:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F2.mail.protection.outlook.com (10.167.247.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 04:58:52 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 22:58:50 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: [PATCH v6 00/13] platform/x86/amd/pmf: Add 1AH_M80H support
Date: Thu, 3 Dec 2026 10:28:22 +0530
Message-ID: <20261203045835.2332883-1-Shyam-sundar.S-k@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F2:EE_|SJ2PR12MB8956:EE_
X-MS-Office365-Filtering-Correlation-Id: 5197200a-0f62-4e5f-be52-08df50fa2064
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|56012099006|11063799006|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|18002099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	anEfyUhyjtiwo8E4lPbyPFYt4yXH1kBmZc6Z7BAg6/QDVjW+8qmMunBY2qbCVeN5CJT+dEUxhWFyGeGYDiZVLG4SWxp1u6RzMxT5xw9P9LCnWTKkAKFS4u4teiR5075kGsLCJZYAsy/IJ3/flH/y5bznuJwFmF7ZZifXeW2QQMahBRMVeyBGbs+C3V3aborfTwXM0ucCzVAsh75nwox5zTBfTF+HU3ctO0ukulSvy3CYUH/wWHYqZJ58KUmIfLE6rQdKKINPdF7PT0qmV52+RcWT/HVpCTKTRreXygv5oiwM3MRqrdjR+uA48zCATYb222Qi25fs8mSsldaTJSpKuGs3zJawkUKzgjn7BT+i6EdXs7SpRubQ+UsAnkDSAUbSfITkBjYTRFO/lf+4VjX5Oi47r/I5lHRCn4IKOnL6tj7puIA3nXVtyCgP78RBPLxhgBuXPR+1s99m55kPY2ZBTX8dt8lEF8huEnn7H4bbtTmHokDsPZX3omgbG9D1yv0WML6/55F3kzwWGE1fRzMRbJa6IfGonZH8xy05y4EPo3VkMH+kMkx+zZBu9Aj0khAnm5OsGBxwuJJc3CBga8C1kdkYu2COU0Y1Y/MJDB2Qo0Ojg+JVIes+ukCVd/TLAiG5E1qkJQUWu06Il18u/v/0e7GOdX1JUPs87U+ypq2XIQg=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(56012099006)(11063799006)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+XICeexXRI+iAYGHK/HGMtR3G2xV7g6kY72gCurQM8lD1KDWMl0/yYNIk8jFhfMNy+rX8V1yknYKTWila6q9vyHgdknInAMG6uvu1KHjygcmi6+AlfX5s9NKcEYW4TOLkjCcQi30b8V66Fl2BxYwoHTeHIU9p9rgJLm4PQ4CrgW98yOpdNvufNOywrsrf2lXlPhRZtSonsnqHfNtwk9xUKSKZR6MkDxqs2MhRB3TkR+yBObfPB+uHOIaXTRtUgr6WDLdtfGIdgP9Wrc9xmElfv+c7HA+s1f+41WSxNen+/CHYLgeh+yyzevLCxlzHJKo9yNbI52dVghu/zhyHPVJJx9NVCZYTG1TTBIAuK+/nHN1alzs0EncVt57QlpNdo3qLXpU2Rlf35R4OCNxsx1HL0cqUEYCHSDl9Z3J42pHUXn2zqySIZGhjZkJFIGun979
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:58:52.4523
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5197200a-0f62-4e5f-be52-08df50fa2064
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8956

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
Patch 13 reports the custom BIOS inputs 11-20 through the util interface.

Sashiko reported two more issues on patch 8 that are not addressed in
this series:

 - The TA enact from the periodic work and from
   amd_pmf_handle_early_preq() are not serialized against each other,
   so both can use the shared memory at the same time.
 - The util interface reads the shared memory without holding the lock
   that the enact path uses.

The v1 TA path in the existing code has the same issues, and the new v2
path follows it. These will be fixed for all platforms as a follow-on
series.

---
v6:
 - Patch 4: check the return value when reading the static slider
   defaults. On 1AH_M80H, keep the platform profile if the BIOS tables
   cannot be read, but do not program the slider limits
 - Patch 8: do not use the u16 helper for the socket power. Clear the
   full v2 shared memory in TA init and drop the extra clear in enact
 - Patch 9: add a Fixes tag
 - New patch 13: report the custom BIOS inputs 11-20 to userspace

v5: https://lore.kernel.org/all/20261130075225.3173698-1-Shyam-sundar.S-k@amd.com/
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

Patil Rajesh Reddy (1):
  platform/x86/amd/pmf: Abstract static slider handling through sps_ops

Shyam Sundar S K (12):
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
  platform/x86/amd/pmf: Report extended custom BIOS inputs to userspace

 Documentation/ABI/testing/amdpmf-interface |   2 +
 drivers/platform/x86/amd/pmf/acpi.c        |  32 +-
 drivers/platform/x86/amd/pmf/core.c        |  38 ++-
 drivers/platform/x86/amd/pmf/metrics.c     |  18 +-
 drivers/platform/x86/amd/pmf/pmf.h         | 327 ++++++++++++++++++++-
 drivers/platform/x86/amd/pmf/spc.c         | 212 +++++++++++++
 drivers/platform/x86/amd/pmf/sps.c         | 194 +++++++++++-
 drivers/platform/x86/amd/pmf/tee-if.c      | 260 +++++++++++++---
 drivers/platform/x86/amd/pmf/util.c        |  88 ++++--
 include/uapi/linux/amd-pmf.h               |   3 +
 tools/platform/x86/amd/test-pmf.c          |  15 +-
 11 files changed, 1088 insertions(+), 101 deletions(-)


base-commit: f09fec5a32d43dd3f9e32d531d05422a9f6191d0
-- 
2.34.1

